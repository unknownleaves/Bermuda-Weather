import json,math,time,datetime,sys
from http.server import *
W="".join(f'<div><a>{n}</a><span>(Valid for&nbsp;{v})</span></div>' for n,v in [("Small Craft Warning","Late This evening to         Tonight"),("Gale Warning"," Tonight to         Sunday evening"),("Small Craft Warning"," Sunday evening through    Monday night")])
def pe(n,t):return f'<div class="periodElement"><a></a><h4>{n}  - </h4>&nbsp;\n{t}</div>'
iss='<div>Issued at 4:30 pm - Saturday, December 19, 2026<br>\nThe next scheduled update will be issued at 11:30 pm\n</div>'
F={}
F['pub']='<body><h2>Bermuda Public Forecast</h2>'+iss+W+'<h4>Headline - </h4> Turning very windy & stormy tonight...<div><h4>Public Synopsis - </h4> Patchy rainfall becomes extensive as a rapidly deepening complex low approaches from the southwest. Conditions deteriorate dramatically towards midnight through Sunday morning.</div>'+pe('Tonight','Overcast, periods of rain, possibly heavy with a rumble...&nbsp; Winds southeasterly  moderate...&nbsp; Low near 18&deg;C/64&deg;F.')+pe('Sunday','Squally showers between sunny periods, ease by nightfall...&nbsp; Winds southwesterly gale force... High near 21&deg;C/70&deg;F, low near 17&deg;C/63&deg;F.')+pe('Monday','Plenty of sunshine, chance of an overnight shower... Winds west... High near 22&deg;C/71&deg;F, low near 18&deg;C/64&deg;F.')+pe('Tuesday','Partly cloudy with the chance of a morning shower... High near 22&deg;C/72&deg;F, low near 18&deg;C/65&deg;F.')+pe('Wednesday','Mix of sun and cloud... High near 21&deg;C/69&deg;F, low near 18&deg;C/64&deg;F.')
F['mar']='<body>'+iss+W+'<h4>Marine Synopsis - </h4> Rain.'+pe('Tonight','Winds southeasterly 10 to 15 knots, increasing 15 to 25 knots by late evening before rapidly increasing southerly 35 to 45 knots late night with gusts to 50 to 60 knots... Seas increasing, inside the reef 2 to 4 ft... Outside the reef 8 to 13 ft... Sunset: 5:17 pm.')+pe('Sunday','Winds southwesterly 35 to 45 knots, with gusts to 50 to 60 knots, veering northwesterly 30 to 40 knots in the afternoon... Scattered showers... Seas inside the reef 3 to 5 ft... Outside the reef 10 to 15 ft, increasing during the afternoon inside the reef 3 to 5 ft... Outside the reef 15 to 20 ft... Sunrise: 7:15 am; Sunset: 5:17 pm.')+pe('Monday','Winds west-northwesterly 8 to 12 knots... Seas inside the reef 2 to 4 ft... Outside the reef 9 to 14 ft, decreasing...')+pe('Tuesday','Winds 12 to 18 knots... Seas inside the reef 1 to 3 ft... Outside the reef 6 to 9 ft...')+'Sea Surface Temperature:\n21.1&deg;C/70&deg;F'
now=datetime.datetime.utcnow()-datetime.timedelta(hours=4)
F['obs']=f'<body>UV Index: 0 <div>Observations</div> <div>{now:%A, %B} {now.day}, {now.year}</div><table>'+"".join(f'<TR><TD>&nbsp;{t:%H:%M}</TD><TD>&nbsp;{sk}</TD><TD>&nbsp;E {k}/{g} (16/0)</TD><TD>&nbsp;19(66)</TD><TD>&nbsp;91</TD><TD>&nbsp;{p} /\n29.76</TD></TR>' for t,sk,k,g,p in [(now-datetime.timedelta(minutes=9+60*q),'Overcast&nbsp;Rain' if q<9 else 'Mostly&nbsp;Cloudy',max(1,22-2*q) if q<10 else 3+q%4,34 if q==0 else 29 if q==1 else 0,1003+min(q,13)) for q in range(30)])+'</table>'
F['warn']='<body><div>Current Watches &amp; Warnings</div><div><a>Click here</a> for more detail.</div>'+"".join(f'<div><h2>{n}</h2><div>Valid: {v}</div><div>Updated: 4:30 pm Saturday, December 19, 2026</div></div>' for n,v in [("Small Craft Warning","Late This evening to         Tonight"),("Gale Warning"," Tonight to         Sunday evening"),("Small Craft Warning"," Sunday evening through    Monday night")])
T={19:[("03:49",1.0),("10:19",.4),("15:54",.9),("22:09",.3)],20:[("04:46",1.1),("11:19",.4),("16:53",.9),("23:04",.2)],21:[("05:42",1.2),("12:16",.3),("17:51",.9),("23:58",.2)]}
F['tide']='<body><table><tr>'+"".join(f'<td><div>{d}</div>'+"".join(f'<div><div class="time">{a}</div><div class="heightm">| {h}</div><div class="heightf"> / 3</div></div>' for a,h in v)+'</td>' for d,v in T.items())+'</tr></table>'
F['sun']='<body><table><tr>'+"".join(f'<td><div><b>{d}&nbsp;</b></div><div>&nbsp;SR: 7:15 am</div><div>&nbsp;SS: 5:17 pm</div><div>&nbsp;MS:</div></td>' for d in range(17,24))+'</tr></table>'
t0=datetime.datetime(now.year,now.month,now.day);N=144;h={'time':[(t0+datetime.timedelta(hours=i)).strftime('%Y-%m-%dT%H:00') for i in range(N)]}
A={'ecmwf_ifs025':[(20,24.3,15.5,125,3.1),(23,29,22,138,3.9),(26,60.6,45.3,186,7.9),(29,60.3,47.1,241,.1),(32,52.3,32.7,264,.4),(35,40.8,31.3,303,.5),(44,35.6,22.7,318,0),(72,12,9,320,0),(144,20,14,200,.6)],'gfs_seamless':[(20,24.5,20.4,158,10),(23,33,27.9,140,4),(26,72.9,47.7,166,1),(29,51.5,44.6,255,.6),(32,62.4,46.6,229,.2),(35,37.5,31.8,316,.5),(44,25.3,24.7,314,0),(72,12,9,300,0),(144,24,16,190,.9)],'icon_seamless':[(20,17.3,13,122,2.5),(23,32.5,23.5,143,2.6),(26,48.8,30.5,191,2),(29,53.3,34.3,246,.1),(32,64,38.2,242,0),(35,57,34.7,288,.2),(44,33,21,308,0),(72,12,9,310,0),(144,18,12,210,0)]}
def ip(a,i,k):
  if i<=a[0][0]:return a[0][k]
  for p,q in zip(a,a[1:]):
    if i<=q[0]:return round(p[k]+(q[k]-p[k])*(i-p[0])/(q[0]-p[0]),1)
