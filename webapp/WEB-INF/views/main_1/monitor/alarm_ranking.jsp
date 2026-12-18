<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common_style.jsp" %>
<style>/* 무채색 통일 — 이 화면의 강조색(파랑)을 진회색으로, 바깥 바탕을 공통 회색으로 */
:root{--primary:#343b45;--primary-d:#1d2530;--primary-l:#f1f3f5;--primary-m:#c7cdd4}
html,body{background:#f3f4f6}</style>
<style>
/* ══ 알람 랭킹 ══
   YM 프론트(1028_YM_START)의 경보랭킹(분석) 화면을 따른다.
   "무엇이 자주 · 오래 문제인가"를 보는 화면 — 위: 조회 줄, 아래 2×2
     ① 발생 추이   ② 설비별(건수·증감·평균 조치·미해제 + 설비별 작은 추이)
     ③ 메시지 × 설비 교차표   ④ 먼저 손볼 알람(자주 · 오래)
   흰 칸 위에 선과 글씨, 막대는 회색 한 톤. 색은 쓰지 않고 굵기 · 진하기로만 구분한다. */
.ar-page {
  --ar-ink: #1d2733;
  --ar-sub: #4d5966;
  --ar-faint: #5a6572;
  --ar-frame: #c7cdd4;
  --ar-line: #d9dee3;
  --ar-head: #e9edf1;
  --ar-bar: #5f6a76;
  --ar-bar-soft: #b9c1ca;
  --ar-lift: 0 1px 2px rgba(20, 28, 38, .06), 0 2px 6px rgba(20, 28, 38, .04);

  height: 100vh; display: flex; flex-direction: column; gap: 10px;
  padding: 20px 24px 24px; overflow: hidden;
  background: #f3f4f6; color: var(--ar-ink);
  font-variant-numeric: tabular-nums;
}
.ar-page *, .ar-page *::before, .ar-page *::after { box-sizing: border-box; }

/* ── 조회 줄 ── */
.ar-top { flex-shrink: 0; display: flex; flex-wrap: wrap; align-items: center; gap: 8px; }
.ar-top.tb-card { padding: 10px 12px; }
.ar-title { margin: 0 4px 0 0; font-size: 18px; font-weight: 700; letter-spacing: .02em; line-height: 1.3; }
.ar-top-gap { flex: 1; }
.ar-last { font-size: 12px; color: var(--ar-faint); }
.ar-field {
  height: 32px; padding: 0 10px; border: 1px solid var(--ar-frame); border-radius: 2px;
  background: #fff; color: var(--ar-ink); font-family: inherit; font-size: 13px; outline: none;
}
.ar-field:focus { border-color: var(--ar-ink); }
.ar-date { width: 140px; }
.ar-sel  { min-width: 110px; }
.ar-tilde { font-size: 12px; color: var(--ar-faint); }
.ar-btn {
  height: 32px; padding: 0 14px; border: 1px solid var(--ar-frame); border-radius: 2px;
  background: #fff; color: var(--ar-ink); font-family: inherit; font-size: 13px; font-weight: 600; cursor: pointer;
}
.ar-btn:hover:not(:disabled) { background: #f1f3f5; }
.ar-btn:disabled { color: var(--ar-faint); cursor: default; }
.ar-btn:focus-visible, .ar-seg button:focus-visible { outline: 2px solid var(--ar-ink); outline-offset: 1px; }

.ar-seg { display: inline-flex; border: 1px solid var(--ar-frame); border-radius: 2px; background: #fff; }
.ar-seg button { height: 30px; padding: 0 14px; border: 0; background: none; font: inherit; font-size: 13px; color: var(--ar-sub); cursor: pointer; }
.ar-seg button + button { border-left: 1px solid var(--ar-frame); }
.ar-seg button:hover { color: var(--ar-ink); }
.ar-seg button.is-on { background: #343b45; color: #fff; }
.ar-seg.is-sm button { height: 26px; padding: 0 10px; font-size: 12px; }

/* ── 2×2 ── */
.ar-grid {
  flex: 1; min-height: 0; display: grid;
  grid-template-columns: minmax(0, 1.1fr) minmax(0, 1fr);
  grid-template-rows: minmax(0, 1fr) minmax(0, 1fr); gap: 10px;
}
.ar-card {
  min-width: 0; min-height: 0; display: flex; flex-direction: column;
  border: 1px solid var(--ar-frame); border-radius: 2px; background: #fff; box-shadow: var(--ar-lift);
}
.ar-card-head { flex-shrink: 0; display: flex; align-items: center; gap: 10px; min-height: 42px; padding: 6px 14px; border-bottom: 1px solid var(--ar-line); }
.ar-card-head h3 { margin: 0; font-size: 14px; font-weight: 600; white-space: nowrap; }
.ar-card-meta { flex: 1; min-width: 0; overflow: hidden; font-size: 12px; color: var(--ar-faint); text-overflow: ellipsis; white-space: nowrap; }

/* ① 막대 그래프 — 이번 기간 막대 + 지난 기간 점선 */
.ar-chart { flex: 1; min-height: 0; display: flex; gap: 6px; padding: 12px 14px 4px; }
.ar-yaxis { position: relative; flex-shrink: 0; margin-bottom: 20px; font-size: 12px; color: var(--ar-faint); }
.ar-yaxis span { position: absolute; right: 0; transform: translateY(50%); line-height: 1; }
.ar-plot { flex: 1; min-width: 0; display: flex; flex-direction: column; }
.ar-bars {
  flex: 1; min-height: 0; display: flex; align-items: flex-end; gap: 2px;
  border-bottom: 1px solid var(--ar-frame);
  background: linear-gradient(to bottom, var(--ar-line) 1px, transparent 1px) 0 0 / 100% var(--grid, 50%);
}
.ar-bar { position: relative; flex: 1; min-width: 2px; height: 100%; }
.ar-bar::before { content: ''; position: absolute; left: 12%; right: 12%; bottom: 0; height: var(--h); background: var(--ar-bar-soft); }
.ar-bar.is-peak::before { background: var(--ar-bar); }
.ar-bar:hover::before { background: #343b45; }
.ar-prev { position: absolute; left: 0; right: 0; bottom: var(--p); border-top: 1.5px dashed var(--ar-sub); pointer-events: none; }
.ar-xaxis { flex-shrink: 0; display: flex; gap: 2px; height: 20px; padding-top: 4px; }
.ar-xaxis span { flex: 1; min-width: 2px; overflow: visible; font-size: 12px; text-align: center; white-space: nowrap; color: var(--ar-faint); }
.ar-legend { flex-shrink: 0; display: flex; align-items: center; gap: 6px; margin: 0; padding: 4px 14px 10px; font-size: 12px; color: var(--ar-faint); }
.ar-key { display: inline-block; width: 14px; }
.ar-key.is-bar { height: 8px; background: var(--ar-bar-soft); }
.ar-key.is-prev { margin-left: 10px; border-top: 1.5px dashed var(--ar-sub); }

/* ②③④ 표 — 칸 선 · 회색 머리 */
.ar-scroll { flex: 1; min-height: 0; overflow: auto; scrollbar-width: thin; scrollbar-color: #c3c9d0 transparent; }
.ar-table { width: 100%; table-layout: fixed; border-collapse: collapse; font-size: 13px; }
.ar-table th {
  position: sticky; top: 0; z-index: 1; height: 32px; padding: 0 10px;
  border-bottom: 1px solid #b3bcc6; background: var(--ar-head);
  font-size: 12px; font-weight: 500; text-align: center; color: var(--ar-ink); white-space: nowrap;
}
.ar-table th + th { border-left: 1px solid var(--ar-line); }
.ar-table td { height: 34px; padding: 0 10px; border-bottom: 1px solid var(--ar-line); overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.ar-table td + td { border-left: 1px solid var(--ar-line); }
.ar-table .is-c { text-align: center; }
.ar-table .is-r { text-align: right; }
.ar-table .is-strong { font-weight: 600; }
.ar-table .is-sub { color: var(--ar-faint); }
.ar-table tr.is-link { cursor: pointer; }
.ar-table tr.is-link:hover td, .ar-table td.is-link:hover { background: #f1f3f5; }
.ar-table tr.is-sel td { background: #eef1f4; }
.ar-table td.is-link { cursor: pointer; }
.ar-empty { height: 80px !important; text-align: center; color: var(--ar-faint); }
.ar-hbar { display: block; height: 8px; background: #f1f3f5; }
.ar-hbar i { display: block; height: 100%; background: var(--ar-bar); }

/* ③ 교차표 — 0은 흐린 점, 가장 많은 칸만 굵게. 열이 12개라 머리 글자 · 여백을 줄인다 */
.ar-mx .ar-mx-c-msg { width: 30%; }
.ar-mx th { padding: 0 2px; font-size: 11.5px; }
.ar-mx td { padding: 0 4px; }
.ar-mx td.is-zero { color: #c7cdd4; }
.ar-mx td.is-max { font-weight: 700; box-shadow: inset 0 0 0 1.5px #343b45; }
.ar-mx td.ar-mx-msg { padding: 0 10px; text-align: left; }

/* ④ 먼저 손볼 알람 */
.ar-fix-msg small { margin-left: 8px; font-size: 12px; font-weight: 600; color: var(--ar-sub); }
.ar-loading { position: fixed; top: 6px; right: 14px; font-size: 12px; color: var(--ar-faint); display: none; }
.ar-loading.on { display: block; }

/* ② 설비별 발생 — 표 아래 남는 칸에 설비마다 작은 추이(같은 눈금) */
.ar-fold .ar-scroll { flex: 0 1 auto; }
.ar-fold-chart { flex: 1 1 0; min-height: 0; overflow: hidden; container-type: size; }
.ar-fold-inner { height: 100%; display: flex; flex-direction: column; padding: 8px 14px; border-top: 1px solid var(--ar-line); }
/* 표가 칸을 거의 다 쓰면(남는 높이가 작으면) 그래프는 숨긴다 */
@container (max-height: 110px) { .ar-fold-inner { display: none; } }
.ar-fold-cap { flex-shrink: 0; font-size: 12px; color: var(--ar-sub); }
.ar-fold-cap small { margin-left: 8px; font-size: 11.5px; color: var(--ar-faint); }
.ar-sm { flex: 1; min-height: 0; display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); grid-auto-rows: minmax(0, 1fr); gap: 8px 16px; padding-top: 6px; }
.ar-sm-cell { display: flex; flex-direction: column; min-width: 0; min-height: 0; border-top: 1px solid var(--ar-line); cursor: pointer; }
.ar-sm-head { flex-shrink: 0; display: flex; align-items: baseline; justify-content: space-between; gap: 6px; padding: 3px 0 2px; overflow: hidden; font-size: 11.5px; color: var(--ar-sub); white-space: nowrap; }
.ar-sm-head b { font-size: 12px; font-weight: 600; color: var(--ar-ink); }
.ar-sm-cell:hover .ar-sm-head b { text-decoration: underline; text-underline-offset: 2px; }
.ar-sm-plot { position: relative; flex: 1; min-height: 16px; border-bottom: 1px solid var(--ar-frame); }
.ar-sm-plot svg { position: absolute; inset: 0; width: 100%; height: 100%; overflow: visible; }
.ar-sm-plot polygon { fill: rgba(29, 37, 48, .08); stroke: none; }
.ar-sm-plot polyline { fill: none; stroke: var(--ar-ink); stroke-width: 1.5; stroke-linejoin: round; stroke-linecap: round; vector-effect: non-scaling-stroke; }
.ar-sm-hit { position: absolute; inset: 0; display: flex; }
.ar-sm-hit span { flex: 1; }
.ar-sm-hit span:hover { background: rgba(29, 37, 48, .06); }

@media (max-width: 1480px) {
  .ar-date { width: 132px; }
  .ar-table td { height: 31px; padding: 0 8px; }
  .ar-table th { padding: 0 8px; }
  .ar-mx td { padding: 0 3px; }
}
@media (max-height: 800px) {
  .ar-card-head { min-height: 38px; }
  .ar-table td { height: 30px; }
}
@media (max-width: 1100px) {
  .ar-page { height: auto; min-height: 100vh; overflow-y: auto; }
  .ar-grid { grid-template-columns: minmax(0, 1fr); grid-template-rows: none; grid-auto-rows: minmax(300px, auto); flex: none; }
}
</style>
<body>
<div class="page-wrap ar-page">

  <!-- ── 조회 줄 ── -->
  <header class="ar-top tb-card">
    <h2 class="ar-title">알람 랭킹</h2>
    <span class="tb-divider"></span>
    <div class="ar-seg" id="perSeg" role="group" aria-label="기간">
      <button type="button" data-p="today">오늘</button>
      <button type="button" data-p="week">7일</button>
      <button type="button" data-p="month" class="is-on">1개월</button>
      <button type="button" data-p="quarter">3개월</button>
    </div>
    <input type="date" class="ar-field ar-date" id="fromD" aria-label="시작일">
    <span class="ar-tilde" aria-hidden="true">~</span>
    <input type="date" class="ar-field ar-date" id="toD" aria-label="종료일">
    <button type="button" class="ar-btn" id="btnApply" style="display:none" onclick="applyCustom()">조회</button>
    <select class="ar-field ar-sel" id="selPlc" aria-label="설비" onchange="renderAll()"><option value="">전체 설비</option></select>
    <span class="ar-top-gap"></span>
    <span class="ar-last" id="lastUpdate"></span>
    <button type="button" class="ar-btn" onclick="reload()">새로고침</button>
    <button type="button" class="ar-btn" onclick="goHistory()">이력 보기</button>
    <button type="button" class="ar-btn btn-xls" id="btnExcel" onclick="exportExcel()" disabled title="엑셀 저장"><svg class="xls-ic" viewBox="0 0 24 24" width="14" height="14" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M14 3H6a1 1 0 0 0-1 1v16a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1V8z"/><path d="M14 3v5h5"/><path d="m9.5 12 5 5"/><path d="m14.5 12-5 5"/></svg>XLS</button>
  </header>

  <!-- ── 2×2 ── -->
  <div class="ar-grid">

    <!-- ① 발생 추이 -->
    <section class="ar-card" aria-label="발생 추이">
      <header class="ar-card-head">
        <h3 id="trendTitle">날짜별 발생</h3>
        <span class="ar-card-meta" id="trendMeta"></span>
        <div class="ar-seg is-sm" id="trendSeg" role="group" aria-label="추이 단위">
          <button type="button" data-m="date" class="is-on">날짜별</button>
          <button type="button" data-m="hour">시간대별</button>
        </div>
      </header>
      <div class="ar-chart">
        <div class="ar-yaxis" id="trendY" aria-hidden="true"></div>
        <div class="ar-plot">
          <div class="ar-bars" id="trendBars" role="img" aria-label="발생 건수"></div>
          <div class="ar-xaxis" id="trendX" aria-hidden="true"></div>
        </div>
      </div>
      <p class="ar-legend"><span class="ar-key is-bar"></span>이번 기간<span class="ar-key is-prev"></span><span id="prevLabel">지난 같은 기간</span></p>
    </section>

    <!-- ② 설비별 -->
    <section class="ar-card ar-fold" aria-label="설비별 발생">
      <header class="ar-card-head">
        <h3>설비별 발생</h3>
        <span class="ar-card-meta">줄을 누르면 그 설비만 보기</span>
      </header>
      <div class="ar-scroll">
        <table class="ar-table">
          <colgroup><col style="width:68px"><col><col style="width:58px"><col style="width:58px"><col style="width:96px"><col style="width:62px"></colgroup>
          <thead><tr><th>설비</th><th>발생</th><th>건수</th><th>증감</th><th>평균 조치</th><th>미해제</th></tr></thead>
          <tbody id="foldBody"></tbody>
        </table>
      </div>
      <div class="ar-fold-chart" id="foldChart"></div>
    </section>

    <!-- ③ 메시지 × 설비 -->
    <section class="ar-card" aria-label="메시지별 설비별 발생">
      <header class="ar-card-head">
        <h3>메시지 × 설비</h3>
        <span class="ar-card-meta" id="mxMeta"></span>
      </header>
      <div class="ar-scroll">
        <table class="ar-table ar-mx">
          <colgroup id="mxCols"></colgroup>
          <thead id="mxHead"></thead>
          <tbody id="mxBody"></tbody>
        </table>
      </div>
    </section>

    <!-- ④ 먼저 손볼 알람 -->
    <section class="ar-card" aria-label="먼저 손볼 알람">
      <header class="ar-card-head">
        <h3>먼저 손볼 알람</h3>
        <span class="ar-card-meta" title="반복된 날 = 같은 설비에서 같은 알람이 하루 2번 이상 난 날">반복된 날 = 하루 2번 이상</span>
        <div class="ar-seg is-sm" id="fixSeg" role="group" aria-label="정렬">
          <button type="button" data-s="count" class="is-on">자주 나는</button>
          <button type="button" data-s="long">오래 걸린</button>
        </div>
      </header>
      <div class="ar-scroll">
        <table class="ar-table">
          <colgroup><col style="width:46px"><col><col style="width:66px"><col style="width:58px"><col style="width:52px"><col style="width:92px"><col style="width:92px"></colgroup>
          <thead><tr><th>순위</th><th>메시지</th><th>설비</th><th>발생</th><th title="같은 알람이 하루 2번 이상 난 날 수">반복</th><th>평균 조치</th><th>최장 조치</th></tr></thead>
          <tbody id="fixBody"></tbody>
        </table>
      </div>
    </section>

  </div>
  <div class="ar-loading" id="loading" aria-live="polite">불러오는 중…</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/xlsx@0.18.5/dist/xlsx.full.min.js"></script>
<script>
var base = '${pageContext.request.contextPath}';
var REPEAT_MIN = 2;           // 같은 설비에서 같은 알람이 하루 2번 이상 = 반복

var period = 'month', trendMode = 'date', fixSort = 'count';
var curAll = [], prevAll = [];            // 이번 / 지난 기간 이력(전 설비)
var range = null;                         // { from, to, prevFrom, prevTo }
var reqSeq = 0;

/* ── 날짜 · 시간 ── */
function pad(n){ return String(n).padStart(2, '0'); }
function ymd(d){ return d.getFullYear() + '-' + pad(d.getMonth()+1) + '-' + pad(d.getDate()); }
function sqlDt(d){ return ymd(d) + ' ' + pad(d.getHours()) + ':' + pad(d.getMinutes()) + ':' + pad(d.getSeconds()); }
function startOfDay(d){ return new Date(d.getFullYear(), d.getMonth(), d.getDate()); }
function addDays(d, n){ var x = new Date(d); x.setDate(x.getDate() + n); return x; }
function monthsAgo(now, n){
  var d = new Date(now), day = d.getDate();
  d.setDate(1); d.setMonth(d.getMonth() - n);
  d.setDate(Math.min(day, new Date(d.getFullYear(), d.getMonth() + 1, 0).getDate()));
  return startOfDay(d);
}
function toMs(s){ return s ? new Date(String(s).replace(' ', 'T')).getTime() : NaN; }
function dayKey(s){ return String(s == null ? '' : s).replace('T', ' ').slice(0, 10); }
function hm16(s){ return String(s == null ? '' : s).replace('T', ' ').slice(0, 16); }
function hourOf(a){ return Number(String(a.occurTime || '').replace('T', ' ').slice(11, 13)); }

/* 기간 → [시작, 끝) 과 바로 앞 같은 길이의 기간 */
function rangeOf(key, cf, ct){
  var now = new Date(), today = startOfDay(now), from, to = now;
  if(key === 'today')        from = today;
  else if(key === 'week')    from = addDays(today, -6);
  else if(key === 'month')   from = monthsAgo(now, 1);
  else if(key === 'quarter') from = monthsAgo(now, 3);
  else {
    var a = cf <= ct ? cf : ct, b = cf <= ct ? ct : cf;
    from = new Date(a + 'T00:00:00');
    to = addDays(new Date(b + 'T00:00:00'), 1);
    if(to > now) to = now;
  }
  var span = to - from;
  return { from: from, to: to, prevFrom: new Date(from.getTime() - span), prevTo: from };
}

/* ── 계산 · 표시 도구 ── */
function esc(s){
  return String(s == null ? '' : s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
}
function fmtN(n){ return Number(n || 0).toLocaleString('ko-KR'); }
/* 걸린 시간 — 2일 3시간 · 1시간 5분 · 12분 */
function dur(ms){
  if(!isFinite(ms)) return '-';
  var m = Math.max(0, Math.round(ms / 60000)), d = Math.floor(m / 1440), h = Math.floor((m % 1440) / 60), mi = m % 60;
  if(d) return d + '일 ' + h + '시간';
  if(h) return h + '시간 ' + mi + '분';
  return mi + '분';
}
function delta(cur, prev){
  if(prev == null) return '';
  var d = cur - prev;
  if(d === 0) return '±0';
  return d > 0 ? '+' + fmtN(d) : '−' + fmtN(-d);
}
function avgOf(list){ return list.length ? list.reduce(function(s, x){ return s + x; }, 0) / list.length : NaN; }
function dursOf(list){
  return list.filter(function(a){ return a.clearTime; })
    .map(function(a){ return toMs(a.clearTime) - toMs(a.occurTime); })
    .filter(function(x){ return isFinite(x) && x >= 0; });
}
function byName(x, y){ return String(x).localeCompare(String(y), 'ko', { numeric: true }); }
/* dongwoo_04 → BCF4 */
function plcLabel(id){
  var m = (id || '').match(/(\d+)$/);
  return m ? 'BCF' + parseInt(m[1], 10) : (id || '?');
}
/* 막대 그래프 Y축 — 가장 큰 값을 1·2·5 단위 눈금으로 올려 잡고, 막대가 맨 위에 닿지 않게 한 칸 여유 */
function niceScale(topValue){
  var top = Math.max(1, topValue), rough = top / 4;
  var mag = Math.pow(10, Math.floor(Math.log(rough) / Math.LN10)), n = rough / mag;
  var step = Math.max(1, (n <= 1 ? 1 : n <= 2 ? 2 : n <= 5 ? 5 : 10) * mag);
  var max = Math.ceil(top / step) * step;
  if(top / max > 0.9) max += step;
  var ticks = [];
  for(var v = 0; v <= max; v += step) ticks.push(v);
  return { max: max, ticks: ticks };
}
function countBy(list, keyFn){
  var m = {};
  list.forEach(function(a){ var k = keyFn(a); m[k] = (m[k] || 0) + 1; });
  return m;
}

/* ── 데이터 불러오기 ── */
function getJson(url){
  return fetch(url).then(function(r){ return r.json(); }).then(function(d){ return Array.isArray(d) ? d : []; });
}
/* 서버는 날짜 단위 조회 — 날짜로 받아 온 뒤 [from, to) 시각으로 다시 걸러 낸다 */
function fetchRange(from, to){
  var url = base + '/alarm/history/range?from=' + ymd(from) + '&to=' + ymd(new Date(to.getTime() - 1000));
  var a = sqlDt(from), b = sqlDt(to);
  return getJson(url).then(function(rows){
    /* 메시지가 없는 알람은 랭킹에서 뺀다(건수 · 추이 · 표 모두 같은 기준) */
    return rows.filter(function(r){ var t = String(r.occurTime || '').replace('T', ' '); return t >= a && t < b && String(r.alarmMsg == null ? '' : r.alarmMsg).trim() !== ''; })
      .map(function(r){ r.folderId = r.plcId || 'unknown'; r.folderName = plcLabel(r.plcId); return r; });
  });
}

function setLoading(on){ document.getElementById('loading').classList.toggle('on', on); }

function load(key, cf, ct){
  range = rangeOf(key, cf, ct);
  var seq = ++reqSeq;
  setLoading(true);
  document.getElementById('fromD').value = ymd(range.from);
  document.getElementById('toD').value   = ymd(new Date(range.to.getTime() - 1));
  return Promise.all([fetchRange(range.from, range.to), fetchRange(range.prevFrom, range.prevTo)])
    .then(function(res){
      if(seq !== reqSeq) return;
      curAll = res[0]; prevAll = res[1];
    })
    .catch(function(){
      if(seq !== reqSeq) return;
      curAll = []; prevAll = [];
      alert('알람 이력을 불러오지 못했습니다.');
    })
    .then(function(){
      if(seq !== reqSeq) return;
      setLoading(false);
      var n = new Date();
      document.getElementById('lastUpdate').textContent = '갱신: ' + pad(n.getHours()) + ':' + pad(n.getMinutes()) + ':' + pad(n.getSeconds());
      fillPlcSelect();
      renderAll();
    });
}

function pickPeriod(key){
  period = key;
  document.getElementById('btnApply').style.display = 'none';
  markSeg('perSeg', 'p', key);
  load(key);
}
function markCustom(){
  period = 'custom';
  markSeg('perSeg', 'p', null);
  document.getElementById('btnApply').style.display = '';
}
function applyCustom(){
  var f = document.getElementById('fromD').value, t = document.getElementById('toD').value;
  if(!f || !t){ alert('날짜를 선택하세요'); return; }
  load('custom', f, t);
}
function reload(){ load(period, document.getElementById('fromD').value, document.getElementById('toD').value); }
function markSeg(id, attr, val){
  document.querySelectorAll('#' + id + ' button').forEach(function(b){ b.classList.toggle('is-on', b.getAttribute('data-' + attr) === val); });
}

/* 설비(PLC) 선택 목록 — BCF 1~12호기는 항상 표시 */
function allFolders(){
  var ids = {};
  for(var i = 1; i <= 12; i++) ids['dongwoo_' + pad(i)] = 1;
  curAll.concat(prevAll).forEach(function(r){ if(r.plcId) ids[r.plcId] = 1; });
  return Object.keys(ids).map(function(id){ return { folderId: id, folderName: plcLabel(id) }; })
    .sort(function(a, b){ return byName(a.folderName, b.folderName); });
}
function fillPlcSelect(){
  var sel = document.getElementById('selPlc'), cur = sel.value;
  sel.innerHTML = '<option value="">전체 설비</option>' + allFolders().map(function(f){
    return '<option value="' + esc(f.folderId) + '">' + esc(f.folderName) + '</option>';
  }).join('');
  sel.value = cur;
}
function pickPlc(id){
  var sel = document.getElementById('selPlc');
  sel.value = sel.value === id ? '' : id;     // 같은 설비를 다시 누르면 해제
  renderAll();
}

/* ══════════ 그리기 ══════════ */
var cache = {};   // 엑셀용: 마지막에 그린 결과

function renderAll(){
  if(!range) return;
  var sel = document.getElementById('selPlc').value;
  var rows  = sel ? curAll.filter(function(a){ return a.folderId === sel; })  : curAll;
  var prows = sel ? prevAll.filter(function(a){ return a.folderId === sel; }) : prevAll;
  var folders = allFolders();
  var shown = sel ? folders.filter(function(f){ return f.folderId === sel; }) : folders;
  var isHourly = period === 'today';
  var byHour = isHourly || trendMode === 'hour';

  document.getElementById('trendSeg').style.display = isHourly ? 'none' : '';
  document.getElementById('btnExcel').disabled = !rows.length;

  /* 알람(설비 + 메시지)별 묶음 — ④ */
  var gm = {};
  rows.forEach(function(a){
    var k = a.folderId + '|' + a.alarmMsg;
    var g = gm[k] || (gm[k] = { key:k, folderId:a.folderId, folderName:a.folderName, msg:a.alarmMsg, count:0, days:{}, list:[], open:0, last:'' });
    g.count++; g.list.push(a);
    var dk = dayKey(a.occurTime); g.days[dk] = (g.days[dk] || 0) + 1;
    if(!a.clearTime) g.open++;
    var oc = String(a.occurTime || ''); if(oc > g.last) g.last = oc;
  });
  var groups = Object.keys(gm).map(function(k){
    var g = gm[k], d = dursOf(g.list);
    g.repeatDays = Object.keys(g.days).filter(function(x){ return g.days[x] >= REPEAT_MIN; }).length;
    g.avg = avgOf(d); g.max = d.length ? Math.max.apply(null, d) : NaN;
    return g;
  });

  var trend = buildTrend(rows, prows, byHour);
  renderTrend(trend, byHour, period);
  var byFolder = buildByFolder(shown, rows, prows);
  renderFold(byFolder, rows, trend, byHour);
  var matrix = renderMatrix(rows, shown);
  var fixList = renderFix(groups);

  cache = { rows: rows, prows: prows, byFolder: byFolder, matrix: matrix, fixList: fixList, shown: shown,
            stats: { c: statsOf(rows), p: statsOf(prows) }, repeatKinds: groups.filter(function(g){ return g.repeatDays > 0; }).length };
}

function statsOf(list){
  return { total: list.length, avg: avgOf(dursOf(list)), open: list.filter(function(a){ return !a.clearTime; }).length };
}

/* ── ① 발생 추이 ── */
function buildTrend(rows, prows, byHour){
  var out = [], c, p;
  if(byHour){
    c = countBy(rows, hourOf); p = countBy(prows, hourOf);
    for(var h = 0; h < 24; h++) out.push({ key: h, label: h + '시', cnt: c[h] || 0, prev: p[h] || 0 });
    return out;
  }
  c = countBy(rows, function(a){ return dayKey(a.occurTime); });
  p = countBy(prows, function(a){ return dayKey(a.occurTime); });
  for(var i = 0; i < 400; i++){
    var d = addDays(range.from, i);
    if(d >= range.to) break;
    var k = ymd(d);
    out.push({ key: k, label: (d.getMonth() + 1) + '/' + d.getDate(), cnt: c[k] || 0, prev: p[ymd(addDays(range.prevFrom, i))] || 0 });
  }
  return out;
}
function renderTrend(trend, byHour, per){
  document.getElementById('trendTitle').textContent = byHour ? '시간대별 발생' : '날짜별 발생';
  document.getElementById('prevLabel').textContent = per === 'today' ? '어제' : '지난 같은 기간';
  var top = 0, peak = null;
  trend.forEach(function(t){ top = Math.max(top, t.cnt, t.prev); if(t.cnt > (peak ? peak.cnt : 0)) peak = t; });
  var sc = niceScale(top);
  document.getElementById('trendMeta').textContent = peak && peak.cnt ? '가장 많은 ' + (byHour ? '시간' : '날') + ' ' + peak.label + ' · ' + peak.cnt + '건' : '';

  var y = document.getElementById('trendY');
  y.style.width = (String(sc.max).length + 1) + 'ch';
  y.innerHTML = sc.ticks.map(function(v){ return '<span style="bottom:' + (v / sc.max * 100) + '%">' + v + '</span>'; }).join('');

  var bars = document.getElementById('trendBars');
  bars.style.setProperty('--grid', (100 / (sc.ticks.length - 1)) + '%');
  var prevLabel = per === 'today' ? '어제' : '지난 같은 기간';
  bars.innerHTML = trend.map(function(t){
    return '<div class="ar-bar' + (peak && t.key === peak.key && t.cnt ? ' is-peak' : '') + '" style="--h:' + (t.cnt / sc.max * 100) + '%;--p:' + (t.prev / sc.max * 100)
      + '%" title="' + esc(t.label + ' ' + t.cnt + '건 · ' + prevLabel + ' ' + t.prev + '건') + '"><i class="ar-prev"></i></div>';
  }).join('');

  var step = Math.max(1, Math.ceil(trend.length / 10));
  document.getElementById('trendX').innerHTML = trend.map(function(t, i){
    return '<span>' + (i % step === 0 || i === trend.length - 1 ? esc(t.label) : '') + '</span>';
  }).join('');
}

/* ── ② 설비별 ── */
function buildByFolder(shown, rows, prows){
  return shown.map(function(f){
    var mine = rows.filter(function(a){ return a.folderId === f.folderId; });
    return {
      folderId: f.folderId, name: f.folderName, count: mine.length,
      prev: prows.filter(function(a){ return a.folderId === f.folderId; }).length,
      avg: avgOf(dursOf(mine)), open: mine.filter(function(a){ return !a.clearTime; }).length
    };
  }).sort(function(a, b){ return byName(a.name, b.name); });
}
function renderFold(byFolder, rows, trend, byHour){
  var sel = document.getElementById('selPlc').value;
  var max = Math.max.apply(null, [1].concat(byFolder.map(function(f){ return f.count; })));
  document.getElementById('foldBody').innerHTML = byFolder.length ? byFolder.map(function(f){
    return '<tr class="is-link' + (sel === f.folderId ? ' is-sel' : '') + '" data-plc="' + esc(f.folderId) + '">'
      + '<td class="is-c is-strong">' + esc(f.name) + '</td>'
      + '<td><span class="ar-hbar"><i style="width:' + (f.count / max * 100) + '%"></i></span></td>'
      + '<td class="is-r is-strong">' + fmtN(f.count) + '</td>'
      + '<td class="is-r is-sub">' + delta(f.count, f.prev) + '</td>'
      + '<td class="is-r">' + dur(f.avg) + '</td>'
      + '<td class="is-r' + (f.open ? ' is-strong' : ' is-sub') + '">' + (f.open || '-') + '</td></tr>';
  }).join('') : '<tr><td colspan="6" class="ar-empty">설비 목록이 없습니다.</td></tr>';

  /* 표 아래: 설비마다 작은 추이 — 위 ①과 같은 칸, 같은 눈금 */
  var keyOf = byHour ? hourOf : function(a){ return dayKey(a.occurTime); };
  var foldTrend = byFolder.map(function(f){
    var m = countBy(rows.filter(function(a){ return a.folderId === f.folderId; }), keyOf);
    return { f: f, pts: trend.map(function(t){ return m[t.key] || 0; }) };
  });
  var n = trend.length, start = 0;
  if(!byHour){      // 발생이 없던 앞쪽 날을 잘라 몰린 구간이 보이게(최소 7일은 남김)
    var first = -1;
    for(var i = 0; i < n && first < 0; i++) if(foldTrend.some(function(x){ return x.pts[i] > 0; })) first = i;
    if(first > 0) start = Math.max(0, Math.min(first - 1, n - 7));
  }
  var labels = trend.slice(start).map(function(t){ return t.label; });
  var views = foldTrend.map(function(x){
    var pts = x.pts.slice(start), pi = -1;
    pts.forEach(function(v, i){ if(v > 0 && (pi < 0 || v > pts[pi])) pi = i; });
    return { f: x.f, pts: pts, peak: pi >= 0 ? { label: labels[pi], v: pts[pi] } : null };
  });
  var allPts = [1]; views.forEach(function(v){ allPts = allPts.concat(v.pts); });
  var sc = niceScale(Math.max.apply(null, allPts));

  var box = document.getElementById('foldChart');
  if(!byFolder.length || !labels.length){ box.innerHTML = ''; return; }
  box.innerHTML = '<div class="ar-fold-inner"><div class="ar-fold-cap">' + (byHour ? '시간대별' : '날짜별') + ' 추이<small>'
    + esc(labels[0]) + ' ~ ' + esc(labels[labels.length - 1]) + (start > 0 ? ' · 앞 ' + start + '일 발생 없음' : '') + ' · 같은 눈금(최대 ' + sc.max + '건)</small></div>'
    + '<div class="ar-sm" style="grid-template-columns:repeat(' + (views.length > 6 ? 4 : 3) + ',minmax(0,1fr))">'
    + views.map(function(v){
        var len = v.pts.length;
        var xy = v.pts.map(function(val, i){ return [len === 1 ? 50 : i / (len - 1) * 100, 40 - val / sc.max * 36]; });
        var line = xy.map(function(p){ return p[0] + ',' + p[1]; }).join(' ');
        return '<div class="ar-sm-cell" data-plc="' + esc(v.f.folderId) + '" title="' + esc(v.f.name) + '만 보기">'
          + '<span class="ar-sm-head"><b>' + esc(v.f.name) + '</b><span>' + fmtN(v.f.count) + '건</span></span>'
          + '<span class="ar-sm-plot"><svg viewBox="0 0 100 40" preserveAspectRatio="none" aria-hidden="true">'
          + '<polygon points="0,40 ' + line + ' 100,40"/><polyline points="' + line + '"/></svg>'
          + '<span class="ar-sm-hit">' + v.pts.map(function(val, i){ return '<span title="' + esc(v.f.name + ' · ' + labels[i] + ' ' + val + '건') + '"></span>'; }).join('') + '</span></span></div>';
      }).join('')
    + '</div></div>';
}

/* ── ③ 메시지 × 설비 ── */
function renderMatrix(rows, shown){
  var byMsg = {};
  rows.forEach(function(a){
    var m = byMsg[a.alarmMsg] || (byMsg[a.alarmMsg] = { msg: a.alarmMsg, total: 0, cells: {} });
    m.total++; m.cells[a.folderId] = (m.cells[a.folderId] || 0) + 1;
  });
  var matrix = Object.keys(byMsg).map(function(k){ return byMsg[k]; })
    .sort(function(a, b){ return b.total - a.total || byName(a.msg, b.msg); });
  var mx = 0;
  matrix.forEach(function(m){ Object.keys(m.cells).forEach(function(k){ mx = Math.max(mx, m.cells[k]); }); });

  document.getElementById('mxMeta').textContent = matrix.length + '종 · 열은 BCF 호기 번호 · 칸을 누르면 그 설비만 보기';
  document.getElementById('mxCols').innerHTML = '<col class="ar-mx-c-msg">' + shown.map(function(){ return '<col>'; }).join('') + '<col style="width:44px">';
  document.getElementById('mxHead').innerHTML = '<tr><th>메시지</th>' + shown.map(function(f){
    return '<th title="' + esc(f.folderName) + '">' + esc(f.folderName.replace(/^BCF/, '')) + '</th>';
  }).join('') + '<th>합계</th></tr>';
  document.getElementById('mxBody').innerHTML = matrix.length ? matrix.map(function(m){
    return '<tr><td class="ar-mx-msg" title="' + esc(m.msg) + '">' + esc(m.msg) + '</td>' + shown.map(function(f){
      var n = m.cells[f.folderId] || 0;
      return '<td class="is-c' + (n ? ' is-link' : ' is-zero') + (n && n === mx ? ' is-max' : '') + '"' + (n ? ' data-plc="' + esc(f.folderId) + '" title="' + esc(f.folderName + ' · ' + m.msg + ' ' + n + '건') + '"' : '') + '>' + (n || '·') + '</td>';
    }).join('') + '<td class="is-c is-strong">' + m.total + '</td></tr>';
  }).join('') : '<tr><td colspan="' + (shown.length + 2) + '" class="ar-empty">이 기간에 알람이 없습니다.</td></tr>';
  return matrix;
}

/* ── ④ 먼저 손볼 알람 ── */
function renderFix(groups){
  var list = groups.slice();
  var mx = function(g){ return isFinite(g.max) ? g.max : -1; };
  if(fixSort === 'long') list.sort(function(a, b){ return mx(b) - mx(a) || b.count - a.count; });
  else list.sort(function(a, b){ return b.count - a.count || b.repeatDays - a.repeatDays || mx(b) - mx(a); });

  document.getElementById('fixBody').innerHTML = list.length ? list.map(function(g, i){
    return '<tr class="is-link" data-plc="' + esc(g.folderId) + '" title="' + esc('마지막 발생 ' + hm16(g.last) + (g.open ? ' · 미해제 ' + g.open + '건' : '')) + '">'
      + '<td class="is-c is-sub">' + (i + 1) + '</td>'
      + '<td class="ar-fix-msg" title="' + esc(g.msg) + '">' + esc(g.msg) + (g.open > 0 ? '<small>미해제 ' + g.open + '</small>' : '') + '</td>'
      + '<td class="is-c">' + esc(g.folderName) + '</td>'
      + '<td class="is-r' + (fixSort === 'count' ? ' is-strong' : '') + '">' + g.count + '회</td>'
      + '<td class="is-r' + (g.repeatDays ? '' : ' is-sub') + '">' + (g.repeatDays ? g.repeatDays + '일' : '-') + '</td>'
      + '<td class="is-r">' + dur(g.avg) + '</td>'
      + '<td class="is-r' + (fixSort === 'long' ? ' is-strong' : '') + '">' + dur(g.max) + '</td></tr>';
  }).join('') : '<tr><td colspan="7" class="ar-empty">이 기간에 알람이 없습니다.</td></tr>';
  return list;
}

/* ── 이력 보기 · 엑셀 ── */
function goHistory(){
  var url = base + '/main_1/alarm/history';
  try {
    if(window.parent && window.parent !== window && typeof window.parent.go === 'function'){
      var el = [].slice.call(window.parent.document.querySelectorAll('.sb-item')).filter(function(a){
        return (a.getAttribute('onclick') || '').indexOf('/alarm/history') > -1;
      })[0];
      window.parent.go(url, '알람 이력', el || null);
      return;
    }
  } catch(e) {}
  location.href = url;
}

function exportExcel(){
  if(typeof XLSX === 'undefined'){ alert('라이브러리 로드 중입니다. 잠시 후 다시 시도해주세요.'); return; }
  if(!cache.rows || !cache.rows.length){ alert('내보낼 데이터가 없습니다.'); return; }
  var fromDay = ymd(range.from), toDay = ymd(new Date(range.to.getTime() - 1));
  var st = cache.stats, wb = XLSX.utils.book_new();
  XLSX.utils.book_append_sheet(wb, XLSX.utils.json_to_sheet([
    { '항목':'기간', '이번':fromDay + ' ~ ' + toDay, '지난':ymd(range.prevFrom) + ' ~ ' + ymd(new Date(range.prevTo.getTime() - 1)) },
    { '항목':'발생(건)', '이번':st.c.total, '지난':st.p.total },
    { '항목':'평균 조치', '이번':dur(st.c.avg), '지난':dur(st.p.avg) },
    { '항목':'미해제(건)', '이번':st.c.open, '지난':st.p.open },
    { '항목':'반복 알람(종류)', '이번':cache.repeatKinds }
  ]), '요약');
  XLSX.utils.book_append_sheet(wb, XLSX.utils.json_to_sheet(cache.byFolder.map(function(f){
    return { '설비':f.name, '발생(건)':f.count, '지난 같은 기간':f.prev, '증감':f.count - f.prev, '평균 조치':dur(f.avg), '미해제':f.open };
  })), '설비별');
  XLSX.utils.book_append_sheet(wb, XLSX.utils.json_to_sheet(cache.matrix.map(function(m){
    var row = { '메시지': m.msg };
    cache.shown.forEach(function(f){ row[f.folderName] = m.cells[f.folderId] || 0; });
    row['합계'] = m.total;
    return row;
  })), '메시지x설비');
  XLSX.utils.book_append_sheet(wb, XLSX.utils.json_to_sheet(cache.fixList.map(function(g, i){
    return { '순위':i + 1, '메시지':g.msg, '설비':g.folderName, '발생(회)':g.count, '반복된 날':g.repeatDays,
             '평균 조치':dur(g.avg), '최장 조치':dur(g.max), '미해제':g.open, '마지막 발생':hm16(g.last) };
  })), '알람별');
  XLSX.writeFile(wb, '경보분석_' + fromDay + '_' + toDay + '.xlsx');
}

/* ── 이벤트 연결 · 시작 ── */
document.getElementById('perSeg').addEventListener('click', function(e){
  var b = e.target.closest('button'); if(b) pickPeriod(b.getAttribute('data-p'));
});
document.getElementById('trendSeg').addEventListener('click', function(e){
  var b = e.target.closest('button'); if(!b) return;
  trendMode = b.getAttribute('data-m'); markSeg('trendSeg', 'm', trendMode); renderAll();
});
document.getElementById('fixSeg').addEventListener('click', function(e){
  var b = e.target.closest('button'); if(!b) return;
  fixSort = b.getAttribute('data-s'); markSeg('fixSeg', 's', fixSort); renderAll();
});
document.getElementById('fromD').addEventListener('change', markCustom);
document.getElementById('toD').addEventListener('change', markCustom);
/* 설비 줄 · 칸을 누르면 그 설비만 */
document.querySelector('.ar-grid').addEventListener('click', function(e){
  var el = e.target.closest('[data-plc]'); if(el) pickPlc(el.getAttribute('data-plc'));
});
['fromD', 'toD'].forEach(function(id){ document.getElementById(id).max = ymd(new Date()); });

load('month');
</script>
</body>
</html>
