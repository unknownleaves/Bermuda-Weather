using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Net;
using System.Net.Sockets;
using System.Text;
using System.Text.RegularExpressions;
using System.Threading;
using System.Windows.Forms;
using Microsoft.Win32;

// Small local host: fetches the weather sources, keeps a saved copy, and shows the app in its own Edge window.
static class Host
{
    static readonly string Dir = AppDomain.CurrentDomain.BaseDirectory;
    static readonly object Gate = new object();
    static readonly Dictionary<string, object> Locks = new Dictionary<string, object>();
    static long lastHit = DateTime.UtcNow.Ticks;

    static string UrlFor(string id, string query)
    {
        string bws = "https://www.weather.bm/";
        if (id == "obs") return bws + "observations.asp";
        if (id == "pub") return bws + "forecastPublicExtended.asp";
        if (id == "mar") return bws + "forecastmarineextended.asp";
        if (id == "warn") return bws + "currentwarnings.asp";
        if (id == "model") return "https://api.open-meteo.com/v1/forecast?latitude=32.364&longitude=-64.678&hourly=temperature_2m,apparent_temperature,precipitation,wind_speed_10m,wind_gusts_10m,wind_direction_10m&models=ecmwf_ifs025,gfs_seamless,icon_seamless&wind_speed_unit=kn&timezone=Atlantic%2FBermuda&forecast_days=3";
        Match m = Regex.Match(query, @"^y=(20\d\d)&m=(1[0-2]|[1-9])$");
        if (!m.Success) return null;
        string ym = "?Month=" + m.Groups[2].Value + "&Year=" + m.Groups[1].Value;
        if (id == "tide") return bws + "Tools/TideTimes.asp" + ym;
        if (id == "sun") return bws + "Tools/DaylightTimes.asp" + ym;
        return null;
    }

    static string Download(string url)
    {
        HttpWebRequest r = (HttpWebRequest)WebRequest.Create(url);
        r.UserAgent = "BermudaWeatherApp/1.0 (personal desktop app)";
        r.Timeout = 20000;
        r.ReadWriteTimeout = 20000;
        r.AutomaticDecompression = DecompressionMethods.GZip; // .NET cannot read the deflate format some servers send
        using (HttpWebResponse a = (HttpWebResponse)r.GetResponse())
        using (Stream s = a.GetResponseStream())
        using (MemoryStream b = new MemoryStream())
        {
            s.CopyTo(b);
            bool json = (a.ContentType ?? "").IndexOf("json", StringComparison.OrdinalIgnoreCase) >= 0;
            return (json ? Encoding.UTF8 : Encoding.GetEncoding(1252)).GetString(b.ToArray());
        }
    }

    static string Js(string s)
    {
        StringBuilder b = new StringBuilder("\"");
        foreach (char c in s)
        {
            if (c == '"' || c == '\\') b.Append('\\').Append(c);
            else if (c < 32 || c > 126) b.Append("\\u").Append(((int)c).ToString("x4"));
            else b.Append(c);
        }
        return b.Append('"').ToString();
    }

    static string Source(string id, string query)
    {
        bool force = query == "force=1";
        string url = UrlFor(id, query);
        if (url == null) return "{\"err\":\"unknown source\"}";
        string key = id + (query.StartsWith("y=") ? "-" + Regex.Replace(query, "[^0-9]+", "-") : "");
        object mine;
        lock (Gate) { if (!Locks.TryGetValue(key, out mine)) { mine = new object(); Locks[key] = mine; } }
        lock (mine)
        {
            string folder = Path.Combine(Dir, "cache");
            Directory.CreateDirectory(folder);
            string file = Path.Combine(folder, key + ".txt");
            double minutes = id == "tide" || id == "sun" ? 1440 : id == "model" ? 20 : force ? 0.5 : 4.5;
            bool have = File.Exists(file);
            bool stale = false;
            string err = "";
            double age = have ? (DateTime.UtcNow - File.GetLastWriteTimeUtc(file)).TotalMinutes : 1e9;
            if (age < 0 || age > minutes)
            {
                try
                {
                    string body = Download(url);
                    if (body.Length < 200) throw new Exception("empty reply");
                    File.WriteAllText(file, body, Encoding.UTF8);
                    have = true;
                }
                catch (Exception e) { err = e.Message; stale = true; }
            }
            if (!have) return "{\"err\":" + Js(err) + "}";
            long at = (long)(File.GetLastWriteTimeUtc(file) - new DateTime(1970, 1, 1, 0, 0, 0, DateTimeKind.Utc)).TotalMilliseconds;
            return "{\"at\":" + at + ",\"stale\":" + (stale ? "true" : "false") + ",\"err\":" + Js(err) + ",\"body\":" + Js(File.ReadAllText(file, Encoding.UTF8)) + "}";
        }
    }

