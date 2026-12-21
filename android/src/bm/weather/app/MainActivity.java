package bm.weather.app;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.webkit.ValueCallback;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.Charset;
import java.text.SimpleDateFormat;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;
import java.util.TreeMap;
import java.util.concurrent.ConcurrentHashMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import org.json.JSONArray;
import org.json.JSONObject;

// The same app page as on Windows, with this class doing the host's job: fetching and keeping the weather sources.
public class MainActivity extends Activity {
    static final String HOST = "app.local";
    static final String BWS = "https://www.weather.bm/";
    static final String RELEASES = "https://api.github.com/repos/unknownleaves/bermuda-weather/releases/latest";
    static final String FRAME = "(20\\d\\d)-(\\d\\d)-(\\d\\d)-(\\d\\d)(\\d\\d)_[A-Za-z0-9_]+\\.(png|jpeg|jpg)";
    static final String[][] VIEWS = {
        { "r500", "500KM%20PPI", "/images/Radar/CurrentRadarAnimation_500km_dBZ_0deg/" },
        { "r250", "250KM%20SRI", "/images/Radar/CurrentRadarAnimation_250km_sri/" },
        { "r100", "100KM%20SRI", "/images/Radar/CurrentRadarAnimation_100km_sri/" },
        { "parish", "PARISH%20MAP", "/images/Radar/RadarParish/" },
        { "sat", "LOCAL_SATELLITE", "/images/Satellite/LocalVisIRRadarSferic/" },
        { "atl", "ATLANTIC%20IR", "/images/Satellite/NorthAtlIR/" }
    };

    WebView web;
    File cache;
    String version = "0.0.0";
    final ConcurrentHashMap<String, Object> locks = new ConcurrentHashMap<>();
    final Object updateGate = new Object();
    String latest, apkUrl, updateError = "";
    long updateChecked;

