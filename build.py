import base64,struct,textwrap,html
ico=open('icon/icon.ico','rb').read();off=open('icon/offset').read()
b64="\n".join(textwrap.wrap(base64.b64encode(ico).decode(),120))
app=open('src/app.src.html').read().replace('/*PARSE*/',open('src/parse.js').read()).replace('/*CHARTS*/',open('src/charts.js').read()).replace('/*RADAR*/',open('src/radar.js').read()).strip();cs=open('src/Host.cs').read().strip()
assert app.count('const C={gust')==1
ver=open('VERSION').read().strip();app=app.replace('%VER%',ver);cs=cs.replace('%VER%',ver)
for x in(app,cs):
    assert x.isascii() and not any(l.startswith("'@") for l in x.splitlines()) and '\t' not in x
ps=r"""# Bermuda Weather - installs for your Windows account only, no admin needed.
# Version: %VER%
& {
$ErrorActionPreference = 'Stop'
$dir = Join-Path $env:LOCALAPPDATA 'BermudaWeather'
$exe = Join-Path $dir 'BermudaWeather.exe'
$page = @'
%APP%
'@
$code = @'
%CS%
'@
$icon = @'
%ICO%
'@
try {
    Write-Host 'Installing Bermuda Weather...' -ForegroundColor Cyan
    $csc = @("$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\csc.exe", "$env:WINDIR\Microsoft.NET\Framework\v4.0.30319\csc.exe") | Where-Object { Test-Path $_ } | Select-Object -First 1
    if (-not $csc) { throw 'The .NET Framework 4 compiler that comes with Windows was not found.' }
    Get-Process -Name BermudaWeather -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe } | Stop-Process -Force
    Get-CimInstance Win32_Process -Filter "Name='msedge.exe' OR Name='chrome.exe'" -ErrorAction SilentlyContinue | Where-Object { $_.CommandLine -like "*$dir\window*" } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
    Start-Sleep -Milliseconds 700
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $utf8 = New-Object System.Text.UTF8Encoding $false
    [IO.File]::WriteAllText((Join-Path $dir 'app.html'), $page, $utf8)
    [IO.File]::WriteAllText((Join-Path $dir 'Host.cs'), $code, $utf8)
    $bytes = [Convert]::FromBase64String(($icon -replace '\s', ''))
    [IO.File]::WriteAllBytes((Join-Path $dir 'icon.ico'), $bytes)
    [IO.File]::WriteAllBytes((Join-Path $dir 'icon.png'), [byte[]]($bytes[%OFF%..($bytes.Length - 1)]))
    if (Test-Path $exe) { Remove-Item $exe -Force }
    $build = & $csc /nologo /target:winexe /optimize+ "/out:$exe" "/win32icon:$(Join-Path $dir 'icon.ico')" /r:System.dll /r:System.Core.dll /r:System.Windows.Forms.dll (Join-Path $dir 'Host.cs')
    if (-not (Test-Path $exe)) { throw ("Windows could not build the app:`n" + ($build -join "`n")) }
    Write-Host 'Checking the live weather sources...' -ForegroundColor Cyan
    Remove-Item (Join-Path $dir 'test.txt') -Force -ErrorAction SilentlyContinue
    $check = Start-Process -FilePath $exe -ArgumentList '/test' -Wait -PassThru
    Get-Content (Join-Path $dir 'test.txt') | ForEach-Object { Write-Host "  $_" }
    if ($check.ExitCode -ne 0) { Write-Host 'Some sources did not answer. The app will keep trying and will say what is missing.' -ForegroundColor Yellow }
    $shell = New-Object -ComObject WScript.Shell
    foreach ($place in 'Desktop', 'Programs') {
        $link = $shell.CreateShortcut((Join-Path ([Environment]::GetFolderPath($place)) 'Bermuda Weather.lnk'))
        $link.TargetPath = $exe
        $link.WorkingDirectory = $dir
        $link.IconLocation = (Join-Path $dir 'icon.ico')
        $link.Save()
    }
    Start-Process -FilePath $exe
    Write-Host 'Done. Bermuda Weather is open, and there is a shortcut on your desktop and in the Start menu.' -ForegroundColor Green
} catch {
    Write-Host "Bermuda Weather was not installed: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host 'Copy this message back to Claude and it will be fixed.' -ForegroundColor Yellow
}
}
"""
ps=ps.replace('%APP%',app).replace('%CS%',cs).replace('%ICO%',b64).replace('%OFF%',off).replace('%VER%',ver)
assert ps.isascii();open('install.ps1','w').write(ps)
page='''<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>Bermuda Weather installer</title>
<meta name="claude:search" content="Copy page for the Bermuda Weather Windows app. One button copies a PowerShell script to paste into PowerShell, which installs the app. Pink, white and blue cottage colours.">
<meta name="viewport" content="width=device-width,initial-scale=1"><style>:root{color-scheme:light}*{box-sizing:border-box;min-width:0}body{margin:0;background:#f0a196;color:#3a1512;font:17px/1.5 "Segoe UI",system-ui,sans-serif}
header{background:#1b5f88;color:#fff;border-bottom:14px solid #fff;padding:44px 24px}div{max-width:860px;margin:auto}h1{font-size:40px;line-height:1.05;margin:0 0 12px}p{margin:0 0 18px}
button{font:700 20px "Segoe UI",system-ui,sans-serif;background:#ffd84d;color:#2c2100;border:0;border-radius:10px;height:60px;padding:0 30px;cursor:pointer}button:focus-visible{outline:4px solid #fff;outline-offset:3px}
main{padding:28px 24px}ol{padding-left:22px;margin:0 0 24px}pre{background:#23110f;color:#ffe9e4;border-radius:8px;padding:18px;overflow:auto;max-height:420px;font:13px/1.45 Consolas,monospace}</style></head><body>
<header><div><h1>Bermuda Weather for Windows</h1><p>Copy the script, then paste it into PowerShell and press Enter.</p><button id="c">Copy script</button> <span id="s" role="status"></span></div></header>
<main><div><ol><li>Press Copy script.</li><li>Open PowerShell from the Start menu. It does not need to run as administrator.</li><li>Press Ctrl+V, then Enter.</li></ol><p>The app opens by itself and adds a desktop shortcut. It needs Microsoft Edge or Chrome.</p><pre id="p" tabindex="0">'''+html.escape(ps)+'''</pre></div></main>
<script>{const p=document.getElementById('p'),s=document.getElementById('s');document.getElementById('c').onclick=async()=>{try{await navigator.clipboard.writeText(p.textContent);s.textContent='Copied. Now paste it into PowerShell.'}catch(e){const r=document.createRange();r.selectNodeContents(p);const g=getSelection();g.removeAllRanges();g.addRange(r);s.textContent='Selected below. Press Ctrl+C to copy it.'}}}</script></body></html>'''
import os
os.makedirs('dist',exist_ok=True);open('dist/app.html','w').write(app)
if os.environ.get('COPY_PAGE'):open(os.environ['COPY_PAGE'],'w').write(page)
