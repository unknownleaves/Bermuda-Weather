import re
src=open('install.ps1').read();page=re.search(r"\$page = @'\n(.*?)\n'@",src,re.S)[1];open('/tmp/app.html','w').write(page);open('/tmp/a.js','w').write(max(re.findall(r'<script>(.*?)</script>',page,re.S),key=len))
import subprocess,time
from playwright.sync_api import sync_playwright
ps=[subprocess.Popen(['python3','-W','ignore','test/mock.py',m,str(p)]) for m,p in [('ok',8801),('calm',8802),('down',8803),('stale',8804)]];time.sleep(2)
try:
  with sync_playwright() as pw:
    b=pw.chromium.launch()
    for port,n,w,tabs in [(8801,'ok',1180,['home','charts','radar','gust','reef']),(8801,'ph',420,['charts','radar','reef']),(8802,'calm',1180,['charts']),(8803,'down',1180,['radar','home','charts','gust','reef']),(8804,'stale',1180,['home'])]:
      g=b.new_page(viewport={'width':w,'height':860},timezone_id='Asia/Tokyo');g.on('pageerror',lambda e:print(n,'ERR',e));g.route('**/*googleapis*',lambda r:r.abort())
      g.goto(f'http://127.0.0.1:{port}/');g.wait_for_function("document.querySelector('#ref').textContent=='Refresh'")
      for t in tabs:
        g.click(f'[data-tab={t}]');g.wait_for_timeout(1500 if t=='radar' else 0);g.screenshot(path=f'/tmp/v_{n}_{t}.png',full_page=True)
        print(n,t,g.evaluate("[document.documentElement.scrollWidth>innerWidth,/undefined|NaN|null/.test(document.querySelector('#m').innerHTML),document.querySelectorAll('.ch svg').length]"))
      if n=='ok':
        g.click('[data-tab=radar]');g.wait_for_timeout(1200);a=g.inner_text('#rst');g.wait_for_timeout(1300);print('plays',a!=g.inner_text('#rst'));g.click('[data-k=last]');print(g.inner_text('#rst'),'|',g.inner_text('#rn'),'|',g.inner_text('#rpl'));g.click('[data-k=prev]');print(g.inner_text('#rst'));g.focus('#rsl');g.keyboard.press('Home');print('slider',g.inner_text('#rst'));a=g.inner_text('#rst');g.wait_for_timeout(1500);print('stays paused',a==g.inner_text('#rst'));g.click('[data-v=r100]');g.wait_for_timeout(900);print(g.get_attribute('#rcv','aria-label'))
        g.click('[data-tab=charts]');g.wait_for_timeout(400);g.hover('.ch[data-c=wind]',position={'x':300,'y':100});print('tip visible',g.is_visible('.tip >> nth=0'));g.wait_for_timeout(300);print(g.is_visible('.tip >> nth=0'));print(g.inner_text('.tip >> nth=0'));g.screenshot(path='/tmp/v_tip.png')
        for r in (48,120):g.click(f'[data-r="{r}"]');g.screenshot(path=f'/tmp/v_r{r}.png',full_page=True)
        g.click('#unit');print(g.inner_text('.cc h3 >> nth=1'));g.click('#upd');g.wait_for_timeout(300);print(g.inner_text('#upd'))
      if n=='stale':print(g.inner_text('#upd'))
finally:[p.kill() for p in ps]
