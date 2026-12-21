# Installs the APK on the emulator, opens it, checks each tab shows live content, and prints small screenshots into the log.
import base64, io, re, subprocess, sys, time
def adb(*a, raw=False):
    r = subprocess.run(['adb', *a], capture_output=True)
    return r.stdout if raw else r.stdout.decode(errors='replace')
def screen():
    adb('shell', 'uiautomator', 'dump', '/sdcard/ui.xml')
    return adb('shell', 'cat', '/sdcard/ui.xml')
W = int(re.search(r'(\d+)x\d+', adb('shell', 'wm', 'size')).group(1))
def tap(xml, label):
    m = re.search(r'(?:text|content-desc)="' + re.escape(label) + r'"[^>]*bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', xml)
    if not m: return False
    x1, y1, x2, y2 = map(int, m.groups())
    if x2 > W:  # the menu scrolls sideways on phones: swipe it along first
        y = (y1 + y2) // 2; adb('shell', 'input', 'swipe', str(W - 40), str(y), '40', str(y), '300'); time.sleep(1)
        m = re.search(r'(?:text|content-desc)="' + re.escape(label) + r'"[^>]*bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"', screen())
        x1, y1, x2, y2 = map(int, m.groups())
    adb('shell', 'input', 'tap', str((x1 + x2) // 2), str((y1 + y2) // 2)); return True
def shot(name):
    from PIL import Image
    im = Image.open(io.BytesIO(adb('exec-out', 'screencap', '-p', raw=True))).convert('RGB'); im.thumbnail((360, 800))
    b = io.BytesIO(); im.save(b, 'JPEG', quality=55); print('SHOT', name, base64.b64encode(b.getvalue()).decode())
print(adb('install', '-r', 'out/BermudaWeather.apk'))
for i in range(40):  # the emulator's network can take a while to come up
    if ' 0% packet loss' in adb('shell', 'ping', '-c', '1', '-W', '3', 'www.weather.bm'): print('network up'); break
    time.sleep(3)
else: print('network never came up')
adb('logcat', '-c'); adb('shell', 'am', 'start', '-n', 'bm.weather.app/.MainActivity')
fail = []
xml = ''
for i in range(30):
    time.sleep(3); xml = screen()
    if 'L.F. Wade' in xml: break
texts = re.findall(r'text="([^"]+)"', xml); print('HOME', texts[:60])
for want in ('Charts', 'Radar', 'Refresh', 'Check for updates', 'L.F. Wade'):
    if not any(want in t for t in texts): fail.append('home is missing ' + want)
shot('home')
for tab, want in (('Charts', 'Gusts peak'), ('Radar', 'minute'), ('Reef', 'Inside the reef')):
    if not tap(screen(), tab): fail.append('no ' + tab + ' tab'); continue
    for i in range(10):
        time.sleep(3); x = screen()
        if want in x: break
    else: fail.append(tab + ' did not show ' + want)
    print(tab.upper(), re.findall(r'text="([^"]+)"', x)[:30]); shot(tab.lower())
adb('shell', 'input', 'keyevent', 'KEYCODE_BACK'); time.sleep(2)
if 'L.F. Wade' not in screen(): fail.append('Back did not return to Home')
pid = adb('shell', 'pidof', 'bm.weather.app').strip()
if not pid: fail.append('the app is not running')
for line in adb('logcat', '-d').splitlines():
    # Only this app's own crashes and page script errors count, not the test tools'.
    if ('chromium' in line and 'Uncaught' in line) or ('AndroidRuntime' in line and 'bm.weather.app' in line): print('LOG', line); fail.append('error in log')
print('FAILED: ' + '; '.join(sorted(set(fail))) if fail else 'ALL GOOD')
sys.exit(1 if fail else 0)
