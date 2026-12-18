<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common_style.jsp" %>
<style>
*{box-sizing:border-box;margin:0;padding:0}
/* 글꼴은 전부 맑은 고딕 (IP · 수치의 고정폭 글꼴도 맑은 고딕으로) */
body,body *{font-family:'Malgun Gothic','맑은 고딕',sans-serif !important;}

/* 기본 5열 (13대 → 5 · 5 · 3), 화면이 좁아지면 열 수를 줄임 */
.equip-grid{display:grid;grid-template-columns:repeat(5,minmax(0,1fr));gap:10px;}
.page-header{flex-wrap:wrap;gap:8px;}
/* 한 화면에 맞춤 — 페이지 스크롤 없이 카드가 남은 높이를 균등하게 나눠 가짐 */
.page-wrap{display:flex;flex-direction:column;overflow:hidden;height:100vh;height:100dvh;}
.page-header{flex:0 0 auto;margin-bottom:14px;}
.equip-grid{flex:1 1 auto;min-height:0;grid-auto-rows:minmax(0,1fr);}
/* 글씨 · 여백은 화면 높이에 비례(clamp)해서 커지고 줄어듦 — 최소 11~12px 아래로는 내려가지 않음 */
@media (max-height:760px){
  .page-wrap{padding:12px 16px;}
  .page-header{margin-bottom:8px;}
  .eq-type{display:none;} /* 아주 낮은 화면에서만 타입 줄 · 이력 제목 생략 */
  .eq-hist-lbl{display:none;}
  .equip-grid .equip-card{padding:8px 12px;gap:4px;}
  .equip-grid .eq-ip-block{padding:4px 10px;}
  .equip-grid .eq-meter{padding:5px 8px;}
}
/* 폭이 아주 좁은 화면은 카드가 한 화면에 안 들어가므로 스크롤 허용 */
@media (max-width:700px){
  .page-wrap{overflow-y:auto;}
  .equip-grid{flex:0 0 auto;grid-auto-rows:auto;}
  .equip-card{gap:12px;}
}
@media (max-width:1280px){.equip-grid{grid-template-columns:repeat(4,minmax(0,1fr));}}
@media (max-width:1000px){.equip-grid{grid-template-columns:repeat(3,minmax(0,1fr));}}
@media (max-width:700px){
  .equip-grid{grid-template-columns:repeat(2,minmax(0,1fr));gap:8px;}
  .eq-ip-addr{font-size:12px;}
}
@media (max-width:420px){
  .equip-grid{grid-template-columns:1fr;}
}

/* 카드 */
.equip-card{
  background:var(--white);border:1px solid var(--border);border-left:3px solid var(--border);
  padding:clamp(10px,2vh,20px) 16px clamp(10px,1.8vh,18px);position:relative;overflow:hidden;min-height:0;
  display:flex;flex-direction:column;justify-content:space-between;gap:clamp(4px,.8vh,8px);
  transition:box-shadow .2s;cursor:default;
  animation:fadeUp .4s ease both;
}
.equip-card:hover{box-shadow:0 4px 16px rgba(0,0,0,.07);}