    static void Serve(object o)
    {
        try
        {
            using (TcpClient c = (TcpClient)o)
            {
                c.ReceiveTimeout = 10000;
                c.SendTimeout = 20000;
                NetworkStream s = c.GetStream();
                StreamReader rd = new StreamReader(s, Encoding.ASCII);
                string first = rd.ReadLine();
                if (first == null) return;
                string line;
                while ((line = rd.ReadLine()) != null && line.Length > 0) { }
                string[] q = first.Split(' ');
                if (q.Length < 2 || q[0] != "GET") return;
                Interlocked.Exchange(ref lastHit, DateTime.UtcNow.Ticks);
                string path = q[1], query = "";
                int i = path.IndexOf('?');
                if (i >= 0) { query = path.Substring(i + 1); path = path.Substring(0, i); }
                string type = "text/plain", status = "200 OK";
                byte[] body = new byte[0];
                if (path == "/") { type = "text/html; charset=utf-8"; body = File.ReadAllBytes(Path.Combine(Dir, "app.html")); }
                else if (path == "/icon.png") { type = "image/png"; body = File.ReadAllBytes(Path.Combine(Dir, "icon.png")); }
                else if (path.StartsWith("/src/")) { type = "application/json"; body = Encoding.ASCII.GetBytes(Source(path.Substring(5), query)); }
                else if (path != "/ping") status = "404 Not Found";
                byte[] head = Encoding.ASCII.GetBytes("HTTP/1.1 " + status + "\r\nContent-Type: " + type + "\r\nContent-Length: " + body.Length + "\r\nCache-Control: no-store\r\nConnection: close\r\n\r\n");
                s.Write(head, 0, head.Length);
                s.Write(body, 0, body.Length);
                s.Flush();
            }
        }
        catch (Exception) { }
    }

    static string FindBrowser()
    {
        foreach (string exe in new string[] { "msedge.exe", "chrome.exe" })
        {
            foreach (RegistryKey root in new RegistryKey[] { Registry.CurrentUser, Registry.LocalMachine })
            {
                using (RegistryKey k = root.OpenSubKey("SOFTWARE\\Microsoft\\Windows\\CurrentVersion\\App Paths\\" + exe))
                {
                    string p = k == null ? null : k.GetValue("") as string;
                    if (p != null && File.Exists(p.Trim('"'))) return p.Trim('"');
                }
            }
        }
        return null;
    }

    static Process Open(string browser, int port)
    {
        ProcessStartInfo p = new ProcessStartInfo(browser);
        p.UseShellExecute = false;
        p.Arguments = "--app=http://127.0.0.1:" + port + "/ --user-data-dir=\"" + Path.Combine(Dir, "window") + "\" --window-size=1180,900 --no-first-run --no-default-browser-check --disable-background-mode";
        return Process.Start(p);
    }

    static bool Busy(Process p) { try { return p != null && !p.HasExited; } catch (Exception) { return false; } }

    [STAThread]
    static int Main(string[] args)
    {
        ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
        ServicePointManager.DefaultConnectionLimit = 6;
        ThreadPool.SetMinThreads(24, 24);
        if (args.Length == 1 && args[0] == "/test")
        {
            StringBuilder t = new StringBuilder();
            int bad = 0;
            foreach (string id in new string[] { "obs", "pub", "mar", "warn", "model" })
            {
                string r = Source(id, "force=1");
                bool ok = r.Contains("\"stale\":false");
                if (!ok) bad++;
                t.AppendLine((ok ? "OK      " : "FAILED  ") + id + (ok ? "" : "  " + r.Substring(0, Math.Min(200, r.Length))));
            }
            File.WriteAllText(Path.Combine(Dir, "test.txt"), t.ToString());
            return bad;
        }
        string browser = FindBrowser();
        if (browser == null) { MessageBox.Show("Bermuda Weather needs Microsoft Edge or Google Chrome.", "Bermuda Weather"); return 1; }
        string portFile = Path.Combine(Dir, "port.txt");
        bool mine;
        using (Mutex m = new Mutex(true, "BermudaWeatherApp", out mine))
        {
            int port;
            if (!mine)
            {
                if (File.Exists(portFile) && int.TryParse(File.ReadAllText(portFile), out port)) Open(browser, port);
                return 0;
            }
            TcpListener l = new TcpListener(IPAddress.Loopback, 0);
            // A steady port keeps the saved C/F choice between runs.
            try { l = new TcpListener(IPAddress.Loopback, 47832); l.Start(); }
            catch (SocketException) { l = new TcpListener(IPAddress.Loopback, 0); l.Start(); }
            port = ((IPEndPoint)l.LocalEndpoint).Port;
            File.WriteAllText(portFile, port.ToString());
            Thread a = new Thread(delegate() { while (true) { try { ThreadPool.QueueUserWorkItem(Serve, l.AcceptTcpClient()); } catch (Exception) { return; } } });
            a.IsBackground = true;
            a.Start();
            Process w = Open(browser, port);
            while (Busy(w) || DateTime.UtcNow.Ticks - Interlocked.Read(ref lastHit) < TimeSpan.FromSeconds(150).Ticks) Thread.Sleep(1000);
            l.Stop();
        }
        return 0;
    }
}
