<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common_style.jsp" %>
<style>/* 무채색 통일 — 이 화면의 강조색(파랑)을 진회색으로, 바깥 바탕을 공통 회색으로 */
:root{--primary:#343b45;--primary-d:#1d2530;--primary-l:#f1f3f5;--primary-m:#c7cdd4}
html,body{background:#f3f4f6}</style>
<style>
/* ══ F/PROOF LIST ══
   알람 이력(YM 프론트 스타일)과 같은 틀 — 위 한 줄 제목 · 조회 줄 · 표 두 개(머리 #e9edf1, 행 40px, 세로 구분선).
   글씨는 색 없이(먹색 · 회색과 굵기). 좌: 세션 → 우: 선택한 세션의 알람 상세 */
.fl-page {
  --ink: #1d2733; --sub: #4d5966; --faint: #5a6572; --rule: #c7cdd4; --line: #d9dee3;
  --lift: 0 1px 2px rgba(20, 28, 38, .06), 0 2px 6px rgba(20, 28, 38, .04);
  height: 100vh; display: flex; flex-direction: column;
  padding: 20px 24px 24px; overflow: hidden;
  background: #f3f4f6; color: var(--ink); font-variant-numeric: tabular-nums;
}
.fl-page *, .fl-page *::before, .fl-page *::after { box-sizing: border-box; }

/* 위 한 줄 */
.fl-top { flex-shrink: 0; display: flex; align-items: baseline; gap: 14px; padding: 0; }
.fl-title { margin: 0; font-size: 18px; font-weight: 700; letter-spacing: .02em; white-space: nowrap; }

/* 조회 줄 */
.fl-filter { flex-shrink: 0; display: flex; flex-wrap: wrap; align-items: center; gap: 8px; padding: 0; }
.fl-date-input {
  width: 140px; height: 32px; padding: 0 10px; border: 1px solid var(--rule); border-radius: 2px;
  background: #fff; color: var(--ink); font-family: inherit; font-size: 13px; outline: none;
}
.fl-date-input:focus { border-color: var(--ink); }
.fl-sep { font-size: 12px; color: var(--faint); }
.fl-btn {
  height: 32px; padding: 0 14px; border: 1px solid var(--rule); border-radius: 2px;
  background: #fff; color: var(--ink); font-family: inherit; font-size: 13px; font-weight: 600; cursor: pointer;
}
.fl-btn:hover:not(:disabled) { background: #f1f3f5; }
.fl-btn:disabled { color: var(--faint); cursor: default; }
.fl-btn:focus-visible { outline: 2px solid var(--ink); outline-offset: 1px; }

/* 표 두 개 */
.fl-panels { flex: 1; min-height: 0; display: flex; gap: 12px; }
.fl-panel {
  min-width: 0; display: flex; flex-direction: column; overflow: hidden;
  border: 1px solid var(--rule); border-radius: 2px; background: #fff; box-shadow: var(--lift);
}
.fl-panel-sessions { flex: 0 0 44%; }
.fl-panel-detail { flex: 1; }
.fl-panel-hd {
  flex-shrink: 0; display: flex; align-items: center; justify-content: space-between;
  height: 36px; padding: 0 12px; border-bottom: 1px solid #b3bcc6; background: #e9edf1;
}
.fl-panel-title { font-size: 13px; font-weight: 600; color: var(--ink); }
.fl-badge { font-size: 12px; font-weight: 500; color: var(--sub); }

/* 세션 표 */
.fl-thead, .fl-session { display: grid; grid-template-columns: 76px 64px minmax(0, 1fr) minmax(0, 1fr); align-items: stretch; }
.fl-thead { flex-shrink: 0; height: 30px; border-bottom: 1px solid var(--line); background: #f5f7f9; }
.fl-thead > span { display: block; padding: 0 10px; line-height: 30px; font-size: 12px; font-weight: 500; color: var(--faint); white-space: nowrap; }
.fl-thead > span + span, .fl-session > * + * { border-left: 1px solid var(--line); }
.fl-thead > span:nth-child(-n+2), .fl-session > span:nth-child(-n+2) { text-align: center; }

.fl-list { flex: 1; min-height: 0; overflow-y: auto; overscroll-behavior: contain; scrollbar-width: thin; scrollbar-color: #c3c9d0 transparent; }
.fl-session { height: 40px; border-bottom: 1px solid var(--line); font-size: 13px; color: var(--sub); cursor: pointer; user-select: none; }
.fl-session > * { display: block; min-width: 0; padding: 0 10px; line-height: 40px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
/* 날짜별 구분 (흰색 / 옅은 회색 교번) */
.fl-date-c0 { background: #fff; }
.fl-date-c1 { background: #f8f9fb; }
.fl-session:hover { background: #f1f3f5; }
.fl-session.active { background: #e9edf1; box-shadow: inset 3px 0 0 var(--ink); }
.fl-equip { font-weight: 600; color: var(--ink); }
.fl-alarm-cnt { font-weight: 600; color: var(--ink); }
.fl-alarm-cnt.zero { font-weight: 400; color: var(--faint); }
.fl-time-val { color: var(--sub); }
.fl-time-null { font-weight: 600; color: var(--ink); }

/* 상세 표 */
.fl-detail-wrap { flex: 1; min-height: 0; overflow: auto; scrollbar-width: thin; scrollbar-color: #c3c9d0 transparent; }
.fl-table { width: 100%; border-collapse: collapse; font-size: 13px; }
.fl-table th {
  position: sticky; top: 0; z-index: 1; height: 30px; padding: 0 10px; text-align: left;
  background: #f5f7f9; border-bottom: 1px solid var(--line);
  font-size: 12px; font-weight: 500; color: var(--faint); white-space: nowrap;
}
.fl-table td { height: 40px; padding: 0 10px; border-bottom: 1px solid var(--line); color: var(--sub); white-space: nowrap; }
.fl-table th + th, .fl-table td + td { border-left: 1px solid var(--line); }
.fl-table tbody tr:hover td { background: #f7f8fa; }
.fl-tag-name { font-weight: 600; color: var(--ink); }
.fl-alarm-msg { color: var(--ink); }
.fl-time-cell { color: var(--sub); }
.fl-no-clear { font-weight: 600; color: var(--ink); }

.fl-empty { display: grid; place-items: center; height: 100%; min-height: 80px; font-size: 13px; color: var(--faint); }
.fl-empty-txt { font-size: 13px; }

.fl-mid { display: flex; flex-direction: column; align-items: center; justify-content: center; flex-shrink: 0; width: 20px; color: #5a6572; }
.fl-mid-arrow { font-size: 20px; line-height: 1; }

@media (max-height: 820px) {
  .fl-session { height: 34px; }
  .fl-session > * { line-height: 34px; }
  .fl-table td { height: 34px; }
}
</style>

<body>
<div class="page-wrap fl-page">

  <div class="tb-card">
  <header class="fl-top">
    <h2 class="fl-title">F/PROOF LIST</h2>
  </header>
  <div class="tb-sep"></div>

  <div class="fl-filter">
    <input type="date" class="fl-date-input" id="fromDate" aria-label="시작일">
    <span class="fl-sep" aria-hidden="true">~</span>
    <input type="date" class="fl-date-input" id="toDate" aria-label="종료일">
    <button type="button" class="fl-btn" onclick="loadSessions()">조회</button>
    <button type="button" class="fl-btn fl-btn-excel btn-xls" id="excelBtn" onclick="exportExcel()" title="엑셀 저장"><svg class="xls-ic" viewBox="0 0 24 24" width="14" height="14" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M14 3H6a1 1 0 0 0-1 1v16a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1V8z"/><path d="M14 3v5h5"/><path d="m9.5 12 5 5"/><path d="m14.5 12-5 5"/></svg>XLS</button>
  </div>
  </div>

  <div class="fl-panels">

    <!-- 좌측: 세션 목록 -->
    <section class="fl-panel fl-panel-sessions">
      <div class="fl-panel-hd">
        <span class="fl-panel-title">Fool Proof 세션</span>
        <span class="fl-badge badge-session" id="sessionBadge">0건</span>
      </div>
      <div class="fl-thead"><span>설비</span><span>알람</span><span>시작</span><span>종료</span></div>
      <div class="fl-list" id="sessionList">
        <div class="fl-empty"><div class="fl-empty-txt">날짜를 선택하고 조회하세요</div></div>
      </div>
    </section>

    <!-- 우측: 알람 상세 -->
    <section class="fl-panel fl-panel-detail">
      <div class="fl-panel-hd">
        <span class="fl-panel-title" id="detailTitle">알람 상세</span>
        <span class="fl-badge badge-alarm" id="alarmBadge">0건</span>
      </div>
      <div class="fl-detail-wrap" id="detailWrap">
        <div class="fl-empty"><div class="fl-empty-txt">세션을 선택하세요</div></div>
      </div>
    </section>

  </div>
</div>

<script src="https://unpkg.com/xlsx/dist/xlsx.full.min.js"></script>
<script>
var ROOT = '<%=request.getContextPath()%>';

/* ─── 오늘 날짜 기본값 ─── */
(function() {
  var d  = new Date();
  var yy = d.getFullYear();
  var mm = String(d.getMonth() + 1).padStart(2, '0');
  var dd = String(d.getDate()).padStart(2, '0');
  var s  = yy + '-' + mm + '-' + dd;
  document.getElementById('fromDate').value = s;
  document.getElementById('toDate').value   = s;
  loadSessions();
})();

/* ─── 세션 조회 ─── */
function loadSessions() {
  var from = document.getElementById('fromDate').value;
  var to   = document.getElementById('toDate').value;
  if (!from || !to) return;

  document.getElementById('sessionList').innerHTML =
    '<div class="fl-empty"><div class="fl-empty-txt">불러오는 중…</div></div>';
  resetDetail();

  fetch(ROOT + '/fprooflist/sessions?from=' + encodeURIComponent(from)
                                  + '&to='   + encodeURIComponent(to))
    .then(function(r) { return r.json(); })
    .then(function(list) {
      var el = document.getElementById('sessionList');
      document.getElementById('sessionBadge').textContent = (Array.isArray(list) ? list.length : 0) + '건';
      if (!Array.isArray(list) || !list.length) {
        el.innerHTML = '<div class="fl-empty">' +
                       '<div class="fl-empty-txt">조회된 세션이 없습니다</div></div>';
        return;
      }
      el.innerHTML = '';
      var colorIdx = 0;
      var lastDate = '';
      list.forEach(function(s) {
        var dateOnly = String(s.startTime).substring(0, 10);
        if (dateOnly !== lastDate) {
          if (lastDate !== '') colorIdx = (colorIdx + 1) % 2;
          lastDate = dateOnly;
        }
        el.appendChild(buildSession(s, colorIdx));
      });
    })
    .catch(function() {
      document.getElementById('sessionList').innerHTML =
        '<div class="fl-empty"><div class="fl-empty-txt">로드 실패</div></div>';
    });
}

/* ─── 세션 아이템 ─── */
function buildSession(s, colorIdx) {
  var div = document.createElement('div');
  div.className = 'fl-session fl-date-c' + (colorIdx || 0);
  var num    = parseInt(String(s.plcId).replace('dongwoo_', ''), 10);
  var cnt    = s.alarmCount || 0;
  var cntCls = cnt > 0 ? 'fl-alarm-cnt' : 'fl-alarm-cnt zero';
  var endHtml = s.endTime
    ? '<span class="fl-time-val">' + fmtDt(s.endTime) + '</span>'
    : '<span class="fl-time-null">미종료</span>';

  div.innerHTML =
    '<span class="fl-equip">' + num + '호기</span>' +
    '<span class="' + cntCls + '">' + cnt + '건</span>' +
    '<span class="fl-time-val">' + fmtDt(s.startTime) + '</span>' +
    endHtml;

  div.addEventListener('click', function() {
    document.querySelectorAll('.fl-session').forEach(function(e) { e.classList.remove('active'); });
    div.classList.add('active');
    loadDetail(s);
  });
  return div;
}

/* ─── 알람 상세 ─── */
function loadDetail(s) {
  var num = parseInt(String(s.plcId).replace('dongwoo_', ''), 10);
  document.getElementById('detailTitle').textContent = num + '호기 F/PROOF 알람';
  document.getElementById('detailWrap').innerHTML =
    '<div class="fl-empty"><div class="fl-empty-txt">불러오는 중…</div></div>';

  var url = ROOT + '/fprooflist/detail'
          + '?plcId=' + encodeURIComponent(s.plcId)
          + '&start=' + encodeURIComponent(s.startTime);
  if (s.endTime) url += '&end=' + encodeURIComponent(s.endTime);

  fetch(url)
    .then(function(r) { return r.json(); })
    .then(function(list) {
      var cnt = Array.isArray(list) ? list.length : 0;
      document.getElementById('alarmBadge').textContent = cnt + '건';
      var activeEl = document.querySelector('.fl-session.active .fl-alarm-cnt');
      if (activeEl) {
        activeEl.textContent = cnt + '건';
        activeEl.className = cnt > 0 ? 'fl-alarm-cnt' : 'fl-alarm-cnt zero';
      }
      var wrap = document.getElementById('detailWrap');
      if (!Array.isArray(list) || !list.length) {
        wrap.innerHTML = '<div class="fl-empty">' +
                         '<div class="fl-empty-txt">해당 구간 F/PROOF 알람 없음</div></div>';
        return;
      }
      var rows = list.map(function(a) {
        var clearCell = a.clearTime
          ? '<span class="fl-time-cell">' + fmtDt(a.clearTime) + '</span>'
          : '<span class="fl-no-clear">미해제</span>';
        return '<tr>' +
          '<td><span class="fl-tag-name">'  + esc(a.tagName)  + '</span></td>' +
          '<td><span class="fl-alarm-msg">' + esc(a.alarmMsg) + '</span></td>' +
          '<td><span class="fl-time-cell">' + fmtDt(a.occurTime) + '</span></td>' +
          '<td>' + clearCell + '</td>' +
          '</tr>';
      }).join('');

      wrap.innerHTML =
        '<table class="fl-table">' +
          '<thead><tr>' +
            '<th>태그명</th><th>알람 메시지</th><th>발생시각</th><th>해제시각</th>' +
          '</tr></thead>' +
          '<tbody>' + rows + '</tbody>' +
        '</table>';
    })
    .catch(function() {
      document.getElementById('detailWrap').innerHTML =
        '<div class="fl-empty"><div class="fl-empty-txt">로드 실패</div></div>';
    });
}

/* ─── 엑셀 출력 ─── */
var XLS_LABEL = "<svg class=\"xls-ic\" viewBox=\"0 0 24 24\" width=\"14\" height=\"14\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.8\" stroke-linecap=\"round\" stroke-linejoin=\"round\" aria-hidden=\"true\"><path d=\"M14 3H6a1 1 0 0 0-1 1v16a1 1 0 0 0 1 1h12a1 1 0 0 0 1-1V8z\"/><path d=\"M14 3v5h5\"/><path d=\"m9.5 12 5 5\"/><path d=\"m14.5 12-5 5\"/></svg>XLS";
async function exportExcel() {
  var from = document.getElementById('fromDate').value;
  var to   = document.getElementById('toDate').value;
  if (!from || !to) { alert('날짜를 선택하세요'); return; }

  var btn = document.getElementById('excelBtn');
  btn.disabled = true;

  try {
    /* 1. 전체 세션 조회 */
    btn.textContent = '조회 중...';
    var sessions = await fetch(
        ROOT + '/fprooflist/sessions?from=' + encodeURIComponent(from)
                                  + '&to='   + encodeURIComponent(to))
      .then(function(r) { return r.json(); });

    if (!Array.isArray(sessions)) throw new Error('세션 조회 실패');

    /* 2. 설비별 그룹핑 (1~12호기) */
    var byPlc = {};
    for (var i = 1; i <= 12; i++) {
      byPlc['dongwoo_' + String(i).padStart(2, '0')] = [];
    }
    sessions.forEach(function(s) {
      if (byPlc[s.plcId]) byPlc[s.plcId].push(s);
    });

    /* 3. 워크북 생성 */
    var wb = XLSX.utils.book_new();
    var plcKeys = Object.keys(byPlc).sort();

    for (var k = 0; k < plcKeys.length; k++) {
      var plcId       = plcKeys[k];
      var num         = parseInt(plcId.replace('dongwoo_', ''), 10);
      var sheetName   = num + '호기';
      var plcSessions = byPlc[plcId];

      btn.textContent = '생성 중 (' + num + '/12)';

      /* 제목 / 조회기간 / 빈줄 / 컬럼헤더 */
      var rows = [
        ['F/PROOF LIST - ' + sheetName, '', '', '', '', '', ''],
        ['조회기간: ' + from + ' ~ ' + to,  '', '', '', '', '', ''],
        [],
        ['호기', '세션 시작', '세션 종료', '태그명', '알람 메시지', '발생 시각', '해제 시각']
      ];

      if (plcSessions.length === 0) {
        rows.push([sheetName, '-', '-', '(세션 없음)', '', '', '']);
      } else {
        for (var j = 0; j < plcSessions.length; j++) {
          var s   = plcSessions[j];
          var url = ROOT + '/fprooflist/detail'
                  + '?plcId=' + encodeURIComponent(s.plcId)
                  + '&start=' + encodeURIComponent(s.startTime);
          if (s.endTime) url += '&end=' + encodeURIComponent(s.endTime);

          var detail = await fetch(url).then(function(r) { return r.json(); });

          if (!Array.isArray(detail) || detail.length === 0) {
            rows.push([sheetName, s.startTime, s.endTime || '미종료', '(알람 없음)', '', '', '']);
          } else {
            detail.forEach(function(a) {
              rows.push([
                sheetName,
                s.startTime,
                s.endTime || '미종료',
                a.tagName  || '',
                a.alarmMsg || '',
                a.occurTime || '',
                a.clearTime || '미해제'
              ]);
            });
          }
        }
      }

      var ws = XLSX.utils.aoa_to_sheet(rows);
      ws['!merges'] = [
        {s:{r:0,c:0}, e:{r:0,c:6}},
        {s:{r:1,c:0}, e:{r:1,c:6}}
      ];
      ws['!cols'] = [
        {wch: 8},   /* 호기 */
        {wch: 21},  /* 세션 시작 */
        {wch: 21},  /* 세션 종료 */
        {wch: 16},  /* 태그명 */
        {wch: 32},  /* 알람 메시지 */
        {wch: 21},  /* 발생 시각 */
        {wch: 21}   /* 해제 시각 */
      ];
      XLSX.utils.book_append_sheet(wb, ws, sheetName);
    }

    /* 4. 다운로드 */
    var filename = 'FPROOF_' + from + '_' + to + '.xlsx';
    XLSX.writeFile(wb, filename);

  } catch (e) {
    alert('엑셀 생성 실패: ' + e.message);
  } finally {
    btn.disabled = false;
    btn.innerHTML = XLS_LABEL;
  }
}

function resetDetail() {
  document.getElementById('detailTitle').textContent = '알람 상세';
  document.getElementById('alarmBadge').textContent  = '0건';
  document.getElementById('detailWrap').innerHTML =
    '<div class="fl-empty">' +
    '<div class="fl-empty-txt">세션을 선택하세요</div></div>';
}

function fmtDt(dt) {
  if (!dt) return '-';
  return String(dt).replace('T', ' ').substring(0, 16);
}
function esc(s) {
  return String(s || '')
    .replace(/&/g,'&amp;').replace(/</g,'&lt;')
    .replace(/>/g,'&gt;').replace(/"/g,'&quot;');
}
</script>
</body>
</html>
