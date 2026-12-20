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

    const string AppVersion = "%VER%";
    const string UpdateUrl = "https://raw.githubusercontent.com/unknownleaves/bermuda-weather/main/install.ps1";
    static readonly object UpdateGate = new object();
    static string updateText, latest = AppVersion, updateError = "";
    static DateTime updateChecked = DateTime.MinValue;
    static volatile bool restart;

    // The version and the app itself come from one file, so they can never be mismatched.
    static string VersionInfo(bool force)
    {
        lock (UpdateGate)
        {
            if (DateTime.UtcNow - updateChecked > (force ? TimeSpan.FromSeconds(10) : TimeSpan.FromHours(3)))
            {
                updateChecked = DateTime.UtcNow;
                try
                {
                    string text = Download(UpdateUrl).Replace("\r\n", "\n");
                    Match m = Regex.Match(text, @"^# Version: (\d+\.\d+\.\d+)$", RegexOptions.Multiline);
                    if (!m.Success) throw new Exception("the update file was not recognised");
                    updateText = text;
                    latest = m.Groups[1].Value;
                    updateError = "";
                }
                catch (Exception e) { updateError = e.Message; }
            }
            bool newer = new Version(latest) > new Version(AppVersion);
            return "{\"version\":" + Js(AppVersion) + ",\"latest\":" + Js(latest) + ",\"newer\":" + (newer ? "true" : "false") + ",\"err\":" + Js(updateError) + "}";
        }
    }

    static string Part(string text, string name)
    {
        string open = "$" + name + " = @'\n";
        int a = text.IndexOf(open, StringComparison.Ordinal);
        int b = a < 0 ? -1 : text.IndexOf("\n'@", a + open.Length, StringComparison.Ordinal);
        if (b < 0) throw new Exception("the update is incomplete");
        return text.Substring(a + open.Length, b - a - open.Length);
    }

    // Builds the new version beside the running one, and only swaps it in once it has built.
    static string Update()
    {
        lock (UpdateGate)
        {
            try
            {
                if (restart) return "{\"ok\":true}";
                if (updateText == null || new Version(latest) <= new Version(AppVersion)) throw new Exception("there is no newer version");
                string page = Part(updateText, "page"), code = Part(updateText, "code");
                byte[] icon = Convert.FromBase64String(Part(updateText, "icon"));
                string work = Path.Combine(Dir, "update");
                Directory.CreateDirectory(work);
                string cs = Path.Combine(work, "Host.cs"), ico = Path.Combine(work, "icon.ico"), built = Path.Combine(work, "BermudaWeather.exe");
                File.WriteAllText(cs, code, new UTF8Encoding(false));
                File.WriteAllBytes(ico, icon);
                if (File.Exists(built)) File.Delete(built);
                ProcessStartInfo p = new ProcessStartInfo(Path.Combine(System.Runtime.InteropServices.RuntimeEnvironment.GetRuntimeDirectory(), "csc.exe"));
                p.Arguments = "/nologo /target:winexe /optimize+ \"/out:" + built + "\" \"/win32icon:" + ico + "\" /r:System.dll /r:System.Core.dll /r:System.Windows.Forms.dll \"" + cs + "\"";
                p.UseShellExecute = false;
                p.CreateNoWindow = true;
                p.RedirectStandardOutput = true;
                using (Process c = Process.Start(p))
                {
                    string said = c.StandardOutput.ReadToEnd();
                    c.WaitForExit();
                    if (c.ExitCode != 0 || !File.Exists(built)) throw new Exception("the new version could not be built. " + said);
                }
                string exe = Application.ExecutablePath, old = exe + ".old";
                if (File.Exists(old)) File.Delete(old);
                File.Move(exe, old);
                try { File.Move(built, exe); }
                catch (Exception) { File.Move(old, exe); throw; }
                File.WriteAllText(Path.Combine(Dir, "app.html"), page, new UTF8Encoding(false));
                try
                {
                    int at = BitConverter.ToInt32(icon, 6 + 16 * (BitConverter.ToUInt16(icon, 4) - 1) + 12);
                    byte[] png = new byte[icon.Length - at];
                    Array.Copy(icon, at, png, 0, png.Length);
                    File.WriteAllBytes(Path.Combine(Dir, "icon.ico"), icon);
                    File.WriteAllBytes(Path.Combine(Dir, "icon.png"), png);
                }
                catch (IOException) { }
                restart = true;
                return "{\"ok\":true}";
            }
            catch (Exception e) { return "{\"err\":" + Js(e.Message) + "}"; }
        }
    }

    static string UrlFor(string id, string query)
    {
        string bws = "https://www.weather.bm/";
        if (id == "obs") return bws + "observations.asp";
        if (id == "pub") return bws + "forecastPublicExtended.asp";
        if (id == "mar") return bws + "forecastmarineextended.asp";
        if (id == "warn") return bws + "currentwarnings.asp";
        if (id == "model") return "https://api.open-meteo.com/v1/forecast?latitude=32.364&longitude=-64.678&hourly=temperature_2m,apparent_temperature,precipitation,wind_speed_10m,wind_gusts_10m,wind_direction_10m&models=ecmwf_ifs025,gfs_seamless,icon_seamless&wind_speed_unit=kn&timezone=Atlantic%2FBermuda&forecast_days=6";
        Match m = Regex.Match(query, @"^y=(20\d\d)&m=(1[0-2]|[1-9])$");
        if (!m.Success) return null;
        string ym = "?Month=" + m.Groups[2].Value + "&Year=" + m.Groups[1].Value;
        if (id == "tide") return bws + "Tools/TideTimes.asp" + ym;
        if (id == "sun") return bws + "Tools/DaylightTimes.asp" + ym;
        return null;
    }

    static byte[] DownloadBytes(string url, out string type)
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
            type = a.ContentType ?? "";
            return b.ToArray();
        }
    }

    static string Download(string url)
    {
        string type;
        byte[] b = DownloadBytes(url, out type);
        bool json = type.IndexOf("json", StringComparison.OrdinalIgnoreCase) >= 0;
        return (json ? Encoding.UTF8 : Encoding.GetEncoding(1252)).GetString(b);
    }

    static object LockFor(string key)
    {
        object o;
        lock (Gate) { if (!Locks.TryGetValue(key, out o)) { o = new object(); Locks[key] = o; } }
        return o;
    }

    // Radar and satellite: id, the page that lists the current images, and the only folder images may come from.
    static readonly string[][] Views = new string[][] {
        new string[] { "r500", "500KM%20PPI", "/images/Radar/CurrentRadarAnimation_500km_dBZ_0deg/" },
        new string[] { "r250", "250KM%20SRI", "/images/Radar/CurrentRadarAnimation_250km_sri/" },
        new string[] { "r100", "100KM%20SRI", "/images/Radar/CurrentRadarAnimation_100km_sri/" },
        new string[] { "parish", "PARISH%20MAP", "/images/Radar/RadarParish/" },
        new string[] { "sat", "LOCAL_SATELLITE", "/images/Satellite/LocalVisIRRadarSferic/" },
        new string[] { "atl", "ATLANTIC%20IR", "/images/Satellite/NorthAtlIR/" }
    };
    const string FramePattern = @"(20\d\d)-(\d\d)-(\d\d)-(\d\d)(\d\d)_[A-Za-z0-9_]+\.(png|jpeg|jpg)";

    static string[] ViewFor(string id) { foreach (string[] v in Views) if (v[0] == id) return v; return null; }
    static string FrameFolder(string id) { return Path.Combine(Path.Combine(Dir, "cache"), "radar-" + id); }

    static bool FrameTime(string name, out DateTime utc)
    {
        Match m = Regex.Match(name, "^" + FramePattern + "$");
        utc = DateTime.MinValue;
        return m.Success && DateTime.TryParseExact(name.Substring(0, 15), "yyyy-MM-dd-HHmm", System.Globalization.CultureInfo.InvariantCulture,
            System.Globalization.DateTimeStyles.AssumeUniversal | System.Globalization.DateTimeStyles.AdjustToUniversal, out utc);
    }

    // The images weather.bm lists now, plus any from the last two hours that were already fetched.
    static string RadarList(string id)
    {
        string[] v = ViewFor(id);
        if (v == null) return "{\"err\":\"unknown view\"}";
        lock (LockFor("list-" + id))
        {
            SortedDictionary<string, DateTime> found = new SortedDictionary<string, DateTime>(StringComparer.Ordinal);
            string err = "";
            DateTime t;
            try
            {
                string page = Download("https://www.weather.bm/tools/graphics.asp?name=" + v[1] + "&user=");
                foreach (Match m in Regex.Matches(page, Regex.Escape(v[2]) + "(" + FramePattern + ")"))
                    if (FrameTime(m.Groups[1].Value, out t)) found[m.Groups[1].Value] = t;
                if (found.Count == 0) err = "weather.bm listed no images";
            }
            catch (Exception e) { err = e.Message; }
            string folder = FrameFolder(id);
            Directory.CreateDirectory(folder);
            foreach (string file in Directory.GetFiles(folder))
            {
                string name = Path.GetFileName(file);
                double age = FrameTime(name, out t) ? (DateTime.UtcNow - t).TotalMinutes : 1e9;
                if (age <= 125) found[name] = t;
                else if (!found.ContainsKey(name)) { try { File.Delete(file); } catch (Exception) { } }
            }
            StringBuilder b = new StringBuilder("{\"err\":" + Js(err) + ",\"frames\":[");
            string comma = "";
            foreach (KeyValuePair<string, DateTime> f in found)
            {
                long at = (long)(f.Value - new DateTime(1970, 1, 1, 0, 0, 0, DateTimeKind.Utc)).TotalMilliseconds;
                b.Append(comma).Append("{\"f\":").Append(Js(f.Key)).Append(",\"at\":").Append(at).Append("}");
                comma = ",";
            }
            return b.Append("]}").ToString();
        }
    }

    static byte[] RadarFrame(string id, string name)
    {
        string[] v = ViewFor(id);
        DateTime t;
        if (v == null || !FrameTime(name, out t)) return null;
        lock (LockFor("frame-" + id))
        {
            string file = Path.Combine(FrameFolder(id), name);
            if (File.Exists(file)) return File.ReadAllBytes(file);
            string type;
            byte[] b;
            try { b = DownloadBytes("https://www.weather.bm" + v[2] + name, out type); }
            catch (Exception) { return null; }
            if (!type.StartsWith("image/", StringComparison.OrdinalIgnoreCase) || b.Length < 500) return null;
            Directory.CreateDirectory(FrameFolder(id));
            File.WriteAllBytes(file, b);
            return b;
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
                bool fromApp = false, local = false;
                while ((line = rd.ReadLine()) != null && line.Length > 0)
                {
                    if (line.StartsWith("X-Bermuda-Weather:", StringComparison.OrdinalIgnoreCase)) fromApp = true;
                    if (line.StartsWith("Host: 127.0.0.1:", StringComparison.OrdinalIgnoreCase)) local = true;
                }
                string[] q = first.Split(' ');
                if (q.Length < 2 || !local || (q[0] != "GET" && q[0] != "POST")) return;
                Interlocked.Exchange(ref lastHit, DateTime.UtcNow.Ticks);
                string path = q[1], query = "";
                int i = path.IndexOf('?');
                if (i >= 0) { query = path.Substring(i + 1); path = path.Substring(0, i); }
                string type = "text/plain", status = "200 OK";
                byte[] body = new byte[0];
                if (path == "/") { type = "text/html; charset=utf-8"; body = File.ReadAllBytes(Path.Combine(Dir, "app.html")); }
                else if (path == "/icon.png") { type = "image/png"; body = File.ReadAllBytes(Path.Combine(Dir, "icon.png")); }
                else if (path.StartsWith("/src/")) { type = "application/json"; body = Encoding.ASCII.GetBytes(Source(path.Substring(5), query)); }
                else if (path.StartsWith("/radar/")) { type = "application/json"; body = Encoding.ASCII.GetBytes(RadarList(path.Substring(7))); }
                else if (path.StartsWith("/frame/"))
                {
                    string[] f = path.Substring(7).Split('/');
                    byte[] image = f.Length == 2 ? RadarFrame(f[0], f[1]) : null;
                    if (image == null) status = "404 Not Found";
                    else { type = f[1].EndsWith(".png") ? "image/png" : "image/jpeg"; body = image; }
                }
                else if (path == "/version") { type = "application/json"; body = Encoding.ASCII.GetBytes(VersionInfo(query == "force=1")); }
                else if (path == "/update")
                {
                    // Only the app's own page can send this header, so a website cannot trigger an update.
                    if (q[0] == "POST" && fromApp) { type = "application/json"; body = Encoding.ASCII.GetBytes(Update()); }
                    else status = "403 Forbidden";
                }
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
        // Started through the shell so the window does not inherit, and keep open, this program's network port.
        p.UseShellExecute = true;
        p.Arguments = "--app=http://127.0.0.1:" + port + "/ --user-data-dir=\"" + Path.Combine(Dir, "window") + "\" --window-size=1180,900 --no-first-run --no-default-browser-check --disable-background-mode";
        return Process.Start(p);
    }

    static bool Busy(Process p) { try { return p != null && !p.HasExited; } catch (Exception) { return false; } }

    // After an update the app window stays open, so the new version picks up the same window.
    static Process OldWindow()
    {
        try
        {
            Process p = Process.GetProcessById(int.Parse(File.ReadAllText(Path.Combine(Dir, "window.txt"))));
            return p.ProcessName == "msedge" || p.ProcessName == "chrome" ? p : null;
        }
        catch (Exception) { return null; }
    }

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
        bool attach = args.Length == 1 && args[0] == "/attach";
        bool mine;
        using (Mutex m = new Mutex(true, "BermudaWeatherApp", out mine))
        {
            int port;
            if (!mine && attach)
            {
                try { mine = m.WaitOne(20000); }
                catch (AbandonedMutexException) { mine = true; }
            }
            if (!mine)
            {
                if (File.Exists(portFile) && int.TryParse(File.ReadAllText(portFile), out port)) Open(browser, port);
                return 0;
            }
            try { File.Delete(Application.ExecutablePath + ".old"); } catch (Exception) { }
            // A steady port keeps the saved C/F choice between runs.
            TcpListener l = null;
            for (int n = 0; l == null && n < 20; n++)
            {
                try { TcpListener t = new TcpListener(IPAddress.Loopback, 47832); t.Start(); l = t; }
                catch (SocketException) { Thread.Sleep(250); }
            }
            if (l == null) { l = new TcpListener(IPAddress.Loopback, 0); l.Start(); attach = false; }
            port = ((IPEndPoint)l.LocalEndpoint).Port;
            File.WriteAllText(portFile, port.ToString());
            Thread a = new Thread(delegate() { while (true) { try { ThreadPool.QueueUserWorkItem(Serve, l.AcceptTcpClient()); } catch (Exception) { return; } } });
            a.IsBackground = true;
            a.Start();
            Process w = attach ? OldWindow() : Open(browser, port);
            if (!attach) File.WriteAllText(Path.Combine(Dir, "window.txt"), w.Id.ToString());
            while (!restart && (Busy(w) || DateTime.UtcNow.Ticks - Interlocked.Read(ref lastHit) < TimeSpan.FromSeconds(150).Ticks)) Thread.Sleep(500);
            if (restart) Thread.Sleep(1000);
            l.Stop();
            m.ReleaseMutex();
            if (restart)
            {
                ProcessStartInfo p = new ProcessStartInfo(Application.ExecutablePath, "/attach");
                p.UseShellExecute = true;
                Process.Start(p);
            }
        }
        return 0;
    }
}
