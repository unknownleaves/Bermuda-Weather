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
