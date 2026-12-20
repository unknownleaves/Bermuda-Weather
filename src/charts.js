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
