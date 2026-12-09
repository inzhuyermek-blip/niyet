[Uploading index (1).html…]()
<!DOCTYPE html>
<html lang="ru">
<head>
<meta charset="utf-8">
<title>Чек-лист на Раджаб 1448</title>
<meta name="viewport" content="width=device-width, initial-scale=1">
<style>
:root{--bg:#f7f5ef;--card:#fff;--text:#1f2a24;--muted:#6b756e;--accent:#1f7a5a;--line:#e1ded3;--hl:#e7f4ee}
@media (prefers-color-scheme:dark){:root{--bg:#121815;--card:#1b2420;--text:#e8eee9;--muted:#9aa89f;--accent:#4cc79a;--line:#2c3832;--hl:#1d3329}}
body{margin:0;background:var(--bg);color:var(--text);font:16px/1.45 system-ui,-apple-system,"Segoe UI",Roboto,sans-serif}
main{max-width:640px;margin:0 auto;padding:20px 16px 40px}
h1{font-size:1.5rem;margin:0 0 4px}h2{font-size:1.05rem;margin:0 0 10px}
.sub{color:var(--muted);margin:0 0 16px;font-size:.92rem}
.card{background:var(--card);border:1px solid var(--line);border-radius:12px;padding:12px 14px;margin-bottom:16px}
.bar{height:8px;background:var(--line);border-radius:8px;overflow:hidden;margin-top:6px}
.bar i{display:block;height:100%;width:0;background:var(--accent);transition:width .25s}
.grid{display:grid;grid-template-columns:repeat(3,1fr);gap:8px;text-align:center;margin-bottom:12px}
.grid b{display:block;font-size:1.4rem;color:var(--accent)}.grid span{font-size:.8rem;color:var(--muted)}
.row{margin:8px 0;font-size:.9rem}.row div:first-child{display:flex;justify-content:space-between}
details{background:var(--card);border:1px solid var(--line);border-radius:12px;margin-bottom:8px}
details.today{border-color:var(--accent);background:var(--hl)}
summary{cursor:pointer;padding:12px 14px;display:flex;justify-content:space-between;gap:8px;list-style:none;font-weight:600}
summary::-webkit-details-marker{display:none}
summary small{color:var(--muted);font-weight:400;white-space:nowrap}
.tag{color:var(--accent);font-size:.8rem}
ul{list-style:none;margin:0;padding:0 14px 12px}li{padding:6px 0}
label{display:flex;gap:10px;align-items:flex-start;cursor:pointer}
input{width:20px;height:20px;margin-top:2px;accent-color:var(--accent);flex:none}
input:checked+span{color:var(--muted);text-decoration:line-through}
button{background:none;border:1px solid var(--line);color:var(--muted);border-radius:8px;padding:6px 10px;font:inherit;font-size:.85rem;cursor:pointer;margin:8px 6px 0 0}
.note{color:var(--muted);font-size:.85rem;margin-top:18px}
</style>
</head>
<body>
<main>
<h1>Раджаб 1448: чек-лист</h1>
<p class="sub">10 декабря 2026 – 8 января 2027 · 30 дней</p>

<div class="card">
  <h2>Анализ</h2>
  <div class="grid">
    <div><b id="sPct">0%</b><span>выполнено</span></div>
    <div><b id="sFull">0</b><span>полных дней</span></div>
    <div><b id="sStreak">0</b><span>дней подряд</span></div>
  </div>
  <div class="bar"><i id="pbar"></i></div>
  <div id="ptext" class="sub" style="margin-top:6px"></div>
  <div id="rates"></div>
  <div id="fastStat" class="sub"></div>
</div>

<div id="days"></div>
<button id="exp">Скачать прогресс</button><button id="imp">Загрузить прогресс</button><button id="reset">Сбросить</button>
<input type="file" id="file" accept=".json" hidden>
<p class="note">Прогресс хранится в браузере на этом устройстве. Чтобы перенести его на другое, скачайте файл и загрузите там. Даты примерные: начало месяца зависит от наблюдения луны. Задания добровольные, подбирайте посильное.</p>
</main>
<script>
var KEY="rajab1448";
var core=["Коран: одна страница (утром)","Утренние азкары","Истигфар — 100 раз","Выучить три имени Аллаха","Садака","Дуа","Чтение книги — 20 минут","Вечерние азкары","Тахаджуд"];
var months=["декабря","января"],wd=["вс","пн","вт","ср","чт","пт","сб"];
var st={};try{st=JSON.parse(localStorage.getItem(KEY)||"{}")}catch(e){}
function save(){try{localStorage.setItem(KEY,JSON.stringify(st))}catch(e){}}
var start=new Date(2026,11,10),now=new Date();now.setHours(0,0,0,0);
var rawToday=Math.round((now-start)/864e5)+1;
var elapsed=Math.max(0,Math.min(30,rawToday));
var todayN=Math.min(Math.max(rawToday,1),30);
var fastDays=[];
var box=document.getElementById("days");

for(var n=1;n<=30;n++){
  var d=new Date(2026,11,9+n),g=d.getDay(),tasks=[],tag="";
  if(n>=13&&n<=15){tasks.push({k:n+"-f",t:"Белый день: добровольный пост (по желанию)"});tag="белый день";fastDays.push(n)}
  else if(g==1||g==4){tasks.push({k:n+"-f",t:"Добровольный пост (по желанию)"});tag="пост";fastDays.push(n)}
  core.forEach(function(t,i){tasks.push({k:n+"-c"+i,t:t})});
  var det=document.createElement("details");
  if(n==todayN&&rawToday>=1&&rawToday<=30){det.className="today";det.open=true}
  var s=document.createElement("summary");
  s.innerHTML="<span>День "+n+(tag?' <span class="tag">· '+tag+"</span>":"")+"</span><small>"+wd[g]+", "+d.getDate()+" "+months[d.getMonth()?1:0]+"</small>";
  det.appendChild(s);
  var ul=document.createElement("ul");
  tasks.forEach(function(tk){
    var li=document.createElement("li"),lb=document.createElement("label"),cb=document.createElement("input");
    cb.type="checkbox";cb.checked=!!st[tk.k];cb.dataset.k=tk.k;
    cb.onchange=function(){if(cb.checked)st[tk.k]=1;else delete st[tk.k];save();upd()};
    var sp=document.createElement("span");sp.textContent=tk.t;
    lb.appendChild(cb);lb.appendChild(sp);li.appendChild(lb);ul.appendChild(li)});
  det.appendChild(ul);box.appendChild(det);
}

function dayFull(n){for(var i=0;i<core.length;i++)if(!st[n+"-c"+i])return false;return true}

function upd(){
  var possible=elapsed*core.length,done=0,full=0,perTask=core.map(function(){return 0});
  for(var n=1;n<=elapsed;n++){
    core.forEach(function(_,i){if(st[n+"-c"+i]){done++;perTask[i]++}});
    if(dayFull(n))full++;
  }
  var pct=possible?Math.round(done/possible*100):0;
  var streak=0,from=elapsed;
  if(from>=1&&!dayFull(from))from--;
  for(var n=from;n>=1&&dayFull(n);n--)streak++;
  document.getElementById("sPct").textContent=pct+"%";
  document.getElementById("sFull").textContent=full;
  document.getElementById("sStreak").textContent=streak;
  document.getElementById("pbar").style.width=pct+"%";
  document.getElementById("ptext").textContent=elapsed?("Прошло дней: "+elapsed+" из 30 · отмечено "+done+" из "+possible):"Месяц ещё не начался";
  var order=core.map(function(t,i){return {t:t,r:elapsed?Math.round(perTask[i]/elapsed*100):0}}).sort(function(a,b){return b.r-a.r});
  var h="";order.forEach(function(o){h+='<div class="row"><div><span>'+o.t+'</span><span>'+o.r+'%</span></div><div class="bar"><i style="width:'+o.r+'%"></i></div></div>'});
  document.getElementById("rates").innerHTML=h;
  var fe=fastDays.filter(function(n){return n<=elapsed}),fd=fe.filter(function(n){return st[n+"-f"]}).length;
  document.getElementById("fastStat").textContent=fe.length?("Постов по желанию: "+fd+" из "+fe.length+" возможных"):"";
}

document.getElementById("reset").onclick=function(){
  if(!confirm("Сбросить весь прогресс?"))return;
  st={};save();
  var a=document.querySelectorAll("#days input");for(var i=0;i<a.length;i++)a[i].checked=false;upd();
};
document.getElementById("exp").onclick=function(){
  var b=new Blob([JSON.stringify(st)],{type:"application/json"}),a=document.createElement("a");
  a.href=URL.createObjectURL(b);a.download="rajab1448-progress.json";a.click();
};
document.getElementById("imp").onclick=function(){document.getElementById("file").click()};
document.getElementById("file").onchange=function(e){
  var f=e.target.files[0];if(!f)return;
  var r=new FileReader();
  r.onload=function(){
    try{st=JSON.parse(r.result);save();
      var a=document.querySelectorAll("#days input");for(var i=0;i<a.length;i++)a[i].checked=!!st[a[i].dataset.k];upd();
    }catch(x){alert("Не удалось прочитать файл")}
  };
  r.readAsText(f);
};
upd();
</script>
</body>
</html>
