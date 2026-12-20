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
