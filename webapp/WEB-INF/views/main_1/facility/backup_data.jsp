<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common_style.jsp" %>
<style>/* 무채색 통일 — 이 화면의 강조색(파랑)을 진회색으로, 바깥 바탕을 공통 회색으로 */
:root{--primary:#343b45;--primary-d:#1d2530;--primary-l:#f1f3f5;--primary-m:#c7cdd4}
html,body{background:#f3f4f6}</style>
<% String ctx = request.getContextPath(); %>
<link rel="stylesheet" href="<%= ctx %>/css/tabulator/tabulator_simple.css">
<script src="<%= ctx %>/js/highchart/highcharts.js"></script>
<script src="<%= ctx %>/js/tabulator/tabulator.js"></script>
<style>
/* BACKUP-DATA — 알람 이력 · 알람 랭킹과 같은 평평한 먹색/회색 스타일 (모서리 2px, 그라디언트 · 이모지 없음) */
* { box-sizing: border-box; margin: 0; padding: 0; }
:root {
  --ink:#1d2733; --sub:#4d5966; --faint:#5a6572; --rule:#c7cdd4; --line:#d9dee3; --head:#e9edf1; --soft:#f5f7f9;
  --lift:0 1px 2px rgba(20,28,38,.06), 0 2px 6px rgba(20,28,38,.04);
}
html, body {
  height:100%; font-family:'Segoe UI','Malgun Gothic',sans-serif;
  background:#f3f4f6; color:var(--ink); overflow:hidden;
}
.bd-wrap { display:flex; flex-direction:column; height:100vh; padding:20px 24px 24px; gap:12px; }

/* ── 제목 · 탭 ── */
.bd-topbar { display:flex; align-items:center; gap:18px; flex-shrink:0; }
.bd-topbar.tb-card { margin-bottom:0; padding:10px 12px; }
.bd-title { font-size:18px; font-weight:700; letter-spacing:.02em; white-space:nowrap; }
.bd-range { font-size:12px; color:var(--faint); white-space:nowrap; }
.bd-divider { width:1px; height:18px; background:var(--rule); }
.bd-wrap > .pg-tabs { margin:0; flex-shrink:0; }
.bd-spacer { flex:1; }
.bd-content { flex:1; min-height:0; position:relative; }
.bd-panel { position:absolute; inset:0; display:none; flex-direction:column; gap:10px; }
.bd-panel.active { display:flex; }
.bd-card { background:#fff; border:1px solid var(--rule); border-radius:2px; box-shadow:var(--lift); overflow:hidden; }
.bd-card-header {
  display:flex; align-items:center; gap:8px; height:36px; padding:0 14px; flex-shrink:0;
  background:var(--head); border-bottom:1px solid #b3bcc6; font-size:12px; font-weight:600;
}

/* ── 필터 행 ── */
.filter-row {
  display:flex; align-items:center; gap:8px; padding:10px 14px;
  border-bottom:1px solid var(--line); background:#fff; flex-shrink:0; flex-wrap:wrap;
}
.filter-row label { font-size:12px; font-weight:500; color:var(--faint); }
.filter-row input[type="datetime-local"], .filter-row input[type="date"], .filter-row select {
  height:32px; border:1px solid var(--rule); border-radius:2px; padding:0 8px;
  font-family:inherit; font-size:12px; color:var(--ink); background:#fff; outline:none;
}
.filter-row input:focus, .filter-row select:focus { border-color:var(--ink); }
.filter-row input[readonly] { background:var(--soft); color:var(--faint); cursor:default; }
.btn-primary, .btn-alarm, .btn-excel {
  height:32px; padding:0 14px; border-radius:2px; font-family:inherit; font-size:12px; font-weight:600;
  cursor:pointer; transition:background .13s, border-color .13s;
}
.btn-primary, .btn-alarm { background:#343b45; color:#fff; border:1px solid #343b45; }
.btn-primary:hover, .btn-alarm:hover { background:#1d2530; border-color:#1d2530; }
.btn-excel { background:#fff; color:var(--ink); border:1px solid var(--rule); }
.btn-excel:hover { background:#f1f3f5; }
.btn-primary:focus-visible, .btn-alarm:focus-visible, .btn-excel:focus-visible { outline:2px solid var(--ink); outline-offset:1px; }
.result-count { margin-left:auto; font-size:12px; color:var(--faint); font-weight:500; }

/* ── 트렌드 바디 ── */
.trend-body { display:grid; grid-template-columns:160px 160px 1fr; flex:1; min-height:0; overflow:hidden; }
.series-panel, .lot-panel { border-right:1px solid var(--line); background:#fff; display:flex; flex-direction:column; overflow:hidden; }
.series-panel-hd, .lot-panel-hd {
  height:32px; padding:0 10px; font-size:12px; font-weight:600; color:var(--ink);
  border-bottom:1px solid var(--line); background:var(--soft); flex-shrink:0;
  display:flex; align-items:center; justify-content:space-between;
}
.series-panel-hd button {
  font:inherit; font-size:12px; font-weight:500; color:var(--sub); background:none; border:none; cursor:pointer; padding:0;
  text-decoration:underline; text-underline-offset:3px;
}
.series-panel-hd button:hover { color:var(--ink); }
.series-list { flex:1; overflow-y:auto; padding:6px 0; }
.series-item { display:flex; align-items:center; gap:6px; padding:4px 10px; cursor:pointer; font-size:12px; color:var(--ink); transition:background .1s; }
.series-item:hover { background:var(--soft); }
.series-item input[type="checkbox"] { cursor:pointer; accent-color:#343b45; }
.series-dot { width:10px; height:10px; border-radius:50%; flex-shrink:0; }
/* 로트 패널 */
.lot-search-wrap { padding:6px 8px; border-bottom:1px solid var(--line); flex-shrink:0; }
.lot-search-wrap input { width:100%; height:26px; border:1px solid var(--rule); border-radius:2px; padding:0 8px; font-family:inherit; font-size:12px; outline:none; }
.lot-search-wrap input:focus { border-color:var(--ink); }
.lot-list { flex:1; overflow-y:auto; padding:2px 0; }
.lot-item { padding:6px 10px; font-size:12px; cursor:pointer; border-bottom:1px solid var(--hair, #e8ebef); line-height:1.4; transition:background .1s; }
.lot-item:hover { background:var(--soft); }
.lot-item.active { background:#e4e9ef; border-left:3px solid var(--ink); padding-left:7px; }
.lot-item .lot-no { font-weight:600; color:var(--ink); }
.lot-item .lot-sub { color:var(--faint); font-size:12px; }
/* 로트 바 */
.jacup-bar {
  background:#fff; border-bottom:1px solid var(--line); padding:7px 12px;
  display:none; flex-wrap:wrap; align-items:center; gap:6px; flex-shrink:0; margin:0;
}
.jacup-pill {
  display:inline-flex; align-items:center; gap:5px; padding:2px 9px; border-radius:2px;
  border:1px solid var(--rule); background:#fff; font-size:12px; font-weight:500; color:var(--ink);
  cursor:pointer; transition:background .13s; user-select:none;
}
.jacup-pill:hover { background:var(--soft); }
.jacup-pill.hidden { opacity:.4; text-decoration:line-through; }
.jacup-pill-dot { width:7px; height:7px; border-radius:50%; background:#DD6B20; flex-shrink:0; }
.cht-jacup-lbl { display:inline-block; background:rgba(221,107,32,0.45) !important; backdrop-filter:blur(2px); color:#fff; font-size:11px; font-weight:700; padding:2px 7px; border-radius:2px; line-height:1.5; }
.chart-wrap { flex:1; min-width:0; display:flex; flex-direction:column; gap:0; }
#trendChart { flex:1; min-height:0; }

/* ── 알람 테이블 ── */
.table-area { flex:1; min-height:0; display:block; overflow:hidden; background:#fff; }
#alarm-table { height:100%; }
.tabulator { border:none !important; background:#fff !important; }
.tabulator .tabulator-header { background:var(--head) !important; border-bottom:1px solid #b3bcc6 !important; }
.tabulator .tabulator-header .tabulator-col { background:var(--head) !important; font-size:12px !important; font-weight:500 !important; color:var(--ink) !important; border-right:1px solid var(--line) !important; }
.tabulator .tabulator-row { font-size:12px !important; border-bottom:1px solid var(--line) !important; }
.tabulator .tabulator-row:hover { background:#f7f8fa !important; }
.tabulator .tabulator-row .tabulator-cell { padding:6px 8px !important; border-right:1px solid var(--line) !important; }
.tabulator .tabulator-row.tabulator-row-even { background:#fff !important; }
.cell-bcf { font-weight:600; color:var(--ink); }

/* ── 로딩 오버레이 ── */
.loading-overlay {
  position:absolute; inset:0; background:rgba(255,255,255,.8);
  display:none; align-items:center; justify-content:center; z-index:99; flex-direction:column; gap:12px;
}
.loading-overlay.show { display:flex; }
.spinner { width:30px; height:32px; border:3px solid #d9dee3; border-top-color:#343b45; border-radius:50%; animation:spin .7s linear infinite; }
@keyframes spin { to { transform:rotate(360deg); } }
.loading-overlay span { font-size:12px; font-weight:500; color:var(--sub); }
</style>
</head>

<body>
<div class="bd-wrap">

  <!-- ── 탭 바 ── -->
  <div class="bd-topbar tb-card">
    <span class="bd-title">BACKUP-DATA</span>
    <div class="bd-spacer"></div>
    <span class="bd-range">데이터 범위: 2026-07-13 까지</span>
  </div>

  <div class="pg-tabs bd-tabs">
    <button class="active" id="tab-trend" onclick="switchTab('trend')">트렌드</button>
    <button class="alarm-tab" id="tab-alarm" onclick="switchTab('alarm')">과거 알람</button>
  </div>

  <div class="bd-content">

    <!-- ────── 트렌드 패널 ────── -->
    <div class="bd-panel active" id="panel-trend">
      <div class="bd-card" style="display:flex;flex-direction:column;flex:1;min-height:0;position:relative;">
        <div class="bd-card-header">트렌드 조회 (htms DB)</div>
        <div class="filter-row">
          <label>설비</label>
          <select id="trend-equip" onchange="loadTrend()">
            <option value="1">BCF1</option>
            <option value="2">BCF2</option>
            <option value="3">BCF3</option>
            <option value="4">BCF4</option>
            <option value="5">BCF5</option>
            <option value="6">BCF6</option>
            <option value="7">BCF7</option>
            <option value="8">BCF8</option>
            <option value="9">BCF9</option>
            <option value="10">BCF10</option>
            <option value="11">BCF11</option>
            <option value="12">BCF12</option>
          </select>
          <label>시작</label>
          <input type="datetime-local" id="trend-start" value="2026-07-03T00:00" max="2026-07-13T23:59">
          <label>종료</label>
          <input type="datetime-local" id="trend-end"   value="2026-07-13T23:59" max="2026-07-13T23:59">
          <button class="btn-primary" onclick="loadTrend()">조회</button>
          <button class="btn-excel" id="btn-png" onclick="downloadChartPng()" style="display:none">PNG</button>
          <button class="btn-excel btn-xls" id="btn-xls" onclick="downloadChartXls()" style="display:none" title="엑셀 저장"><svg class="xls-ic" viewBox="0 0 24 24" width="14" height="14" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M14 3H6a1 1 0 0 0-1 1v16a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1V8z"/><path d="M14 3v5h5"/><path d="m9.5 12 5 5"/><path d="m14.5 12-5 5"/></svg>XLS</button>
          <span class="result-count" id="trend-count"></span>
        </div>
        <!-- 로딩 오버레이 (트렌드) -->
        <div class="loading-overlay" id="trend-loading">
          <div class="spinner"></div>
          <span id="trend-loading-msg">조회 중...</span>
        </div>
        <div class="trend-body">
          <!-- 좌1: 로트 검색 -->
          <div class="lot-panel">
            <div class="lot-panel-hd">로트</div>
            <div class="lot-search-wrap">
              <input type="text" id="lot-search" placeholder="로트번호 검색..." oninput="filterLotList()">
            </div>
            <div class="lot-list" id="lot-list">
              <div style="padding:16px 10px;font-size:12px;color:#5a6572;">조회 후 표시</div>
            </div>
          </div>
          <!-- 좌2: 시리즈 선택 -->
          <div class="series-panel">
            <div class="series-panel-hd">
              표시 항목
              <button onclick="toggleAllSeries(true)">전체</button>
            </div>
            <div class="series-list" id="series-list">
              <div style="padding:20px 10px;font-size:12px;color:#5a6572;">조회 후 표시</div>
            </div>
          </div>
          <!-- 우: 차트 -->
          <div class="chart-wrap">
            <div class="jacup-bar" id="lot-bar"></div>
            <div id="trendChart"></div>
          </div>
        </div>
      </div>
    </div>

    <!-- ────── 과거 알람 패널 ────── -->
    <div class="bd-panel" id="panel-alarm">
      <div class="bd-card" style="display:flex;flex-direction:column;flex:1;min-height:0;">
        <div class="bd-card-header">과거 알람 이력 (htms DB)</div>
        <div class="filter-row">
          <label>설비</label>
          <select id="alarm-equip">
            <option value="0">-- 전체 --</option>
            <option value="1"    selected>BCF1</option>
            <option value="2">BCF2</option>
            <option value="4">BCF3</option>
            <option value="8">BCF4</option>
            <option value="16">BCF5</option>
            <option value="32">BCF6</option>
            <option value="64">BCF7</option>
            <option value="128">BCF8</option>
            <option value="256">BCF9</option>
            <option value="512">BCF10</option>
            <option value="1024">BCF11</option>
            <option value="2048">BCF12</option>
          </select>
          <label>시작일</label>
          <input type="date" id="alarm-start" value="2026-07-11">
          <label>종료일</label>
          <input type="date" id="alarm-end"   value="2026-07-13">
          <button class="btn-alarm" onclick="loadAlarms()">조회</button>
          <button class="btn-excel btn-xls" onclick="exportExcel()" title="엑셀 저장"><svg class="xls-ic" viewBox="0 0 24 24" width="14" height="14" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M14 3H6a1 1 0 0 0-1 1v16a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1V8z"/><path d="M14 3v5h5"/><path d="m9.5 12 5 5"/><path d="m14.5 12-5 5"/></svg>XLS</button>
          <span class="result-count" id="alarm-count"></span>
        </div>
        <div class="table-area">
          <div id="alarm-table"></div>
        </div>
      </div>
    </div>

  </div>
</div>

<script>
var CTX = '<%= ctx %>';

/* BCF호기 → EQUT_CD 매핑 (trend.jsp와 동일) */
var EQUT_MAP = {
  '1':'2420M001','2':'2420M002','3':'2420M003','4':'2420M004',
  '5':'2420M005','6':'2420M011','7':'2420M006','8':'2420M007',
  '9':'2420M008','10':'2420M009','11':'2420M010','12':'2421M002'
};

var bdJacups    = [];
var bdJacupVis  = {};
var bdLotAll    = [];  /* 전체 로트 목록 (검색용) */

/* ════════════════════════════
   공통
════════════════════════════ */
function switchTab(tab) {
  ['trend','alarm'].forEach(function(t) {
    document.getElementById('tab-'   + t).classList.toggle('active', t === tab);
    document.getElementById('panel-' + t).classList.toggle('active', t === tab);
  });
}

/* ════════════════════════════
   트렌드 (htms bcfN_)
════════════════════════════ */
var COLORS = [
  '#3182CE','#E53E3E','#38A169','#D69E2E','#805AD5',
  '#2B6CB0','#C53030','#276749','#B7791F','#6B46C1',
  '#0BC5EA','#F6AD55','#68D391','#FC8181','#B794F4','#F687B3'
];

var trendChart   = null;
var trendRawData = [];
var seriesMeta   = []; /* [{col, label, color, active}] */

/* BCF별 컬럼 한글명 매핑 (미정의 컬럼은 Data번호로 fallback) */
var BCF_COMMON_1_5 = {
  Data1:'침탄온도PV', Data2:'침탄온도SP', Data3:'CP PV',    Data4:'CP SP',
  Data5:'유조온도PV', Data6:'유조온도SP', Data7:'C3H8 유량'
};
var BCF_COMMON_7_10_12 = {
  Data1:'침탄온도PV', Data2:'침탄온도SP', Data3:'CP PV',    Data4:'CP SP',
  Data5:'유조온도PV', Data6:'유조온도SP', Data7:'C3H8 유량', Data8:'NH3 유량'
};
var BCF_LABEL_MAP = {
  '1':  BCF_COMMON_1_5,
  '2':  BCF_COMMON_1_5,
  '3':  BCF_COMMON_1_5,
  '4':  BCF_COMMON_1_5,
  '5':  BCF_COMMON_1_5,
  '6':  {
    Data1:'예열온도PV',      Data2:'예열온도SP',
    Data3:'가열온도PV',      Data4:'가열온도SP',
    Data5:'침탄1온도PV',     Data6:'침탄1온도SP',
    Data7:'침탄2온도PV',     Data8:'침탄2온도SP',
    Data9:'강온온도PV',      Data10:'강온온도SP',
    Data11:'가열 CP PV',     Data12:'가열 CP SP',
    Data13:'침탄 CP PV',     Data14:'침탄 CP SP',
    Data15:'가열 C3H8 유량', Data16:'침탄 C3H8 유량'
  },
  '7':  BCF_COMMON_7_10_12,
  '8':  BCF_COMMON_7_10_12,
  '9':  BCF_COMMON_7_10_12,
  '10': BCF_COMMON_7_10_12,
  '11': {
    Data1:'1실온도PV',  Data2:'1실온도SP',
    Data3:'2실온도PV',  Data4:'2실온도SP',
    Data5:'냉각실온도PV', Data6:'냉각실온도SP',
    Data7:'1실 CP PV', Data8:'1실 CP SP',
    Data9:'2실 CP PV', Data10:'2실 CP SP',
    Data11:'1실 C3H8', Data12:'2실 C3H8'
  },
  '12': BCF_COMMON_7_10_12
};

Highcharts.setOptions({
  lang: { months:['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월'],
          shortMonths:['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'],
          weekdays:['일','월','화','수','목','금','토'] }
});

function fmtDt(d) {
  return d.getFullYear() + '-'
    + String(d.getMonth()+1).padStart(2,'0') + '-'
    + String(d.getDate()).padStart(2,'0') + 'T'
    + String(d.getHours()).padStart(2,'0') + ':'
    + String(d.getMinutes()).padStart(2,'0');
}

function setTrendLoading(on, msg) {
  var ov = document.getElementById('trend-loading');
  ov.classList.toggle('show', on);
  if (msg) document.getElementById('trend-loading-msg').textContent = msg;
}

function loadTrend() {
  var bcf      = document.getElementById('trend-equip').value;
  var fromVal  = document.getElementById('trend-start').value;
  var toVal    = document.getElementById('trend-end').value;
  if (!fromVal || !toVal) return;

  var diffDays = (new Date(toVal) - new Date(fromVal)) / (1000 * 60 * 60 * 24);

  if (diffDays >= 14) {
    alert('조회 기간이 너무 깁니다.\n14일 이상은 데이터가 너무 많아 조회할 수 없습니다.\n기간을 줄여주세요.');
    return;
  }
  if (diffDays >= 10) {
    if (!confirm('조회 기간이 ' + Math.ceil(diffDays) + '일입니다.\n데이터가 많아 로딩이 오래 걸릴 수 있습니다.\n계속 조회하시겠습니까?')) return;
  }

  var from = fromVal.replace('T',' ') + ':00';
  var to   = toVal.replace('T',' ')   + ':00';
  var bcfLabel = 'BCF' + bcf;
  var cnt  = document.getElementById('trend-count');

  console.log('[BACKUP-TREND] 조회 시작', { 설비: bcfLabel, from: from, to: to });
  setTrendLoading(true, bcfLabel + ' 조회 중...');
  cnt.textContent = '';

  var url = CTX + '/backup/trend/data?bcf=' + bcf
          + '&from=' + encodeURIComponent(from)
          + '&to='   + encodeURIComponent(to);

  fetch(url)
    .then(function(r){
      console.log('[BACKUP-TREND] HTTP 응답', r.status, r.url);
      if (!r.ok) throw new Error('HTTP ' + r.status);
      return r.json();
    })
    .then(function(rows){
      setTrendLoading(false);
      if (!Array.isArray(rows)){
        console.error('[BACKUP-TREND] 실패 응답', rows);
        cnt.textContent = '오류';
        alert('조회 실패: ' + (rows.error || JSON.stringify(rows)));
        return;
      }
      trendRawData = rows;
      cnt.textContent = '총 ' + rows.length.toLocaleString() + '행';
      console.log('[BACKUP-TREND] 성공', { 설비: bcfLabel, 행수: rows.length, 샘플: rows[0] || null });
      buildSeriesPanel(rows);
      renderTrendChart();
      document.getElementById('btn-png').style.display = '';
      document.getElementById('btn-xls').style.display = '';
      loadBdJacup(bcf, from, to);
    })
    .catch(function(e){
      setTrendLoading(false);
      cnt.textContent = '오류';
      console.error('[BACKUP-TREND] 통신 오류', e);
      alert('통신 오류: ' + e.message);
    });
}

/* 데이터에서 유효 컬럼(비제로 존재) 검출 */
function buildSeriesPanel(rows) {
  if (!rows.length) return;

  var bcf      = document.getElementById('trend-equip').value;
  var labelMap = BCF_LABEL_MAP[bcf] || {};

  /* 컬럼 키 탐지 (Data1~Data16, 대소문자 무관) */
  var firstRow = rows[0];
  var allKeys  = Object.keys(firstRow);
  var dataCols = allKeys.filter(function(k){ return /^[Dd]ata\d+$/.test(k); })
                        .sort(function(a,b){
                          return parseInt(a.replace(/\D/g,'')) - parseInt(b.replace(/\D/g,''));
                        });

  /* 비제로 컬럼 필터 */
  var activeCols = dataCols.filter(function(col){
    return rows.some(function(row){ return parseFloat(row[col]) !== 0; });
  });

  /* 컬럼 키를 정규화 (DB 반환 키 대소문자 무관하게 labelMap 조회) */
  function getLabel(col) {
    var normalized = col.charAt(0).toUpperCase() + col.slice(1).toLowerCase()
                       .replace(/(\d+)$/, function(m){ return m; });
    /* "data1" → "Data1" 형태로 */
    var key = 'Data' + col.replace(/\D/g,'');
    return labelMap[key] || col;
  }

  seriesMeta = dataCols.map(function(col, i){
    return { col: col, label: getLabel(col), color: COLORS[i % COLORS.length], active: activeCols.indexOf(col) !== -1 };
  });

  /* 체크박스 렌더 */
  var html = '';
  seriesMeta.forEach(function(s, i){
    html += '<label class="series-item">'
          + '<input type="checkbox" ' + (s.active ? 'checked' : '') + ' data-idx="' + i + '" onchange="onSeriesToggle(this)">'
          + '<span class="series-dot" style="background:' + s.color + '"></span>'
          + s.label
          + '</label>';
  });
  document.getElementById('series-list').innerHTML = html;
}

function onSeriesToggle(chk) {
  var idx = parseInt(chk.getAttribute('data-idx'));
  seriesMeta[idx].active = chk.checked;
  if (trendChart) {
    var series = trendChart.series[idx];
    if (series) series.setVisible(chk.checked, true);
  }
}

function toggleAllSeries(show) {
  document.querySelectorAll('#series-list input[type=checkbox]').forEach(function(chk){
    chk.checked = show;
    var idx = parseInt(chk.getAttribute('data-idx'));
    seriesMeta[idx].active = show;
    if (trendChart) {
      var s = trendChart.series[idx];
      if (s) s.setVisible(show, false);
    }
  });
  if (trendChart) trendChart.redraw();
}

/* ── 유량/가스 태그 판별 ── */
function isFlowLabel(label) {
  return /c3h8|nh3|유량/i.test(label);
}
function isCpLabel(label) {
  return /\bcp\b/i.test(label);
}
/* BCF별 유량 환산 (trend.jsp 기준) */
function scaleFlow(v, label, bcf) {
  if (v > 30000) return null;
  var lbl = (label || '').toLowerCase();
  if (/c3h8/.test(lbl)) {
    if (bcf === '11') return v;
    if (bcf === '7')  return v / 200;
    if (bcf === '5' || bcf === '8' || bcf === '10') return v * 0.00125;
    if (bcf === '9')  return v * 0.0049;
    if (bcf === '12') return v;
    if (bcf === '2')  return v * 0.00152;
    if (bcf === '6')  return v * 0.01;
    return (v / 1000) * 3.1;
  }
  if (/nh3/.test(lbl)) {
    if (bcf === '9')  return v / 100;
    if (bcf === '10') return v / 10;
    if (bcf === '12') return v;
  }
  return v >= 1000 ? v / 1000 : v / 100;
}

function renderTrendChart() {
  if (!trendRawData.length || !seriesMeta.length) return;

  /* X축 타임스탬프 배열 */
  var times = trendRawData.map(function(row){
    var key = Object.keys(row).find(function(k){ return k.toLowerCase() === 'datadate'; });
    return new Date(row[key]).getTime();
  });

  var bcf = document.getElementById('trend-equip').value;

  /* 시리즈 빌드 (스케일 적용 — trend.jsp 기준) */
  var series = seriesMeta.map(function(s){
    var isFlow = isFlowLabel(s.label);
    var isCp   = !isFlow && isCpLabel(s.label);
    var isC3h8 = isFlow && /c3h8/i.test(s.label);
    var lbl    = s.label.toLowerCase();
    var data = trendRawData.map(function(row, i){
      var v = parseFloat(row[s.col]);
      if (isNaN(v)) return [times[i], null];
      if (isFlow) {
        return [times[i], scaleFlow(v, s.label, bcf)];
      }
      /* CP 보정 */
      if (isCp) {
        if (bcf === '7' || bcf === '9') v = v * 2;
        if (bcf === '6') v = v * 0.001;
        if (bcf === '9' && v >= 60) v = 0;
      }
      /* 온도 보정 */
      if (bcf === '9' && /유조.*sp/.test(lbl))              v = v + 9;
      if (bcf === '9' && /유조.*온도|온도.*유조/.test(lbl))  v = v - 9;
      if (bcf === '7' && /유조.*온도|온도.*유조/.test(lbl))  v = v + 8;
      return [times[i], v];
    });
    return {
      name:      s.label,
      data:      data,
      color:     s.color,
      lineWidth: 2.5,
      visible:   s.active,
      marker:    { enabled: false },
      yAxis:     isC3h8 ? 2 : ((isFlow || isCp) ? 1 : 0)
    };
  });

  var container = document.getElementById('trendChart');

  if (trendChart) {
    trendChart.destroy();
    trendChart = null;
  }

  trendChart = Highcharts.chart(container, {
    chart: {
      type: 'spline', animation: false,
      zoomType: 'x',
      backgroundColor: '#0F1923',
      plotBackgroundColor: '#0A1220',
      panning: { enabled: true, type: 'x' }, panKey: 'shift',
      style: { fontFamily: "'Segoe UI','Malgun Gothic',sans-serif" },
      height: null,
      resetZoomButton: { position: { align: 'right', x: -10, y: 10 } }
    },
    title:  { text: null },
    legend: { enabled: false },
    xAxis: {
      type: 'datetime',
      lineColor: '#2D3748', tickColor: '#2D3748', gridLineColor: '#1E2A3A',
      labels: { format: '{value:%m/%d %H:%M}', style: { fontSize:'10px', color:'#A0AEC0' } },
      crosshair: { color: 'rgba(99,179,237,.25)' }
    },
    yAxis: [
      { /* 온도 — trend.jsp 기준 */
        title: { text: null },
        min: 0, max: 1000, tickInterval: 50, endOnTick: false, maxPadding: 0,
        gridLineColor: '#1a2840',
        labels: { format: '{value}', style: { fontSize:'10px', color:'#8899bb' } }
      },
      { /* CP/NH3 — trend.jsp 기준 */
        title: { text: null }, opposite: true,
        min: 0, max: 2.0, tickInterval: 0.1, endOnTick: false, maxPadding: 0,
        gridLineColor: 'transparent',
        labels: { format: '{value:.2f}', style: { fontSize:'10px', color:'#4ADE80' } }
      },
      { /* c3h8 — trend.jsp 기준 */
        title: { text: null }, opposite: true,
        min: 0, max: 10, tickInterval: 1, endOnTick: false, maxPadding: 0,
        gridLineColor: 'transparent',
        labels: { format: '{value:.1f}', style: { fontSize:'10px', color:'#22D3EE' } }
      }
    ],
    tooltip: {
      shared: true,
      backgroundColor: '#2D3748',
      borderColor: '#4A5568',
      borderRadius: 8,
      style: { color: '#F7FAFC', fontSize: '11px' },
      xDateFormat: '%Y-%m-%d %H:%M:%S',
      pointFormatter: function() {
        if (!this.series.visible || this.y === null) return '';
        var v = this.y;
        var dec = isFlowLabel(this.series.name) ? 2 : (isCpLabel(this.series.name) ? 3 : 1);
        return '<span style="color:' + this.series.color + '">&#9679;</span> '
             + this.series.name + ': <b>' + v.toFixed(dec) + '</b><br/>';
      }
    },
    plotOptions: { spline: { states: { hover: { lineWidth: 2 } } } },
    credits: { enabled: false },
    series: series
  });
  setTimeout(function(){ renderLotBar(); applyBdJacupToChart(); }, 100);
}

/* ════════════════════════════
   로트 (작업지시) 기능
════════════════════════════ */
var MAX_DT = '2026-07-13T23:59';

function loadBdJacup(bcf, from, to) {
  var equtCd = EQUT_MAP[bcf] || '';
  if (!equtCd) return;
  fetch(CTX + '/work/jacup/range?equtCd=' + encodeURIComponent(equtCd)
      + '&from=' + encodeURIComponent(from) + '&to=' + encodeURIComponent(to))
    .then(function(r){ return r.ok ? r.json() : []; })
    .then(function(d){
      bdJacups = Array.isArray(d) ? d : [];
      bdLotAll = bdJacups.slice();
      bdJacups.forEach(function(j){
        if (bdJacupVis[j.WORK_INDCT_NUM] === undefined) bdJacupVis[j.WORK_INDCT_NUM] = true;
      });
      renderLotList('');
      renderLotBar();
      applyBdJacupToChart();
    })
    .catch(function(){ bdJacups = []; renderLotList(''); renderLotBar(); });
}

function lotVal(r, k) { return r[k] || r[k.toLowerCase()] || ''; }

function fmtDtInput(ts) {
  var d = new Date(ts);
  return d.getFullYear() + '-'
    + String(d.getMonth()+1).padStart(2,'0') + '-'
    + String(d.getDate()).padStart(2,'0') + 'T'
    + String(d.getHours()).padStart(2,'0') + ':'
    + String(d.getMinutes()).padStart(2,'0');
}

function jumpToLot(no) {
  var j = bdLotAll.find(function(x){ return lotVal(x,'WORK_INDCT_NUM') === no; });
  if (!j) return;
  var st = lotVal(j,'START_DTTM');
  var en = lotVal(j,'END_DTTM') || st;
  if (!st) return;
  var PAD = 10 * 60 * 1000;
  var from = new Date(new Date(st).getTime() - PAD);
  var to   = new Date(new Date(en).getTime() + PAD);
  var toStr = fmtDtInput(Math.min(to.getTime(), new Date(MAX_DT).getTime()));
  document.getElementById('trend-start').value = fmtDtInput(from.getTime());
  document.getElementById('trend-end').value   = toStr;
  loadTrend();
}

function renderLotList(q) {
  var list = document.getElementById('lot-list');
  var items = bdLotAll.filter(function(j){
    if (!q) return true;
    var no = lotVal(j,'WORK_INDCT_NUM'), cu = lotVal(j,'CUST_COMP_NM'), pr = lotVal(j,'PROD_MM');
    return (no+cu+pr).toLowerCase().indexOf(q.toLowerCase()) !== -1;
  });
  if (!items.length) {
    list.innerHTML = '<div style="padding:16px 10px;font-size:12px;color:#5a6572;">'+(bdLotAll.length?'검색 결과 없음':'로트 없음')+'</div>';
    return;
  }
  var html = '';
  items.forEach(function(j){
    var no = lotVal(j,'WORK_INDCT_NUM');
    var cu = lotVal(j,'CUST_COMP_NM') || '-';
    var pr = lotVal(j,'PROD_MM') || '-';
    var st = (lotVal(j,'START_DTTM')||'').slice(0,16);
    html += '<div class="lot-item" onclick="jumpToLot(\'' + no + '\')">'
          + '<div class="lot-no">' + no + '</div>'
          + '<div class="lot-sub">' + cu + '</div>'
          + '<div class="lot-sub">' + pr + '</div>'
          + '<div class="lot-sub">' + st + '</div>'
          + '</div>';
  });
  list.innerHTML = html;
}

function filterLotList() {
  renderLotList(document.getElementById('lot-search').value);
}

function toggleBdLot(no) {
  bdJacupVis[no] = (bdJacupVis[no] === false) ? true : false;
  renderLotBar();
  applyBdJacupToChart();
}

function renderLotBar() {
  var bar = document.getElementById('lot-bar');
  if (!bdJacups.length) { bar.style.display = 'none'; return; }
  bar.style.display = 'flex';
  var html = '<span style="font-size:12px;font-weight:700;color:#DD6B20;flex-shrink:0;margin-right:2px">작업지시</span>';
  bdJacups.forEach(function(j){
    var no  = lotVal(j,'WORK_INDCT_NUM');
    var vis = bdJacupVis[no] !== false;
    html += '<span class="jacup-pill' + (vis ? '' : ' hidden') + '" onclick="toggleBdLot(\'' + no + '\')">'
          + '<span class="jacup-pill-dot"></span>' + no + '</span>';
  });
  bar.innerHTML = html;
}

function applyBdJacupToChart() {
  if (!trendChart) return;
  var axis = trendChart.xAxis[0];
  (axis.plotLinesAndBands || []).slice().forEach(function(b){
    if (b.id && String(b.id).indexOf('bd-jacup-') === 0) axis.removePlotLine(b.id);
  });
  bdJacups.forEach(function(j){
    var no  = lotVal(j,'WORK_INDCT_NUM');
    if (bdJacupVis[no] === false) return;
    var ts  = new Date(lotVal(j,'START_DTTM')).getTime();
    if (isNaN(ts)) return;
    var cu  = lotVal(j,'CUST_COMP_NM'); var pr = lotVal(j,'PROD_MM');
    axis.addPlotLine({
      id: 'bd-jacup-' + no,
      value: ts, color: '#DD6B20', width: 1.5, dashStyle: 'ShortDash', zIndex: 5,
      label: {
        useHTML: true,
        text: '<span class="cht-jacup-lbl">'
            + (cu ? '&#127968; ' + cu + '<br>' : '')
            + (pr ? '<span style="font-size:12px;font-weight:500">' + pr + '</span><br>' : '')
            + '<span style="font-size:10px;font-weight:600;opacity:.82">' + no + '</span>'
            + '</span>',
        rotation: 0, align: 'left', x: 3, y: 14
      }
    });
  });
}

/* ── PNG 다운로드 ── */
function downloadChartPng() {
  if (!trendChart) { alert('먼저 차트를 조회하세요'); return; }
  var svg = trendChart.getSVG({ width: trendChart.chartWidth, height: trendChart.chartHeight });
  var blob = new Blob([svg], { type: 'image/svg+xml;charset=utf-8' });
  var url  = URL.createObjectURL(blob);
  var img  = new Image();
  img.onload = function() {
    var canvas = document.createElement('canvas');
    canvas.width  = trendChart.chartWidth;
    canvas.height = trendChart.chartHeight;
    var c2d = canvas.getContext('2d');
    c2d.fillStyle = '#0F1923';
    c2d.fillRect(0, 0, canvas.width, canvas.height);
    c2d.drawImage(img, 0, 0);
    URL.revokeObjectURL(url);
    var bcf  = 'BCF' + document.getElementById('trend-equip').value;
    var from = document.getElementById('trend-start').value.slice(0,13).replace('T','_');
    var a = document.createElement('a');
    a.download = 'trend_' + bcf + '_' + from + '.png';
    a.href = canvas.toDataURL('image/png');
    a.click();
  };
  img.src = url;
}

/* ── 엑셀 다운로드 ── */
function downloadChartXls() {
  if (!trendChart) { alert('먼저 차트를 조회하세요'); return; }
  var series = trendChart.series.filter(function(s){ return s.visible && s.data.length; });
  if (!series.length) { alert('표시 중인 데이터가 없습니다'); return; }

  var bcf  = 'BCF' + document.getElementById('trend-equip').value;
  var from = document.getElementById('trend-start').value.slice(0,16).replace('T',' ');

  // 시간 목록 수집 (전체 series 합집합, 정렬)
  var timeSet = {};
  series.forEach(function(s){ s.data.forEach(function(p){ timeSet[p.x] = true; }); });
  var times = Object.keys(timeSet).map(Number).sort(function(a,b){ return a-b; });

  // 헤더
  var header = ['시간'].concat(series.map(function(s){ return s.name; }));

  // 각 시간별 행 구성
  var rows = times.map(function(ts) {
    var dt = new Date(ts);
    var ymd = dt.getFullYear() + '-'
      + String(dt.getMonth()+1).padStart(2,'0') + '-'
      + String(dt.getDate()).padStart(2,'0') + ' '
      + String(dt.getHours()).padStart(2,'0') + ':'
      + String(dt.getMinutes()).padStart(2,'0') + ':'
      + String(dt.getSeconds()).padStart(2,'0');
    var row = [ymd];
    series.forEach(function(s) {
      var pt = s.data.find(function(p){ return p.x === ts; });
      row.push(pt ? (pt.y !== null && pt.y !== undefined ? pt.y : '') : '');
    });
    return row;
  });

  // CSV → BOM + UTF-8
  var csv = '﻿' + [header].concat(rows).map(function(r){
    return r.map(function(v){ return '"' + String(v).replace(/"/g,'""') + '"'; }).join(',');
  }).join('\r\n');

  var blob = new Blob([csv], { type: 'text/csv;charset=utf-8;' });
  var a = document.createElement('a');
  a.download = 'trend_' + bcf + '_' + from.replace(/[: ]/g,'-') + '.csv';
  a.href = URL.createObjectURL(blob);
  a.click();
  URL.revokeObjectURL(a.href);
}

/* ════════════════════════════
   과거 알람 (htms se)
════════════════════════════ */
var alarmTable = null;

function getBcf(source) {
  if (!source) return '-';
  var m = source.match(/^(BCF\d+)\./i);
  return m ? m[1] : source;
}

function initAlarmTable() {
  if (alarmTable) return;
  alarmTable = new Tabulator('#alarm-table', {
    data: [],
    layout: 'fitColumns',
    height: '100%',
    placeholder: '조건을 선택 후 조회하세요',
    columns: [
      { title: '#',      formatter: 'rownum', width: 45,  hozAlign: 'center', headerSort: false },
      { title: '설비',   field: 'source',     width: 65,  hozAlign: 'center',
        formatter: function(cell){ return '<span class="cell-bcf">' + getBcf(cell.getValue()) + '</span>'; }
      },
    
      { title: 'PV',     field: 'pv',         width: 160,  hozAlign: 'center' },
      { title: '설정값', field: 'tripValue',   width: 160,  hozAlign: 'center' },
      { title: '발생시간', field: 'timeAct',   minWidth: 140 },
        { title: '알람내용', field: 'descString', width: 550 }
    ]
  });
}

function loadAlarms() {
  var from = document.getElementById('alarm-start').value;
  var to   = document.getElementById('alarm-end').value;
  var mask = document.getElementById('alarm-equip').value || '0';
  if (!from || !to) { alert('기간을 선택하세요'); return; }
  initAlarmTable();
  var cnt = document.getElementById('alarm-count');
  cnt.textContent = '조회 중...';
  var url = CTX + '/backup/alarm/list?from=' + from + '&to=' + to + '&areaMask=' + mask;
  console.log('[BACKUP-ALARM] 조회 시작', { from: from, to: to, areaMask: mask });
  fetch(url)
    .then(function(r){
      console.log('[BACKUP-ALARM] HTTP 응답', r.status);
      if (!r.ok) throw new Error('HTTP ' + r.status);
      return r.json();
    })
    .then(function(data){
      if (!Array.isArray(data)){
        cnt.textContent = '오류';
        console.error('[BACKUP-ALARM] 실패 응답', data);
        alert('조회 실패: ' + (data.error || '오류'));
        return;
      }
      alarmTable.setData(data);
      cnt.textContent = '총 ' + data.length.toLocaleString() + '건';
      console.log('[BACKUP-ALARM] 성공', { 건수: data.length, 샘플: data[0] || null });
    })
    .catch(function(e){
      cnt.textContent = '오류';
      console.error('[BACKUP-ALARM] 통신 오류', e);
      alert('통신 오류: ' + e.message);
    });
}

function exportExcel() {
  var from = document.getElementById('alarm-start').value;
  var to   = document.getElementById('alarm-end').value;
  var mask = document.getElementById('alarm-equip').value || '0';
  if (!from || !to) { alert('기간을 선택하세요'); return; }
  location.href = CTX + '/backup/alarm/excel?from=' + from + '&to=' + to + '&areaMask=' + mask;
}

/* ════════════════════════════
   페이지 로드 시 자동 조회
════════════════════════════ */
document.addEventListener('DOMContentLoaded', function() {
  document.getElementById('trend-end').value   = '2026-07-13T23:59';
  document.getElementById('trend-start').value = '2026-07-12T12:00';

  document.getElementById('alarm-end').value   = '2026-07-13';
  document.getElementById('alarm-start').value = '2026-07-11';

  loadTrend();
});
</script>
</body>
</html>
