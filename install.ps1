# Bermuda Weather - installs for your Windows account only, no admin needed.
# Version: 1.3.0
& {
$ErrorActionPreference = 'Stop'
$dir = Join-Path $env:LOCALAPPDATA 'BermudaWeather'
$exe = Join-Path $dir 'BermudaWeather.exe'
$page = @'
<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><title>Bermuda Weather</title>
<meta name="viewport" content="width=device-width,initial-scale=1"><link rel="icon" href="/icon.png">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Barlow+Condensed:wght@800&family=Figtree:wght@400;500;600;700&family=Gabarito:wght@700;800&display=swap">
<style>
*{box-sizing:border-box;min-width:0}body{margin:0;font:16px/1.4 Figtree,"Segoe UI",sans-serif;background:#05303f}
h1,h2,p{margin:0}button,a.b{font:600 15px Figtree,"Segoe UI",sans-serif;cursor:pointer}
button:focus-visible,a:focus-visible{outline:3px solid #ffd84d;outline-offset:2px}
h2{font:700 25px/1.12 Gabarito,"Segoe UI",sans-serif}.wrap{max-width:1120px;margin:0 auto;padding:0 24px;width:100%}
nav{background:#0e2129;color:#fff;position:sticky;top:0;z-index:5}nav .wrap{display:flex;flex-wrap:wrap;gap:8px;align-items:center;padding-block:8px}
nav .nt{display:contents}nav b{font:700 20px Gabarito,"Segoe UI",sans-serif;margin-right:10px}nav .sp{flex:1}
nav button,nav a{height:44px;padding:0 15px;border:0;border-radius:8px;background:transparent;color:#fff;display:inline-flex;align-items:center;text-decoration:none}
nav button:hover,nav a:hover{background:#25414d}nav button[aria-pressed=true]{background:#fff;color:#0e2129}
#bad{background:#ffe9a8;color:#2c2100}#bad .wrap{padding-block:10px}
main{min-height:calc(100vh - 60px)}.sm{font-size:14px}.foot{padding-block:22px 28px}
/* home */
.sky{color:#fff;position:relative;overflow:hidden;padding-top:26px}.sky>.wrap,.sky .roof{position:relative}.fx{position:absolute;inset:0;width:100%;height:100%}
.hero{display:grid;grid-template-columns:minmax(0,1fr) minmax(0,1fr);gap:28px;align-items:end}
.big{font:800 170px/.84 Gabarito,"Segoe UI",sans-serif;letter-spacing:-6px}.cond{font-size:27px;font-weight:600;margin-top:18px;line-height:1.2}
.warn{background:#ffd84d;color:#2c2100;border-radius:12px;padding:14px 16px}.warn strong{display:block;font-size:21px}.warn.none{background:#ffffff26;color:#fff}.warn.err{background:#d8301f;color:#fff}
.stats{display:grid;grid-template-columns:repeat(4,auto);gap:10px 22px;margin-top:18px}.stats b{display:block;font-size:20px}
.roof{display:block;width:100%;height:110px;margin-top:22px}
.wall{background:#f0a196;color:#3a1512;border-top:12px solid #fff;box-shadow:inset 0 5px #cf7a6f;padding-top:30px}
.hrs{display:grid;grid-template-columns:repeat(8,minmax(84px,1fr));gap:8px;overflow-x:auto;margin:14px 0 8px}
.hrs div{background:#fff;border-radius:8px;padding:12px 4px;text-align:center;line-height:1.5}.hrs div.hot{background:#3a1512;color:#fff}.hrs b{display:block;font-size:23px}.hrs i{display:block;font-style:normal;font-weight:700}
.two{display:grid;grid-template-columns:minmax(0,1.5fr) minmax(0,1fr);gap:28px;margin-top:28px;align-items:start}
.day{background:#23594a;color:#fff;border-radius:6px;padding:12px 16px;display:flex;justify-content:space-between;gap:14px;align-items:center;margin-top:10px}.day b{font-size:18px;display:block}.day span{flex:none;font-size:26px;font-weight:700;white-space:nowrap}.day small{font-size:19px;font-weight:500;margin-left:8px}
.card{background:#fff;border-radius:6px;padding:16px;margin-top:10px}.card p{display:flex;justify-content:space-between;gap:12px;padding:3px 0}
/* gusts */
.gust{color:#1a0d14;padding-top:24px}.gh{display:flex;flex-wrap:wrap;gap:20px 60px;align-items:center}.gn{font:800 290px/.78 "Barlow Condensed",Impact,sans-serif;letter-spacing:-8px;padding:20px 8px 14px 0}
.bars{display:flex;gap:4px;overflow-x:auto;margin:20px 0 6px;padding-bottom:6px}.bars button{flex:1 0 34px;height:260px;padding:0;border:0;background:none;color:inherit;font-size:15px;display:flex;flex-direction:column;justify-content:flex-end;gap:3px;align-items:stretch}
.bars s{display:block;text-decoration:none;border:3px solid #1a0d14;position:relative}.bars [aria-pressed=true] s{background:#1a0d14}.bars u{position:absolute;left:-3px;right:-3px;border-top:3px dotted #1a0d14;text-decoration:none}
.band{background:#1a0d14;color:#fff;margin-top:20px;padding:24px 0}.mods{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:16px;margin:12px 0 18px}.mods b{display:block;font-size:32px;line-height:1.15}
/* reef */
.reef{background:#053b50;color:#fff}.rt{background:#dfe9e6;color:#06303f;padding-top:22px}.tabs{display:flex;flex-wrap:wrap;gap:8px}.tabs button{flex:1 1 90px;height:46px;border:2px solid #06303f;border-radius:6px;background:none;color:#06303f}.tabs button[aria-pressed=true]{background:#06303f;color:#fff}
.flag{border-radius:6px;padding:12px 16px;margin:16px 0;background:#fff}.flag.y{background:#ffd23f}.flag.r{background:#d8301f;color:#fff}.flag strong{font-size:20px;display:block}
.seas{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:20px}.seas b{font:700 70px/1 Gabarito,"Segoe UI",sans-serif;letter-spacing:-2px}.seas small{font-size:24px}
.scene{display:block;width:100%;height:280px;background:#dfe9e6;margin:-1px 0}.tide{display:block;width:100%;height:190px}
/* charts */
.charts{background:#f0a196;color:#3a1512;padding-top:22px}.charts h2{margin:30px 0 14px}.cg{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:18px;margin-top:18px}h2+.cg{margin-top:0}
.cc{margin:0;background:#fff;color:#2b1512;border-radius:8px;padding:20px 18px 12px}.cc h3{font:700 23px/1.15 Gabarito,"Segoe UI",sans-serif;margin:0 0 4px}.cc p{font-size:15px;color:#5f5552}.cc .ks{display:flex;flex-wrap:wrap;gap:4px 20px;margin-top:8px;color:#2b1512}
.k i,.tip i{display:inline-block;width:16px;height:4px;border-radius:2px;margin-right:7px;vertical-align:4px}.k i.bnd{height:14px;background:#d1431f;opacity:.22;vertical-align:-2px}
.ch{position:relative;margin-top:8px;touch-action:pan-y}.ch svg{display:block;max-width:100%}.ch text{font:500 14px Figtree,"Segoe UI",sans-serif;fill:#4d4340}.ch .hl{fill:#2b1512;font-weight:600;paint-order:stroke;stroke:#fff;stroke-width:4px;stroke-linejoin:round}.ch .big1{font-size:17px;font-weight:700}
.tip{position:absolute;top:22px;background:#2b1512;color:#fff;border-radius:8px;padding:10px 13px;font-size:15px;line-height:1.5;pointer-events:none;white-space:nowrap;z-index:2}.tip span{display:block}.tip[hidden]{display:none}.tip i{background:#fff}
.rb{display:flex;gap:8px;margin-bottom:16px}.rb button{height:44px;padding:0 18px;border:2px solid #3a1512;border-radius:8px;background:none;color:#3a1512}.rb button[aria-pressed=true]{background:#3a1512;color:#fff}
.rg{display:grid;grid-template-columns:auto minmax(0,1fr);gap:10px 16px;align-items:center;margin:16px 0 8px}.rn{display:flex;justify-content:space-between;gap:14px}.rn span{margin-left:auto}.rt2{display:grid;grid-template-columns:46px minmax(0,1fr) 46px;gap:8px;align-items:center}.rt2 em{font-style:normal;font-weight:700;font-size:17px;white-space:nowrap}.rt2 em:first-child{text-align:right;font-weight:500}.tr{height:18px;background:#f1ecea;border-radius:4px;position:relative}.tr i{position:absolute;top:0;bottom:0;border-radius:4px}
/* radar */
.radar{background:#10303b;color:#fff;padding-top:22px}.radar .rb{flex-wrap:wrap;margin-bottom:14px}.radar .rb button,.rc button{border:2px solid #fff;color:#fff;background:none;height:44px;padding:0 18px;border-radius:8px}.radar .rb button[aria-pressed=true]{background:#fff;color:#10303b}
.rd{max-width:75ch}.radar .wrap{max-width:1500px}.rg2{display:grid;grid-template-columns:minmax(0,1fr) 250px;gap:22px;margin-top:14px;align-items:start}.rside{display:grid;gap:14px}.rs{font-size:18px;min-height:74px}.rs b{display:block;font:700 34px/1.2 Gabarito,"Segoe UI",sans-serif}.nw{background:#ffd84d;color:#2c2100;border-radius:5px;padding:2px 9px;font-size:15px;font-weight:700;margin-left:6px}.re{color:#ffd84d;font-weight:600}.re:empty{display:none}
.rv{background:#0a2129;border-radius:8px;overflow:hidden;min-height:240px}#rcv{display:block;width:100%;height:auto;max-height:calc(100vh - 190px);object-fit:contain}#rcv[hidden]{display:none}
.rc{display:grid;grid-template-columns:1fr 1fr;gap:8px}.radar .rc button{padding:0 8px}.rc #rpl{grid-column:1/-1;background:#ffd84d;border-color:#ffd84d;color:#2c2100}.rl{display:flex;flex-wrap:wrap;justify-content:space-between;white-space:nowrap}.rl input{flex:1 0 100%;height:40px;margin:0;accent-color:#ffd84d;cursor:pointer}
@media(max-width:860px){.rg2{grid-template-columns:minmax(0,1fr)}.rs{min-height:0}}
details{background:#fff;border-radius:8px;margin-top:18px;padding:0 18px}summary{font-weight:600;padding:16px 0;cursor:pointer}.sc{overflow-x:auto;padding-bottom:14px}table{border-collapse:collapse;width:100%;font-variant-numeric:tabular-nums}th,td{text-align:right;padding:8px 10px;border-top:1px solid #e4dfdc;white-space:nowrap}th:first-child{text-align:left}
nav #upd.new{background:#ffd84d;color:#2c2100}.cc+.foot,.cg+.cc{margin-top:18px}.reef .cc{margin-top:26px}.wall .cc{margin-top:18px}
@media(max-width:760px){nav .wrap{flex-wrap:nowrap;overflow-x:auto;scrollbar-width:none}nav button,nav a,nav b{flex:none}nav .nt{position:fixed;left:0;right:0;bottom:0;z-index:6;display:grid;grid-template-columns:repeat(5,minmax(0,1fr));gap:4px;padding:6px;background:#0e2129;box-shadow:0 -1px #25414d}nav .nt button{padding:0;justify-content:center;height:48px}body{padding-bottom:62px}.cg{grid-template-columns:minmax(0,1fr)}.cc{padding-inline:12px}.wrap{padding-inline:18px}.fx circle{display:none}.hero,.two{grid-template-columns:minmax(0,1fr)}.big{font-size:136px}.stats{grid-template-columns:repeat(2,auto)}.gn{font-size:220px}.seas b{font-size:46px}.mods{gap:8px}nav .sp{display:none}}
</style></head><body>
<nav><div class="wrap"><b>Bermuda</b><span class="nt"><button data-tab="home">Home</button><button data-tab="charts">Charts</button><button data-tab="radar">Radar</button><button data-tab="gust">Gusts</button><button data-tab="reef">Reef</button></span><span class="sp"></span>
<button id="unit"></button><a class="b" href="https://www.windy.com/32.364/-64.678?gust,32.364,-64.678,8" target="_blank" rel="noopener">Open Windy</a><button id="ref">Refresh</button><button id="upd">Check for updates</button></div></nav>
<div id="bad" role="status" hidden></div><main id="m"><div class="wrap" style="color:#fff;padding-top:60px"><h1>Reading weather.bm...</h1></div></main>
<script>
const VER='1.3.0';
const MON=['January','February','March','April','May','June','July','August','September','October','November','December'];
const DAY=['Sunday','Monday','Tuesday','Wednesday','Thursday','Friday','Saturday'];
const H=3600000;
// All times are kept as Bermuda wall-clock time stored in a UTC timestamp, so the PC's own time zone never matters.
function wall(ms){const p={};new Intl.DateTimeFormat('en-US',{timeZone:'Atlantic/Bermuda',hourCycle:'h23',year:'numeric',month:'numeric',day:'numeric',hour:'numeric',minute:'numeric'}).formatToParts(new Date(ms)).forEach(x=>p[x.type]=+x.value);return Date.UTC(p.year,p.month-1,p.day,p.hour,p.minute);}
const squash=s=>(s||'').replace(/[\s\u00a0]+/g,' ').trim();
const docOf=h=>{const d=new DOMParser().parseFromString(h,'text/html');d.querySelectorAll('script,style').forEach(e=>e.remove());return d;};
const textOf=d=>squash(d.body.textContent);
function clock(s){const m=/(\d{1,2}):(\d\d)\s*([ap])m/i.exec(s||'');return m?((+m[1]%12)+(/p/i.test(m[3])?12:0))*60+ +m[2]:null;}
function dateOf(s){const m=/([A-Z][a-z]+) (\d{1,2}), (\d{4})/.exec(s||'');const k=m?MON.indexOf(m[1]):-1;return k<0?null:Date.UTC(+m[3],k,+m[2]);}
function pObs(html,now){
  const d=docOf(html),t=textOf(d),rows=[];
  d.querySelectorAll('tr').forEach(r=>{const c=[...r.cells].map(x=>squash(x.textContent));
    if(c.length<6||!/^\d\d:\d\d$/.test(c[0]))return;
    const w=/^(\S+)\s*(\d+)?(?:\/(\d+))?/.exec(c[2])||[],T=/(-?\d+)\s*\((-?\d+)\)/.exec(c[3])||[],p=/(\d{3,4})/.exec(c[5])||[];
    if(T[1]===undefined)return;
    rows.push({hm:c[0],sky:c[1],dir:/calm/i.test(c[2])?'Calm':w[1],kt:+(w[2]||0),gust:+(w[3]||0),c:+T[1],f:+T[2],rh:+c[4],mb:p[1]?+p[1]:null});});
  if(!rows.length)throw Error('no observations found');
  const day=dateOf((/Observations\s+\w+, ([A-Z][a-z]+ \d{1,2}, \d{4})/.exec(t)||[])[1])??Math.floor(now/864e5)*864e5;
  const o=rows[0],[a,b]=o.hm.split(':').map(Number);o.at=day+(a*60+b)*60000;if(o.at>now+15*60000)o.at-=864e5;
  let prev=o.at;rows.forEach(r=>{const[x,y]=r.hm.split(':').map(Number);let v=Math.floor(prev/864e5)*864e5+(x*60+y)*60000;if(v>prev)v-=864e5;r.at=prev=v;});o.rows=rows.filter(r=>r.at>=o.at-24*H);
  const old=rows.find((r,i)=>i>0&&Math.abs(((a*60+b)-(+r.hm.slice(0,2)*60+ +r.hm.slice(3))+1440)%1440-180)<=35);
  o.trend=old&&o.mb&&old.mb?o.mb-old.mb:null;
  const u=/UV Index:\s*([\d.]+)/.exec(t);o.uv=u?u[1]:null;return o;
}
function validList(t){const out=[],re=/((?:[A-Z][A-Za-z]*\s+)*(?:Warning|Watch|Advisory|Alert|Statement))\s*\(Valid for\s*(.*?)\)/g;let m;while(m=re.exec(t))out.push({name:m[1],valid:m[2]});return out;}
function pWarn(html){const t=textOf(docOf(html)),i=t.indexOf('Current Watches');if(i<0)throw Error('warnings page not recognised');
  const s=t.slice(i).replace(/^.*?for more detail\.?/,''),out=[],re=/([A-Z][A-Za-z ,'\/-]+?)\s*Valid:\s*(.*?)\s*Updated:\s*(.*?\d{4})/g;let m;while(m=re.exec(s))out.push({name:m[1].trim(),valid:m[2]});
  if(!out.length&&/\b(Warning|Watch|Advisory)\s+Valid/i.test(s))throw Error('warnings not readable');return out;}
function pFc(html,marine){
  const d=docOf(html),t=textOf(d);const iss=/Issued at:?\s*(.*?\d{4})/i.exec(t);if(!iss)throw Error('forecast not recognised');
  const c=clock(iss[1]),dy=dateOf(iss[1]);
  const r={issuedText:iss[1].replace(' - ',' '),issued:c!=null&&dy?dy+c*60000:null,next:(/next scheduled update will be issued at (\d+:\d\d [ap]m)/i.exec(t)||[])[1],warnings:validList(t),periods:[]};
  r.headline=(/Headline - (.*?)\s*(?:Public|Marine) Synopsis/.exec(t)||[])[1]||'';
  r.synopsis=(/(?:Public|Marine) Synopsis - (.*?)\s*(?=(?:Today|Tonight|This \w+|Overnight|Rest of \w+|[A-Z][a-z]+day)\s+- )/.exec(t)||[])[1]||'';
  const s=/Sea Surface Temperature:?\s*([\d.]+).{0,2}C\s*\/\s*([\d.]+)/.exec(t);if(s)r.sst=[+s[1],+s[2]];
  d.querySelectorAll('.periodElement').forEach(e=>{const h=e.querySelector('h4');if(!h)return;const name=squash(h.textContent).replace(/\s*-\s*$/,'');h.remove();
    const b=squash(e.textContent),p={name,text:b,sky:b.split(/\.\.\.|\u2026/)[0].replace(/\.$/,''),wind:(/Winds? (.*?)(?:\.\.\.|\u2026|\. |$)/i.exec(b)||[])[1]||''};
    const hi=/high near (-?\d+).{0,2}C\/(-?\d+)/i.exec(b),lo=/low near (-?\d+).{0,2}C\/(-?\d+)/i.exec(b);
    if(hi)p.hi=[+hi[1],+hi[2]];if(lo)p.lo=[+lo[1],+lo[2]];
    const sea=w=>{const n=[],re=new RegExp(w+' the reef\\s*([^.]*?)\\s*(?:ft|feet|foot)','gi');let m;while(m=re.exec(b))(m[1].match(/\d+/g)||[]).forEach(x=>n.push(+x));return n.length?[Math.min(...n),Math.max(...n)]:null;};
    if(marine){p.inn=sea('inside');p.out=sea('outside');}
    r.periods.push(p);});
  if(!r.periods.length)throw Error('forecast periods not found');return r;
}
function pTide(html,y,m){const out=[];docOf(html).querySelectorAll('td').forEach(td=>{const n=/^\s*(\d{1,2})\s*$/.exec(td.firstElementChild?.textContent||'');if(!n)return;
  const hs=td.querySelectorAll('.heightm');td.querySelectorAll('.time').forEach((e,i)=>{const c=/(\d\d):(\d\d)/.exec(e.textContent),h=/[\d.]+/.exec(hs[i]?.textContent||'');if(c&&h)out.push({at:Date.UTC(y,m-1,+n[1],+c[1],+c[2]),m:+h[0]});});});
  if(!out.length)throw Error('tides not found');return out;}
function pSun(html,y,m){const out={};docOf(html).querySelectorAll('td').forEach(td=>{const t=squash(td.textContent),x=/^(\d{1,2})\b.*?SR:\s*(\d+:\d\d [ap]m).*?SS:\s*(\d+:\d\d [ap]m)/.exec(t);if(x){const d=Date.UTC(y,m-1,+x[1]);out[d]={up:d+clock(x[2])*6e4,down:d+clock(x[3])*6e4};}});
  if(!Object.keys(out).length)throw Error('sun times not found');return out;}
const MODELS=[['ecmwf_ifs025','ECMWF'],['gfs_seamless','GFS'],['icon_seamless','ICON']];
function pModel(txt){const h=JSON.parse(txt).hourly;if(!h||!h.time)throw Error('model data missing');
  return h.time.map((s,i)=>{const v={};MODELS.forEach(([k,n])=>{const g=f=>h[f+'_'+k]?.[i];if(g('wind_gusts_10m')!=null&&g('wind_speed_10m')!=null)v[n]={g:Math.round(g('wind_gusts_10m')),w:Math.round(g('wind_speed_10m')),d:g('wind_direction_10m'),t:g('temperature_2m'),a:g('apparent_temperature'),r:g('precipitation')};});
    const names=Object.keys(v);return names.length?{at:Date.parse(s+':00Z'),main:v[names[0]],name:names[0],v}:null;}).filter(Boolean);}

const $=s=>document.querySelector(s),esc=s=>String(s??'').replace(/[&<>"']/g,c=>'&#'+c.charCodeAt(0)+';');
let save={};try{save=JSON.parse(localStorage.bw||'{}')}catch(e){}
const S={tab:'home',ch:{},range:24,tbl:false,f:!!save.f,pick:0,day:0,d:{},err:{},meta:{}};
const NAMES={obs:'current readings',pub:'the daily forecast',mar:'the marine forecast',warn:'warnings',tide:'tides',sun:'sun times',model:'the hourly models'};
const DIR=['N','NNE','NE','ENE','E','ESE','SE','SSE','S','SSW','SW','WSW','W','WNW','NW','NNW'],dir=d=>DIR[Math.round(d/22.5)%16];
const now=()=>wall(Date.now()),u=x=>new Date(x);
const hh=x=>{const h=u(x).getUTCHours();return (h%12||12)+(h<12?' am':' pm')};
const tm=x=>{const d=u(x),h=d.getUTCHours();return (h%12||12)+':'+String(d.getUTCMinutes()).padStart(2,'0')+(h<12?' am':' pm')};
const dn=x=>DAY[u(x).getUTCDay()],d0=x=>Math.floor(x/864e5)*864e5;
const T=c=>Math.round(S.f?c*9/5+32:c)+'&deg;',P=a=>a[S.f?1:0]+'&deg;';
async function src(id,q,parse){try{const r=await fetch('/src/'+id+q),j=await r.json();if(!j.body)throw Error(j.err||'no reply');S.d[id]=parse(j.body);S.meta[id]={at:j.at,stale:j.stale};delete S.err[id];}catch(e){S.err[id]=e.message;}}
async function months(id,p){const n=u(now()),y=n.getUTCFullYear(),m=n.getUTCMonth()+1,a=[[y,m]];if(n.getUTCDate()>25)a.push(m==12?[y+1,1]:[y,m+1]);
  let all=id=='tide'?[]:{},ok=0;for(const [Y,M] of a){await src(id,'?y='+Y+'&m='+M,h=>{const r=p(h,Y,M);ok++;return r;});if(!S.err[id])all=id=='tide'?all.concat(S.d[id]):Object.assign(all,S.d[id]);}
  if(ok){S.d[id]=all;delete S.err[id];}}
let busy=0;
async function load(force){if(busy)return;busy=1;$('#ref').textContent='Reading...';const q=force?'?force=1':'';
  await Promise.all([src('obs',q,h=>pObs(h,now())),src('pub',q,h=>pFc(h)),src('mar',q,h=>pFc(h,true)),src('warn',q,pWarn),src('model','',pModel),months('tide',pTide),months('sun',pSun)]);
  S.note='';busy=0;$('#ref').textContent='Refresh';draw();}
const RANK=[/hurricane/i,/storm(?!s)/i,/gale/i,/tornado|thunder|wind|flood/i,/small craft/i];
const rank=w=>{const i=RANK.findIndex(r=>r.test(w.name));return i<0?9:i};
function warnings(){const l=[...(S.d.warn||[])];[S.d.pub,S.d.mar].forEach(f=>(f?.warnings||[]).forEach(w=>{if(!l.some(x=>x.name==w.name&&x.valid.toLowerCase()==w.valid.toLowerCase()))l.push(w)}));
  return {list:l,top:[...l].sort((a,b)=>rank(a)-rank(b))[0],sure:!!S.d.warn&&!S.err.warn&&!S.meta.warn?.stale};}
const ahead=()=>{const n=now();return (S.d.model||[]).filter(h=>h.at>n-H)};
function problems(){const out=S.note?[S.note]:[],n=now();for(const k in NAMES){if(S.err[k]&&!S.d[k])out.push('Could not read '+NAMES[k]+'.');else if(S.err[k]||S.meta[k]?.stale)out.push('Showing a saved copy of '+NAMES[k]+(S.meta[k]?' from '+tm(wall(S.meta[k].at))+' '+dn(wall(S.meta[k].at)):'')+'.');}
  if(S.d.obs&&n-S.d.obs.at>2*H)out.push('The airport reading is old: '+tm(S.d.obs.at)+' '+dn(S.d.obs.at)+'.');
  if(S.d.pub?.issued&&n-S.d.pub.issued>14*H)out.push('The official forecast is old: issued '+S.d.pub.issuedText+'.');
  if(S.err.warn||S.meta.warn?.stale)out.push('Check weather.bm for current warnings.');return out;}
function credit(){const p=S.d.pub,m=S.d.mar,o=S.d.obs;return '<p class="sm">Readings, warnings, forecast, tides and sun times: Bermuda Weather Service (weather.bm)'+(p?', forecast issued '+esc(p.issuedText)+(p.next?', next update '+esc(p.next):''):'')+(o?'. Measured '+tm(o.at)+' at L.F. Wade Airport':'')+'. Hourly: ECMWF, GFS and ICON models from Open-Meteo.com (CC BY 4.0). For safety decisions, go by weather.bm.</p>';}
function home(){
  const o=S.d.obs,p=S.d.pub,w=warnings(),n=now(),sun=S.d.sun?.[d0(n)],night=sun?n<sun.up||n>sun.down:false,sky=o?.sky||'';
  const wet=/rain|shower|thunder|drizzle|squall/i.test(sky),fair=/clear|few|partly|sunny|fair/i.test(sky)&&!wet;
  const bg=wet?'#3d5560':fair?(night?'#1c2f4a':'#1b6f9f'):(night?'#34444d':'#4f6671');
  let fx='';if(wet){for(let i=0;i<60;i++){const x=(i*83)%1200,y=(i*47)%420;fx+='<path d="M'+x+' '+y+'l-15 36"/>';}fx='<g stroke="#8fa8b2" stroke-width="2" opacity=".5">'+fx+'</g>';}
  else if(fair)fx='<circle cx="500" cy="120" r="52" fill="'+(night?'#e8edf2':'#ffd84d')+'"/>';
  fx+='<g fill="#fff" opacity="'+(fair?'.16':'.07')+'"><ellipse cx="230" cy="20" rx="300" ry="70"/><ellipse cx="720" cy="0" rx="380" ry="80"/></g>';
  const warn=w.top?'<div class="warn"><strong>'+esc(w.top.name)+'</strong>'+w.list.map(x=>(w.list.length>1?'<b>'+esc(x.name)+':</b> ':'')+esc(x.valid)).join('<br>')+(w.sure?'':'<br>From a saved copy. Check weather.bm.')+'</div>'
    :w.sure?'<div class="warn none"><strong>No warnings in force</strong>'+esc(p?.headline||'')+'</div>':'<div class="warn err"><strong>Warnings could not be read</strong>Check weather.bm before relying on this.</div>';
  const a=ahead().slice(0,24),bl=[];for(let i=0;i+2<a.length;i+=3){const b=a.slice(i,i+3);bl.push({at:b[0].at,t:b[0].main.t,g:Math.max(...b.map(x=>x.main.g)),r:b.reduce((s,x)=>s+(x.main.r||0),0)});}
  const mx=Math.max(0,...a.map(x=>x.main.g)),lim=mx>=48?48:34,hot=a.filter(x=>x.main.g>=lim);
  const title=mx>=34?'Strongest gusts: '+hh(hot[0].at)+(hot.length>1?' to '+hh(hot[hot.length-1].at):'')+(d0(hot[hot.length-1].at)!=d0(n)?' '+dn(hot[hot.length-1].at):''):'Next 24 hours';
  const ds=(p?.periods||[]).map(x=>'<div class="day"><div><b>'+esc(x.name)+'</b>'+esc(x.sky)+'</div><span>'+(x.hi?P(x.hi):'')+(x.lo?'<small>'+(x.hi?'':'Low ')+P(x.lo)+'</small>':'')+'</span></div>').join('');
  const all=S.d.tide||[],td=all.map((x,i)=>({...x,hi:all[i+1]?x.m>all[i+1].m:x.m>all[i-1]?.m})).filter(x=>x.at>n).slice(0,4),ns=sun&&n<sun.down?sun:S.d.sun?.[d0(n)+864e5];
  return '<section class="sky" style="background:'+bg+'"><svg class="fx" aria-hidden="true" viewBox="0 0 1200 420" preserveAspectRatio="xMidYMid slice">'+fx+'</svg><div class="wrap"><div class="hero"><div>'+
   (o?'<p class="big">'+P([o.c,o.f])+'</p><p class="cond">'+esc(o.sky)+'</p>':'<h1>No current reading</h1>')+'</div><div>'+warn+
   (o?'<div class="stats"><p>Wind<b>'+(o.dir=='Calm'?'Calm':esc(o.dir)+' '+o.kt+' kt')+'</b>'+(o.gust?'Gusts '+o.gust+' kt':'')+'</p><p>Humidity<b>'+o.rh+'%</b></p><p>Pressure<b>'+(o.mb||'--')+' mb</b>'+(o.trend==null?'':o.trend<0?'Falling, '+o.trend+' in 3 h':o.trend>0?'Rising, +'+o.trend+' in 3 h':'Steady')+'</p><p>UV<b>'+esc(o.uv??'--')+'</b></p></div><p class="sm" style="margin-top:12px">Measured '+tm(o.at)+' at L.F. Wade Airport</p>':'')+'</div></div></div>'+
   '<svg class="roof" aria-hidden="true" viewBox="0 0 1200 110" preserveAspectRatio="none"><path d="M880 0h70v60h-70z" fill="#fff"/><path d="M870 0h90v10h-90z" fill="#dfe5e6"/><path d="M0 110V100H50V86H100V72H150V58H200V44H250V30H950V44H1000V58H1050V72H1100V86H1150V100H1200V110Z" fill="#fff"/><path d="M200 44H1000M150 58H1050M100 72H1100M50 86H1150M0 100H1200" stroke="#cfd8da" stroke-width="2"/></svg></section>'+
   '<section class="wall"><div class="wrap">'+(bl.length?'<h2>'+title+'</h2><div class="hrs" tabindex="0">'+bl.map(b=>'<div class="'+(b.g>=lim?'hot':'')+'">'+hh(b.at)+'<b>'+T(b.t)+'</b><i>'+b.g+' kt</i>'+(b.r<.1?'Dry':b.r.toFixed(1)+' mm')+'</div>').join('')+'</div><p class="sm">Temperature, top gust and rain for each 3 hours, '+esc(a[0].name)+' model. </p>'+windChart(24):'')+
   '<div class="two"><div><h2>Official forecast</h2>'+(p?'<p style="margin-top:10px">'+esc(p.synopsis)+'</p>':'<p style="margin-top:10px">It could not be read. Check weather.bm.</p>')+ds+'</div><div>'+(td.length?'<h2>Next tides</h2><div class="card">'+td.map(x=>'<p><b>'+(x.hi?'High':'Low')+'</b><span>'+dn(x.at).slice(0,3)+' '+tm(x.at)+', '+x.m.toFixed(1)+' m</span></p>').join('')+'</div>':'')+
   (ns?'<h2 style="margin-top:24px">Sun</h2><div class="card"><p><b>Sunrise</b><span>'+dn(ns.up).slice(0,3)+' '+tm(ns.up)+'</span></p><p><b>Sunset</b><span>'+tm(ns.down)+'</span></p>'+(S.d.mar?.sst?'<p><b>Sea</b><span>'+P(S.d.mar.sst)+'</span></p>':'')+'</div>':'')+'</div></div><div class="foot">'+credit()+'</div></div></section>';
}
function official(at){const ps=S.d.mar?.periods||[];if(!ps.length)return null;let i=ps.findIndex(x=>x.name.includes(dn(at)));const h=u(at).getUTCHours();
  if(d0(at)==d0(now())&&i<0)i=h>=18?Math.max(0,ps.findIndex(x=>/night|evening/i.test(x.name))):0;else if(h<6)i=i>0?i-1:i<0?-1:0;return i<0?null:ps[i];}
function gust(){
  const a=ahead().slice(0,36);if(!a.length)return '<section class="gust" style="background:#f7d64a;min-height:80vh"><div class="wrap"><h1>No hourly data right now</h1><p>Use Refresh, or open Windy from the bar above.</p></div></section>';
  S.pick=Math.min(S.pick,a.length-1);const s=a[S.pick],m=s.main,mx=Math.max(50,...a.map(x=>x.main.g)),g=m.g,of=official(s.at),w=warnings();
  const bg=g>=48?'#ff7387':g>=34?'#ff9c4a':g>=25?'#f7d64a':'#6fd3c0';
  return '<section class="gust" style="background:'+bg+'"><div class="wrap"><h2>'+(S.pick?'':'Now, ')+dn(s.at)+' '+hh(s.at)+'</h2><div class="gh"><p class="gn">'+g+'</p><div style="text-align:center"><svg role="img" aria-label="Wind from '+dir(m.d)+'" width="120" height="120" viewBox="0 0 92 92"><circle cx="46" cy="46" r="43" fill="none" stroke="#1a0d14" stroke-width="3"/><path transform="rotate('+m.d+' 46 46)" d="M46 76L28 22L46 33L64 22Z" fill="#1a0d14"/></svg><p style="font-size:22px;font-weight:700">From '+dir(m.d)+'</p></div><div style="font-size:21px;line-height:1.6"><b>knots in gusts</b><br>'+m.w+' kt steady<br>'+(m.r||0).toFixed(1)+' mm rain<br>Feels like '+T(m.a??m.t)+'</div></div>'+
   '<div class="bars">'+a.map((x,i)=>{const px=v=>Math.round(v/mx*185);return '<button data-i="'+i+'" aria-pressed="'+(i==S.pick)+'" aria-label="'+dn(x.at)+' '+hh(x.at)+', gusts '+x.main.g+' knots"><span>'+x.main.g+'</span><s style="height:'+px(x.main.g)+'px"></s><span>'+(u(x.at).getUTCHours()%12||12)+'</span><span>'+(u(x.at).getUTCHours()%12==0||!i?(u(x.at).getUTCHours()<12?'am':'pm'):'&nbsp;')+'</span></button>'}).join('')+'</div><p class="sm">Pick an hour. Bars: '+esc(s.name)+' gusts in knots. The Charts tab shows all three models together.</p></div>'+
   '<div class="band"><div class="wrap"><h2>Three models for this hour</h2><div class="mods">'+MODELS.map(([,n])=>'<p>'+n+'<b>'+(s.v[n]?s.v[n].g+' kt':'--')+'</b>'+(s.v[n]?dir(s.v[n].d)+' '+s.v[n].w+' steady':'No data')+'</p>').join('')+'</div>'+
   (of?'<h2>Official marine forecast, '+esc(of.name)+'</h2><p style="margin-top:8px;max-width:75ch">Winds '+esc(of.wind)+'.</p>':'')+'</div></div><div class="wrap foot">'+(w.top?'<h2 style="margin-bottom:12px">'+esc(w.top.name)+': '+esc(w.top.valid)+'</h2>':'')+credit()+'</div></section>';
}
function wave(x0,x1,len,ft){const y=142,a=Math.min(ft,26)*2.5;let d='M'+x0+' '+(y+a);for(let x=x0;x<x1;x+=len)d+='C'+(x+len*.35)+' '+(y+a)+' '+(x+len*.38)+' '+(y-a)+' '+(x+len*.55)+' '+(y-a)+'C'+(x+len*.62)+' '+(y-a*.2)+' '+(x+len*.7)+' '+(y+a)+' '+(x+len)+' '+(y+a);return d;}
function reef(){
  const f=S.d.mar;if(!f)return '<section class="reef" style="min-height:80vh;padding-top:40px"><div class="wrap"><h1>The marine forecast could not be read</h1><p>Use Refresh, or check weather.bm.</p></div></section>';
  S.day=Math.min(S.day,f.periods.length-1);const s=f.periods[S.day],w=warnings(),r=x=>x?(x[0]==x[1]?x[0]:x[0]+'&ndash;'+x[1])+'<small> ft</small>':'<small>See text</small>',i=s.inn?.[1]||1,o=s.out?.[1]||3;
  return '<section class="reef"><div class="rt"><div class="wrap"><div class="tabs">'+f.periods.map((x,k)=>'<button data-d="'+k+'" aria-pressed="'+(k==S.day)+'">'+esc(x.name)+'</button>').join('')+'</div>'+
   '<div class="flag '+(w.top?(rank(w.top)<4?'r':'y'):w.sure?'':'r')+'"><strong>'+(w.top?esc(w.top.name):w.sure?'No warnings in force':'Warnings could not be read')+'</strong>'+(w.top?w.list.map(x=>esc(x.name)+': '+esc(x.valid)).join('<br>'):w.sure?'Check again before heading out.':'Check weather.bm before heading out.')+'</div>'+
   '<div class="seas"><p>Inside the reef<br><b>'+r(s.inn)+'</b></p><p>Outside the reef<br><b>'+r(s.out)+'</b></p></div></div></div>'+
   '<svg class="scene" role="img" aria-label="Seas inside and outside the reef, drawn to the same scale" viewBox="0 0 1200 260" preserveAspectRatio="xMidYMax slice"><path d="'+wave(560,1300,118,o)+'V262H560Z" fill="#0b7f97"/><path d="'+wave(120,640,40,i)+'V262H120Z" fill="#35c4bb"/><path d="M0 196L180 206L360 226L500 216L545 180L575 168L610 158L645 172L680 166L715 190L760 216L920 246L1200 258V262H0Z" fill="#053b50"/><path d="M0 138Q60 120 130 138L170 152L196 176L190 208L0 198Z" fill="#f2c9a0"/><path d="M50 138V100L88 78L126 100V142Q90 130 50 138Z" fill="#f08f8a"/><path d="M40 103L88 68L136 103L128 106L88 82L48 106Z" fill="#fff"/><path d="M560 176v-18M560 166l-10-9M606 160v-20M606 150l11-10M650 170v-18M650 160l-10-10M690 176v-16" fill="none" stroke="#ff7a5c" stroke-width="6" stroke-linecap="round"/></svg>'+
   '<div class="wrap" style="padding-top:20px"><h2 style="font-size:28px">'+esc(s.name)+'</h2><p style="max-width:80ch;margin-top:8px;font-size:18px">'+esc(s.text.replace(/\.\.\.\s*/g,'. ').replace(/\.\s*\./g,'.'))+'</p>'+
   tideChart('tide2')+(f.sst?'<p style="margin-top:14px">Sea surface '+P(f.sst)+'.</p>':'')+'<div class="foot">'+credit()+'</div></div></section>';
}
// Charts. Each entry in S.ch describes one chart; plot() draws it at the width it is given.
const C={gust:'#d1431f',wind:'#1b6f9f',temp:'#b8560a',feel:'#7a4fb0',press:'#0f7f7c'};
const key=(n,c)=>'<span class="k"><i style="background:'+c+'"></i>'+n+'</span>';
function card(id,title,sub,keys,cfg){S.ch[id]=cfg;return '<figure class="cc"><figcaption><h3>'+title+'</h3><p>'+sub+'</p>'+(keys?'<p class="ks">'+keys+'</p>':'')+'</figcaption><div class="ch" data-c="'+id+'" tabindex="0" role="img" aria-label="'+esc((title+'. '+sub).replace(/<[^>]*>|&\w+;/g,' '))+'. Use the arrow keys to read values."></div></figure>';}
function ticksY(lo,hi){const st=[.2,.5,1,2,5,10,20,50,100].find(s=>(hi-lo)/s<=5.01)||200,a=[];for(let v=Math.ceil(lo/st-1e-9)*st;v<=hi+1e-9;v+=st)a.push(+v.toFixed(2));return a;}
function plot(el){
  const c=S.ch[el.dataset.c];if(!c)return;const W=Math.max(260,el.clientWidth),Ht=c.h||290,L=46,R=16,T0=26,B=36,pw=W-L-R,ph=Ht-T0-B;
  const X=t=>L+(t-c.from)/(c.to-c.from)*pw,Y=v=>T0+ph-(v-c.lo)/(c.hi-c.lo)*ph,n1=v=>v.toFixed(1);
  const line=p=>p.map((q,i)=>(i?'L':'M')+n1(X(q[0]))+' '+n1(Y(q[1]))).join('');let s='';
  ticksY(c.lo,c.hi).forEach(v=>{s+='<path d="M'+L+' '+n1(Y(v))+'H'+(W-R)+'" stroke="'+(v==c.lo?'#8d8683':'#e4dfdc')+'"/><text x="'+(L-8)+'" y="'+n1(Y(v)+5)+'" text-anchor="end">'+v+'</text>';});
  const hrs=(c.to-c.from)/H,st=[1,2,3,6,12,24].find(q=>pw/(hrs/q)>=54)||24;
  for(let t=Math.ceil(c.from/(st*H))*st*H;t<=c.to;t+=st*H){const x=X(t),mid=u(t).getUTCHours()==0;s+='<path d="M'+n1(x)+' '+(T0+ph)+'v6" stroke="#8d8683"/>'+(mid?'<path d="M'+n1(x)+' '+T0+'v'+ph+'" stroke="#cfc8c4"/>':'');
    if(x>L+6&&x<W-R-8||!mid)s+='<text x="'+n1(Math.min(W-24,Math.max(24,x)))+'" y="'+(T0+ph+24)+'" text-anchor="middle"'+(mid?' font-weight="700"':'')+'>'+(mid?dn(t).slice(0,3)+(hrs>60?' '+u(t).getUTCDate():''):hh(t))+'</text>';}
  if(c.band)s+='<path d="'+line(c.band.map(b=>[b[0],b[2]]))+line([...c.band].reverse().map(b=>[b[0],b[1]])).replace('M','L')+'Z" fill="'+c.bandColor+'" opacity=".18"/>';
  (c.bars||[]).forEach(b=>{const w=Math.max(3,Math.min(24,X(b.to)-X(b.at)-3)),x=(X(b.at)+X(b.to)-w)/2,h=Y(c.lo)-Y(b.v),r=Math.min(4,w/2,h);if(h>.4)s+='<path d="M'+n1(x)+' '+n1(Y(c.lo))+'v'+n1(-(h-r))+'q0 '+-r+' '+r+' '+-r+'h'+n1(w-2*r)+'q'+r+' 0 '+r+' '+r+'v'+n1(h-r)+'Z" fill="'+c.color+'"/>';});
  (c.refs||[]).forEach(r=>{s+='<path d="M'+L+' '+n1(Y(r[0]))+'H'+(W-R)+'" stroke="#5f5552" stroke-width="1.5" stroke-dasharray="6 4"/>';});
  (c.series||[]).forEach(q=>{if(q.area)s+='<path d="'+line(q.p)+'V'+(T0+ph)+'H'+n1(X(q.p[0][0]))+'Z" fill="'+q.color+'" opacity=".14"/>';s+='<path d="'+line(q.p)+'" fill="none" stroke="'+q.color+'" stroke-width="2.5" stroke-linejoin="round" stroke-linecap="round"/>';});
  // Put each limit's name at whichever end of its line is clearest of the data.
  (c.refs||[]).forEach(r=>{const w=r[1].length*7.6,gap=(x,y)=>Math.min(99,...(c.series||[]).flatMap(q=>q.p.filter(v=>X(v[0])>x-12&&X(v[0])<x+w+12).map(v=>Math.abs(Y(v[1])-y)))),
    best=[[W-R-w,-11],[L+4,-11],[W-R-w,13],[L+4,13]].map(o=>[o[0],Y(r[0])+o[1]]).map(o=>[...o,gap(...o)]).reduce((m,o)=>o[2]>m[2]+2?o:m);s+='<text class="hl" x="'+n1(best[0])+'" y="'+n1(best[1]+5)+'">'+r[1]+'</text>';});
  (c.marks||[]).filter(m=>m[0]>=c.from&&m[0]<=c.to).forEach(m=>{const x=X(m[0]),y=Y(m[1]),tw=String(m[2]).length*4.2;if(m[3])s+='<circle cx="'+n1(x)+'" cy="'+n1(y)+'" r="5.5" fill="'+m[3]+'" stroke="#fff" stroke-width="2"/>';s+='<text class="hl big1" x="'+n1(Math.min(W-R-tw,Math.max(L+tw,x)))+'" y="'+n1(m[4]===true?y+24:y-12-(m[4]||0))+'" text-anchor="middle">'+m[2]+'</text>';});
  el.innerHTML='<svg width="'+W+'" height="'+Ht+'" viewBox="0 0 '+W+' '+Ht+'" aria-hidden="true">'+s+'<path class="xh" d="M0 '+T0+'v'+ph+'" stroke="#3a1512" stroke-width="1.5" visibility="hidden"/></svg><div class="tip" hidden></div>';
  el._show=i=>{i=Math.max(0,Math.min(c.xs.length-1,i));el._i=i;const x=X(c.xs[i]),xh=el.querySelector('.xh'),tp=el.querySelector('.tip');xh.setAttribute('transform','translate('+n1(x)+' 0)');xh.setAttribute('visibility','visible');tp.innerHTML='<b>'+dn(c.xs[i]).slice(0,3)+' '+tm(c.xs[i])+'</b>'+c.tip(i);tp.hidden=false;tp.style.left=Math.max(0,Math.min(W-tp.offsetWidth,x>W/2?x-tp.offsetWidth-12:x+12))+'px';};
  el._near=px=>{const t=c.from+(px-L)/pw*(c.to-c.from);let k=0;c.xs.forEach((v,i)=>{if(Math.abs(v-t)<Math.abs(c.xs[k]-t))k=i;});return k;};
  el._hide=()=>{const xh=el.querySelector('.xh');if(xh){xh.setAttribute('visibility','hidden');el.querySelector('.tip').hidden=true;}};
}
const plots=()=>document.querySelectorAll('.ch').forEach(plot);
const chAt=e=>e.target.closest&&e.target.closest('.ch');
document.addEventListener('pointermove',e=>{const el=chAt(e);document.querySelectorAll('.ch').forEach(o=>{if(o!=el&&o!=document.activeElement)o._hide?.();});if(el&&el._show)el._show(el._near(e.clientX-el.getBoundingClientRect().left));});
document.addEventListener('pointerdown',e=>{const el=chAt(e);if(el&&el._show)el._show(el._near(e.clientX-el.getBoundingClientRect().left));});
document.addEventListener('focusout',e=>chAt(e)?._hide?.());
document.addEventListener('keydown',e=>{const el=chAt(e);if(!el||!/^Arrow(Left|Right)$/.test(e.key))return;e.preventDefault();el._show((el._i??-1)+(e.key=='ArrowRight'?1:-1));});
let rw;addEventListener('resize',()=>{clearTimeout(rw);rw=setTimeout(plots,120);});

const when=x=>hh(x)+(d0(x)==d0(now())?' today':' '+dn(x));
const row=(n,v,c)=>'<span>'+(c?'<i style="background:'+c+'"></i>':'')+n+' <b>'+v+'</b></span>';
function windChart(hours){
  const a=ahead().slice(0,hours+1);if(a.length<3)return '';const rg=a.map(x=>{const v=Object.values(x.v).map(q=>q.g);return [x.at,Math.min(...v),Math.max(...v)];});
  const pk=a.reduce((m,x)=>x.main.g>m.main.g?x:m),top=Math.max(...rg.map(r=>r[2])),hi=Math.max(30,Math.ceil((top+4)/10)*10);
  return card('wind','Gusts peak near '+pk.main.g+' kt at '+when(pk.at),'Forecast in knots, '+esc(a[0].name)+' model',key('Gusts',C.gust)+key('Steady wind',C.wind)+'<span class="k"><i class="bnd"></i>Gusts across all three models</span>',
   {from:a[0].at,to:a[a.length-1].at,lo:0,hi,h:330,xs:a.map(x=>x.at),band:rg,bandColor:C.gust,refs:[[34,'Gale force 34 kt'],[64,'Hurricane force 64 kt']].filter(r=>top>=r[0]-6&&r[0]<hi),
    series:[{p:a.map(x=>[x.at,x.main.w]),color:C.wind},{p:a.map(x=>[x.at,x.main.g]),color:C.gust}],marks:[[pk.at,pk.main.g,pk.main.g+' kt',C.gust]],
    tip:i=>row('Gusts',a[i].main.g+' kt',C.gust)+row('Steady','from '+dir(a[i].main.d)+' '+a[i].main.w+' kt',C.wind)+MODELS.filter(([,n])=>a[i].v[n]&&n!=a[i].name).map(([,n])=>row(n+' gusts',a[i].v[n].g+' kt')).join('')});
}
function tempChart(a){
  const f=v=>S.f?v*9/5+32:v,t=a.map(x=>f(x.main.t)),g=a.map(x=>f(x.main.a??x.main.t)),lo=Math.min(...t),hi=Math.max(...t),st=S.f?5:2,mi=Math.min(lo,...g),ma=Math.max(hi,...g);
  return card('temp',Math.round(lo)==Math.round(hi)?'Steady near '+Math.round(hi)+'&deg;':'Between '+Math.round(lo)+'&deg; and '+Math.round(hi)+'&deg;','Forecast temperature in &deg;'+(S.f?'F':'C')+', '+esc(a[0].name)+' model',key('Temperature',C.temp)+key('Feels like',C.feel),
   {from:a[0].at,to:a[a.length-1].at,lo:Math.floor((mi-st/2)/st)*st,hi:Math.ceil((ma+st)/st)*st,xs:a.map(x=>x.at),series:[{p:a.map((x,i)=>[x.at,g[i]]),color:C.feel},{p:a.map((x,i)=>[x.at,t[i]]),color:C.temp}],
    marks:[[a[t.indexOf(hi)].at,hi,Math.round(hi)+'\u00b0',C.temp]],tip:i=>row('Temperature',Math.round(t[i])+'&deg;',C.temp)+row('Feels like',Math.round(g[i])+'&deg;',C.feel)});
}
function rainChart(a,g){
  const b=[];for(let i=0;i+g<a.length;i+=g)b.push({at:a[i].at,to:a[i].at+g*H,v:a.slice(i+1,i+1+g).reduce((s,x)=>s+(x.main.r||0),0)});
  const mx=b.reduce((m,x)=>x.v>m.v?x:m,b[0]),sum=b.reduce((s,x)=>s+x.v,0),hi=Math.max(2,Math.ceil(mx.v*1.2));
  return card('rain',sum<.5?'Little or no rain expected':'Heaviest rain '+hh(mx.at)+' to '+when(mx.to),(sum<.5?'':'About '+Math.round(sum)+' mm in all. ')+'Forecast mm '+(g==1?'each hour':'every '+g+' hours')+', '+esc(a[0].name)+' model','',
   {from:a[0].at,to:a[a.length-1].at,lo:0,hi,bars:b,color:C.wind,xs:b.map(x=>x.at+g*H/2),marks:sum<.5?[]:[[mx.at+g*H/2,mx.v,mx.v.toFixed(1)+' mm','']],tip:i=>row(hh(b[i].at)+' to '+hh(b[i].to),b[i].v.toFixed(1)+' mm',C.wind)});
}
function pressChart(){
  const a=(S.d.obs?.rows||[]).filter(r=>r.mb).reverse();if(a.length<3)return '';const v=a.map(r=>r.mb),d=v[v.length-1]-v[0],mi=Math.min(...v),ma=Math.max(...v),last=a[a.length-1];
  return card('press',d<-1?'Pressure has fallen '+-d+' mb':d>1?'Pressure has risen '+d+' mb':'Pressure is steady','Measured at the airport over the last 24 hours, in millibars. A fast fall means a storm is closing in.','',
   {from:a[0].at,to:last.at,lo:Math.floor((mi-4)/5)*5,hi:Math.ceil((ma+2)/5)*5,xs:a.map(r=>r.at),series:[{p:a.map(r=>[r.at,r.mb]),color:C.press}],marks:[[last.at,last.mb,last.mb+' mb',C.press,d<0]],tip:i=>row('Pressure',a[i].mb+' mb',C.press)});
}
function measuredWind(){
  const a=[...(S.d.obs?.rows||[])].reverse();if(a.length<3)return '';const g=a.filter(r=>r.gust),top=a.reduce((m,r)=>Math.max(r.kt,r.gust)>Math.max(m.kt,m.gust)?r:m),tv=Math.max(top.kt,top.gust),hi=Math.max(20,Math.ceil((tv+3)/10)*10);
  return card('meas','Strongest so far: '+tv+' kt at '+tm(top.at),'Measured at the airport over the last 24 hours, in knots',g.length?key('Steady wind',C.wind)+key('Gusts',C.gust):'',
   {from:a[0].at,to:a[a.length-1].at,lo:0,hi,xs:a.map(r=>r.at),series:[{p:a.map(r=>[r.at,r.kt]),color:C.wind}],marks:[...g.filter(r=>r!=top).map(r=>[r.at,r.gust,'',C.gust]),[top.at,tv,tv+' kt',top.gust>=top.kt?C.gust:C.wind]],tip:i=>row('Wind',(a[i].dir=='Calm'?'Calm':esc(a[i].dir)+' '+a[i].kt+' kt'),C.wind)+(a[i].gust?row('Gusts',a[i].gust+' kt',C.gust):'')});
}
function tideChart(id){
  const all=S.d.tide||[],n=now(),to=n+30*H,at=x=>{const k=all.findIndex(t=>t.at>x);if(k<1)return null;const a=all[k-1],b=all[k],q=(x-a.at)/(b.at-a.at);return a.m+(b.m-a.m)*(1-Math.cos(Math.PI*q))/2;};
  const p=[];for(let t=n;t<=to;t+=10*6e4){const v=at(t);if(v!=null)p.push([t,v]);}if(p.length<12)return '';
  const hl=all.map((x,k)=>({...x,hi:all[k+1]?x.m>all[k+1].m:x.m>(all[k-1]?.m??9)})).filter(x=>x.at>n&&x.at<p[p.length-1][0]),nx=hl[0],f=m=>m.toFixed(1)+' m';
  return card(id,nx?'Next: '+(nx.hi?'high':'low')+' tide at '+tm(nx.at)+(d0(nx.at)==d0(n)?'':' '+dn(nx.at)):'Tides','Predicted height in metres at St George&rsquo;s. For the Great Sound, add 10 minutes.','',
   {from:n,to:p[p.length-1][0],lo:0,hi:Math.ceil((Math.max(...p.map(q=>q[1]))+.25)*5)/5,xs:p.map(q=>q[0]),series:[{p,color:C.wind,area:1}],marks:hl.map(x=>[x.at,x.m,tm(x.at),C.wind,x.hi?0:x.m>.35?true:12]),tip:i=>row('Height',f(p[i][1]),C.wind)});
}
// Official daily ranges as plain bars with both numbers written on them.
function ranges(title,sub,rows,lo,hi,color,unit){const w=v=>(v-lo)/(hi-lo)*100;return '<figure class="cc"><figcaption><h3>'+title+'</h3><p>'+sub+'</p></figcaption><div class="rg">'+rows.map(r=>'<div class="rn">'+r.n+'</div><div class="rt2"><em>'+r.a+unit+'</em><div class="tr"><i style="left:'+w(r.a)+'%;width:'+Math.max(1.5,w(r.b)-w(r.a))+'%;background:'+color+'"></i></div><em>'+r.b+unit+'</em></div>').join('')+'</div></figure>';}
function charts(){
  const a=ahead().slice(0,S.range+1),g=S.range<=24?1:S.range<=48?3:6;let top='',side='';
  if(a.length>3)top=windChart(S.range)+'<div class="cg">'+tempChart(a)+rainChart(a,g)+'</div>';
  const days=(S.d.pub?.periods||[]).filter(p=>p.hi&&p.lo),sea=(S.d.mar?.periods||[]).filter(p=>p.out),ix=S.f?1:0;
  if(sea.length){const mx=Math.max(...sea.map(p=>p.out[1])),b=sea.reduce((m,p)=>p.out[1]>m.out[1]?p:m);side+=ranges('Roughest outside: '+esc(b.name)+', up to '+mx+' ft','Official forecast wave height, lowest to highest, in feet',sea.flatMap(p=>[{n:'<b>'+esc(p.name)+'</b><span>Outside</span>',a:p.out[0],b:p.out[1]}].concat(p.inn?[{n:'<span>Inside</span>',a:p.inn[0],b:p.inn[1]}]:[])),0,mx,C.wind,' ft');}
  if(days.length){const lo=Math.min(...days.map(p=>p.lo[ix])),hi=Math.max(...days.map(p=>p.hi[ix])),b=days.reduce((m,p)=>p.hi[ix]>m.hi[ix]?p:m);side+=ranges('Warmest day: '+esc(b.name)+', '+b.hi[ix]+'&deg;','Official forecast, overnight low to daytime high, in &deg;'+(S.f?'F':'C'),days.map(p=>({n:'<b>'+esc(p.name)+'</b>',a:p.lo[ix],b:p.hi[ix]})),lo-2,hi,C.temp,'&deg;');}
  const tb=[];for(let i=0;i<a.length;i+=g){const q=a.slice(i,i+g),m=q[0].main,al=q.flatMap(x=>Object.values(x.v).map(v=>v.g));tb.push('<tr><th scope="row">'+dn(q[0].at).slice(0,3)+' '+hh(q[0].at)+'</th><td>'+T(m.t)+'</td><td>'+Math.max(...q.map(x=>x.main.g))+'</td><td>'+Math.min(...al)+' to '+Math.max(...al)+'</td><td>'+dir(m.d)+' '+m.w+'</td></tr>');}
  return '<section class="charts"><div class="wrap"><div class="rb" role="group" aria-label="Forecast length">'+[[24,'24 hours'],[48,'2 days'],[120,'5 days']].map(([h,n])=>'<button data-r="'+h+'" aria-pressed="'+(S.range==h)+'">'+n+'</button>').join('')+'</div>'+
   (top||'<p>The hourly forecast could not be read. Use Refresh.</p>')+'<h2>Measured at the airport</h2><div class="cg">'+(measuredWind()+pressChart()||'<p>No recent readings.</p>')+'</div><h2>Official daily forecast and tides</h2><div class="cg">'+side+'</div>'+tideChart('tide')+
   (tb.length?'<details id="tbl"'+(S.tbl?' open':'')+'><summary>Show the hourly forecast as a table</summary><div class="sc"><table><thead><tr><th>From</th><th>Temp</th><th>Top gust, kt</th><th>All models, kt</th><th>Steady, kt</th></tr></thead><tbody>'+tb.join('')+'</tbody></table></div></details>':'')+
   '<div class="foot">'+credit()+'</div></div></section>';
}

// Radar and satellite loops. Frames are kept as decoded pictures and painted on one canvas, so nothing flickers.
const VIEWS=[['r250','250 km','Rain strength around Bermuda out to 250 km. The best view for seeing what is on its way.'],['r100','100 km','Rain strength close to the island, out to 100 km.'],['parish','Parish map','Rain over the parishes, close up.'],['r500','500 km','The long-range view, out to 500 km. Colours show echo strength in dBZ: blue and green lighter, yellow and red heavier.'],['sat','Satellite and lightning','Cloud, lightning and radar together around Bermuda.'],['atl','Atlantic','Infrared cloud across the North Atlantic.']];
const RD={id:'r250',list:{},pic:{},err:{},i:-1,play:!matchMedia('(prefers-reduced-motion: reduce)').matches,fast:1,t:0,at:0};
const SPEED=[['Slow',900],['Normal',450],['Fast',200]];
const rf=()=>(RD.list[RD.id]||[]).filter(f=>RD.pic[RD.id+f.f]);
const ago=ms=>{const m=Math.max(0,Math.round((Date.now()-ms)/6e4));return m<1?'just now':m<60?m+(m==1?' minute ago':' minutes ago'):Math.floor(m/60)+' h '+m%60+' min ago';};
async function radarLoad(){
  const id=RD.id;if(RD.loading==id)return;RD.loading=id;RD.at=Date.now();
  try{const j=await (await fetch('/radar/'+id)).json();RD.err[id]=j.err||'';const had=RD.id==id&&RD.i>=0&&RD.i==rf().length-1,fs=j.frames||[];
    // Newest first, so there is something to look at straight away.
    RD.list[id]=fs;let first=!rf().length;
    for(const f of [...fs].reverse()){const k=id+f.f;if(RD.pic[k])continue;
      try{const r=await fetch('/frame/'+id+'/'+f.f);if(!r.ok)continue;const im=new Image(),u=URL.createObjectURL(await r.blob());im.src=u;await im.decode();URL.revokeObjectURL(u);RD.pic[k]=im;}catch(e){continue;}
      if(RD.id!=id)break;
      if(first){RD.i=0;first=false;}else if(RD.i>=0&&rf().findIndex(x=>x.f==f.f)<=RD.i)RD.i++;
      radarPaint();}
    const keep=new Set(fs.map(f=>id+f.f));Object.keys(RD.pic).forEach(k=>{if(k.startsWith(id+'2')&&!keep.has(k))delete RD.pic[k];});
    if(had&&!RD.play)RD.i=rf().length-1;
    if(!rf().length&&!RD.err[id])RD.err[id]='no images were available';
  }catch(e){RD.err[id]='the app could not reach weather.bm';}
  if(RD.loading==id)RD.loading='';if(RD.id==id)radarPaint();
}
function radarPaint(){
  const cv=$('#rcv');if(!cv)return;const fs=rf(),n=fs.length,all=(RD.list[RD.id]||[]).length;RD.i=n?Math.max(0,Math.min(n-1,RD.i)):-1;
  const st=$('#rst'),er=$('#rer'),sl=$('#rsl');$('#rpl').textContent=RD.play?'Pause':'Play';
  if(n){const f=fs[RD.i],im=RD.pic[RD.id+f.f];if(cv.width!=im.naturalWidth||cv.height!=im.naturalHeight){cv.width=im.naturalWidth;cv.height=im.naturalHeight;}
    cv.getContext('2d').drawImage(im,0,0);cv.hidden=false;const w=wall(f.at),t=tm(w)+(d0(w)==d0(now())?'':' '+dn(w));cv.setAttribute('aria-label',VIEWS.find(v=>v[0]==RD.id)[1]+' image from '+t);
    st.innerHTML='<b>'+t+'</b>'+ago(f.at)+(RD.i==n-1?' <span class="nw">Latest</span>':'');
    sl.max=n-1;sl.value=RD.i;sl.disabled=n<2;sl.setAttribute('aria-valuetext',t);
    $('#rfr').textContent=tm(wall(fs[0].at));$('#rto').textContent=tm(wall(fs[n-1].at));$('#rn').textContent=n+(n==1?' image':' images')+(n<all?', loading more':'');
    const old=Date.now()-fs[n-1].at;er.textContent=RD.err[RD.id]?'Showing saved images, because new ones could not be read.':old>45*6e4?'The latest image on weather.bm is '+ago(fs[n-1].at).replace(' ago','')+' old.':'';
  }else{cv.hidden=true;st.innerHTML=RD.err[RD.id]?'<b>No images</b> '+esc(RD.err[RD.id]):'<b>Loading images from weather.bm...</b>';er.textContent='';sl.disabled=true;$('#rn').textContent='';$('#rfr').textContent=$('#rto').textContent='';}
}
function radarRun(){clearTimeout(RD.t);if(S.tab!='radar')return;const n=rf().length,ms=SPEED[RD.fast][1];
  RD.t=setTimeout(()=>{if(RD.play&&n>1&&!document.hidden){RD.i=(RD.i+1)%rf().length;radarPaint();}radarRun();},RD.i==n-1?Math.max(1400,ms*2):ms);}
function radarStep(d){const n=rf().length;RD.play=false;if(n)RD.i=(RD.i+d+n)%n;radarPaint();}
function radar(){const v=VIEWS.find(v=>v[0]==RD.id);
  return '<section class="radar"><div class="wrap"><div class="rb" role="group" aria-label="Radar view">'+VIEWS.map(x=>'<button data-v="'+x[0]+'" aria-pressed="'+(x[0]==RD.id)+'">'+x[1]+'</button>').join('')+'</div><p class="rd">'+v[2]+'</p>'+
   '<div class="rg2"><div class="rv"><canvas id="rcv" role="img" hidden></canvas></div><div class="rside"><p id="rst" class="rs"></p><p id="rer" class="re" role="status"></p>'+
   '<div class="rl"><input type="range" id="rsl" min="0" max="0" step="1" aria-label="Image time"><span id="rfr"></span><span id="rto"></span></div>'+
   '<div class="rc"><button id="rpl" data-k="play">Pause</button><button data-k="prev">Back</button><button data-k="next">Forward</button><button data-k="last">Latest</button><button data-k="speed">Speed: '+SPEED[RD.fast][0].toLowerCase()+'</button></div><p id="rn"></p>'+
   '<p class="sm">The time printed on each image is UTC, not Bermuda time. The loop grows to two hours while this tab is open.</p></div></div>'+
   '<p class="sm foot">Images: Bermuda Weather Service (weather.bm), property of the Bermuda Airport Authority.</p></div></section>';}
function radarKey(b){const k=b.dataset.k;if(k=='play'){RD.play=!RD.play;}else if(k=='prev')radarStep(-1);else if(k=='next')radarStep(1);else if(k=='last'){RD.play=false;RD.i=rf().length-1;}else if(k=='speed'){RD.fast=(RD.fast+1)%3;b.textContent='Speed: '+SPEED[RD.fast][0].toLowerCase();}radarPaint();radarRun();}
document.addEventListener('input',e=>{if(e.target.id=='rsl'){RD.play=false;RD.i=+e.target.value;radarPaint();}});
setInterval(()=>{if(S.tab!='radar'||document.hidden)return;if(Date.now()-RD.at>15e4)radarLoad();else if(!RD.play)radarPaint();},2e4);

function draw(){S.ch={};const b=problems(),k=$('.bars')?.scrollLeft;$('#bad').hidden=!b.length;$('#bad').innerHTML='<div class="wrap">'+b.map(esc).join(' ')+'</div>';
  document.body.style.background={home:'#f0a196',charts:'#f0a196',radar:'#10303b',gust:'#1a0d14',reef:'#053b50'}[S.tab];$('#m').innerHTML={home,charts,radar,gust,reef}[S.tab]();plots();if(S.tab=='radar'){radarPaint();radarRun();if(Date.now()-RD.at>6e4||!rf().length)radarLoad();}$('#tbl')?.addEventListener('toggle',e=>S.tbl=e.target.open);document.querySelectorAll('[data-tab]').forEach(e=>e.setAttribute('aria-pressed',e.dataset.tab==S.tab));$('#unit').innerHTML=S.f?'Show &deg;C':'Show &deg;F';if(k&&$('.bars'))$('.bars').scrollLeft=k;}
document.addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;if(b.id=='ref')return load(1);if(b.id=='upd')return update();if(b.dataset.k)return radarKey(b);
  if(b.id=='unit'){S.f=!S.f;try{localStorage.bw=JSON.stringify({f:S.f})}catch(x){}}else if(b.dataset.tab){S.tab=b.dataset.tab;scrollTo(0,0);}else if(b.dataset.v){RD.id=b.dataset.v;RD.i=-1;RD.at=0;}else if(b.dataset.r)S.range=+b.dataset.r;else if(b.dataset.i)S.pick=+b.dataset.i;else if(b.dataset.d)S.day=+b.dataset.d;
  draw();const q=b.dataset.v?'[data-v="'+b.dataset.v+'"]':b.dataset.r?'[data-r="'+b.dataset.r+'"]':b.dataset.i?'[data-i="'+b.dataset.i+'"]':b.dataset.d?'[data-d="'+b.dataset.d+'"]':'';if(q)$(q)?.focus({preventScroll:true});});
// Updates: the host compares this version with the one on GitHub, builds it, then this page reloads into it.
let up={},working=false;
function say(t,n){$('#upd').textContent=t;$('#upd').classList.toggle('new',!!n);}
function notice(t){S.note=t;draw();}
async function version(force){try{const v=await (await fetch('/version'+(force?'?force=1':''))).json();
  if(v.version!=VER){let r;try{r=sessionStorage.bwr;sessionStorage.bwr=v.version;}catch(e){r=v.version;}if(r!=v.version)location.reload();}
  up=v;if(!working)say(v.newer?'Update to '+v.latest:'Check for updates',v.newer);return v;}catch(e){return null;}}
async function update(){
  if(working)return;working=true;
  if(!up.newer){say('Checking...');const v=await version(true);working=false;
    if(v&&v.newer)say('Update to '+v.latest,true);else{say(v&&!v.err?'Up to date ('+VER+')':'Could not check');setTimeout(()=>{if(!working&&!up.newer)say('Check for updates');},6000);}return;}
  const want=up.latest;say('Updating...',true);let r;try{r=await (await fetch('/update',{method:'POST',headers:{'X-Bermuda-Weather':'1'}})).json();}catch(e){r={err:'the app did not answer'};}
  if(r.download){working=false;say('Update to '+want,true);return notice('Bermuda Weather '+want+' is downloading. Open the download to install it over this version.');}
  if(!r.ok){working=false;say('Update to '+want,true);return notice('The update did not install: '+r.err+' Your current version is unchanged.');}
  for(let i=0;i<60;i++){await new Promise(z=>setTimeout(z,1000));try{const v=await (await fetch('/version')).json();if(v.version==want)return location.reload();}catch(e){}}
  working=false;say('Update to '+want,true);notice('The update is taking longer than expected. Close Bermuda Weather and open it again.');
}
if({charts:1,radar:1,gust:1,reef:1}[location.hash.slice(1)])S.tab=location.hash.slice(1);
load();version();setInterval(()=>load(),3e5);setInterval(()=>version(),45e3);setInterval(()=>{if(S.tab!='radar'&&!busy&&Object.keys(S.d).length&&!document.querySelector('.ch:hover,.ch:focus'))draw();},6e4);
addEventListener('visibilitychange',()=>{if(!document.hidden)load();});
</script></body></html>
'@
$code = @'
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

    const string AppVersion = "1.3.0";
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
'@
$icon = @'
AAABAAYAEBAAAAEAIAAVAwAAZgAAABgYAAABACAACQUAAHsDAAAgIAAAAQAgAPgGAACECAAAMDAAAAEAIABHCwAAfA8AAEBAAAABACAAGBAAAMMaAAAAAAAA
AQAgAAAOAADbKgAAiVBORw0KGgoAAAANSUhEUgAAABAAAAAQCAYAAAAf8/9hAAAC3ElEQVR4nHWTTWgddRTFf/c/M28m8944yctH+/KFESpuGlqFggXFrgTB
hRFqoripLbhw0W4EMchbRVvB6lJcCGLiR8G6EN2ouKhugoJuDCqN9sPWGNqXvr735s3M/39dNNYg9GzvPZdzDucKwPDcS08bL2yqszOoeoCwA0agkxuywihi
bBCY9aGw07xy5tUVGXlicV58/wMU1JUYEUQEVcWpYkTp5B4PTLRZfHQd3zhOfr2Hc7+npGFvwSD6OgpqCysidPsFrU6PXl5gBHJr2FXLOXv0R3YlObXQ8elz
q/buekY7C075IJPqSsQYrygte2ca7K4nXN7c4vyfG/TLiPsnW9TTnPuWDtLq+eSnv/QOTFxj7eruKf+2TyPczPocn3uYw4/s4+3PvuP5Nz7irsRj9ULI9S3D
J0d+IisMeWn44XJCHDjM/8Pq5QXWOcIgYLoxwp7xlCBq8MLZg4R+yWiSs/DuLL/+HRMHFn/nAeuUehLjGcP8of3MH9qPtY7AF1a+WePAkhLXYhRHElqsyg4F
qtSikOWvvmftwgZh4BNVfOIooBIEDNdgYMAyGFvSqMTpLZqMzi2qGCErlY9ffpbRNGZ6bIiRtIrq9hbCjW7GX9fbnL9yjfml9wl9QZ3iW1Xybp/RAO4drzMz
PnJblMh/fUqrEWk1IjDCkPbZ7EIlrOCn1QFOH3+SB8diksEquXUYAU8EQXc6RFWZGIxZfe0I3270OPHO57D32Cm9E8o7Tm5h9uhJ9Tc225x460Men63zh+eD
CNO2ZF+ZM2xLCjH0RZB/H2S74s2fO1zd6iLDr7x5sT+VTpoI2xfxAAKFKVvyVNbhWK/NuC1xIpTbuQTO2dlzPe8X/EvS+OLMgpTeCqVDigIAB/RF6IjhHlsw
l3V5qMhoWItBuVgZ4MWWz2/CggCMLb/3jInjppbFDE4NIAJ4KD0MN40QqZI4p3jibgTRulcpm63HDi//A2Cta/ZRttV4AAAAAElFTkSuQmCCiVBORw0KGgoA
AAANSUhEUgAAABgAAAAYCAYAAADgdz34AAAE0ElEQVR4nI2VXYxdVRXHf2vtc+89d+6dmU5nxvJlDWOLFFvQgjQtAzEx0ChNmBhbElIrL/XJB42JkRIeSEz9
eDF+8GAwxtSJMW00fSliSGoipZUaBoUKSqSI4rTQj+nM3HvPueecvZcP96O3GUpZyU7OyVn7//+vtf5nb2HnTsehQ35s5ttbNYr3iflpzEYB4RqhAmAkuQOw
uGyLTuVYO8v2Lxz+3gl27nQCMD7z2G4pVZ8WITafg9m1sFGBtFBCgKmJBBXjrQtDBFemGvnUZ+neC4e/OyurZ/bdrS46gYjiC4+IuzZ4R/XasZQfzrzB59Zd
RAVeeHuUbx5e70+9N+rqpSLkhd+qovqkuGgFuIoQOSVyilPtgwvgTahEgd888nfuv/MM55crzC/E3LPxHL/dc8qNx4nPKauqPqkY95rPbRBcREiynPOLTc4v
NrnUSC6rV6PRdnz24wtsXH+Rl1+bYNtP7+SuH3+GP85dx41rl9ix4aJbbgWLJNwbiVAb7LmKkGYFt09dz6fX3QTAYiPlmZOvI9KtIAgTtZxQCrw6P8ybZ+tg
8Jf/jHDf3fNM1DOCmSBSi1b0V4VG2mb7XbfyxO4HAPjvuUv8/uTrqAiIUC0bp84Oo80KM596l6+9M0wzczy6ZR6XRLz8v2HKzjCDFQSDLfI+gMDCckKS5WjH
l6gYL5yO+cGzN/Kth/7NT77yKlhnQLNHP8bRf40xXPF4k/cn6LXKOcWAaqXELTdN9gl68YtXxnnjwio+f9t7OIXn/rma2ZeuI45Cv+tXJTAgmBGCse6GCU4+
9Y3L38wQES41WmzY+xS/PDlJqeTwwVgVF/39H0hQjhwqgmGIQOR0RY5zjtXVAoqCUmSYBYpwZZUrdhU+EJdL/ProHA9/5wCNNOurtoHKDAghkGS+v3K/Umi/
AqdKo9VmetMU3//qDpI0xzBqcRm6g+9F73m0VuXI/r3kuUed8NjPj/D8K6epD1XwIVwmUBVUlSQYw8ND3DF1w9U6d6U6p2y6+fr+e70+RBKMEVWMzvwiFWE5
yXAhMOlThrKEEDofO8QffKgO5g5lCZM+YXnZ8KoMx2WiZprxhS23MbN5ivvHoDI+3gHu/bbXiMHcHz0yTXv7Bp5bgMNzp3n2xdeIWu2MBzavZ/eDWwdUdfon
Xa99CB4wWPWJDQDsBlo4fvenv3Zm0JtfDpQA1SvN5bt2+zBEPYxeblSLyxz58z+opykPr61wRiOWugQjIbAmeJwFECERRQDl/S8kA8SM2TMFz8y9RS0uI5Mz
jzeWYjc0NlWXjetHeVMcrW5JNTPW+oLpPGWm3WJznpEJNEVR66iUATIDyircd7zBSw2xNdVSK7J7Pnps4paPbC/w/sU8uIoZvYthCZgT4QTCzyzwULvF15tL
fLLICAKJKMXAsQDgBMbiwtdzdVYKz8uaPxzaQsOOSzCVIvem6nobpLsUKIBFUcYt8MW0yZfSJpuKjFEL/eMgAE3EP/i2ur+Nj4TVk9VtAjA5O/tlrcVPi2rF
2u2rXvquS7QkSoxxsy+Y8jkTXdedd47T1RrzUdQWLfae3bHrV8LBg45du/zkgQPbonp1nwU/bT6MXM000iXyQCpChuA7TjRVt1RSOVZebu0/t2fPcQ4edP8H
e7QaFn9UNfwAAAAASUVORK5CYIKJUE5HDQoaCgAAAA1JSERSAAAAIAAAACAIBgAAAHN6evQAAAa/SURBVHicnZdrjF1VFcd/a+9z7tw7r05nph1b+pxSoQ1t
ikZaEqAQTSxKH9iHNSY1JI1+gIIfaMTYxJAQQ4yfVEgkGE2TpjqEFgpRMDYmKlJ8UGoFrJYWijOFmZLO3Lkz97z2Xn44986jneljVnLuObn7rL3+e63//u91
BIDt2y3PPec6Nu2dLw2ND+F1M+gyVAuAMAOzokjuqYokTs17IC/i059cOPyD8/WYMhb8/sc2SVB8SoxdgMtQ72YSF5Ec8XBsSVyOIDTQ0qgYG+Ay9z910YOf
HH7yCNu3WwHo3LLvPik0vIQ6NEsdgqGO/zrMCKROiDPD+mUXWbt4CCPwVm8zR//TrqrqSyVrPQGaxBsvvPDEyzJ353e7XGJPGhPMUZc6ROxMV545oRQ6nt52
is2r+8H6fNALf/pvO7t/vYKPhgquWDLWpW7ABNFq42P7bRM2zMlXPrPgAIISO8Mz206x+XN94AQSC3EAznDnygv86utvEwRYl2TOFhrmuKzwiFF0q7pMMVOT
TUQIrJl0XfqiEWU4Dri7+yJfXt2PGw15+6Mm7n1mDeuf/gx/PtOGrwbcuuwiW1f1U45DMZqqIFuNIEvwTkDMVMHTzDEwWGFgqJLfBytkXieBMAKJE9YuKqPW
Y4BHjyznlVMdvP7BLPYcuokosajA7YuH8GDwTgRZEiCEU63ciBClGctv6OSrd9+KV8WIoMDPf3uM/osVwsCiqmM+1uTPqkI1tYRWabCeamrwXkAUayaAF8Jg
2pqKECUp3fM62LvjnkljR/5ykt4LQxQCiwIKBEY53tuCeEGN8sSX3mPPoZuopoYn7ztNUylDvPBmb8ukuaYFMLEEmfM4r1iTZ8ArWCOYutIgtJU8R0+389fT
Hdy2YoA7lg5ybM/fybzQVMogdJzta6bnRBetxQznc9/L6j4ViEtJGCUpI1HCaFy7xp5Ttu2/kdf/3QYNjoaWhKa2CELHqb5mdh64hXJkCYxSL9wVMzCdfXrB
HAQoFkL8BA4YUaLU8rUDbdzT/SF3dJcxAm/2NnP4RBeDkaW54HA6TuFrAjCRaAIc/N6uKd9zzhNYYdcPD/LL34xw8PgCnPcI0FLMaLok+DUBEBFEBDvBbzqN
NpKPGqDUmNLelOJ8robOC14v95yWAyKCNQbnPUMjESNRcjWsY3VFBMXgNb+cmvGxawEgwEgUo6r88Z9nWLjzcR5+6lBtJf6qQKIkJRqNqUQJlSghStJpsyad
X9k3CZwRoRIlPL5rA2tXLMKrkqSOee0t3LJ0HqqKTHNQ1sfe+eBj+i8OY0xevjfePcf3979Cc7EwibRMxQEjgnOezy5fwJ2rui9HfIVTuj62cnEXKxd3jf2f
ZR7nPEZkegCBNXiFFCETQyVOcH5cgETGhedq5lVR1THfSpyQiSEl55URyJwfB6CqDAyNULLC/JLFZlWKKNYYwNfu125GpNbP5L5FlI6sSpuHvqqj6pS2pmIu
cs57Whsb2HLXGla0BDywqIEoSelY2gmAvf7GaMzqvnct7eT4I5+nWAj5xbmYd4czfv+3dyiPxkjLxse0e14Hb/3s0RkHmomt+daPOHP+k7wEzivl0YhSGOSo
pS5A+d6eeQ5yU81/VMGpUk0znM/JGAAYI7Q2FgHILhEHqQlMffebGQCaWMUQCMMAk8smgTH5uf/8a/9iYdFyW5sZ86q3DoJi69tHhKTWmFxPA6kKVuCNQUfv
aEYUp7lOdN6/L5HMhQOVmHXdzTy4djavSYFeaynXurRWVRa5jDVZzLo05uYsxQJlySV2eqEdN6/QHAgbjo1wtD9lbmsRD2mgRt6XJe03zru5Xc92Nppv2ny6
QMdL4YGslsZ271mXxnyjWmFDMkqgUK5tU6tMPBEml0GBQGhu8jS1BF6sFU2T9wP7hSWHzOLO7/jqqMcps934F1F9qok1z4BXwyKvhkXWJ1X2jg6xPokAGBFD
NjHohHm8glPBe48bTVRmNRspBs/LnD/0fEo+zk6aMOjUJHEYc9XS1l8oiyFAuTeusqta4fY0Ypb6WtZkEnFNjQRb/jHqftfQbGctb73gls9eJQBdBw5slJbG
I2QZGscOEXNF0Z8AxNeAWJQVWcq6NGZNlrDIZbTWwJTFcM5YPWFD/3JDix2e1UQQpJv6vrjtJaGnx7Jjh5t7YP8WKZV+asLwBp8k4FxtA1/dbC3NVREiBAEK
KGHNPxVDEgRIoUBTlvQG5eGHzu964AV6emp9Tg3Ewmefne/aWx/2qpvV+aXX+3lumExcnzuriCSBmLOByIvZYPnHH+7e3VeP+X8AKygZFbsYTQAAAABJRU5E
rkJggolQTkcNChoKAAAADUlIRFIAAAAwAAAAMAgGAAAAVwL5hwAACw5JREFUeJy9mnuMXPV1xz/n97uPeezO7s7s+hEMwaaYBhOQeYSoIkjNG1HaQmon2EJJ
nKpS1T9KqqoIYcmCkAKu1JcUKZXStLQpoKUppA0REoE0ohFtIW1kMAFck8Y2YGyv9zXPe+/vd/rHzOzsene9s0u6R7oazZ25536/53dev3OvMF927bI8/rgD
GP3M/p0QfA78x1B/KTAAGNZHPFBFzBEwz0L22Jlv3//f52IEkB74ccvju1351j/aYkzuqwi7xYQ51KHegeo6Ye8iE8RYEIv6tIky7mvNe84+ffBEF2uPQOdE
5da7Pio2/4gJwo0+aYCqAwSR9bL8QlH1gCJiTZTHZ+m76hp7Jp546LkuZukuSeW2u39VbPy0QKRZkiEmWC+cImBF6a6xAF7Ba89BUJ9JEAUKLXWtmyb+6YEf
sGuXFThgKr9e3yRh/pCIqahLHSJ2vcBbozRTQy2xGAERxXkhtMpgnKFIz3tVndjQqvoJTRtXTvxz4WQA93qx9zxkwlzFt6rrankrymQ9ZFu5wa1XnWLn+2aJ
A+V/J3N879VRfnh0mELkCEx7RRCx6pLMxAMV791DcO8dMvIb+z9orfwY1K5jlsGKMtUM+MK1J/nqLUeolFoQ+Lb/OIHE8g8vbebOJ7fjVAiMzs8jHsRZza4O
rNHPSxCHmrbcvJz0/wveKJONkL07T/L1va9AZiC1vPnWINXEctlYnTiXsfeGEwzHjs9+awdBNC8LKiphFLpMPx8ofELUASr0yUBg6b8qrJRsRSDJDJsHWxy8
+X9QZ5hthHz5yUv5l8NjZF7YVmnwtc+8xvXvn+HmnSe5/fAoD7+0mXIhxXlpY1WHop8wwDb1jtWkSqeKc0scfdQKI0o1sdz0yxOMlpsIsP+pS/jmC1sQgdAq
L78zwJ6/v4KT0zFeYM/Odxe6kIhp1yYuMSJSXG2RisOAfBwuOqJg5eTVTZFXbKqhgWdiKuapn1YoD7ag89toMeHYVI7njoxgrGdrucFIPiXzprfwqohIMVjG
GZYU7UT5d+77EhdtGMarYkTIvCc0hh/85Chf+JNHGSrmcN6fV5cRBRSvgkcQFrtf5qXz37brLWWPNWUdAcqlAmPDA4wOFdk4MsjQQB5dMQJ6179xuoA4w+hw
k49snWKiGhEYJTDKTDOgUki58ZIpvBdOTMVMNQIC4xfdYVUETMf/d933t7x45ATHz0xx5J0zvH12hidfOMzv/sU/UirE57W+U6EYOZ5+vUJtJkaBg7cc4VMf
OMNUI2C6GVAupnzjsz/l4koDo8K3Xx6jlRnMEquwuqIl7QycOMe2DWU2lQfn3OhYeZJmmq0YB6qQCz1HJ/J85fsX8+Cu19hUSnjqS4f4j5+XmG1Zrt4yy9hQ
CyLHf75W4W9efB/D+WzOpdZOoCNWBN8JfO8VY9seHAUWaw2mj6QwWnT85b9dSDFy3P3JnxEUUn7litO9QuaFfz08xhcfuxyvEEqnGv8iCCwFL808M9M1mq10
jtz5REQYKsbc//2tPPNGmc9dfZKrNtcIrefYdI6nXh3liUNjAMSBX9jYvVcCC4G0Py8YHeJ3fvMGcmHQF4HMeb7774cREv7rrRIv/HyIXOixojTSthsO5TJE
WBb8L4SAkXa3uH3LGH91565VXfv8oTc5UW8xEHsG47aV2zGSAuC8rFii1kTg3Jy8TI5eWrSdDGqNFooi0j7VBU8HeL+yagIKJKmbiwPnlbcnp/tyGzpZyBqh
2mjRSDKSzAMOVSUI7Kr7yb4JiAhJ6thcGeTv7trL2FC7AzFGGC7k+ixhPRnMx3znvn2kmccYaKWOLx58hLcnZolCi/ZpkL4IWGMQEYw4CnHIdZdd2COGUCrk
Vgm/LSNb8wu+5+MQI+37qeqK7Qj9EPCqVGsNRIRmkjFVbTBZbVDIhah2/H+NAwuvOqejq3uq1iSXZqgqhVyEWSHAliUgnbahEIfc+MFtiBgy56iUCpycniWq
Wjz6nvdA7QZRSJzjxisvYcfFdQJrUfW89MZx6q0UK7KsjWT0tv1L/mZEaCQpl124gRe/9uX3CHNtct3v/RmvHz9FPgqXTRJLNnPWmLnDzGsb1lO6PdZ8LEvJ
IhfyXpmtd30+5exsneNnpggDu27DORFIM8fZ2TpT1QbNqB0TxVyEOaclDXoXCUmacdGGER747V9rl3Cv5OOAfBQiq6pW710CY/j6nb9Fo5VhTLvI3f2N73Ls
1CRRGMyl2R4BwHnPYDHm5us/sK5gl5OP7dy+4PsfP/oMzvsFu7dFLuSckrrehEWQRcu2XuK9zu3ytIPtXFlEwBgI7bpNFs8r1i403FJxPEdAO6mz3sr4ydHj
FKTfHe5i8V2N86e1yJrHfgLUtY3NnFMTFtQBIzDrDbePOQ6MVZl2gl2D9+SswSJ023hRcChNt3JrcK44hSGr3Ht6gEdPWwaNX7AzW+BCAmSZw4jlgo1jFDNd
NQEBXq9WqTo3t7X0IgzYgMsGBla9qk5hOBDMmYQsc0i0TBpdcDIMsPk8Qbo6AgpEIhx49RV+PDtD1GwPq5JczDWDJZ685kMkurr2QxRsKARhu+1ehHVJIKrg
PeqV8+zmliSgIkRA3CFDZ1UiQL3vu03uYQG8LHtd0NsjdUqg9MB0+ZrVjO+6ROblap2nzwHdHNeNiNXqn3+rQFVrYu0AmYPUQaoYHyAow+qxQFOEZieLrOVG
KoJRT9F7CihJR0vcobgm/SKo97UA5agkepUOhF4vHDSl0SLPDUfcXDSMZY4Ppy0+ldTZ6jJqYkjnWbCfm+A9NmlRG6nw18UhnrcBJ23bczc5x/Ud/dtWo1/V
iw2Mqj8aUAifNZdvvoptRSUfEqpyxitvOXCB8FiuyGY/xB3NKr9fm6GsjikxmPPNJUVQY5AkwUUxXPNhDr3/Un4URaA6F3hZ2Na/qaP/zvoMZd+XfsVYxGXP
GHvr9ofZMZIRBkIzQ1NP6KFkYATPqHqqIjxYGOLTIxv5YZRjxHtyqjggm+fbWSdlisuQRh3dchHNm26jdflOJAgY8Y4yyqDAoPT010V4qDDEp4eX16/SGVGL
QOZFW83UqnvYnNq15xD11rgZHDCgmaYOV09IawlZ4siA0Bo2ohyxIbcNbeQPShV+ZgOG1DOinuHOUVZPwTvcQInmdTfQ/PgtMFLBtBqINTiENHGktYX6g/Po
r3iPVU+UOrSVQTPNzAWjRraXx9994oFXhAMHTHnHjs16avplV22O+EbToWJBwQgmDLADMcFwgbAQ4RWmECre8ZG0xYfSFhf4DIC3TcALYcSPwhxJFGOzzoCq
kZBN1cmqLTTNekPOPvRfm7T4JeP45rGEZ6vqSheXrd+QPxteOXrliUeef2fuQXf8h1/5eFga/B4QkqUZIkEnYFCviBGCoQLRxhJhLiRVparSSYttQA7BAgOi
GMA3M5JTM2TT9Tkdi6Zgfeg3quQNWZyPA6+kWq3ddOr2O55lfLxTZ8fHLbt3u8I9Bz9pc9G3iOIxrdfarxq0xwIGBXUeCQzhSJFwuECQCxeC6oBJmynZVJ10
soZmHrGGJR/BzAVlp/dbrN+LFQWxmi/gGs3TOlPde2rfvme6mHvm6JzI3fXgRUExdz/obgnCWF0GrvOyx/wbGcHkQkwcIkE7X2jm8a0U30zbVl0J+PmIWIsp
xJhiDhFt2Xw87sjumdy373gXK4vqxry3QEoH/vRaAtmjno+q+m2oDvQqNt2B5qISLyKdh1prnxe158VSFZU31etzbrbxSOPP978039Dd//4fD6OL5hdX29wA
AAAASUVORK5CYIKJUE5HDQoaCgAAAA1JSERSAAAAQAAAAEAIBgAAAKppcd4AAA/fSURBVHic1Zt7kCdVdcc/597u/v1+M7957sy+WVhBeeqSACWuSkxFEGIC
LLhUTNSyRKXyKjUpq3yAy6pR0YqxoomlRPPwUeoWGImiUUrjqgQEISWyuIiLi7uwu+zszOw8fr/uvvee/NE9s/P4ze68wPVb1TVT3b++557vPffcc869LbSE
CttuFrZvDwC91970QmvMHwfVS9Bwpig9QNz63d8YchUGUbPbWNnpQ/ivI7e9714Atm0zbL9ZQXTmSzKrma1bLTt2eIAV1950lYh9K+pfIjaJ0IAGDxqeFY0W
DDGIsSAG9ZlD7A9V/ccGbnvf12C6bpOvTGtg61csO67zfVvetQYT/5NE8RY0oC4DVQ8IItKSuJMDiqoCioiVKCnIcPlXCflfHv7qB56a0HHihWOKlA9WXPmu
C6WS3CY23qDpuAcBwf6mNFoSFA+KVNqs+vwJTbNrB+74wP1TSTBQzpEd1/m+q2+6QCrJXYJs0HTMIWJPZuVPaIqCRcRqOuYE2SCV+K6+q99xATuu82zbZoqf
bNtm2A79W1mpIfxETLRWXeYROSkVF8AaJSj4ICiCFZ28F3QOSlS9RInV4J4U07jg6R3th9gGhl27BLaH4PJbJa6uVZe6k1V5axSnwuGxmJE0wlqlGnvyMOWe
UaQVByJWXeokrq4NLrkVtgd27Sp+2nfNjX8ocfUbmjccSPTsq3ZiWKMMNSJW1XO2nn+Qy88aYGNPg8QqA42Yn+zr4MsPrmLnnm7akkBswhzWoE7iWqR585WH
b3//nREgqrxTVBVFTkb/bo1yZDzmmvOe5sNXPcqGlWPgDTgDCqf0Njj/tCGuf9F+vnDfGt5+x3MZzw2VqAUJiqCqquGdwJ2yYstNF4lwD+hJubxFRhkYj7n+
oif55J/uAi9kzYik6iAOUIY22ojwQYg6M+7b3cuVn91E6g2RUXRW+IOCBBV/cSQSrpWoajRP/cnm8Y0oI6nlhRuO8vFX/ZyQWYIXkvacBx/v4q5HeznajDhr
5ThbXnCItpojHapw0VlH+MerHuW1XzqH7qrDzxxXJUicWM2b10QKl4iGIvw9yQxAKDz9e17+OFHFk4/FxFXP9m+czoe/dyqpMwiF59+08xS+8JqHOXvNKPlw
wtYLD/CZ+9ayc083nRWHnzYVVNAAwssMynM1eMoIb3EdFcEac9xroa0bgfHccu7qMV52xiC+ERO35/zr3eu4+VunU088/e05fe05qzsyfnagzms+fy4jjQhj
QG3g1ecfJPcyW7aIFCG9nBGJ0F3G9osiQERIs5zUFYY2c7pN3GurxETGzHo+d7tK0xk2rR0lrjlCMyJvRPzz/66no+oQAReOdbm/PeP/nqzz9Yf6efXF+yE3
XLB+hHrF48Ms1QQNiGhPtJRlT0TIneOMdf2cuqoHVZ1lSKogAg89/hQDR8eIrC3D9RO0DQSFVfUMRDEmcOhohYMjCbFVwgylggrGwK5D7eXLQk8tpz3xNHKD
ldmDAxItac23RhgYT3nNyy/gbdf+3nF/+6rt/8bX791Fd3uEnwcBlCSkrrQaFdriQCUKjKa2COJ1+m9VobPiJm9kXnDh+Cu7mVdPjocpnXB+dpo8+XiBE0yB
yCqPHq4h3uCD0NmVsvnUYYabEYkNk7mAFcUrVCLlsucdAWfQKPCrwRpHm0V0OBflS7IAH5SuepXPfPNe9h8e5oarNpPmDiOCKlhjGG2mfPTL/8ODv9hHWyUm
zHP0QxDaYs9P9nWy/3CNNT1NgjPcfMUvuXtvF3sGanSVvqDpDCPNiPde/ks2bRwmG4tJOjL+e3cvmReMFNNp2QlQVSpxxK4nDrK6t4NVXXVyH0oCFCOGoVHL
dx/8BeNpRq0SE+bqycy2gcQqT4/GfOqedbz3mt2kQxU29o3z7Rse4KZvns49e7vIvGF1R8oNL9rP9Zv3kzci4qrj4NNtfPHBVXS2doLLQwDlvKvEET31Njpr
1VnPrQjd9RqZc60isuPCBaG75vj4j9bzijMHePG5hwsSVjT5/OsfYmioQiM3rO7MkKojH4uJIkWs8pb/fB6HRhO6a+64BCzdB5SW4ENAAa/FfAvlXxdC8WyB
yk92sPTef/L58/j+w31UulNQcI2I7ppjTVeKqhDKOCFH+fMvnsvtP+s/ofIshwVMhcwoUkz8H1kzec1nCZyJmgRGUsuWz27iL168jzdcvJ/nrGhAVDhdo4FG
I+K7P13JLXdt5J4nOulty0+oPMtNQCuoKoeHxzg8NEoUzS8GmIQIqNJWrdBWsfgAt3z3VD5771p+Z/0Iz+sfJ7GBA6MJDz1Z55GD7Vij81aeZ5KAiYCoVkl4
z2svY7yZY8zC1sIQFGOEO3+8i/t376OtGtPXnpN64XuP9fDt3b1QTpNKFOisFjHAfJXn2bCAahLx11e/dEltHBgc4Qc/3UO9luC8YKUIeCaCToXCD8xVDjsO
nvkpAPgWAdJ84H3AWkMzy6eF2IWzbRnbLhjLQoARwcyR7k04wcUgMgIiRNYUMoxgppj3fIOq48pYagMCNNKcRpZD6fQQYWiswa8HhrGts5B5wftAva3KgcER
sixndDzDhcKarBEq8dLHT/quuXHRNIoIzczxd2+4gpdtOoNzT1tdLH0iZM4z2kyXUmZAVYkjy94DRzg8XGSSPhSR5kOPP8U7/uXrVJN4UUvrBJZEoZSBzuZz
TuP5G9cUnTOFuSeRpbfetpTmJ3HeaWtm3atVYlzQljWIhWDBBEwdUSnn/lgza1kLWC6owkQ+50PAGsN4M8NIsVU5rdi1QGtYEAEKOHdsc9WIkDuPD4pXxfmi
c88kfFBEFB+U3Hly56c5Q2vNgjLveROgpePpqbdP3jMitFUTnhw6yp6DA4wtIthZKEJQ2qsxTw4dZWV3fVaKfXS8WZA0z/bmRYARoZFmnH3qar71oRtmNV6t
xFPi/Ge6slxMtQ19PbzywrNnPIHL3/EpHtl7gFolmdcyuQgLqC2u38uMyBiqLZZBa2RBTnFOAmRKcGPKsvczbd7LAWOOleiltICgOqdzbEnAzFK3lFNgaLTJ
kbHGSbZ9cgwKDI02GR5rkDmPljWJSmSpzBEvzCKgdanbkDvHmhVdHBg8+mzpsyhsPncjG1f3EkcRqgERYe/BQfY8dbi8N52EWQRYIwyMpbz20gt56zWXPJt9
XxZ8+m1bZ9372O07+dtPfo2VPTHOn4AAyjpEljtCubZHttiGRpgz6TlZEIqoCYTJvme5m3Nr7oROcDLTO7n1nsTUvk70/XgR6gnDtt8SvVtiPn0/bhygQK4s
uqL7m4bTE4/wLAJUIY4svzo0yMOP7yNtNCYzvN82hBCo1Gr86tAgcWRbDuQsAnwIdNYqfG7nQ/Q+cj9v7hplKBR1uGXp1JTMbiaEYhtrOeAVuo3y6eE6n3u6
Qmetgg+zS3Mtp4ARGG/moNDb0Q4OomXomKK024hIinB1sqipZW1BlTHvluWkllPojYChQpf2RFruD869CgDVjjrtq2q4TJdMgKqSWMutT+zl56MjVKOIvNkE
IK5WaTrHWfUO3rThVDLvl1xbcArtiVAdaiCMz/m74zvBEMA5glMWUGpvCa9KVYRvH3yK7zx9iK5qhcZwEVXWujoZbqZc2r+SG9afgnMOu0QCghamrC3MfipO
nA1OrKtLJGDi9Y44pjdJ6IwTakkFgGqcYIPSEcelSGHBh4paCj0JtsZmImhRPZq4KK3Dqy5LmXuhiECnH4+VY6OuAgGYKIKZ5dpOPg4C4AA7xWq0vJZfvrpI
VQbFmH4IxVHZPIAqmimJjzGq9GjAAg5hXIRQdnBZUZp9osoKDYBMHnC05bK5jPIVMaIhDEYi+phY26/jmWKtSF8bYXU7XZ1VdvTGPNBu6XKec3zO5rzJ+XlG
gnJUzOSoLFlxBMlS1Dl+GifclbSxO04YKAOw3hA42x2TX1mqfFUVa0XVPxYRwk4CL5Ln9Kic1Yf0t0FkSIA9XnkkKBoXrNdVucilvHF8hCvTYmkZFVm8IxGD
uBx1GfFzzuSeM5/PZZ19DJYjPKFcKE69UQ/KhS7l+sYIVzeXIl8UMYjq96PQ2X57dOHqt8spHYag4AKkrqikADWR8oh14Qt+FFf5fleVy7IG7x8d5Lw8Y7g8
ADlvsyzNXZoNfG8/45f8AfmqdWgIGO/ob3XgUgv5d8cVdsZVLq0W8p+/GPkGoy7zarjNHPn3d98n6+r3iIkp6kjHOqgi+FJxVyZF9eDp0cB3khqX96zm1rYO
6qp0qE7+tpUv14lnIojLIU0JL/hdsj/aSr5qHZI1Ma6IPl2p7NTLMSE/0KOBu5IaVyxA/qRzBy8aoyHcPXDbB+43iCij6QfFWsFalcggZkqMWi5NYgWJDMEa
PNAdPBnwlo4VbO1eyX1xQpcGujWQlF0I5QWQoFQ0EOc5bsUqGpe8gnTz7yNxhKRNEAPWIJFBbAv5ZnHyJ8nwCpmDzKms7xQ5vfuWgpevfMVy3XV+5Rf+404q
bVe4AwPON/NIM4eGKcKTCFtLsPUKpi0pghUfMKoMG0tVlUuzBlvSMS7IM1YFT6XsfCrCQWN5IE74oFP29vSRxDGapsVUiCwalNDI8KMpvpHRUn5bgm2vYGpJ
MUjHkb/Ce7pj+NDuJjf+IqW/K8H3VJ3dtD4KHXLnoVf/2Sv50pdtxMMPK6oy8uFPvNE2Dz+AyirNMy/WTE4pVdBGhhsaR4xg2yvEK+rYzhrBCF3e40W4o9LG
HZU2VgbPuuDoLcPQQWPYZyIOGUvVGBLv0DQtFFfIB8fJj4wSxtJCaSkyQ6S1fNNeIZkpnxnyvaOPwK/PUbrOEmiLvO2uR+rcgTDSfCMhCA/fXJ4p2bbNsH17
6LjpIy/UJPmOCB2aZQ6ZESCVk1lDYZq2XqWyuhNbr4IqpryfiZAj+PIdqxCjJKqFWVqDiOBHm6QHjuJHm4UlGJke/cycwwuU7wQSI1Q0OOIkUhdGGBx/+cE3
vf7HqBpEpqQ45VToeNeHLtZa9TaJ4rXaGJ/4WnT2ciugvvhCy3bViHvr2PZKoYQqojCxR6MUDnXiHT+ekg+M4o82ilR4MYcopsiPumpE0+QXH0IJGkJQlXrd
hjTdz1jz2oOve929E7oyK8UpH1Tf/b5TomrHJySKryQENEvLT2dFymRdJkdFQX1RfzdthY+wtQRJoklnqkHRzOEbGX4kJTQzNCiyyKMzU0mYJr8Wq+2oqq3F
KklkpVorZHj/tXxo+K+OvPnN+6YqP5sApn9g3LX977eosW/TEF5CnIh6D8HDzBRz4pRC0MkjMmJkWsVjwmxFpKi4LPVkQyv5CCoGiSzifRArPxL4h+Eb3/pV
ODbAM1+djfKz0onP57u3f/SlQeRKlJeohjOAblVtHYDNYw4/ExARhzAkYh7DyA+ND3cMbfubH7TSZyr+H9Oz6xqPQpX2AAAAAElFTkSuQmCCiVBORw0KGgoA
AAANSUhEUgAAAQAAAAEACAMAAABrrFhUAAABgFBMVEUUUnz+/v7xlIkWqaYLfosAAADJ2+P+0j7ZdGokWUoNTXoiXIMNg4/J1Nr70EAVVoIjV3sSlpoDSYAb
VkfvykIWPDIdSz4tpqMTUXyQllsAf3+JqL3Nt0sAP3/Sl42xqFITUXoTUXuLdmmKnpcAqqoYs68AVVUTUnwA//+wmpJRc2sAVaoAAP9soZoSVXo0Y3MNS3Z0
hmISUXpHbW680drW5elTo55jfWcTUnsTg48OgY5xmLDj6+8UZYYUlpoVpaQXiY8AAH8Ug48VnaACv7wtZYoyiJRBpKASTnocgnkbhI4SgY2hnlfbwUchY1Yb
fHMHeokYoZ0VoKCBj14eTUAJfokMeYsLgox+n5kaY1gAZpkOf4sVnZ8Vn58Wo6MiTUAlh5J/f39/v7+FaV+yytXij4cAPz8TTHkAbW0fbmILfYkAf78SkaMV
nqAVq6cWoaEA/6okSG0mem8hjIUtkZqAjGC/f3//qqoAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADfleFFAAAAgHRSTlP+///+/gD//////v/9///+//7/////
///O/wP//wT//y+K//8D/gNtAf//AwH/Ef8O/1v//////7GP0P///zPODwJy/wX/Fv8r/0uu/////xX/c///NHE4//8F1GONkf8vBAT///8E3gf/QQQObDqh
Awf//xz/BAMAAAAAAAAAANG8Vw8AAAuvSURBVHja7Z35Y9q4EsfVNSqvwgHjOhtgCZBHOEIIIUmbhGyvpJs0x7bds3vfx7vv699/kiDg2/IFFtb80JbEzej7
8Wg0GsstgGzWXqe/DRqdjeNSCSTSSqXjjU5jSAe63mYUBlguqlD1jf0NrLyADSTUxmMrbew3KINKRAC2SQA0sPgESzdhwBAa7cnQQwLok58xVg84sjEDgqAf
DgCO/WGHN/UzBp0hlRAYAL77gw6X6qcMOgOPieACoELuPuBW/YQBIFFQCQIAh06nxLl8iqDUcZsHwPn2Xx4vgXyK4LjhHATA6fafch/9hnlw6hQEwCH7NUpL
I388DxoOBOwA9PtwHyyVfhIE+0QXE4A2PN1YMvkUwcYpbLMAaMPh8RLqJ7lwaEMAWNPfZWkp9ZNEMLAmAmDR3wBLqt8+FYIU6Se1sYUAMM3/pdZPFoNLUx4A
qdJPCDSMBPQATuGwtOT6SR4YYqH2ANrrx0uvn6yGhn4h0CfAjRToJxWRPhECXf3fSYV+TGBf1yMBs/1vA6TGGrPd8RRA+8tSIS36C6Uv22YAaUkAljQAZhVA
qmxaD00B8DcBEFJVFaHJb34ngRHANtznTD9SkdLbK9eplfd6Cv5CoJWAAuhXBlyVwEgFB+WqltWZVi33gA8GBTCo9KcA1rkqAZCqfFylqvNTox+rHyvsCAqd
cQgA2gMccnT71d2yRsVnDUY/a+VdlfkHDWmPEHAWAAgQ+Wb1MwZaGSDmEFi/nQJDbjKA2nuJhWYdDX/rZU9lbpCNAazzswSgsqv8CYIyYl0I1imAPi81AAJ1
T/30gjrTNMC1wCkBUIGXnNx+peotny6J2aqCWPdEgJtdAFJesuknBF6yEKA7AjwFeOmDVbNaNstKoMqaBgF+DspHANjrn1ZBZgJ1lhBowG3AyQxQy1b9M+lW
CFq2rDLNAZwEeZgBqGeZ/7Ty06rYNC2btfl2DzGsA33ASSNAMykkRV/9aJdsigHY7dHy0HSBxvBjBzgJ8lAF4QlgvsPanqLebn1wR0DZsyLyngS4FgI8pAC0
a7n9ZcWkTgWWKjG/i7yTAOChDFTfN0jDfz6yubnqUdZ02fuqdxIAAx5KIM00uw9slakHpmmgeZdDA9DgMAMcONxZ9cB3FmgAHloBVWP+O3KURWaB3qreTQGQ
/BxorAHcb6sxW+SzB8grC4LkPxA2zQDNq2DwMwcKxyD5iwDS74Lz2T1XTeqe4eKqVwSUkg/AtAZoivvl5quRFwC+tgHea7taN1zeQ4B3MwW1V8sTLwTsE4YP
AIYcqHmVt2hX81cJJB9A3QCAZeOoA1BX5/Wk1tMC/2gdgDxLq6uqv74+pxyQ87aIACA/q+a8AKDcozte9iiHlhnAHW+LCEAip8DcAARIgvwDMG0FvJfB7PyX
wXgBGAuhoyQWQvFOAWMpXE9iKRwvgDg3QzwA8Lkd/o+v7TAXAMwNEYU5AOa2FYi1EALowNjpdMsCxo1D1rMlFmkpfL5y195WzsOUwuamaN69KZr31RSNcDME
UOGBA4AHBQQQSmZbPNIocASQS+6DkUgBOE6BXNSPxvIRPRqb11KQQ9E/HAVRPBzlBYA1C+Tp43EU9vE4NwDsD0iUe7cHJI7qAQ9IcAMgniMyPEVALIekeALg
+5hcde5PRGIGEMNBSc4A+Dgqm2c7KstbBDAfls6zHpbmDEDUx+X5AzB+YULzmv6sL0zwCAC/MqN5vTKj9Rb0PHQuAMhLU3m3l6byZbCoEwHzARDha3O8Aojo
xUmOATi9OnsA1IWeh5kjANPL0+UAL09zD8D8+jxYvLkBAGkwFwC0KxzGeAdwXsiFswLnAELbO0gAEAAEAAFAABAABAABQAAQAAQAAUAAEAD4APDoblT28F0u
WiJpBoDoQclYASS7UUbbVucxAgBRvoe2kLPSMdijHEpB/o/lAL4AIAAIAAKAACAACAACgAAgAAgAAoAAEOsbg7HaSnIaAo7vjMZqD3KL6n6ZO1PObw3HC8D2
8Fnc+m3Pe50vZgqcL+BAGXrnTsIt5kcIAoAAIAAIAAKAACAACAACgAAgAAgAAkAqAbz78G6iLe7zVKkCYHcuiwsAUR0osz2YlXwAUR0oW9DRrzuJOVC2qKcd
iXmGIgAIAAKAACAACAACgAAgAAgAAoAAIAAIAAKAACAACAApA7CgA8AJOla8mAPACTpWnFt5uCz6HwaKgMLPKw8erCyBYRU/F4Kdiy7kfrMEhmUUAv9D3ssA
IMw/Nq4sAwAFCAACgAAQFMAvb3Fvv4QC8NYSmACQMAC/NdhPPxk/pwDAvfs6e3t19W3953tpAKC371ZXvzN8IRURoNNLIkD38b4AIAAIAAKAACAACAACgAAg
AAgAAoAAIADMBUCpkGYAhZIAcJxuAMdgI90ANkAn3QA6oOHy3ixQasu+CjTAwP7/i3j8OCMXi8/XqB3uNLdq8wVQ22ruHI69r70I598VwBBA0zJAxGfk55LF
1g6btfkAqDUP1yL0r7gtAhBAQxYk6ouSo72IgIEHgFrzhbP/tc9r0QLYwAD2Czr5burHdrgVI4B7/zz09N+MEsA+BjDNgqiQkVhsLVwYOAN4dfUhk3+fYeCW
AwYYQGWcBFBBllht7fMYALy6Yve/U4sEAE4BfbBOkwAOfsmPrTWjBnAVm3/FLQWsg23YKCCUkVqSP1vbihLA6w+l2Py7AGjAbQDhP373uCgFsMNaJAA+wdEf
q3/FeQYMIMkBcNSSglkzmgh4LcXqX3GbARjAJvxr0AEECgIDgE9WV+8XA7uXXtRCTYFLfPfxFOjCp0FDIEgmMEXAF1Io2woOAK8Bp2QKwPfgR63gI9gJFwGv
W+EAMPhXnKugdQoAwj+HGYHfINADeFUMq5/Bv+KSAscAwoWA3yDQAbiSIrGdYAA6JAAogG73Wcw3wRbAH4pSRObu32kKDPr9CQD4p5AhgG9CzS+AV7IUobn5
twWAHr/BS8AtgG7lWeghNP0BuJIitqYfAAjI0nvd7hQArgW+Dp2NWMtzAsB/5RvCv2JpeOGNT+tr+Hc4AwA3f7XUAsViUZ4Y/mN0++R7X7Dteo3+nwf3r5jk
k21v62l7ExoAwCd619hpxmR0HN77VM90uPUvBukO/p8H8q8Y+33j3PMEGgHgj9+MQ6B461s22O3XPBm4ds1c+11STP4VXat30vFqfXOrfwqgu/kMT4KiPPGT
sbHJV2WWOLCBUNvaWfNWH4N/Zdzi17V6W0+fbXZNAMgkoO7tnRsGwXAf8CCauJVdwwPBv2xt2fZ5bdUz+M/4839OWvzGPvd0AugA4FXxjavv2SDYhjAeBza2
K8f05+K/9ZdxCWACgL94w0bA1xDY5cuM3sdXBvff+hsu/u0A4HLohH0MUSKg8jO+LLh/fQIwAsAh8AH7XYgOQQD5Ifxj/boJYASAM8OnPghEgyCg/OD+dQnQ
AgB/6zM/BOgQwukPLj+gf5N+EwAcHH+U/Q4oRBAUM+HNXxA80SdAGwCYwKf+CISYB8Vwt9+//5ZVvwWAfwJBEUQi35f/1lOrfisAshacxL8mRSaf3T/J/5vQ
GwDchpUb2f8QfDCgG57I5DP6b337exv9dgDIMnkmx4eAveiN0H9L+gga1n83ALC7DT87kYMMIePRNChOdjyZGMzNP5n++vrPAwBNBCNZDjgGh0EUJ1v9WNS7
+m9J3w5tb78zANiGJAjkgGOYNJBmNmtpZGI2q//nEr79sAv9ASBVYeVMluUQg7BvaMzBZOOHN9Dp9rsCIH+JzIOgw551smR5ftqN/skvo2d4nwuDACBBAC9G
Cxl9ZAxGF9Bu8WMEQNFdnJ1wyQAP+uQMy690YXAApFkK4Q/XI5kzBmS8o+sfoMPa5wPAOArgxfXoROaDAh3myej6AnrefTYApDgms+jH789uToxt+gQqJ+Jv
zr7/kWSwbRZtTABIGNBE+t+L67PRzclXyWNARvTVyc3o7Prf/6NLGMPNp/Z/QYjNYLSoVC4AAAAASUVORK5CYII=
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
    [IO.File]::WriteAllBytes((Join-Path $dir 'icon.png'), [byte[]]($bytes[10971..($bytes.Length - 1)]))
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
