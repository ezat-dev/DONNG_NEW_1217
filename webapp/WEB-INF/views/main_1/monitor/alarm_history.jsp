<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common_style.jsp" %>
<style>/* 무채색 통일 — 이 화면의 강조색(파랑)을 진회색으로, 바깥 바탕을 공통 회색으로 */
:root{--primary:#343b45;--primary-d:#1d2530;--primary-l:#f1f3f5;--primary-m:#c7cdd4}
html,body{background:#f3f4f6}</style>
<style>
/* ══ 알람 이력 ══
   YM 프론트(1028_YM_START)의 경보모니터링 "리스트"를 따른다 — 램프 판 없이 표 하나.
     설비 | 등급 | 내용 | 주소 | 시작 | 종료 | 조치까지 걸린 시간
   발생 중 알람(2초마다 조회)과 기간 이력(조회 조건)을 한 표에 합친다. 발생 중은 맨 위, 줄 바탕이 옅은 빨강으로 천천히 깜빡인다.
   글씨는 색 없이(먹색 · 회색과 굵기) — 알람 상태는 줄 바탕이 맡는다. */
.ah-page {
  --ink: #1d2733;
  --sub: #4d5966;
  --faint: #5a6572;
  --rule: #c7cdd4;
  --hair: #e8ebef;
  --line: #d9dee3;
  --alarm-bg: #fdecea;
  --alarm-bg-soft: #fff6f5;
  --lift: 0 1px 2px rgba(20, 28, 38, .06), 0 2px 6px rgba(20, 28, 38, .04);

  height: 100vh; display: flex; flex-direction: column;
  padding: 20px 24px 24px; overflow: hidden;
  background: #f3f4f6; color: var(--ink);
  font-variant-numeric: tabular-nums;
}
.ah-page *, .ah-page *::before, .ah-page *::after { box-sizing: border-box; }

/* ── 위 한 줄: 제목 · 요약 · 수신 상태 ── */
.ah-top { flex-shrink: 0; display: flex; align-items: center; gap: 18px; padding: 0; }
.ah-title { margin: 0; font-size: 18px; font-weight: 700; letter-spacing: .02em; white-space: nowrap; }
.ah-kpi { display: flex; align-items: baseline; gap: 24px; margin: 0 0 0 auto; }
.ah-kpi div { display: flex; align-items: baseline; gap: 6px; white-space: nowrap; }
.ah-kpi dt { font-size: 12px; color: var(--faint); }
.ah-kpi dd { margin: 0; font-size: 18px; font-weight: 600; }
.ah-kpi small { margin-left: 1px; font-size: 12px; font-weight: 500; color: var(--faint); }
.ah-link { display: flex; align-items: center; gap: 8px; padding-left: 16px; border-left: 1px solid var(--rule); white-space: nowrap; }
.ah-link span { font-size: 12px; color: var(--faint); }
.ah-link.is-stale span { font-weight: 600; color: var(--ink); }
.ah-link strong { font-size: 14px; font-weight: 500; }

/* ── 조회 줄 — 기간(빠른 선택 · 날짜) · 설비 · 상태 · 조회 · 건수 ── */
.ah-bar { flex-shrink: 0; display: flex; flex-wrap: wrap; align-items: center; gap: 8px; padding: 0; }
.ah-seg { display: flex; flex-shrink: 0; margin-right: 4px; }
.ah-seg button {
  height: 30px; padding: 0 8px; border: 0; border-bottom: 2px solid transparent; white-space: nowrap;
  background: none; font: inherit; font-size: 13px; font-weight: 500; color: var(--faint); cursor: pointer;
}
.ah-seg button:hover { color: var(--ink); }
.ah-seg button.is-on { border-bottom-color: var(--ink); color: var(--ink); }
.ah-field {
  height: 32px; padding: 0 10px; border: 1px solid var(--rule); border-radius: 2px;
  background: #fff; color: var(--ink); font-family: inherit; font-size: 13px; outline: none;
}
.ah-field:focus { border-color: var(--ink); }
.ah-date { width: 140px; }
.ah-sel { min-width: 0; max-width: 150px; }
.ah-tilde { font-size: 12px; color: var(--faint); }
.ah-btn {
  height: 32px; padding: 0 14px; border: 1px solid var(--rule); border-radius: 2px;
  background: #fff; color: var(--ink); font-family: inherit; font-size: 13px; font-weight: 600; cursor: pointer;
}
.ah-btn:hover:not(:disabled) { background: #f1f3f5; }
.ah-btn:disabled { color: var(--faint); cursor: default; }
.ah-seg button:focus-visible, .ah-btn:focus-visible { outline: 2px solid var(--ink); outline-offset: 1px; }
.ah-count { margin-left: auto; font-size: 13px; color: var(--faint); white-space: nowrap; }

/* ── 표 ── */
.ah-sheet {
  flex: 1; min-height: 0; display: flex; flex-direction: column; overflow: hidden;
  border: 1px solid var(--rule); border-radius: 2px; background: #fff; box-shadow: var(--lift);
}
.ah-rows { flex: 1; min-height: 0; overflow-y: auto; overscroll-behavior: contain; scrollbar-width: thin; scrollbar-color: #c3c9d0 transparent; }
.ah-grid { display: grid; grid-template-columns: 84px 56px minmax(0, 1fr) 100px 132px 132px 140px; align-items: stretch; }
.ah-thead {
  position: sticky; top: 0; z-index: 1; height: 36px; border-bottom: 1px solid #b3bcc6; background: #e9edf1;
}
.ah-thead > span { display: block; padding: 0 10px; line-height: 36px; font-size: 12px; font-weight: 500; white-space: nowrap; }
.ah-row { height: 40px; border-bottom: 1px solid var(--line); font-size: 13px; color: var(--sub); }
.ah-row > span { display: block; min-width: 0; padding: 0 10px; line-height: 40px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.ah-grid > span + span { border-left: 1px solid var(--line); }
.ah-row:hover { background: #f7f8fa; }
/* 설비 · 주소 · 시작 · 종료는 가운데(머리 · 내용 모두), 걸린 시간은 오른쪽 */
.ah-grid > span:nth-child(1), .ah-grid > span:nth-child(4), .ah-grid > span:nth-child(5), .ah-grid > span:nth-child(6) { text-align: center; }
.ah-thead > span:nth-child(7), .ah-took { text-align: right; }

.ah-eq { font-weight: 600; color: var(--ink); }
.ah-msg { color: var(--ink); }
.ah-addr { color: var(--sub); }
.ah-time { color: var(--sub); }
.ah-time.is-open { font-weight: 600; color: var(--ink); }
.ah-took.is-open { color: var(--ink); }

/* 등급 — 색 없이 굵기로: 위험 더 굵게, 경고 굵게, 주의 · 정보는 옅게 */
.ah-lv { font-size: 12.5px; font-weight: 400; color: var(--faint); }
.ah-lv.is-lv1 { font-weight: 700; color: var(--ink); }
.ah-lv.is-lv2 { font-weight: 600; color: var(--ink); }

/* 발생 중 — 줄 바탕 옅은 빨강이 천천히 깜빡임(움직임 줄이기 설정이면 멈춘 옅은 빨강) */
.ah-row.is-active { background: var(--alarm-bg); }
@media (prefers-reduced-motion: no-preference) {
  .ah-row.is-active { animation: ah-blink 4s ease-in-out infinite; }
  .ah-row.is-new { animation: ah-arrive .9s ease-out, ah-blink 4s ease-in-out .9s infinite; }
}
@keyframes ah-blink { 0%, 100% { background: var(--alarm-bg); } 50% { background: var(--alarm-bg-soft); } }
@keyframes ah-arrive { from { opacity: 0; } to { opacity: 1; } }
.ah-row.is-active:hover { background: var(--alarm-bg); }
.ah-empty { display: grid; place-items: center; height: 100%; min-height: 80px; font-size: 13px; color: var(--faint); }

@media (min-width: 1700px) {
  .ah-grid { grid-template-columns: 8% 6% minmax(0, 1fr) 10% 12% 12% 12%; }
  .ah-thead > span, .ah-row > span { padding: 0 18px; }
}
@media (max-width: 1480px) {
  .ah-kpi { gap: 18px; }
  .ah-grid { grid-template-columns: 72px 48px minmax(0, 1fr) 84px 124px 124px 132px; }
  .ah-thead > span, .ah-row > span { padding: 0 8px; }
  .ah-date { width: 132px; }
}
@media (max-height: 820px) {
  .ah-row { height: 34px; }
  .ah-row > span { line-height: 34px; }
}
@media (max-width: 1100px) {
  .ah-top { flex-wrap: wrap; }
  .ah-kpi { order: 3; width: 100%; margin-left: 0; }
  .ah-count { width: 100%; margin-left: 0; }
}
</style>
<body>
<div class="page-wrap ah-page">

  <div class="tb-card">
  <!-- ── 위 한 줄: 제목 · 요약 · 수신 상태 ── -->
  <header class="ah-top">
    <h2 class="ah-title">알람 이력</h2>
    <dl class="ah-kpi">
      <div><dt>발생 중</dt><dd id="kpiActive">-</dd><small>건</small></div>
      <div><dt>미인지</dt><dd id="kpiUnack">-</dd><small>건</small></div>
      <div><dt>오늘 발생</dt><dd id="kpiToday">-</dd><small>건</small></div>
      <div><dt>오늘 해제</dt><dd id="kpiCleared">-</dd><small>건</small></div>
    </dl>
    <div class="ah-link" id="linkBox" title="2초마다 발생 중 알람을 조회합니다">
      <span id="linkLabel">실시간</span>
      <strong id="linkTime">-</strong>
    </div>
  </header>

  <div class="tb-sep"></div>
  <!-- ── 조회 줄 ── -->
  <div class="ah-bar">
    <div class="ah-seg" id="quickSeg" role="group" aria-label="기간 빠른 선택">
      <button type="button" data-d="0">오늘</button>
      <button type="button" data-d="6">7일</button>
      <button type="button" data-d="29" class="is-on">30일</button>
    </div>
    <input type="date" class="ah-field ah-date" id="dateFrom" aria-label="시작일">
    <span class="ah-tilde" aria-hidden="true">~</span>
    <input type="date" class="ah-field ah-date" id="dateTo" aria-label="종료일">
    <select class="ah-field ah-sel" id="selPlc" aria-label="설비" onchange="renderTable()"><option value="">전체 설비</option></select>
    <select class="ah-field ah-sel" id="selState" aria-label="상태" onchange="renderTable()">
      <option value="all">전체 상태</option>
      <option value="active">발생 중</option>
      <option value="cleared">해제</option>
    </select>
    <button type="button" class="ah-btn" id="btnSearch" onclick="search()">조회</button>
    <button type="button" class="ah-btn btn-xls" onclick="downloadExcel()" title="엑셀 저장"><svg class="xls-ic" viewBox="0 0 24 24" width="14" height="14" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M14 3H6a1 1 0 0 0-1 1v16a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1V8z"/><path d="M14 3v5h5"/><path d="m9.5 12 5 5"/><path d="m14.5 12-5 5"/></svg>XLS</button>
    <span class="ah-count" id="countText"></span>
  </div>
  </div>

  <!-- ── 표 하나 ── -->
  <div class="ah-sheet">
    <div class="ah-rows" role="rowgroup">
      <div class="ah-thead ah-grid" role="row">
        <span role="columnheader">설비</span>
        <span role="columnheader">등급</span>
        <span role="columnheader">내용</span>
        <span role="columnheader">주소</span>
        <span role="columnheader">시작</span>
        <span role="columnheader">종료</span>
        <span role="columnheader">조치까지 걸린 시간</span>
      </div>
      <div id="alarmBody"></div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/xlsx@0.18.5/dist/xlsx.full.min.js"></script>
<script>
var base = '${pageContext.request.contextPath}';
var SHOW_MAX = 1000;                       // 화면에는 최근 1000건까지(기간이 길면 줄여서 보도록)
var LEVEL_NAME = { 1:'위험', 2:'경고', 3:'주의', 4:'정보' };

var active = [];                           // 발생 중(2초 폴링)
var rangeRows = [];                        // 기간 이력(조회 조건)
var recentRows = [];                        // 위 요약(오늘 발생 · 해제)용 최근 이력
var justCleared = {};                      // 방금 해제돼 기간 이력이 다시 오기 전까지 해제 시각을 미리 채워 둔 알람
var newIds = {};                           // 방금 새로 발생해 입장 애니메이션 중인 historyId
var prevActive = [], polledOnce = false, pollFail = false, polledAt = null;
var cond = { from: '', to: '' };           // 적용된 조회 조건
var loading = false, shownList = [];
var lastSig = '';

/* ── 날짜 · 시간 ── */
function pad(n){ return String(n).padStart(2, '0'); }
function ymd(d){ return d.getFullYear() + '-' + pad(d.getMonth()+1) + '-' + pad(d.getDate()); }
function daysAgo(n){ var d = new Date(); d.setDate(d.getDate() - n); return ymd(d); }
function fmtDt(s){ return String(s == null ? '' : s).replace('T', ' ').slice(0, 19); }
/* 표에 보이는 시각 — 연월일 시분(2026-10-30 11:19) */
function ymdhm(s){ return fmtDt(s).slice(0, 16); }
function toMs(s){ return s ? new Date(String(s).replace(' ', 'T')).getTime() : NaN; }
/* 걸린 시간 — 3일 4시간 · 2시간 14분 · 12분 */
function dur(ms){
  var m = Math.max(0, Math.floor(ms / 60000)), d = Math.floor(m / 1440), h = Math.floor((m % 1440) / 60), mi = m % 60;
  if(d) return d + '일 ' + h + '시간';
  if(h) return h + '시간 ' + mi + '분';
  return mi + '분';
}
function esc(s){
  return String(s == null ? '' : s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
}
/* dongwoo_04 → BCF4 */
function plcLabel(id){
  var m = String(id || '').match(/(\d+)$/);
  return m ? 'BCF' + parseInt(m[1], 10) : (id || '-');
}
function getJson(url){
  return fetch(url).then(function(r){ return r.json(); }).then(function(d){ return Array.isArray(d) ? d : []; });
}

/* ── 데이터 ── */
/* 기간 이력 — 적용된 조건(cond)으로 */
function fetchRange(){
  var f = cond.from <= cond.to ? cond.from : cond.to;
  var t = cond.from <= cond.to ? cond.to : cond.from;
  loading = true; updateSearchBtn();
  return getJson(base + '/alarm/history/range?from=' + encodeURIComponent(f) + '&to=' + encodeURIComponent(t))
    .then(function(rows){ rangeRows = rows; })
    .catch(function(){ rangeRows = []; alert('알람 이력을 불러오지 못했습니다.'); })
    .then(function(){ loading = false; updateSearchBtn(); renderTable(true); });
}

function fetchActive(){
  return getJson(base + '/alarm/active/list?limit=200').then(function(next){
    var nextIds = {}, prevIds = {};
    next.forEach(function(a){ nextIds[a.historyId] = 1; });
    prevActive.forEach(function(a){ prevIds[a.historyId] = 1; });
    var cleared = prevActive.filter(function(a){ return !nextIds[a.historyId]; });
    var added = next.filter(function(a){ return !prevIds[a.historyId]; });

    /* 새로 발생한 알람 — 첫 조회(초기 로딩)는 '방금 발생'이 아니라 애니메이션 없이 */
    if(prevActive.length > 0 && added.length){
      var ids = added.map(function(a){ return a.historyId; });
      ids.forEach(function(id){ newIds[id] = 1; });
      setTimeout(function(){ ids.forEach(function(id){ delete newIds[id]; }); renderTable(true); }, 1600);
    }
    /* 해제된 알람 — 해제 시각을 미리 채워 두고, 기간 이력을 다시 받아 실제 해제 시각으로 바꾼다 */
    if(prevActive.length > 0 && cleared.length){
      var nowIso = new Date().toISOString();
      cleared.forEach(function(a){ justCleared[a.historyId] = a.clearTime || nowIso; });
      setTimeout(fetchRange, 800);
    }
    prevActive = next; active = next;
    polledAt = Date.now(); pollFail = false; polledOnce = true;
  }).catch(function(){
    pollFail = true;        // 2초마다 다시 — 위쪽 수신 표시만 바꾼다
  }).then(function(){
    updateLink(); renderKpi(); renderTable(false);
  });
}

function fetchHistory(){
  return getJson(base + '/alarm/history/list?limit=500').then(function(rows){ recentRows = rows; renderKpi(); }).catch(function(){});
}

/* ── 요약 · 수신 상태 ── */
function renderKpi(){
  var today = ymd(new Date());
  document.getElementById('kpiActive').textContent  = active.length;
  document.getElementById('kpiUnack').textContent   = active.filter(function(h){ return !h.ackTime; }).length;
  document.getElementById('kpiToday').textContent   = recentRows.filter(function(h){ return fmtDt(h.occurTime).indexOf(today) === 0; }).length;
  document.getElementById('kpiCleared').textContent = recentRows.filter(function(h){ return h.clearTime && fmtDt(h.clearTime).indexOf(today) === 0; }).length;
}
function updateLink(){
  document.getElementById('linkBox').classList.toggle('is-stale', pollFail);
  document.getElementById('linkLabel').textContent = pollFail ? '수신 지연' : '실시간';
  if(polledAt){ var d = new Date(polledAt); document.getElementById('linkTime').textContent = pad(d.getHours()) + ':' + pad(d.getMinutes()) + ':' + pad(d.getSeconds()); }
}
function updateSearchBtn(){
  var b = document.getElementById('btnSearch');
  b.disabled = loading; b.textContent = loading ? '조회 중' : '조회';
}

/* ── 조회 ── */
function search(){
  cond = { from: document.getElementById('dateFrom').value, to: document.getElementById('dateTo').value };
  if(!cond.from || !cond.to){ alert('날짜를 선택하세요'); return; }
  fetchRange();
}
function pickQuick(btn){
  var f = daysAgo(parseInt(btn.getAttribute('data-d'), 10)), t = daysAgo(0);
  markQuick(btn);
  document.getElementById('dateFrom').value = f;
  document.getElementById('dateTo').value = t;
  cond = { from: f, to: t };
  fetchRange();
}
function markQuick(btn){
  document.querySelectorAll('#quickSeg button').forEach(function(b){ b.classList.toggle('is-on', b === btn); });
}

/* ── 표 — 발생 중 + 기간 이력(historyId로 하나만, 발생 중이 우선) ── */
function buildRows(){
  var activeIds = {};
  active.forEach(function(a){ activeIds[a.historyId] = 1; });
  var map = {};
  rangeRows.forEach(function(a){
    var clearTime = a.clearTime || (activeIds[a.historyId] ? null : (justCleared[a.historyId] || null));
    /* 폴링을 한 번 받은 뒤에는 발생 중 목록에 없는 알람은 해제된 것으로 본다(해제 시각은 다음 이력 조회에서 채워짐) */
    var isActive = !!activeIds[a.historyId] || (!clearTime && !polledOnce);
    map[a.historyId] = Object.assign({}, a, { clearTime: clearTime, isActive: isActive });
  });
  active.forEach(function(a){ map[a.historyId] = Object.assign({}, a, { clearTime: null, isActive: true }); });

  var plc = document.getElementById('selPlc').value, st = document.getElementById('selState').value;
  var list = Object.keys(map).map(function(k){ return map[k]; }).filter(function(a){
    if(plc && a.plcId !== plc) return false;
    if(st === 'active'  && !a.isActive) return false;
    if(st === 'cleared' &&  a.isActive) return false;
    return true;
  });
  list.sort(function(a, b){
    return (Number(b.isActive) - Number(a.isActive)) || (String(b.occurTime || '') < String(a.occurTime || '') ? -1 : String(b.occurTime || '') > String(a.occurTime || '') ? 1 : 0);
  });
  return list;
}

/* force가 아니면 표시 내용이 달라졌을 때만 다시 그린다(깜빡임 애니메이션이 2초마다 끊기지 않게) */
function renderTable(force){
  var rows = buildRows();
  var shown = rows.slice(0, SHOW_MAX);
  var sig = shown.map(function(a){ return a.historyId + (a.isActive ? 'A' : 'C') + (a.clearTime || '') + (a.ackTime ? 'k' : ''); }).join(',')
          + '|' + rows.length + '|' + loading + '|' + (newIds ? Object.keys(newIds).length : 0);
  document.getElementById('countText').textContent = rows.length > SHOW_MAX ? '최근 ' + SHOW_MAX + '건까지 표시 · 전체 ' + rows.length + '건' : rows.length + '건';
  if(!force && sig === lastSig) return;
  lastSig = sig;
  shownList = shown;

  var f = cond.from <= cond.to ? cond.from : cond.to, t = cond.from <= cond.to ? cond.to : cond.from;
  if(!shown.length){
    document.getElementById('alarmBody').innerHTML = '<div class="ah-empty">' + (loading ? '불러오는 중…' : esc(f + ' ~ ' + t + ' 조건에 맞는 알람이 없습니다.')) + '</div>';
    return;
  }
  var now = Date.now();
  document.getElementById('alarmBody').innerHTML = shown.map(function(a){
    var lv = parseInt(a.level, 10) || 4; if(lv > 4) lv = 4;
    var msg = a.alarmMsg || a.tagName || '-';
    var took = a.isActive ? dur(now - toMs(a.occurTime)) + ' 경과' : a.clearTime ? dur(toMs(a.clearTime) - toMs(a.occurTime)) : '';
    var endText = a.isActive ? (a.ackTime ? '확인 완료' : '발생 중') : a.clearTime ? ymdhm(a.clearTime) : '-';
    var tip = plcLabel(a.plcId) + ' · ' + LEVEL_NAME[lv] + ' · ' + (a.tagName || '') + '\n' + msg
            + '\n시작 ' + fmtDt(a.occurTime) + (a.clearTime ? '\n종료 ' + fmtDt(a.clearTime) : '\n발생 중')
            + (a.valueAtOccur != null && a.valueAtOccur !== '' ? '\n발생값 ' + a.valueAtOccur : '');
    return '<div role="row" class="ah-row ah-grid' + (a.isActive ? ' is-active' : '') + (newIds[a.historyId] ? ' is-new' : '') + '" title="' + esc(tip) + '">'
      + '<span class="ah-eq">' + esc(plcLabel(a.plcId)) + '</span>'
      + '<span class="ah-lv is-lv' + lv + '">' + LEVEL_NAME[lv] + '</span>'
      + '<span class="ah-msg">' + esc(msg) + '</span>'
      + '<span class="ah-addr" title="' + esc(a.tagName) + '">' + esc(a.address || a.tagName || '-') + '</span>'
      + '<span class="ah-time">' + esc(ymdhm(a.occurTime)) + '</span>'
      + '<span class="ah-time' + (a.isActive ? ' is-open' : '') + '">' + esc(endText) + '</span>'
      + '<span class="ah-took' + (a.isActive ? ' is-open' : '') + '">' + esc(took) + '</span>'
      + '</div>';
  }).join('');
}

/* 설비(PLC) 선택 목록 — BCF 1~12호기는 항상 표시 */
function fillPlcSelect(){
  var ids = {};
  for(var i = 1; i <= 12; i++) ids['dongwoo_' + pad(i)] = 1;
  rangeRows.concat(active).forEach(function(r){ if(r.plcId) ids[r.plcId] = 1; });
  var sel = document.getElementById('selPlc'), cur = sel.value;
  sel.innerHTML = '<option value="">전체 설비</option>' + Object.keys(ids).sort().map(function(id){
    return '<option value="' + esc(id) + '">' + esc(plcLabel(id)) + '</option>';
  }).join('');
  sel.value = cur;
}

/* ── 엑셀 — 적용된 기간의 이력(전 설비)을 BCF 호기별 시트로 ── */
function downloadExcel(){
  if(typeof XLSX === 'undefined'){ alert('라이브러리 로드 중입니다. 잠시 후 다시 시도해주세요.'); return; }
  var all = buildAllRowsForExport();
  if(!all.length){ alert('내보낼 데이터가 없습니다.'); return; }
  var wb = XLSX.utils.book_new();
  var HEADER = ['No','발생시각','설비','태그명','알람내용','발생값','해제시각','상태'];
  for(var i = 1; i <= 12; i++){
    var id = 'dongwoo_' + pad(i), label = 'BCF_' + pad(i);
    var rows = all.filter(function(r){ return r.plcId === id; });
    rows.sort(function(a, b){ return (a.occurTime || '') < (b.occurTime || '') ? -1 : 1; });
    var wsData = [HEADER];
    rows.forEach(function(r, n){
      wsData.push([n + 1, r.occurTime || '-', label, r.tagName || '-', r.alarmMsg || '-',
        r.valueAtOccur != null ? r.valueAtOccur : '-', r.clearTime || '', r.isActive ? '활성' : '해제']);
    });
    var ws = XLSX.utils.aoa_to_sheet(wsData);
    ws['!cols'] = [{wch:5},{wch:22},{wch:10},{wch:28},{wch:45},{wch:12},{wch:22},{wch:8}];
    XLSX.utils.book_append_sheet(wb, ws, label);
  }
  var f = cond.from <= cond.to ? cond.from : cond.to, t = cond.from <= cond.to ? cond.to : cond.from;
  XLSX.writeFile(wb, '알람이력_' + f + '_' + t + '.xlsx');
}
/* 설비 · 상태 조건과 상관없이 조회한 기간 전체 */
function buildAllRowsForExport(){
  var sp = document.getElementById('selPlc').value, ss = document.getElementById('selState').value;
  document.getElementById('selPlc').value = ''; document.getElementById('selState').value = 'all';
  var rows = buildRows();
  document.getElementById('selPlc').value = sp; document.getElementById('selState').value = ss;
  return rows;
}

/* ── 이벤트 연결 · 시작 ── */
document.getElementById('quickSeg').addEventListener('click', function(e){
  var b = e.target.closest('button'); if(b) pickQuick(b);
});
['dateFrom', 'dateTo'].forEach(function(id){
  var el = document.getElementById(id);
  el.addEventListener('change', function(){ markQuick(null); });
  el.addEventListener('keydown', function(e){ if(e.key === 'Enter') search(); });
});

(function init(){
  var f = daysAgo(29), t = daysAgo(0);
  document.getElementById('dateFrom').value = f;
  document.getElementById('dateTo').value = t;
  cond = { from: f, to: t };
  fetchActive().then(function(){ return fetchRange(); }).then(fillPlcSelect);
  fetchHistory();
  setInterval(fetchActive, 2000);
  setInterval(function(){ fetchHistory(); fetchRange().then(fillPlcSelect); }, 30000);
  setInterval(function(){ renderTable(true); }, 60000);      // 경과 시간 — 1분마다
})();
</script>
</body>
</html>