for m,a in A.items():
  for n,k in [('wind_gusts_10m',1),('wind_speed_10m',2),('wind_direction_10m',3),('precipitation',4)]:h[n+'_'+m]=[ip(a,i,k) for i in range(N)]
  h['temperature_2m_'+m]=[round(20.5+1.6*math.sin((i-9)/24*6.283),1) for i in range(N)];h['apparent_temperature_'+m]=[round(15+3*math.sin((i-30)/30*6.283),1) for i in range(N)]
F['model']=json.dumps({'hourly':h}) 
VER=open('VERSION').read().strip()
MODE=sys.argv[1] if len(sys.argv)>1 else ''
if MODE=='calm':
  for k in('pub','mar'):F[k]=F[k].replace(W,'')
  F['warn']='<body>Current Watches & Warnings for more detail. There are no warnings.'
  F['obs']=F['obs'].replace('Overcast&nbsp;Rain','Few&nbsp;Clouds')
  for k in list(h):
    if 'gust' in k or 'speed' in k:h[k]=[round(v/4) for v in h[k]]
  F['model']=json.dumps({'hourly':h})
class S(BaseHTTPRequestHandler):
  def log_message(s,*a):pass
  def do_GET(s):
    p=s.path.split('?')[0];ty='application/json'
    if p=='/':b=open('/tmp/app.html','rb').read();ty='text/html'
    elif p.startswith('/src/'):
      k=p[5:]
      if MODE=='down' and k!='model':o={'err':'offline'}
      else:o={'at':int(time.time()*1000),'stale':MODE=='stale','err':'','body':F[k]}
      b=json.dumps(o).encode()
    elif p.startswith('/radar/'):
      if MODE=='down':b=json.dumps({'err':'offline','frames':[]}).encode()
      else:
        e=datetime.datetime.utcnow()-datetime.timedelta(minutes=8);b=json.dumps({'err':'','frames':[{'f':(e-datetime.timedelta(minutes=6*q)).strftime('%Y-%m-%d-%H%M_test.png'),'at':int(time.time()*1000)-(8+6*q)*60000} for q in range(7,-1,-1)]}).encode()
    elif p.startswith('/frame/'):
      from PIL import Image,ImageDraw
      import io
      k=int(p.split('-')[-1][2:4]);I=Image.new('RGB',(1032,700),'#cfe3ff');d=ImageDraw.Draw(I);d.ellipse([60+k*4,120,460+k*4,520],fill='#12b012');d.ellipse([200+k*4,240,320+k*4,360],fill='#ffd500');d.rectangle([700,0,1032,700],fill='#eeeae4');d.text((730,40),'TEST IMAGE '+p[-18:],fill='black');o=io.BytesIO();I.save(o,'PNG');b=o.getvalue();ty='image/png'
    elif p=='/version':b=json.dumps({'version':VER,'latest':'9.9.9' if MODE=='stale' else VER,'newer':MODE=='stale','err':''}).encode()
    else:b=b''
    s.send_response(200);s.send_header('Content-Type',ty);s.send_header('Content-Length',str(len(b)));s.end_headers();s.wfile.write(b)
ThreadingHTTPServer(('127.0.0.1',int(sys.argv[2])),S).serve_forever()