    @Override
    protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        try { version = getPackageManager().getPackageInfo(getPackageName(), 0).versionName; } catch (Exception e) { }
        latest = version;
        cache = new File(getFilesDir(), "cache");
        cache.mkdirs();
        web = new WebView(this);
        WebSettings s = web.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        web.setWebViewClient(new WebViewClient() {
            @Override
            public WebResourceResponse shouldInterceptRequest(WebView v, WebResourceRequest r) {
                Uri u = r.getUrl();
                if (!HOST.equals(u.getHost())) return null;
                try { return serve(r.getMethod(), u, r.getRequestHeaders()); }
                catch (Exception e) { return reply(500, "text/plain", new byte[0]); }
            }

            @Override
            public boolean shouldOverrideUrlLoading(WebView v, WebResourceRequest r) {
                Uri u = r.getUrl();
                if (HOST.equals(u.getHost())) return false;
                open(u.toString());
                return true;
            }
        });
        setContentView(web);
        web.loadUrl("https://" + HOST + "/");
    }

    @Override
    public void onBackPressed() {
        // Back returns to Home first, then leaves the app.
        web.evaluateJavascript("(()=>{if(S.tab!='home'){document.querySelector('[data-tab=home]').click();return 1}return 0})()", new ValueCallback<String>() {
            @Override
            public void onReceiveValue(String v) { if (!"1".equals(v)) finish(); }
        });
    }

    void open(final String url) {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try { startActivity(new Intent(Intent.ACTION_VIEW, Uri.parse(url))); } catch (Exception e) { }
            }
        });
    }

    WebResourceResponse serve(String method, Uri u, Map<String, String> headers) throws Exception {
        String p = u.getPath() == null ? "/" : u.getPath();
        String q = u.getEncodedQuery() == null ? "" : u.getEncodedQuery();
        if (p.equals("/")) return reply(200, "text/html", asset("app.html"));
        if (p.equals("/icon.png")) return reply(200, "image/png", asset("icon.png"));
        if (p.startsWith("/src/")) return json(source(p.substring(5), q));
        if (p.startsWith("/radar/")) return json(radarList(p.substring(7)));
        if (p.startsWith("/frame/")) {
            String[] f = p.substring(7).split("/");
            byte[] image = f.length == 2 ? radarFrame(f[0], f[1]) : null;
            if (image == null) return reply(404, "text/plain", new byte[0]);
            return reply(200, f[1].endsWith(".png") ? "image/png" : "image/jpeg", image);
        }
        if (p.equals("/version")) return json(versionInfo(q.equals("force=1")));
        if (p.equals("/update")) {
            // Only the app's own page sends this header.
            boolean fromApp = false;
            for (String k : headers.keySet()) if (k.equalsIgnoreCase("X-Bermuda-Weather")) fromApp = true;
            if (!"POST".equals(method) || !fromApp) return reply(403, "text/plain", new byte[0]);
            return json(update());
        }
        if (p.equals("/ping")) return reply(200, "text/plain", new byte[0]);
        return reply(404, "text/plain", new byte[0]);
    }

    static WebResourceResponse reply(int code, String type, byte[] body) {
        Map<String, String> h = new HashMap<>();
        h.put("Cache-Control", "no-store");
        String reason = code == 200 ? "OK" : code == 403 ? "Forbidden" : code == 404 ? "Not Found" : "Error";
        return new WebResourceResponse(type, "utf-8", code, reason, h, new ByteArrayInputStream(body));
    }

    static WebResourceResponse json(String s) { return reply(200, "application/json", s.getBytes(Charset.forName("UTF-8"))); }

    byte[] asset(String name) throws IOException { return readAll(getAssets().open(name)); }

    static byte[] readAll(InputStream in) throws IOException {
        try {
            ByteArrayOutputStream o = new ByteArrayOutputStream();
            byte[] b = new byte[16384];
            int n;
            while ((n = in.read(b)) > 0) o.write(b, 0, n);
            return o.toByteArray();
        } finally { in.close(); }
    }

    static byte[] download(String url, String[] type) throws IOException {
        HttpURLConnection c = (HttpURLConnection) new URL(url).openConnection();
        c.setConnectTimeout(20000);
        c.setReadTimeout(20000);
        c.setRequestProperty("User-Agent", "BermudaWeatherApp/1.0 (personal Android app)");
        try {
            int code = c.getResponseCode();
            if (code != 200) throw new IOException("HTTP " + code);
            if (type != null) type[0] = c.getContentType() == null ? "" : c.getContentType();
            return readAll(c.getInputStream());
        } finally { c.disconnect(); }
    }

    static String downloadText(String url) throws IOException {
        String[] t = { "" };
        byte[] b = download(url, t);
        return new String(b, Charset.forName(t[0].toLowerCase(Locale.ROOT).contains("json") ? "UTF-8" : "windows-1252"));
    }

    static void save(File f, byte[] b) throws IOException {
        File tmp = new File(f.getPath() + ".tmp");
        FileOutputStream o = new FileOutputStream(tmp);
        try { o.write(b); } finally { o.close(); }
        if (!tmp.renameTo(f)) throw new IOException("could not save");
    }

    static String js(String s) {
        StringBuilder b = new StringBuilder("\"");
        for (char c : (s == null ? "" : s).toCharArray()) {
            if (c == '"' || c == '\\') b.append('\\').append(c);
            else if (c < 32 || c > 126) b.append(String.format(Locale.ROOT, "\\u%04x", (int) c));
            else b.append(c);
        }
        return b.append('"').toString();
    }

    Object lockFor(String key) {
        locks.putIfAbsent(key, new Object());
        return locks.get(key);
    }

    static String urlFor(String id, String query) {
        if (id.equals("obs")) return BWS + "observations.asp";
        if (id.equals("pub")) return BWS + "forecastPublicExtended.asp";
        if (id.equals("mar")) return BWS + "forecastmarineextended.asp";
        if (id.equals("warn")) return BWS + "currentwarnings.asp";
        if (id.equals("model")) return "https://api.open-meteo.com/v1/forecast?latitude=32.364&longitude=-64.678&hourly=temperature_2m,apparent_temperature,precipitation,wind_speed_10m,wind_gusts_10m,wind_direction_10m&models=ecmwf_ifs025,gfs_seamless,icon_seamless&wind_speed_unit=kn&timezone=Atlantic%2FBermuda&forecast_days=6";
        Matcher m = Pattern.compile("^y=(20\\d\\d)&m=(1[0-2]|[1-9])$").matcher(query);
        if (!m.matches()) return null;
        String ym = "?Month=" + m.group(2) + "&Year=" + m.group(1);
        if (id.equals("tide")) return BWS + "Tools/TideTimes.asp" + ym;
        if (id.equals("sun")) return BWS + "Tools/DaylightTimes.asp" + ym;
        return null;
    }

    String source(String id, String query) throws IOException {
        boolean force = query.equals("force=1");
        String url = urlFor(id, query);
        if (url == null) return "{\"err\":\"unknown source\"}";
        String key = id + (query.startsWith("y=") ? "-" + query.replaceAll("[^0-9]+", "-") : "");
        synchronized (lockFor(key)) {
            File f = new File(cache, key + ".txt");
            boolean have = f.exists(), stale = false;
            String err = "";
            double minutes = id.equals("tide") || id.equals("sun") ? 1440 : id.equals("model") ? 20 : force ? 0.5 : 4.5;
            double age = have ? (System.currentTimeMillis() - f.lastModified()) / 60000.0 : 1e9;
            if (age < 0 || age > minutes) {
                try {
                    String body = downloadText(url);
                    if (body.length() < 200) throw new IOException("empty reply");
                    save(f, body.getBytes(Charset.forName("UTF-8")));
                    have = true;
                } catch (Exception e) { err = String.valueOf(e.getMessage()); stale = true; }
            }
            if (!have) return "{\"err\":" + js(err) + "}";
            String body = new String(readAll(new FileInputStream(f)), Charset.forName("UTF-8"));
            return "{\"at\":" + f.lastModified() + ",\"stale\":" + stale + ",\"err\":" + js(err) + ",\"body\":" + js(body) + "}";
        }
    }

    static String[] view(String id) { for (String[] v : VIEWS) if (v[0].equals(id)) return v; return null; }

    File frameFolder(String id) { return new File(cache, "radar-" + id); }

    static long frameTime(String name) {
        if (!Pattern.compile(FRAME).matcher(name).matches()) return 0;
        try {
            SimpleDateFormat f = new SimpleDateFormat("yyyy-MM-dd-HHmm", Locale.ROOT);
            f.setTimeZone(TimeZone.getTimeZone("UTC"));
            return f.parse(name.substring(0, 15)).getTime();
        } catch (Exception e) { return 0; }
    }

    // The images weather.bm lists now, plus any from the last two hours that were already fetched.
    String radarList(String id) {
        String[] v = view(id);
        if (v == null) return "{\"err\":\"unknown view\"}";
        synchronized (lockFor("list-" + id)) {
            TreeMap<String, Long> found = new TreeMap<>();
            String err = "";
            try {
                String page = downloadText(BWS + "tools/graphics.asp?name=" + v[1] + "&user=");
                Matcher m = Pattern.compile(Pattern.quote(v[2]) + "(" + FRAME + ")").matcher(page);
                while (m.find()) { long t = frameTime(m.group(1)); if (t > 0) found.put(m.group(1), t); }
                if (found.isEmpty()) err = "weather.bm listed no images";
            } catch (Exception e) { err = String.valueOf(e.getMessage()); }
            File folder = frameFolder(id);
            folder.mkdirs();
            File[] files = folder.listFiles();
            if (files != null) for (File f : files) {
                String n = f.getName();
                long t = frameTime(n);
                double age = t > 0 ? (System.currentTimeMillis() - t) / 60000.0 : 1e9;
                if (age <= 125) found.put(n, t);
                else if (!found.containsKey(n)) f.delete();
            }
            StringBuilder b = new StringBuilder("{\"err\":" + js(err) + ",\"frames\":[");
            String comma = "";
            for (Map.Entry<String, Long> e : found.entrySet()) {
                b.append(comma).append("{\"f\":").append(js(e.getKey())).append(",\"at\":").append(e.getValue()).append("}");
                comma = ",";
            }
            return b.append("]}").toString();
        }
    }

    byte[] radarFrame(String id, String name) {
        String[] v = view(id);
        if (v == null || frameTime(name) == 0) return null;
        synchronized (lockFor("frame-" + id)) {
            File f = new File(frameFolder(id), name);
            try {
                if (f.exists()) return readAll(new FileInputStream(f));
                String[] type = { "" };
                byte[] b = download("https://www.weather.bm" + v[2] + name, type);
                if (!type[0].toLowerCase(Locale.ROOT).startsWith("image/") || b.length < 500) return null;
                frameFolder(id).mkdirs();
                save(f, b);
                return b;
            } catch (Exception e) { return null; }
        }
    }

    static int[] parts(String v) {
        String[] s = v.split("\\.");
        int[] r = new int[3];
        for (int i = 0; i < 3 && i < s.length; i++) { try { r[i] = Integer.parseInt(s[i]); } catch (Exception e) { } }
        return r;
    }

    static boolean newer(String a, String b) {
        int[] x = parts(a), y = parts(b);
        for (int i = 0; i < 3; i++) if (x[i] != y[i]) return x[i] > y[i];
        return false;
    }

    // New versions are the APK attached to the repo's latest release.
    String versionInfo(boolean force) {
        synchronized (updateGate) {
            if (System.currentTimeMillis() - updateChecked > (force ? 10000 : 3 * 3600000L)) {
                updateChecked = System.currentTimeMillis();
                try {
                    JSONObject r = new JSONObject(downloadText(RELEASES));
                    String tag = r.getString("tag_name").replaceFirst("^v", "");
                    JSONArray a = r.getJSONArray("assets");
                    String url = null;
                    for (int i = 0; i < a.length(); i++) if (a.getJSONObject(i).getString("name").endsWith(".apk")) url = a.getJSONObject(i).getString("browser_download_url");
                    if (url == null) throw new IOException("the latest release has no APK");
                    latest = tag;
                    apkUrl = url;
                    updateError = "";
                } catch (Exception e) { updateError = String.valueOf(e.getMessage()); }
            }
            return "{\"version\":" + js(version) + ",\"latest\":" + js(latest) + ",\"newer\":" + newer(latest, version) + ",\"err\":" + js(updateError) + "}";
        }
    }

    String update() {
        synchronized (updateGate) {
            if (apkUrl == null || !newer(latest, version)) return "{\"err\":\"there is no newer version.\"}";
            open(apkUrl);
            return "{\"ok\":true,\"download\":true}";
        }
    }
}