/* 테두리는 상태와 관계없이 회색 — 상태는 배지 · 수치 · 막대 색으로만 구분 */
.equip-card.status-ok,.equip-card.status-warn,.equip-card.status-alarm,.equip-card.status-off{border-color:#c7cdd4;border-left-color:#c7cdd4;}

/* 카드 진입 애니메이션 */
@keyframes fadeUp{from{opacity:0;transform:translateY(10px)}to{opacity:1;transform:translateY(0)}}
.equip-card:nth-child(1){animation-delay:.03s}.equip-card:nth-child(2){animation-delay:.06s}
.equip-card:nth-child(3){animation-delay:.09s}.equip-card:nth-child(4){animation-delay:.12s}
.equip-card:nth-child(5){animation-delay:.15s}.equip-card:nth-child(6){animation-delay:.18s}
.equip-card:nth-child(7){animation-delay:.21s}.equip-card:nth-child(8){animation-delay:.24s}
.equip-card:nth-child(9){animation-delay:.27s}.equip-card:nth-child(10){animation-delay:.30s}
.equip-card:nth-child(11){animation-delay:.33s}.equip-card:nth-child(12){animation-delay:.36s}
.equip-card:nth-child(13){animation-delay:.39s}

/* 상단 행: 배지 (설비 ID는 표시하지 않음, 장비명으로 충분) */
.eq-row1{display:flex;align-items:center;justify-content:space-between;gap:8px;margin-bottom:2px;}

/* 상태 배지 — 글자색 + 옅은 테두리(바탕색 없음) */
.eq-badge{
  display:inline-flex;align-items:center;flex-shrink:0;
  padding:3px 8px;font-size:11px;font-weight:700;border:1px solid #c7cdd4;letter-spacing:.3px;
}
.eq-badge-ok    {color:#1d2733;}
.eq-badge-ok::before{content:'';width:7px;height:7px;margin-right:6px;background:#22c55e;}
.eq-badge-warn  {color:#b45309;}
.eq-badge-alarm {color:#b91c1c;}
.eq-badge-off   {color:#9ca3af;}

/* 장비명 + 타입 */
.eq-name{font-size:clamp(13px,1.7vh,16px);font-weight:700;color:var(--text);white-space:nowrap;overflow:hidden;text-overflow:ellipsis;min-width:0;flex:1;}
.eq-type{font-size:clamp(11px,1.25vh,12px);color:#374151;font-weight:500;margin-top:2px;letter-spacing:.3px;}

/* IP 블록 */
.eq-ip-block{
  display:flex;align-items:center;gap:5px;
  background:var(--bg);padding:clamp(6px,1.1vh,11px) 12px;
  border:1px solid var(--border);
}
.eq-ip-addr{font-size:clamp(12px,1.5vh,14px);font-weight:700;color:var(--text);font-family:'Consolas','Courier New',monospace;letter-spacing:.3px;}
.eq-ip-port{font-size:clamp(11px,1.25vh,12px);color:#374151;font-family:monospace;font-weight:600;}
/* 미터 2칸 */
.eq-meters{display:grid;grid-template-columns:1fr 1fr;gap:7px;}
.eq-meter{background:var(--bg);padding:clamp(6px,1.1vh,11px) 10px;border:1px solid var(--border);}
.eq-meter-val{font-size:clamp(12px,1.45vh,14px);font-weight:700;font-family:monospace;line-height:1;}
.eq-meter-lbl{font-size:11px;color:#374151;font-weight:600;margin-top:clamp(2px,.4vh,4px);letter-spacing:.3px;text-transform:uppercase;}
.eq-meter-bar{height:4px;background:var(--border);margin-top:clamp(4px,.7vh,7px);overflow:hidden;}
.eq-meter-fill{height:100%;transition:width 1s ease;}

/* 폴링 히스토리 */
.eq-hist-lbl{font-size:11px;color:#374151;font-weight:600;letter-spacing:.3px;text-transform:uppercase;margin-bottom:clamp(3px,.6vh,6px);}
.eq-hist{display:flex;gap:2px;}
.eq-hb{flex:1;height:clamp(7px,1vh,10px);}
/* 폴링이 돌고 있다는 표시 — 가장 최근 칸만 아주 천천히 옅어졌다 돌아온다 */
.eq-hb:last-child{animation:histlast 3s ease-in-out infinite;}
@keyframes histlast{0%,100%{opacity:1}50%{opacity:.55}}
@media (prefers-reduced-motion:reduce){.eq-hb:last-child{animation:none}}

/* 오류 메시지 */
.eq-err{
  flex:1;min-width:0;margin-left:10px;text-align:right;
  font-weight:600;color:#b91c1c;
  white-space:nowrap;overflow:hidden;text-overflow:ellipsis;
}

/* 카드 푸터 */
.eq-foot{
  display:flex;align-items:center;justify-content:space-between;
  padding-top:clamp(6px,1.1vh,11px);border-top:1px solid var(--border);
  font-size:11px;color:#374151;
}

/* 상태 바 — LIVE + 최종 갱신을 한 덩어리로 묶어 우측 영역 정리 */
.status-bar{
  display:flex;align-items:center;gap:10px;
  padding:6px 12px;background:var(--white);border:1px solid var(--border);
}
.status-bar-sep{width:1px;align-self:stretch;background:var(--border);}
.live-badge{display:inline-flex;align-items:center;gap:6px;}
.live-dot{width:6px;height:6px;background:#16a34a;animation:livepulse 1.5s ease-in-out infinite;}
@keyframes livepulse{0%,100%{opacity:1}50%{opacity:.3}}
.live-text{font-size:10px;color:var(--text);font-weight:700;letter-spacing:.6px;}
.update-text{font-size:11px;color:var(--muted);}

.err-card{grid-column:1/-1;text-align:center;padding:60px;color:#374151;font-size:13px;}
</style>
<body>
<div class="page-wrap">
  <div class="page-header">
    <div class="page-title">통신 모니터링</div>
    <div style="display:flex;gap:8px;align-items:center">
      <div class="status-bar">
        <div class="live-badge">
          <div class="live-dot"></div>
          <span class="live-text">LIVE</span>
        </div>
        <div class="status-bar-sep"></div>
        <span class="update-text" id="lastUpdate"></span>
      </div>
    </div>
  </div>

  <div class="equip-grid" id="equipGrid">
    <div class="err-card">PLC 목록을 불러오는 중…</div>
  </div>
</div>

<script>
var base      = '${pageContext.request.contextPath}';
var plcList   = [];
var plcState  = {};
var uptimeBuf = {};
var rttBuf    = {};

var STATUS_LABEL = { ok:'정상', warn:'경고', alarm:'오류', off:'오프라인' };
/* 정상(ok)은 초록 포인트, 문제가 있는 설비는 주황 · 빨강 */
var STATUS_COLOR = { ok:'#16a34a', warn:'#d97706', alarm:'#dc2626', off:'#9ca3af' };

function esc(s){ return String(s||'').replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;'); }
function fmtTime(d){ return [d.getHours(),d.getMinutes(),d.getSeconds()].map(function(n){return String(n).padStart(2,'0');}).join(':'); }

function fetchList(){
  return fetch(base+'/plc/dblist')
    .then(function(r){ return r.json(); })
    .then(function(d){ if(d && d.data) plcList = d.data; })
    .catch(function(){ plcList = []; });
}

function pollAll(){
  if(!plcList.length) return Promise.resolve();
  var csBase = 'http://'+location.hostname+':5050';
  var t0 = Date.now();
  return fetch(csBase+'/api/plc/status-all')
    .then(function(r){ return r.json(); })
    .then(function(statuses){
      var rtt = Date.now()-t0;
      var idMap = {};
      (statuses||[]).forEach(function(s){ idMap[s.id]=s; });
      plcList.forEach(function(plc){
        var id = plc.plcId || plc.plc_id || plc.id;
        if(!uptimeBuf[id]) uptimeBuf[id]=[];
        if(!rttBuf[id])    rttBuf[id]=[];
        var s = idMap[id];
        if(s && s.ok){
          uptimeBuf[id].push(1);
          rttBuf[id].push(rtt);
          plcState[id]={status:'ok',lastOk:new Date(),error:'',rtt:rtt};
        } else {
          uptimeBuf[id].push(0);
          plcState[id]={status:'alarm',lastOk:(plcState[id]||{}).lastOk||null,
                        error:(s&&s.message)||'통신 없음',rtt:null};
        }
        if(uptimeBuf[id].length>20) uptimeBuf[id].shift();
        if(rttBuf[id].length>20)    rttBuf[id].shift();
      });
      renderGrid();
    })
    .catch(function(){
      plcList.forEach(function(plc){
        var id=plc.plcId||plc.plc_id||plc.id;
        if(!uptimeBuf[id]) uptimeBuf[id]=[];
        uptimeBuf[id].push(0);
        if(uptimeBuf[id].length>20) uptimeBuf[id].shift();
        plcState[id]={status:'off',lastOk:(plcState[id]||{}).lastOk||null,
                      error:'C# API 연결 실패',rtt:null};
      });
      renderGrid();
    });
}

function renderGrid(){
  if(!plcList.length){
    document.getElementById('equipGrid').innerHTML='<div class="err-card">등록된 PLC가 없습니다.</div>';
    return;
  }

  var html='';

  plcList.forEach(function(plc){
    var id    = plc.plcId || plc.plc_id || plc.id;
    var label = plc.label || id;
    var ip    = plc.ip   || '–';
    var port  = plc.port || 502;
    var ptypeDisplay = (plc.plcType||'').replace(/_/g,' ');

    var st = plcState[id] || {status:'off',error:'폴링 대기',rtt:null};
    var s  = (st.status in STATUS_LABEL) ? st.status : 'off';

    var color = STATUS_COLOR[s];

    var ubuf   = uptimeBuf[id] || [];
    var uptime = ubuf.length ? ubuf.reduce(function(a,b){return a+b;},0)/ubuf.length*100 : 0;

    var rtt      = st.rtt;
    var rttColor = !rtt ? '#9ca3af' : rtt<100 ? '#16a34a' : rtt<300 ? '#d97706' : '#dc2626';
    var INK = '#1d2733'; 
    var rttText  = INK; /* 응답시간 · 가용률 글씨는 상태와 관계없이 검정 — 상태는 막대 색으로 */
    var upText   = INK;
    var rttPct   = !rtt ? 0 : Math.min(rtt/300*100,100).toFixed(1);
    var rttLabel = rtt!=null ? rtt+'ms' : '–';

    var histHtml='';
    if(ubuf.length){
      ubuf.forEach(function(v){
        histHtml+='<div class="eq-hb" style="background:'+(v ? '#4ade80' : '#f87171')+'" title="'+(v?'성공':'실패')+'"></div>';
      });
    } else {
      histHtml='<span style="font-size:9px;color:#374151">대기 중…</span>';
    }

    var lastStr = st.lastOk ? fmtTime(st.lastOk) : '–';
    var errStr  = (s!=='ok' && st.error) ? esc(st.error) : '';

    html +=
      '<div class="equip-card status-'+s+'">'

      /* 배지 */
      +'<div class="eq-top"><div class="eq-row1">'
      +'<div class="eq-name" title="'+esc(label)+'">'+esc(label)+'</div>'
      +'<span class="eq-badge eq-badge-'+s+'">'+STATUS_LABEL[s]+'</span></div>'

      /* 장비명 */
      +'<div class="eq-type">'+esc(ptypeDisplay)+'</div></div>'

      /* IP */
      +'<div class="eq-ip-block">'
      +'<span class="eq-ip-addr">'+esc(ip)+'</span>'
      +'<span class="eq-ip-port">:'+esc(String(port))+'</span>'      +'</div>'

      /* RTT + 가용률 미터 */
      +'<div class="eq-meters">'
      +'<div class="eq-meter">'
      +'<div class="eq-meter-val" style="color:'+rttText+'">'+rttLabel+'</div>'
      +'<div class="eq-meter-lbl">응답시간</div>'
      +'<div class="eq-meter-bar"><div class="eq-meter-fill" style="width:'+rttPct+'%;background:'+rttColor+'"></div></div>'
      +'</div>'
      +'<div class="eq-meter">'
      +'<div class="eq-meter-val" style="color:'+upText+'">'+(ubuf.length ? uptime.toFixed(1)+'%' : '–')+'</div>'
      +'<div class="eq-meter-lbl">가용률</div>'
      +'<div class="eq-meter-bar"><div class="eq-meter-fill" style="width:'+(ubuf.length?uptime:0)+'%;background:'+color+'"></div></div>'
      +'</div></div>'

      /* 히스토리 */
      +'<div class="eq-hist-grp"><div class="eq-hist-lbl">폴링 이력 (최근 '+ubuf.length+'회)</div>'
      +'<div class="eq-hist">'+histHtml+'</div>'

      /* 오류 */
      +'</div>'

      /* 푸터 */
      +'<div class="eq-foot">'
      +'<span style="white-space:nowrap">마지막 성공 '+lastStr+'</span>'
      +(errStr ? '<span class="eq-err" title="'+errStr+'">'+errStr+'</span>' : '')
      +'</div></div>';
  });

  document.getElementById('equipGrid').innerHTML = html;
  document.getElementById('lastUpdate').textContent = '최종 갱신 '+fmtTime(new Date());
}

var refreshTimer = null;
function doRefresh(){
  clearTimeout(refreshTimer);
  pollAll().then(function(){ refreshTimer = setTimeout(doRefresh, 60000); });
}

fetchList().then(function(){
  renderGrid();
  return pollAll();
}).then(function(){
  refreshTimer = setTimeout(doRefresh, 60000);
});
</script>
</body>
</html>
