(function(){
'use strict';
var $=function(i){return document.getElementById(i)};
var BOOKS=[
 {id:1,t:'أساسيات الفسيولوجي',a:'د. أحمد',p:180,c:'linear-gradient(135deg,#0b6e6e,#0f9a8e)'},
 {id:2,t:'ملخص الكيمياء الحيوية',a:'د. أحمد',p:150,c:'linear-gradient(135deg,#8a4b1f,#c27a3e)'},
 {id:3,t:'مذكرة التشريح العملي',a:'د. أحمد',p:220,c:'linear-gradient(135deg,#b5502b,#e08a4f)'}
];
var LESSON=[
 'مقدمة: الجسم البشري منظومة متكاملة من الأجهزة التي تعمل معا للحفاظ على الاتزان الداخلي. في هذا الفصل نراجع المفاهيم الأساسية التي ستبني عليها باقي المادة.',
 'الخلية هي الوحدة الأساسية للحياة. تحيط بها غشاء بلازمي منتقي النفاذية ينظم دخول المواد وخروجها، وتحتوي على نواة وعضيات لكل منها وظيفة محددة.',
 'الاتزان الداخلي يعني ثبات الظروف الداخلية نسبيا مثل درجة الحرارة وتركيز السكر والأملاح. تعتمد آليات التنظيم على التغذية الراجعة السالبة في أغلب الحالات.',
 'الجهاز العصبي يستقبل المنبهات ويحللها ويصدر الاستجابة. تنتقل الإشارة عبر العصبونات كجهد فعل ثم تعبر المشابك بواسطة النواقل الكيميائية.',
 'ملخص الفصل: راجع التعريفات، ثم حل أسئلة نهاية الفصل. هذه صفحة تجريبية لعرض شكل الكتاب فقط، والمحتوى الحقيقي سيضعه الدكتور لاحقا.'
];
var user=null,owned={},cur=null,pageNo=0,hidden=false,blankUntil=0,tick=0,stamp='';

function show(v){['login','store','reader'].forEach(function(x){$('v-'+x).classList.toggle('hidden',x!==v)})}
function renderStore(){
 var g=$('store-grid'),l=$('lib-grid');g.innerHTML='';
 BOOKS.forEach(function(b){
  var d=document.createElement('div');d.className='book';
  d.innerHTML='<div class="cover" style="background:'+b.c+'">'+b.t+'</div><div class="info"><b>'+b.t+'</b><p>'+b.a+' · '+LESSON.length+' صفحات تجريبية</p><span class="price">'+b.p+' جنيه</span><br></div>';
  var btn=document.createElement('button');btn.className='btn';
  if(owned[b.id]){btn.textContent='افتح';btn.onclick=function(){openBook(b)}}
  else{btn.textContent='اشتري';btn.onclick=function(){buy(b)}}
  d.querySelector('.info').appendChild(btn);g.appendChild(d);
 });
 var any=false;[].slice.call(l.querySelectorAll('.book')).forEach(function(e){e.remove()});
 BOOKS.forEach(function(b){if(!owned[b.id])return;any=true;
  var d=document.createElement('div');d.className='book';
  d.innerHTML='<div class="cover" style="background:'+b.c+'">'+b.t+'</div><div class="info"><b>'+b.t+'</b><br></div>';
  var btn=document.createElement('button');btn.className='btn';btn.textContent='قراءة';btn.onclick=function(){openBook(b)};
  d.querySelector('.info').appendChild(btn);l.appendChild(d)});
 $('lib-empty').style.display=any?'none':'block';
}
var pending=null;
function buy(b){pending=b;$('m-title').textContent=b.t;$('m-price').textContent=b.p;$('modal').classList.remove('hidden')}
$('m-cancel').onclick=function(){$('modal').classList.add('hidden')};
$('m-pay').onclick=function(){owned[pending.id]=1;$('modal').classList.add('hidden');renderStore()};
$('btn-login').onclick=function(){
 var n=$('in-name').value.trim(),p=$('in-phone').value.trim();
 if(!n||!p)return;user={n:n,p:p};
 $('who').textContent=n+' · '+p;$('who').classList.remove('hidden');
 show('store');renderStore();
};
function openBook(b){cur=b;pageNo=0;stamp=new Date().toLocaleString('ar-EG');$('r-title').textContent=b.t;show('reader');draw();blankUntil=0;setStageOff(false)}
$('btn-back').onclick=function(){cur=null;show('store')};
$('btn-next').onclick=function(){if(pageNo<LESSON.length-1){pageNo++;draw()}};
$('btn-prev').onclick=function(){if(pageNo>0){pageNo--;draw()}};

/* ---- drawing: the page exists only as pixels on a canvas, never as text, <img> or PDF ---- */
function wrap(ctx,text,maxW){
 var words=text.split(' '),lines=[],line='';
 words.forEach(function(w){var t=line?line+' '+w:w;if(ctx.measureText(t).width>maxW&&line){lines.push(line);line=w}else line=t});
 if(line)lines.push(line);return lines;
}
function draw(){
 if(!cur)return;
 var c=$('page'),W=800,H=1100,r=Math.min(window.devicePixelRatio||1,2);
 c.width=W*r;c.height=H*r;var x=c.getContext('2d');x.scale(r,r);
 x.fillStyle='#fff';x.fillRect(0,0,W,H);
 x.direction='rtl';x.textAlign='right';
 x.fillStyle=cur.c.match(/#[0-9a-f]{6}/i)[0];x.fillRect(0,0,W,10);
 x.fillStyle='#14213d';x.font='700 34px Cairo,Tahoma,Arial,sans-serif';
 x.fillText(cur.t,W-60,100);
 x.font='400 22px Cairo,Tahoma,Arial,sans-serif';x.fillStyle='#6b7385';
 x.fillText('الفصل '+(pageNo+1)+' · '+cur.a,W-60,140);
 x.fillStyle='#14213d';x.font='400 28px Cairo,Tahoma,Arial,sans-serif';
 var y=220;
 wrap(x,LESSON[pageNo],W-120).forEach(function(l){x.fillText(l,W-60,y);y+=58});
 x.font='400 20px Cairo,Tahoma,Arial,sans-serif';x.fillStyle='#9aa1b2';x.textAlign='center';
 x.fillText('صفحة '+(pageNo+1)+' من '+LESSON.length,W/2,H-40);
 watermark(x,W,H);
 $('r-count').textContent=(pageNo+1)+' / '+LESSON.length;
 $('btn-prev').disabled=pageNo===0;$('btn-next').disabled=pageNo===LESSON.length-1;
}
/* watermark is baked into the pixels: name + phone + time, tiled, plus faint per-user dot pattern */
function watermark(x,W,H){
 var label=user.n+'  '+user.p+'  '+stamp;
 x.save();x.textAlign='center';x.direction='rtl';x.font='600 22px Cairo,Tahoma,Arial,sans-serif';
 x.fillStyle='rgba(20,33,61,0.10)';x.rotate(-0.5);
 for(var yy=-300;yy<H+400;yy+=140){for(var xx=-400;xx<W+500;xx+=360){x.fillText(label,xx+((yy/140)%2?180:0),yy)}}
 x.restore();
 var seed=0;for(var i=0;i<user.p.length;i++)seed=(seed*31+user.p.charCodeAt(i))>>>0;
 x.fillStyle='rgba(0,0,0,0.035)';
 for(var k=0;k<900;k++){seed=(seed*1664525+1013904223)>>>0;var px=seed%W;seed=(seed*1664525+1013904223)>>>0;x.fillRect(px,seed%H,2,2)}
}

/* ---- deterrents ---- */
function setStageOff(off,msg){
 $('stage').classList.toggle('off',off);
 if(msg)$('shield-msg').textContent=msg;
}
function blank(ms,msg){blankUntil=Date.now()+ms;setStageOff(true,msg||'تم إيقاف العرض مؤقتا')}
function focusOK(){return document.hasFocus()&&!document.hidden}
setInterval(function(){
 if(!cur)return;
 var now=Date.now();
 if(!focusOK()){setStageOff(true,'ارجع للصفحة للمتابعة');return}
 if(hidden){setStageOff(true,'حرّك الماوس على الكتاب للمتابعة');return}
 if(now<blankUntil){return}
 if(devtools()){setStageOff(true,'أغلق أدوات المطور للمتابعة');return}
 setStageOff(false);
},150);
document.addEventListener('visibilitychange',function(){if(document.hidden&&cur)blank(1500)});
window.addEventListener('blur',function(){if(cur)blank(1200)});
$('stage').addEventListener('mouseleave',function(e){if(cur&&matchMedia('(hover:hover)').matches)hidden=true});
$('stage').addEventListener('mousemove',function(){hidden=false});
document.addEventListener('mouseleave',function(){if(cur&&matchMedia('(hover:hover)').matches)hidden=true});
window.addEventListener('beforeprint',function(){if(cur){setStageOff(true);$('page').width=1;$('page').height=1}});
window.addEventListener('afterprint',function(){draw()});
function devtools(){
 var w=window.outerWidth-window.innerWidth>170,h=window.outerHeight-window.innerHeight>200;
 return (w||h)&&matchMedia('(hover:hover)').matches&&window.outerWidth>900;
}
function clearClip(){try{navigator.clipboard&&navigator.clipboard.writeText('الصفحة محمية')}catch(e){}}
document.addEventListener('keydown',function(e){
 var k=(e.key||'').toLowerCase(),m=e.ctrlKey||e.metaKey;
 var bad=(m&&['s','p','u','c','a','x','i','j','o'].indexOf(k)>-1)||k==='f12'||k==='printscreen'||k==='f11'||
  (m&&e.shiftKey&&['i','j','c','s','3','4','5','p'].indexOf(k)>-1)||(e.metaKey&&e.shiftKey)||(e.altKey&&k==='printscreen');
 if(bad){e.preventDefault();e.stopPropagation();if(cur){blank(2500,'تم منع هذا الاختصار');clearClip()}return false}
},true);
document.addEventListener('keyup',function(e){
 var k=(e.key||'').toLowerCase();
 if(k==='printscreen'||k==='meta'||(e.metaKey&&e.shiftKey)){if(cur){blank(3000,'تم منع لقطة الشاشة');clearClip()}}
},true);
document.addEventListener('keydown',function(e){if(!cur)return;if(e.key==='ArrowLeft')$('btn-next').click();if(e.key==='ArrowRight')$('btn-prev').click()});
['dragstart','copy','cut','selectstart','contextmenu'].forEach(function(t){document.addEventListener(t,function(e){e.preventDefault()},true)});
/* touch: block long-press save, pinch, and hide on app-switch/screen-record overlays where the browser reports it */
document.addEventListener('touchstart',function(e){if(e.touches.length>1)e.preventDefault()},{passive:false});
document.addEventListener('gesturestart',function(e){e.preventDefault()});
document.addEventListener('pagehide',function(){if(cur)setStageOff(true)});
/* keep frame: refuse to be embedded in another page */
if(window.top!==window.self){try{window.top.location=window.self.location}catch(e){document.body.innerHTML=''}}

var items=['الصفحة بتترسم كبكسلات على canvas: مفيش PDF ولا صور ولا نص في الصفحة',
 'علامة مائية باسم ورقم وتوقيت المشتري داخل الصورة نفسها',
 'منع كليك يمين والنسخ والسحب وتحديد النص',
 'منع Ctrl+S / P / U / C / A وF12 وPrintScreen',
 'الطباعة بتطلع صفحة فاضية',
 'الصفحة بتتخفي لما النافذة تفقد التركيز أو الماوس يطلع برا الكتاب',
 'كشف أدوات المطور المفتوحة بجانب الشاشة',
 'منع التضمين داخل صفحة أخرى'];
items.forEach(function(t){var li=document.createElement('li');li.textContent=t;$('prot').appendChild(li)});
show('login');
})();
