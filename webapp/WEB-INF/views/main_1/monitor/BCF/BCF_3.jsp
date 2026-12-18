
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../../common_style.jsp" %>
<% String ctx = request.getContextPath(); %>
<link rel="stylesheet" href="<%= ctx %>/css/bcf1/style.css">
<link rel="stylesheet" href="<%= ctx %>/css/tabulator/tabulator.css">
<style>
/* ── 불 이미지 위치 ─────────────────────── */
.bcf-1-fire-1 { left: 155.36px; top: 86.95px; }
.bcf-1-fire-2 { left: 60.04px;  top: 394.47px; }

/* ── BCF 탭 네비 ─────────────────────────── */
.bcf-nav {
  display: flex; gap: 6px;
  background: var(--white); border: 1px solid var(--border);
  border-radius: 12px; padding: 8px; margin-bottom: 16px;
  overflow-x: auto; box-shadow: var(--shadow);
}
.bcf-nav::-webkit-scrollbar { height: 0; }
.bcf-tab {
  flex: 1; display: flex; flex-direction: column; align-items: center; gap: 3px;
  padding: 10px 4px; border-radius: 8px;
  font-size: 11px; font-weight: 700; color: var(--muted);
  text-decoration: none; white-space: nowrap; min-width: 58px;
  border: 1px solid transparent; transition: all .15s;
}
.bcf-tab .tab-num { font-size: 15px; font-weight: 800; line-height: 1; }
.bcf-tab .tab-lbl { font-size: 9px; letter-spacing: .4px; }
.bcf-tab:hover    { background: var(--bg); color: var(--text); border-color: var(--border); }
.bcf-tab.active   {
  background: linear-gradient(135deg, var(--primary), var(--primary-d, #1a56db));
  color: #fff; border-color: transparent;
  box-shadow: 0 2px 8px rgba(37,99,235,.35);
}

/* ═══ 가로스크롤 완전 차단 ═══ */
.page-wrap { overflow-x: hidden; width: 100%; }
.group-1, .group-1 * {
  box-sizing: border-box;
  font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
}
.group-1 {
  position: relative;
  width: 100%;
  height: 878px;
  overflow: hidden;
}

/* ═══════════════════════════════════════
   오른쪽 패널
   left: 설비 끝(760px), right: 0 → 자동 채움
   ═══════════════════════════════════════ */
.bcf-right-panel {
  position: absolute;
  left:    800px;
  top:     0;
  right:   0;
  bottom:  0;
  display: flex;
  flex-direction: column;
  gap: 4px;
  padding: 4px 3px 4px 5px;
  overflow: hidden;
}

/* ─── 상단 행: [온도CP+경보] + [자동운전] ─── */
.bcf-top-row {
  display: flex;
  gap: 4px;
  flex: 0 0 500px;
  min-height: 0;
}

/* ─── 온도CP + 현재경보 묶음 ─── */
.bcf-left-col {
  flex: 1;
  min-width: 0;
  display: flex;
  flex-direction: column;
  gap: 4px;
}

/* ══════════════════════════════
   온도 및 CP 패널
   ══════════════════════════════ */
.bcf-temp-panel {
  border: 1.5px solid #2aada0;
  border-radius: 3px;
  overflow: hidden;
  flex-shrink: 0;
}

/* 타이틀 행 */
.tp-title {
  background: #3dbdb0;
  color: #fff;
  font-size: 11px;
  font-weight: 700;
  text-align: center;
  padding: 2px 0;
  letter-spacing: 1px;
}

/* 2행 그리드: [구분 | 침탄실 | 유조 | CP] × [헤더, PV행, SP행] */
.tp-grid {
  display: grid;
  grid-template-columns: 28px 1fr 1fr 1fr;
  border-top: 1px solid #2aada0;
}

/* 코너 + 컬럼 헤더 */
.tp-corner {
  background: #1f9086;
  border-right: 1px solid #2aada0;
  border-bottom: 1px solid #2aada0;
}
.tp-ch-cell {
  display: flex; align-items: center; justify-content: center; gap: 3px;
  padding: 5px 3px;
  background: #b8e8e2;
  border-right: 1px solid #2aada0;
  border-bottom: 1px solid #2aada0;
  font-size: 11px; font-weight: 700; color: #0d4a44;
}
.tp-ch-cell:last-child { border-right: none; }

/* 레이블 칩 */
.tp-lbl {
  font-size: 10px; font-weight: 700;
  padding: 1px 4px; border-radius: 2px; white-space: nowrap;
}
.tp-lbl.red   { background: #ffcccc; color: #cc0000; border: 1px solid #cc0000; }
.tp-lbl.green { background: #cceecc; color: #006600; border: 1px solid #006600; }
.tp-lbl.blue  { background: #cce4ff; color: #003399; border: 1px solid #003399; }

/* 단위 텍스트 */
.tp-unit { font-size: 10px; color: #1a5c52; font-weight: 700; }

/* 행 레이블 (PV / SP) */
.tp-row-label {
  background: #2aada0; color: #fff;
  font-size: 10px; font-weight: 700;
  display: flex; align-items: center; justify-content: center;
  border-right: 1px solid #2aada0; border-bottom: 1px solid #2aada0;
}
.tp-row-label.tp-last-row { border-bottom: none; }

/* 데이터 셀 */
.tp-dc {
  display: flex; align-items: center; justify-content: center;
  padding: 4px 5px;
  background: #e8f8f5;
  border-right: 1px solid #2aada0; border-bottom: 1px solid #2aada0;
}
.tp-dc.tp-last-col  { border-right: none; }
.tp-dc.tp-last-row  { border-bottom: none; background: #d8f0ed; }

/* 값 박스 */
.tp-val {
  width: 100%; height: 22px; line-height: 22px;
  border-radius: 3px; text-align: center;
  font-size: 13px; font-weight: 700;
  background: #9ccc8d; border: 1.5px solid #6aaa50; color: #1a4000;
}
.tp-val.blue  { background: #b0d8f8; border-color: #5aadda; color: #003a5c; }
.tp-val.empty { background: #f0f0f0; border-color: #ccc; color: #aaa; }

/* ══════════════════════════════
   현재 경보
   ══════════════════════════════ */
.bcf-alarm-panel {
  flex: 1;
  border: 1.5px solid #2aada0;
  border-radius: 3px;
  overflow: hidden;
  display: flex;
  flex-direction: column;
  min-height: 0;
}
.alarm-title {
  background: #3dbdb0;
  color: #fff;
  font-size: 11px;
  font-weight: 700;
  text-align: center;
  padding: 2px 0;
  letter-spacing: 1px;
  flex-shrink: 0;
}
.alarm-body {
  flex: 1;
  min-height: 0;
  border-top: 1px solid #85c8a8;
  overflow: hidden;
  position: relative;
}
.alarm-body .tabulator,
.alarm-body .tabulator-tableHolder { background: #eefaf4; border: none; }
.alarm-body .tabulator-row,
.alarm-body .tabulator-row.tabulator-row-even { background: #eefaf4; border-bottom: 1px solid #c8eedd; min-height: 52px; }
.alarm-body .tabulator-row:hover { background: #d8f5e6 !important; }
.alarm-body .tabulator-cell { border-right: none; padding: 5px 6px; color: #002a16; font-family: '맑은 고딕','Malgun Gothic',sans-serif; font-size: 15px; font-weight: 700; white-space: normal; word-break: break-word; line-height: 1.35; align-items: flex-start; overflow: hidden; }
.alarm-body .tabulator-placeholder span { background: #eefaf4; color: #006633; font-family: '맑은 고딕','Malgun Gothic',sans-serif; font-size: 13px; }
.alarm-dot { display: inline-block; width: 10px; height: 10px; border-radius: 50%; background: #119955; vertical-align: middle; animation: alarm-pulse 1.2s ease-in-out infinite; }
.alarm-time-val { color: #006633; font-size: 14px; font-weight: 700; letter-spacing: .3px; font-variant-numeric: tabular-nums; }
@keyframes alarm-pulse {
  0%, 100% { opacity: 1;   box-shadow: 0 0 5px #119955; }
  50%       { opacity: 0.25; box-shadow: none; }
}

/* ══════════════════════════════
   자동운전 준비조건
   ══════════════════════════════ */
.bcf-auto-panel {
  flex: 0 0 250px;       /* ← 여기서 너비 조정 */
  display: flex;
  flex-direction: column;
  border: 1.5px solid #2aada0;
  border-radius: 3px;
  overflow: hidden;
}
.auto-title {
  background: #3dbdb0;
  color: #fff;
  font-size: 11px;
  font-weight: 700;
  text-align: center;
  padding: 2px 0;
  letter-spacing: 1px;
  flex-shrink: 0;
}
.auto-list {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 2px;
  padding: 3px;
  overflow-y: hidden;  /* 14개 꽉 채우기 */
}
.auto-item {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 4px;
  border: 1.5px solid #555;
  font-family: '맑은 고딕', 'Malgun Gothic', sans-serif;
  font-size: 13px;
  font-weight: 900;
  background: #d9d9d9;
  color: #333;
  text-align: center;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  padding: 0 4px;
  letter-spacing: .3px;
  text-shadow: 0 1px 2px rgba(0,0,0,.22);
}
.auto-item.state-red   { background: #FF3333; color: #fff; border-color: #CC0000; box-shadow: inset 0 -2px 0 rgba(0,0,0,.2); }
.auto-item.state-green { background: #66CC33; color: #fff; border-color: #44AA11; box-shadow: inset 0 -2px 0 rgba(0,0,0,.2); }
.auto-item.state-gray  { background: #B0B0B0; color: #fff; border-color: #888;    box-shadow: inset 0 -2px 0 rgba(0,0,0,.15); }

/* ══════════════════════════════
   존별 구간 데이터 테이블
   ══════════════════════════════ */
.bcf-zone-panel {
  border: 1.5px solid #7a9ab0;
  border-radius: 4px;
  overflow: hidden;
  flex-shrink: 0;
  height: 250px;
}
.bcf-zone-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 12px;
  font-family: 'Malgun Gothic', sans-serif;
  table-layout: fixed;
  height: 250px;
}
.bcf-zone-table th,
.bcf-zone-table td {
  border: 1px solid #90b8d0;
  text-align: center;
  padding: 2px 2px;
  white-space: nowrap;
  overflow: hidden;
}
.bcf-zone-table thead tr:first-child th {
  background: #2a9d91;
  color: #fff;
  font-size: 12px;
  font-weight: 700;
  letter-spacing: .8px;
  padding: 5px 0;
}
.bcf-zone-table thead tr:nth-child(2) th {
  background: #a0cfdf;
  color: #0d2a42;
  font-weight: 700;
  font-size: 11px;
  padding: 3px 0;
}
.bcf-zone-table tbody tr td { background: #fff; }
.bcf-zone-table tbody tr td.row-label {
  background: #c0d8ec;
  font-weight: 700;
  color: #0d2a42;
  text-align: left;
  padding-left: 6px;
  width: 80px;
  font-size: 10px;
}
/* 존 값 박스 */
.zbox {
  display: block;
  width: 92%;
  margin: 1px auto;
  height: 24px;
  line-height: 24px;
  border-radius: 3px;
  background: #ffbbbb;
  border: 1.5px solid #d04040;
  font-size: 12px;
  font-weight: 700;
  color: #4a0000;
  text-align: center;
}
.zbox.yellow { background: #fffcc0; border-color: #b0a000; color: #3a3000; }
.zbox.cyan   { background: #b8eeff; border-color: #30a0cc; color: #002a44; }
.zbox.empty  { background: #f4f4f4; border-color: #ccc;    color: #aaa;    font-weight: 400; }

/* ── DT 값 박스 (벨트속도·온도 표시) ── */
.bcf-1-dt-1,
.bcf-1-dt-2,
.bcf-1-dt-3 {
  background: linear-gradient(180deg, #4cae3e 0%, #2f8623 100%);
  border: 1.5px solid #1e6417;
  border-radius: 4px;
  box-shadow: 0 1px 4px rgba(0,0,0,.30), inset 0 1px 0 rgba(255,255,255,.20);
  display: flex;
  align-items: center;
  justify-content: center;
  font-family: 'Malgun Gothic', '맑은 고딕', monospace;
  font-size: 11px;
  font-weight: 800;
  color: #fff;
  letter-spacing: .4px;
  text-shadow: 0 1px 2px rgba(0,0,0,.50);
}
/* ── 에어사이클 깜빡 ── */
@keyframes bcf-air-blink {
  0%, 100% { opacity: 1;    filter: brightness(1);   }
  50%       { opacity: 0.25; filter: brightness(1.5); }
}

/* ══ 우측 패널 — 단정한 플랫 스타일 (잉크/회색, 상태는 작은 표시선만) ══ */
body .bcf-temp-panel,
body .bcf6-temp-panel,
body .bcf7-temp-panel,
body .bcf11-temp-panel,
body .bcf-alarm-panel,
body .bcf6-alarm-panel,
body .bcf7-alarm-panel,
body .bcf11-alarm-panel,
body .bcf-auto-panel,
body .bcf6-auto-panel,
body .bcf7-auto-panel,
body .bcf11-auto-panel,
body .bcf-zone-panel,
body .bcf6-zone-panel,
body .bcf7-zone-panel,
body .bcf11-zone-panel {
  background: #fff; border: 1px solid #c7cdd4; border-radius: 2px; box-shadow: none;
}
/* 패널 제목 */
body .tp-title, body .alarm-title, body .auto-title,
body .bcf6-auto-title, body .bcf7-auto-title, body .bcf11-auto-title,
body .bcf6-panel-title, body .bcf7-panel-title, body .bcf11-panel-title {
  background: #e9edf1; color: #1d2733; border-bottom: 1px solid #b3bcc6;
  font-size: 12px; font-weight: 700; letter-spacing: 0; text-align: left; padding: 4px 10px;
}
/* 온도 및 CP — 격자형(BCF 1~5,10,12) */
body .tp-grid { border-top: none; }
body .tp-corner, body .tp-ch-cell, body .tp-row-label { background: #f5f7f9; border-color: #d9dee3; color: #4d5966; }
body .tp-ch-cell { color: #1d2733; }
body .tp-row-label { font-size: 11px; font-weight: 600; }
body .tp-lbl, body .tp-lbl.red, body .tp-lbl.green, body .tp-lbl.blue {
  background: none; border: none; padding: 0; color: #1d2733; font-size: 11px; font-weight: 600;
}
body .tp-unit { color: #5a6572; font-weight: 400; }
body .tp-dc, body .tp-dc.tp-last-row { background: #fff; border-color: #d9dee3; }
body .tp-val, body .tp-val.blue {
  background: #fff; border: 1px solid #d9dee3; border-radius: 2px; color: #1d2733;
  font-weight: 700; font-variant-numeric: tabular-nums;
}
body .tp-val.empty { background: #f5f7f9; color: #aab2bb; }
body .tp-last-row .tp-val { color: #4d5966; font-weight: 600; }
/* 온도 및 CP — 목록형(BCF 6~9, 11) */
body .bcf6-tp-list, body .bcf7-tp-list { background: #fff; border-top: none; }
body .bcf6-tp-item, body .bcf7-tp-item { background: #fff; border: 1px solid #eceef1; border-radius: 2px; }
body .bcf11-tp-row { background: #fff; border-top: none; }
body .bcf6-tpi-lbl, body .bcf6-tpi-lbl.blue, body .bcf7-tpi-lbl, body .bcf7-tpi-lbl.blue,
body .bcf11-tp-lbl, body .bcf11-tp-lbl.blue { color: #1d2733; font-weight: 600; }
body .bcf6-tpi-val, body .bcf6-tpi-val.blue, body .bcf7-tpi-val, body .bcf7-tpi-val.blue,
body .bcf11-tp-val, body .bcf11-tp-val.blue {
  background: #fff; border: 1px solid #d9dee3; border-radius: 2px; color: #1d2733; font-weight: 700; font-variant-numeric: tabular-nums;
}
body .bcf6-tpi-unit, body .bcf7-tpi-unit, body .bcf11-tp-unit { color: #5a6572; font-weight: 400; }
body .bcf11-tp-sep { background: #d9dee3; }
/* 현재 경보 */
body .alarm-body, body .bcf7-alarm-body, body .bcf11-alarm-body, body .bcf6-alarm-body { background: #fff; border-top: none; }
body .alarm-body .tabulator, body .alarm-body .tabulator-tableHolder,
body .bcf7-alarm-body .tabulator-tableHolder, body .bcf11-alarm-body .tabulator-tableHolder { background: #fff; border: none; }
body .alarm-body .tabulator-row, body .alarm-body .tabulator-row.tabulator-row-even,
body .bcf7-alarm-body .tabulator-row, body .bcf7-alarm-body .tabulator-row.tabulator-row-even,
body .bcf11-alarm-body .tabulator-row, body .bcf11-alarm-body .tabulator-row.tabulator-row-even { background: #fff; border-bottom: 1px solid #eceef1; }
body .alarm-body .tabulator-row:hover, body .bcf7-alarm-body .tabulator-row:hover, body .bcf11-alarm-body .tabulator-row:hover { background: #f5f7f9 !important; }
body .alarm-body .tabulator-cell, body .bcf7-alarm-body .tabulator-cell, body .bcf11-alarm-body .tabulator-cell { color: #1d2733; font-weight: 600; }
body .alarm-body .tabulator-placeholder span, body .bcf7-alarm-body .tabulator-placeholder span, body .bcf11-alarm-body .tabulator-placeholder span { background: #fff; color: #5a6572; font-weight: 400; }
body .alarm-dot { background: #b91c1c; width: 8px; height: 8px; }
body .alarm-time-val { color: #4d5966; font-weight: 500; }
/* 자동운전 준비조건 — 흰 바탕 + 왼쪽 상태 표시선 */
body .bcf-auto-item,
body .bcf6-auto-item,
body .bcf7-auto-item,
body .bcf11-auto-item {
  background: #fff; color: #1d2733; border: 1px solid #c7cdd4; border-radius: 2px;
  font-weight: 600; letter-spacing: 0; text-shadow: none; box-shadow: inset 3px 0 0 #aab2bb;
}
body .auto-item.state-red,   body .bcf6-auto-item.state-red,   body .bcf7-auto-item.state-red,   body .bcf11-auto-item.state-red   { background: #fff; color: #1d2733; border-color: #c7cdd4; box-shadow: inset 3px 0 0 #d14343; }
body .auto-item.state-green, body .bcf6-auto-item.state-green, body .bcf7-auto-item.state-green, body .bcf11-auto-item.state-green { background: #fff; color: #1d2733; border-color: #c7cdd4; box-shadow: inset 3px 0 0 #2e9e5b; }
body .auto-item.state-gray,  body .bcf6-auto-item.state-gray,  body .bcf7-auto-item.state-gray,  body .bcf11-auto-item.state-gray  { background: #fff; color: #5a6572; border-color: #c7cdd4; box-shadow: inset 3px 0 0 #aab2bb; }
body .auto-item.state-yellow, body .bcf6-auto-item.state-yellow, body .bcf7-auto-item.state-yellow, body .bcf11-auto-item.state-yellow { background: #fff; color: #1d2733; border-color: #c7cdd4; box-shadow: inset 3px 0 0 #d9a400; }
/* 존별 구간 표 */
body .bcf-zone-table th, body .bcf-zone-table td,
body .bcf6-zone-table th, body .bcf6-zone-table td,
body .bcf7-zone-table th, body .bcf7-zone-table td,
body .bcf11-zone-table th, body .bcf11-zone-table td { border-color: #d9dee3; }
body .bcf-zone-table thead tr:first-child th,
body .bcf6-zone-table thead tr th, body .bcf7-zone-table thead tr th, body .bcf11-zone-table thead tr th,
body .bcf7-zone-table thead tr th.th-red, body .bcf7-zone-table thead tr th.th-yellow,
body .bcf11-zone-table thead tr th.th-red, body .bcf11-zone-table thead tr th.th-yellow,
body .bcf6-zone-table thead tr th.th-empty, body .bcf7-zone-table thead tr th.th-empty, body .bcf11-zone-table thead tr th.th-empty {
  background: #e9edf1; color: #1d2733; font-weight: 700; letter-spacing: 0; border-color: #d9dee3;
}
body .bcf-zone-table thead tr:nth-child(2) th { background: #f5f7f9; color: #4d5966; font-weight: 600; }
body .bcf-zone-table thead tr:first-child th.roneng { background: #e9edf1; color: #1d2733; }
body .bcf-zone-table tbody tr td.row-label, body .bcf6-zone-table tbody tr td.row-label,
body .bcf7-zone-table tbody tr td.row-label, body .bcf11-zone-table tbody tr td.row-label { background: #f5f7f9; color: #4d5966; font-weight: 600; }
/* 값 박스 — 모두 흰 바탕. 현재값(PV)은 굵게, 설정값(SP)은 보통 */
body .zbox, body .zbox6, body .zbox7, body .zbox12,
body .zbox6.dt {
  background: #fff; border: 1px solid #d9dee3; border-radius: 2px; color: #1d2733; font-weight: 700; font-variant-numeric: tabular-nums;
}
body .zbox.yellow, body .zbox6.yellow, body .zbox7.yellow, body .zbox12.yellow,
body .zbox.cyan, body .zbox6.cyan, body .zbox7.cyan, body .zbox12.cyan { background: #fff; border-color: #d9dee3; color: #4d5966; font-weight: 500; }
body .zbox.empty, body .zbox6.empty, body .zbox7.empty, body .zbox12.empty { background: #f5f7f9; color: #aab2bb; font-weight: 400; }
body .zbox12.gas.c3h8, body .zbox12.gas.c3h8-sp, body .zbox12.gas.nh3, body .zbox12.gas.nh3-sp, body .zbox12.gas.air, body .zbox12.gas.air-sp { background: #fff; border-color: #d9dee3; color: #1d2733; }

/* 자동운전 준비조건 — 왼쪽 띠 없이 연한 배경, 모서리 각지게 */
body .auto-item,
body .bcf6-auto-item,
body .bcf7-auto-item,
body .bcf11-auto-item { border-radius: 0; box-shadow: none; background: #f1f3f5; border: 1px solid #d9dee3; color: #1d2733; }
body .auto-item.state-red,
body .bcf6-auto-item.state-red,
body .bcf7-auto-item.state-red,
body .bcf11-auto-item.state-red { background: #fbeaea; border-color: #ecc9c9; color: #1d2733; box-shadow: none; }
body .auto-item.state-green,
body .bcf6-auto-item.state-green,
body .bcf7-auto-item.state-green,
body .bcf11-auto-item.state-green { background: #e6f4ec; border-color: #c4e2d0; color: #1d2733; box-shadow: none; }
body .auto-item.state-gray,
body .bcf6-auto-item.state-gray,
body .bcf7-auto-item.state-gray,
body .bcf11-auto-item.state-gray { background: #f1f3f5; border-color: #d9dee3; color: #5a6572; box-shadow: none; }
body .auto-item.state-yellow,
body .bcf6-auto-item.state-yellow,
body .bcf7-auto-item.state-yellow,
body .bcf11-auto-item.state-yellow { background: #fdf4d9; border-color: #ecdca4; color: #1d2733; box-shadow: none; }

/* 자동운전 준비조건 — 배경색 없이 왼쪽 굵은 띠로만 상태 표시 (초록/빨강), 빨강 띠는 천천히 꺼졌다 켜짐 */
body .auto-item,
body .bcf6-auto-item,
body .bcf7-auto-item,
body .bcf11-auto-item {
  position: relative; overflow: hidden; border-radius: 0; box-shadow: none; animation: none;
  background: #fff; border: 1px solid #d9dee3; color: #1d2733; padding-left: 9px;
}
body .auto-item.state-red,
body .bcf6-auto-item.state-red,
body .bcf7-auto-item.state-red,
body .bcf11-auto-item.state-red,
body .auto-item.state-green,
body .bcf6-auto-item.state-green,
body .bcf7-auto-item.state-green,
body .bcf11-auto-item.state-green,
body .auto-item.state-yellow,
body .bcf6-auto-item.state-yellow,
body .bcf7-auto-item.state-yellow,
body .bcf11-auto-item.state-yellow { background: #fff; border-color: #d9dee3; color: #1d2733; animation: none; }
body .auto-item.state-gray,
body .bcf6-auto-item.state-gray,
body .bcf7-auto-item.state-gray,
body .bcf11-auto-item.state-gray { background: #fff; border-color: #d9dee3; color: #5a6572; animation: none; }
body .auto-item::before,
body .bcf6-auto-item::before,
body .bcf7-auto-item::before,
body .bcf11-auto-item::before {
  content: ''; position: absolute; left: 0; top: 0; bottom: 0; width: 5px; background: #aab2bb;
}
body .auto-item.state-green::before,
body .bcf6-auto-item.state-green::before,
body .bcf7-auto-item.state-green::before,
body .bcf11-auto-item.state-green::before { background: #2e9e5b; }
body .auto-item.state-red::before,
body .bcf6-auto-item.state-red::before,
body .bcf7-auto-item.state-red::before,
body .bcf11-auto-item.state-red::before { background: #d14343; animation: autoBarSlow 3.6s ease-in-out infinite; }
body .auto-item.state-yellow::before,
body .bcf6-auto-item.state-yellow::before,
body .bcf7-auto-item.state-yellow::before,
body .bcf11-auto-item.state-yellow::before { background: #d9a400; }
body .auto-item.state-gray::before,
body .bcf6-auto-item.state-gray::before,
body .bcf7-auto-item.state-gray::before,
body .bcf11-auto-item.state-gray::before { background: #aab2bb; }
@keyframes autoBarSlow {
  0%, 100% { opacity: 1; }
  50%      { opacity: .12; }
}
@media (prefers-reduced-motion: reduce) {
  body .auto-item.state-red::before,
  body .bcf6-auto-item.state-red::before,
  body .bcf7-auto-item.state-red::before,
  body .bcf11-auto-item.state-red::before { animation: none; }
}
/* 설비 상세 공통 — 글씨 크기 정리 (최소 11~12px, 현재 경보는 작게) */
body [class*="auto-item"] { font-size: 12px; }
body [class*="row-label"] { font-size: 12px; }
body [class*="zbox"] { font-size: 12px; }
body [class*="tpi-lbl"], body [class*="tp-lbl"] { font-size: 12px; }
body [class*="tpi-val"], body [class*="tp-val"] { font-size: 13px; }
body [class*="tpi-unit"], body [class*="tp-unit"] { font-size: 11px; }
body [class*="alarm-body"] .tabulator-cell { font-size: 13px; line-height: 1.3; padding-top: 4px; padding-bottom: 4px; }
body [class*="alarm-body"] .tabulator-row,
body [class*="alarm-body"] .tabulator-row.tabulator-row-even { min-height: 34px; }
body [class*="alarm-body"] .tabulator-col .tabulator-col-title { font-size: 12px; }
body [class*="alarm-body"] .alarm-time-val { font-size: 12px; }
body [class*="alarm-body"] .tabulator-placeholder span,
body [class*="alarm-body"] .tabulator-placeholder .tabulator-placeholder-contents { font-size: 13px; }
/* 설비 상세 추가 정리 */
body [class*="alarm-body"] .tabulator-placeholder span { font-size: 13px !important; font-weight: 600; }
/* 하단 온도 입력칸 · tp-val 정리 */
body .tp-val { line-height: 20px; }

/* ══ 설비 상세 — 글씨 넘침 정리 · 화면 스크롤 없음 ══
   글씨는 칸에 맞게 알아서 줄이고(최소 9px), 그래도 긴 라벨은 최대 3줄까지 줄바꿈.
   온도 및 CP는 두 줄(위: 라벨 / 아래: 값 · 단위)로 표시. */
body [class*="auto-item"] { white-space: normal; line-height: 1.15; word-break: keep-all; overflow-wrap: anywhere; text-overflow: clip; }
body td.row-label { white-space: normal; line-height: 1.15; word-break: keep-all; }
body .tp-group { display: grid; grid-template-columns: minmax(0, 1fr) auto; grid-template-rows: auto auto; column-gap: 3px; row-gap: 2px; align-items: center; }
body .tp-group > .tp-lbl { grid-column: 1 / -1; justify-self: start; }
body .tp-group > .tp-val { min-width: 0; }

/* ══ 설비 상세 v2 — 번호 막대 · 표 머리글 · 빈 값 · 경보 문구 ══ */
body .bcf-nav { display:flex; gap:4px; padding:5px; margin-bottom:10px; background:#fff; border:1px solid #c7cdd4; border-radius:2px;
  box-shadow:0 1px 2px rgba(20,28,38,.06), 0 2px 6px rgba(20,28,38,.04); }
body .bcf-tab { flex-direction:row; justify-content:center; align-items:center; gap:6px; height:34px; padding:0 4px; min-width:58px;
  border:1px solid transparent; border-radius:2px; color:#4d5966; background:none; box-shadow:none; }
body .bcf-tab .tab-lbl { order:1; font-size:12px; font-weight:500; letter-spacing:0; }
body .bcf-tab .tab-num { order:2; font-size:16px; font-weight:700; }
body .bcf-tab:hover { background:#f5f7f9; color:#1d2733; border-color:#d9dee3; }
body .bcf-tab.active, body .bcf-tab.active:hover { background:#343b45; color:#fff; border-color:#343b45; box-shadow:none; }
body .bcf-tab:focus-visible { outline:2px solid #1d2733; outline-offset:1px; }

/* 12호기 표 — 다른 호기와 같은 회색 톤 */
body .bcf12-zone-table th, body .bcf12-zone-table td { border-color:#d9dee3; }
body .bcf12-zone-table thead tr th, body .bcf12-zone-table thead tr th.th-empty { background:#e9edf1; color:#1d2733; font-weight:700; border-color:#d9dee3; }
body .bcf12-zone-table tbody tr td.row-label { background:#f5f7f9; color:#4d5966; font-weight:600; }

/* 값 없음("--")은 흰 칸, 해당 없음은 빗금 칸으로 구분 */
body .zbox.empty, body .zbox6.empty, body .zbox7.empty, body .zbox12.empty {
  background:repeating-linear-gradient(135deg, #f5f7f9 0 4px, #e9edf1 4px 5px); color:transparent; }
/* 현재 경보 없음 문구 — 흐리지 않게 */
body [class*="alarm-body"] .tabulator-placeholder span, body [class*="alarm-body"] .tabulator-placeholder .tabulator-placeholder-contents { color:#5a6572 !important; }

/* ══ 설비 상세 v3 — 높이 적응 · 여백 축소 ══ */
body .page-wrap { padding: 12px 20px 12px; }
body .bcf-nav { margin-bottom: 8px; }
body .bcf-top-row { flex: 1 1 0; min-height: 0; }
body [class*="tpi-unit"], body [class*="tp-unit"] { font-size: 11px; }
</style>

<body>
<div class="page-wrap">

  <!-- BCF 탭 네비 -->
  <nav class="bcf-nav">
    <a class="bcf-tab" href="${pageContext.request.contextPath}/main_1/BCF/BCF_1" ><span class="tab-num">01</span><span class="tab-lbl">BCF</span></a>
    <a class="bcf-tab" href="${pageContext.request.contextPath}/main_1/BCF/BCF_2" ><span class="tab-num">02</span><span class="tab-lbl">BCF</span></a>
    <a class="bcf-tab" href="${pageContext.request.contextPath}/main_1/BCF/BCF_3" ><span class="tab-num">03</span><span class="tab-lbl">BCF</span></a>
    <a class="bcf-tab" href="${pageContext.request.contextPath}/main_1/BCF/BCF_4" ><span class="tab-num">04</span><span class="tab-lbl">BCF</span></a>
    <a class="bcf-tab" href="${pageContext.request.contextPath}/main_1/BCF/BCF_5" ><span class="tab-num">05</span><span class="tab-lbl">BCF</span></a>
    <a class="bcf-tab" href="${pageContext.request.contextPath}/main_1/BCF/BCF_6" ><span class="tab-num">06</span><span class="tab-lbl">BCF</span></a>
    <a class="bcf-tab" href="${pageContext.request.contextPath}/main_1/BCF/BCF_7" ><span class="tab-num">07</span><span class="tab-lbl">BCF</span></a>
    <a class="bcf-tab" href="${pageContext.request.contextPath}/main_1/BCF/BCF_8" ><span class="tab-num">08</span><span class="tab-lbl">BCF</span></a>
    <a class="bcf-tab" href="${pageContext.request.contextPath}/main_1/BCF/BCF_9" ><span class="tab-num">09</span><span class="tab-lbl">BCF</span></a>
    <a class="bcf-tab" href="${pageContext.request.contextPath}/main_1/BCF/BCF_10"><span class="tab-num">10</span><span class="tab-lbl">BCF</span></a>
    <a class="bcf-tab" href="${pageContext.request.contextPath}/main_1/BCF/BCF_11"><span class="tab-num">11</span><span class="tab-lbl">BCF</span></a>
    <a class="bcf-tab" href="${pageContext.request.contextPath}/main_1/BCF/BCF_12"><span class="tab-num">12</span><span class="tab-lbl">BCF</span></a>
  </nav>

  <div class="group-1">

    <!-- ═══ 기존 설비 작화 (변경 없음) ═══ -->
       <div class="bcf-1-detail">
      <div class="bcf-1">
        <img class="bcf-2-1" src="<%= ctx %>/img/bcf1/bcf-2-10.png" />
        <img class="bcf-2-2" src="<%= ctx %>/img/bcf1/bcf-2-20.png" />
      </div>
      <div class="bcf-1-red-1"></div>
      <img class="bcf-1-obj-1" src="<%= ctx %>/img/bcf1/bcf-1-obj-10.png" />
      <img class="bcf-1-pipe-off" src="<%= ctx %>/img/bcf1/bcf-1-pipe-off0.png" />
      <img class="bcf-1-pipe-on bcf3_131" src="<%= ctx %>/img/bcf1/bcf-1-pipe-on0.png" />
      <div class="bcf-oil bcf3_12"></div>
      <img class="bcf-1-elv-2" src="<%= ctx %>/img/bcf1/bcf-1-elv-20.png" />
      <img class="bcf-1-elv-1" src="<%= ctx %>/img/bcf1/bcf-1-elv-10.png" />
      <img class="bcf-1-propel-1" src="<%= ctx %>/img/bcf1/bcf-1-propel-10.png" />
      <img class="bcf-1-arrow bcf3_38 bcf3_4" src="<%= ctx %>/img/bcf1/bcf-1-arrow0.png" />
      <img class="bcf-1-obj-2" src="<%= ctx %>/img/bcf1/bcf-1-obj-20.png" />
      <img class="bcf-1-obj-3" src="<%= ctx %>/img/bcf1/bcf-1-obj-30.png" />
      <img class="bcf-1-firepipe-off bcf3_29" src="<%= ctx %>/img/bcf1/bcf-1-firepipe-off0.png" />
      <img class="bcf-1-firepipe-on  bcf3_29" src="<%= ctx %>/img/bcf1/bcf-1-firepipe-on0.png" />
      <img class="bcf-1-phone-off-2" src="<%= ctx %>/img/bcf1/bcf-1-phone-off-20.png" />
      <img class="bcf-1-phone-on-2 bcf3_14" src="<%= ctx %>/img/bcf1/bcf-1-phone-on-20.png" />
      <img class="bcf-1-phone-off-1" src="<%= ctx %>/img/bcf1/bcf-1-phone-off-10.png" />
      <img class="bcf-1-phone-on-1 bcf3_13" src="<%= ctx %>/img/bcf1/bcf-1-phone-on-10.png" />
      <img class="bcf-1-obj-4" src="<%= ctx %>/img/bcf1/bcf-1-obj-40.png" />
      <img class="bcf-1-jog-gray" src="<%= ctx %>/img/bcf1/bcf-1-jog-gray0.png" />
      <img class="bcf-1-jog-red" src="<%= ctx %>/img/bcf1/bcf-1-jog-red0.png" />
      <img class="bcf-1-jog-green" src="<%= ctx %>/img/bcf1/bcf-1-jog-green0.png" />
      <img class="bcf-1-obj-5" src="<%= ctx %>/img/bcf1/bcf-1-obj-50.png" />
      <img class="bcf-1-stick-off-1 bcf3_132" src="<%= ctx %>/img/bcf1/bcf-1-stick-off-10.png" />
      <img class="bcf-1-stick-on-1 bcf3_132" src="<%= ctx %>/img/bcf1/bcf-1-stick-on-10.png" />
      <img class="bcf-1-stick-off-2 bcf3_132" src="<%= ctx %>/img/bcf1/bcf-1-stick-off-20.png" />
      <img class="bcf-1-stick-on-2 bcf3_132" src="<%= ctx %>/img/bcf1/bcf-1-stick-on-20.png" />
      <img class="bcf-1-obj-6" src="<%= ctx %>/img/bcf1/bcf-1-obj-60.png" />
      <img class="bcf-1-obj-7" src="<%= ctx %>/img/bcf1/bcf-1-obj-70.png" />
      <img class="bcf-1-motor-off" src="<%= ctx %>/img/bcf1/bcf-1-motor-off0.png" />
      <img class="bcf-1-motor-on bcf3_46" src="<%= ctx %>/img/bcf1/bcf-1-motor-on0.png" />
      <img class="bcf-1-pen-off" src="<%= ctx %>/img/bcf1/bcf-1-pen-off0.png" />
      <img class="bcf-1-pen-on bcf3_22" src="<%= ctx %>/img/bcf1/bcf-1-pen-on0.png" />
      <img class="bcf-1-tray-1 bcf3_51" src="<%= ctx %>/img/bcf1/bcf-1-tray-10.png" />
      <img class="bcf-1-tray-2 bcf3_3" src="<%= ctx %>/img/bcf1/bcf-1-tray-20.png" />
      <img class="bcf-1-tray-3 bcf3_50" src="<%= ctx %>/img/bcf1/bcf-1-tray-30.png" />
      <img class="bcf-1-bong-1" src="<%= ctx %>/img/bcf1/bcf-1-bong-10.png" />
      <img class="bcf-1-bong-2 bcf3_34" src="<%= ctx %>/img/bcf1/bcf-1-bong-20.png" />
      <img class="bcf-1-bong-3 bcf3_33" src="<%= ctx %>/img/bcf1/bcf-1-bong-30.png" />
      <img class="bcf-1-door-open-1  bcf3_2" src="<%= ctx %>/img/bcf1/bcf-1-door-open-10.png" />
      <img class="bcf-1-door-close-1  bcf3_2" src="<%= ctx %>/img/bcf1/bcf-1-door-close-10.png" />
      <img class="bcf-1-bong-4" src="<%= ctx %>/img/bcf1/bcf-1-bong-40.png" />
      <img class="bcf-1-bong-5 bcf3_2" src="<%= ctx %>/img/bcf1/bcf-1-bong-50.png" />
      <img class="bcf-1-bong-6 bcf3_2" src="<%= ctx %>/img/bcf1/bcf-1-bong-60.png" />
      <img class="bcf-1-door-close-2" src="<%= ctx %>/img/bcf1/bcf-1-door-close-20.png" />
      <img class="bcf-1-door-open-2" src="<%= ctx %>/img/bcf1/bcf-1-door-open-20.png" />
      <img class="bcf-1-air-cycle bcf3_60" src="<%= ctx %>/img/bcf1/bcf-1-air-cycle0.png" />
      <img class="bcf-1-sensor-off-1" src="<%= ctx %>/img/bcf1/bcf-1-sensor-off-10.png" />
      <img class="bcf-1-sensor-on-1 bcf3_9" src="<%= ctx %>/img/bcf1/bcf-1-sensor-on-10.png" />
      <img class="bcf-1-sensor-off-2" src="<%= ctx %>/img/bcf1/bcf-1-sensor-off-20.png" />
      <img class="bcf-1-sensor-on-2" src="<%= ctx %>/img/bcf1/bcf-1-sensor-on-20.png" />
      <img class="bcf-1-cycle bcf3_39 bcf3_40" src="<%= ctx %>/img/bcf1/bcf-1-cycle0.png" />
      <img class="bcf-1-rotate-1 bcf3_60" src="<%= ctx %>/img/bcf1/bcf-1-rotate-10.png" />
      <img class="bcf-1-rotate-2 bcf3_60" src="<%= ctx %>/img/bcf1/bcf-1-rotate-20.png" />
      <img class="bcf-1-rotate-3 bcf3_39 bcf3_40" src="<%= ctx %>/img/bcf1/bcf-1-rotate-30.png" />
      <img class="bcf-1-alarm-1 bcf3_74" src="<%= ctx %>/img/bcf1/bcf-1-alarm-10.png" />
      <img class="bcf-1-alarm-2 bcf3_85" src="<%= ctx %>/img/bcf1/bcf-1-alarm-20.png" />
      <img class="bcf-1-alarm-3 bcf3_76" src="<%= ctx %>/img/bcf1/bcf-1-alarm-30.png" />
      <img class="bcf-1-alarm-4 bcf3_90" src="<%= ctx %>/img/bcf1/bcf-1-alarm-40.png" />
      <img class="bcf-1-alarm-5 bcf3_88" src="<%= ctx %>/img/bcf1/bcf-1-alarm-50.png" />
      <img class="bcf-1-alarm-6 bcf3_66" src="<%= ctx %>/img/bcf1/bcf-1-alarm-60.png" />
      <img class="bcf-1-alarm-7 bcf3_67" src="<%= ctx %>/img/bcf1/bcf-1-alarm-70.png" />
      <img class="bcf-1-alarm-8 bcf3_79" src="<%= ctx %>/img/bcf1/bcf-1-alarm-80.png" />
      <img class="bcf-1-alarm-9 bcf3_69" src="<%= ctx %>/img/bcf1/bcf-1-alarm-90.png" />
      <img class="bcf-1-alarm-10 bcf3_81" src="<%= ctx %>/img/bcf1/bcf-1-alarm-100.png" />
      <img class="bcf-1-alarm-11 bcf3_80" src="<%= ctx %>/img/bcf1/bcf-1-alarm-110.png" />
      <img class="bcf-1-alarm-12 bcf3_72" src="<%= ctx %>/img/bcf1/bcf-1-alarm-120.png" />
      <img class="bcf-1-alarm-13 bcf3_83" src="<%= ctx %>/img/bcf1/bcf-1-alarm-130.png" />
      <img class="bcf-1-alarm-14 bcf3_71" src="<%= ctx %>/img/bcf1/bcf-1-alarm-140.png" />
      <!-- <img class="bcf-1-enrich-gray bcf3_139" src="<%= ctx %>/img/bcf1/bcf-1-enrich-gray0.png" />
      <img class="bcf-1-enrich-red" src="<%= ctx %>/img/bcf1/bcf-1-enrich-red0.png" />
      <img class="bcf-1-enrich-green bcf3_27" src="<%= ctx %>/img/bcf1/bcf-1-enrich-green0.png" /> -->
      <!-- <img class="bcf-1-amm-gray bcf3_141" src="<%= ctx %>/img/bcf1/bcf-1-amm-gray0.png" />
      <img class="bcf-1-amm-red" src="<%= ctx %>/img/bcf1/bcf-1-amm-red0.png" />
      <img class="bcf-1-amm-green bcf3_28" src="<%= ctx %>/img/bcf1/bcf-1-amm-green0.png" /> -->
      <!-- <div class="bcf-1-enrich-off-box bcf3_138"></div>
      <div class="bcf-1-enrich-on-box bcf3_139"></div> -->
      <!-- <div class="bcf-1-amm-off-box  bcf3_140"></div>
      <div class="bcf-1-amm-on-box bcf3_141"></div> -->
      <div class="bcf-1-jog-stop-box"></div>
      <div class="bcf-1-jog-manual-box bcf3_57 bcf3_59"></div>
      <div class="bcf-1-jog-on-box bcf3_56 bcf3_58"></div>
      <div class="bcf-1-stop-box-1"></div>
      <div class="bcf-1-manual-box-1 bcf3_136"></div>
      <div class="bcf-1-auto-box-1 bcf3_137"></div>
      <div class="bcf-1-stop-box-2"></div>
      <div class="bcf-1-manual-box-2 bcf3_134"></div>
      <div class="bcf-1-auto-box-2"></div>
      <div class="bcf-1-1-sok-box bcf3_41"></div>
      <div class="bcf-1-2-sok-box bcf3_48"></div>
      <div class="bcf-1-3-sok-box bcf3_49"></div>
           <div class="bcf-1-dt-2 bcf3_3 bcf3_40004"></div>
      <div class="bcf-1-dt-1 bcf3_51 bcf3_40002"></div>
      <div class="bcf-1-ro-on bcf2_52"></div>
      <!-- <div class="bcf-1-ro-off"></div> -->
      <div class="bcf-1-dt-3 bcf3_50 bcf3_40060"></div>
      <!-- <div class="bcf-1-flamesw-box bcf3_17"></div> -->
      <!-- <div class="bcf-1-flame-box bcf3_18"></div>
      <div class="bcf-1-fire-box bcf3_16"></div> -->
      <img class="bcf-1-fire-1 bcf3_30" src="<%= ctx %>/img/fireggg.gif" />
      <img class="bcf-1-fire-2  bcf3_16" src="<%= ctx %>/img/fireggg.gif" />
    </div>

    <!-- ═══════════════════════════════════════
         오른쪽 패널 (신규)
         ═══════════════════════════════════════ -->
    <div class="bcf-right-panel">

      <!-- 상단: [온도CP + 현재경보] + [자동운전 준비조건] -->
      <div class="bcf-top-row">

        <!-- 왼쪽: 온도CP 한줄 + 현재경보 -->
        <div class="bcf-left-col">

          <!-- 온도 및 CP: 2행 그리드 (PV / SP) -->
          <div class="bcf-temp-panel">
            <div class="tp-title">온도 및 CP</div>
            <div class="tp-grid">

              <!-- 헤더행 -->
              <div class="tp-corner"></div>
              <div class="tp-ch-cell"><span class="tp-lbl red">침탄실</span><span class="tp-unit">℃</span></div>
              <div class="tp-ch-cell"><span class="tp-lbl green">유조</span><span class="tp-unit">℃</span></div>
              <div class="tp-ch-cell"><span class="tp-lbl blue">CP</span><span class="tp-unit">%</span></div>

              <!-- PV 행 (현재값) -->
              <div class="tp-row-label">PV</div>
              <div class="tp-dc"><div class="tp-val BCF3_40046">--</div></div>
              <div class="tp-dc"><div class="tp-val BCF3_40047">--</div></div>
              <div class="tp-dc tp-last-col"><div class="tp-val blue BCF3_40052">--</div></div>

              <!-- SP 행 (설정값) -->
              <div class="tp-row-label tp-last-row">SP</div>
              <div class="tp-dc tp-last-row"><div class="tp-val BCF3_40069">--</div></div>
              <div class="tp-dc tp-last-row"><div class="tp-val BCF3_40070">--</div></div>
              <div class="tp-dc tp-last-col tp-last-row"><div class="tp-val blue BCF3_40071">--</div></div>

            </div><!-- /tp-grid -->
          </div><!-- /bcf-temp-panel -->

          <!-- 현재 경보 -->
          <div class="bcf-alarm-panel">
            <div class="alarm-title">현재 경보</div>
            <div class="alarm-body"></div>
          </div>

        </div><!-- /bcf-left-col -->

        <!-- 자동운전 준비조건 (14항목) -->
        <div class="bcf-auto-panel">
          <div class="auto-title">자동운전 준비조건</div>
          <div class="auto-list">
            <div class="auto-item state-red" data-tag="bcf3_25"  data-text-0="수동 SS"            data-text-1="자동 SS">수동 SS</div>
            <div class="auto-item state-gray" data-tag="bcf3_20" data-text-0="DC POWER OFF"       data-text-1="DC POWER ON"  data-gray="true">DC POWER OFF</div>
            <div class="auto-item state-red" data-tag="bcf3_19"  data-text-0="비상정지"            data-text-1="비상정지">비상정지</div>
            <div class="auto-item state-red" data-tag="bcf3_15"  data-text-0="배기 파이로트 OFF"   data-text-1="배기 파이로트 ON">배기 파이로트 OFF</div>
            <div class="auto-item state-green" data-tag="bcf3_18" data-text-0="입구문 파이로트 OFF" data-text-1="입구문 파이로트 ON" data-invert="true">입구문 파이로트 OFF</div>
            <div class="auto-item state-red" data-tag="bcf3_17"  data-text-0="입구문 커튼SW OFF"   data-text-1="입구문 커튼SW ON">입구문 커튼SW OFF</div>
            <div class="auto-item state-red" data-tag="bcf3_22 bcf3_44"  data-text-0="팬 정지"             data-text-1="팬 구동">팬 정지</div>
            <div class="auto-item state-red" data-tag="bcf3_1"   data-text-0="입구문 열림"         data-text-1="입구문 닫힘">입구문 열림</div>
            <div class="auto-item state-red" data-tag="bcf3_4"   data-text-0="E/V 하강"            data-text-1="E/V 상승">E/V 하강</div>
            <div class="auto-item state-red" data-tag="bcf3_7"   data-text-0="중간문 닫힘"         data-text-1="중간문 닫힘">중간문 닫힘</div>
            <div class="auto-item state-red" data-tag="bcf3_107" data-text-0="로내롤러 자동조강"    data-text-1="로내롤러 자동조강">로내롤러 자동조강</div>
            <div class="auto-item state-red" data-tag="bcf3_53"  data-text-0="장입 자동스탭 준비"  data-text-1="장입 자동스탭 준비">장입 자동스탭 준비</div>
            <div class="auto-item state-red" data-tag="bcf3_54"  data-text-0="본체 자동스탭 준비"  data-text-1="본체 자동스탭 준비">본체 자동스탭 준비</div>
            <div class="auto-item state-red" data-tag="bcf3_55"  data-text-0="추출 자동스탭 준비"  data-text-1="추출 자동스탭 준비">추출 자동스탭 준비</div>
          </div>
        </div>

      </div><!-- /bcf-top-row -->

      <!-- 존별 구간 데이터 테이블 -->
      <div class="bcf-zone-panel">
        <table class="bcf-zone-table">
          <thead>
      <tr>
        <th rowspan="2" style="width:72px;">구분</th>
        <th colspan="2">승온1</th>
        <th colspan="2">승온2</th>
        <th colspan="2">침탄1</th>
        <th colspan="2">침탄2</th>
        <th colspan="2">확산1</th>
        <th colspan="2">확산2</th>
        <th colspan="2">강온</th>
        <th colspan="2" class="roneng">로냉</th>
        <th colspan="2">드레인</th>
      </tr>
    </thead>
    <tbody>
 
      <!-- 시간(min) PV -->
      <tr>
        <td class="row-label">시간(min) PV</td>
        <!-- 승온1 → BCF3_40015 -->
        <td colspan="2"><div class="zbox red BCF3_40015">BCF3_40015</div></td>
        <!-- 승온2 → BCF3_40016 -->
        <td colspan="2"><div class="zbox red BCF3_40016">BCF3_40016</div></td>
        <!-- 침탄1 → BCF3_40017 -->
        <td colspan="2"><div class="zbox red BCF3_40017">BCF3_40017</div></td>
        <!-- 침탄2 → BCF3_40018 -->
        <td colspan="2"><div class="zbox red BCF3_40018">BCF3_40018</div></td>
        <!-- 확산1 → BCF3_40019 -->
        <td colspan="2"><div class="zbox red BCF3_40019">BCF3_40019</div></td>
        <!-- 확산2 → BCF3_40020 -->
        <td colspan="2"><div class="zbox red BCF3_40020">BCF3_40020</div></td>
        <!-- 강온 → BCF3_40021 -->
        <td colspan="2"><div class="zbox red BCF3_40021">BCF3_40021</div></td>
        <!-- 로냉 → BCF3_40023 -->
        <td colspan="2"><div class="zbox red BCF3_40023">BCF3_40023</div></td>
        <!-- 드레인 → BCF3_40025 -->
        <td colspan="2"><div class="zbox red BCF3_40025">BCF3_40025</div></td>
      </tr>
 
      <!-- 시간(min) SP -->
      <tr>
        <td class="row-label">시간(min) SP</td>
        <!-- 승온1 → BCF3_40028 -->
        <td colspan="2"><div class="zbox yellow BCF3_40028">BCF3_40028</div></td>
        <!-- 승온2 → BCF3_40029 -->
        <td colspan="2"><div class="zbox yellow BCF3_40029">BCF3_40029</div></td>
        <!-- 침탄1 → BCF3_40030 -->
        <td colspan="2"><div class="zbox yellow BCF3_40030">BCF3_40030</div></td>
        <!-- 침탄2 → BCF3_40031 -->
        <td colspan="2"><div class="zbox yellow BCF3_40031">BCF3_40031</div></td>
        <!-- 확산1 → BCF3_40032 -->
        <td colspan="2"><div class="zbox yellow BCF3_40032">BCF3_40032</div></td>
        <!-- 확산2 → BCF3_40033 -->
        <td colspan="2"><div class="zbox yellow BCF3_40033">BCF3_40033</div></td>
        <!-- 강온 → BCF3_40034 -->
        <td colspan="2"><div class="zbox yellow BCF3_40034">BCF3_40034</div></td>
        <!-- 로냉 → BCF3_40035 -->
        <td colspan="2"><div class="zbox yellow BCF3_40035">BCF3_40035</div></td>
        <!-- 드레인 → BCF3_40036 -->
        <td colspan="2"><div class="zbox yellow BCF3_40036">BCF3_40036</div></td>
      </tr>
 
      <!-- 온도(℃) PV -->
      <tr>
        <td class="row-label">온도(℃) PV</td>
        <!-- 승온1 → BCF3_40046 (공유) -->
        <td colspan="2"><div class="zbox BCF3_40046">BCF3_40046</div></td>
        <!-- 승온2 → BCF3_40046 -->
        <td colspan="2"><div class="zbox BCF3_40046">BCF3_40046</div></td>
        <!-- 침탄1 → BCF3_40046 -->
        <td colspan="2"><div class="zbox BCF3_40046">BCF3_40046</div></td>
        <!-- 침탄2 → BCF3_40046 -->
        <td colspan="2"><div class="zbox BCF3_40046">BCF3_40046</div></td>
        <!-- 확산1 → BCF3_40046 -->
        <td colspan="2"><div class="zbox BCF3_40046">BCF3_40046</div></td>
        <!-- 확산2 → BCF3_40046 -->
        <td colspan="2"><div class="zbox BCF3_40046">BCF3_40046</div></td>
        <!-- 강온 → BCF3_40046 -->
        <td colspan="2"><div class="zbox BCF3_40046">BCF3_40046</div></td>
        <!-- 로냉 → BCF3_40047 -->
        <td colspan="2"><div class="zbox BCF3_40047">BCF3_40047</div></td>
        <!-- 드레인 → BCF3_40047 -->
        <td colspan="2"><div class="zbox BCF3_40047">BCF3_40047</div></td>
      </tr>
 
      <!-- 온도(℃) SP -->
      <tr>
        <td class="row-label">온도(℃) SP</td>
        <!-- 승온1 → BCF3_40038 -->
        <td colspan="2"><div class="zbox yellow BCF3_40038">BCF3_40038</div></td>
        <!-- 승온2 → BCF3_40039 -->
        <td colspan="2"><div class="zbox yellow BCF3_40039">BCF3_40039</div></td>
        <!-- 침탄1 → BCF3_40040 -->
        <td colspan="2"><div class="zbox yellow BCF3_40040">BCF3_40040</div></td>
        <!-- 침탄2 → BCF3_40041 -->
        <td colspan="2"><div class="zbox yellow BCF3_40041">BCF3_40041</div></td>
        <!-- 확산1 → BCF3_40042 -->
        <td colspan="2"><div class="zbox yellow BCF3_40042">BCF3_40042</div></td>
        <!-- 확산2 → BCF3_40043 -->
        <td colspan="2"><div class="zbox yellow BCF3_40043">BCF3_40043</div></td>
        <!-- 강온 → BCF3_40044 -->
        <td colspan="2"><div class="zbox yellow BCF3_40044">BCF3_40044</div></td>
        <!-- 로냉 → BCF3_40070 -->
        <td colspan="2"><div class="zbox yellow BCF3_40070">BCF3_40070</div></td>
        <!-- 드레인 → BCF3_40070 -->
        <td colspan="2"><div class="zbox yellow BCF3_40070">BCF3_40070</div></td>
      </tr>
 
      <!-- CP(%) PV -->
      <tr>
        <td class="row-label">CP(%) PV</td>
        <!-- 승온1 → empty -->
        <td colspan="2"><div class="zbox empty"></div></td>
        <!-- 승온2 → empty -->
        <td colspan="2"><div class="zbox empty"></div></td>
        <!-- 침탄1 → BCF3_40052 -->
        <td colspan="2"><div class="zbox cyan BCF3_40052">BCF3_40052</div></td>
        <!-- 침탄2 → BCF3_40052 -->
        <td colspan="2"><div class="zbox cyan BCF3_40052">BCF3_40052</div></td>
        <!-- 확산1 → BCF3_40052 -->
        <td colspan="2"><div class="zbox cyan BCF3_40052">BCF3_40052</div></td>
        <!-- 확산2 → BCF3_40052 -->
        <td colspan="2"><div class="zbox cyan BCF3_40052">BCF3_40052</div></td>
        <!-- 강온 → empty -->
        <td colspan="2"><div class="zbox empty"></div></td>
        <!-- 로냉 → empty -->
        <td colspan="2"><div class="zbox empty"></div></td>
        <!-- 드레인 → empty -->
        <td colspan="2"><div class="zbox empty"></div></td>
      </tr>
 
      <!-- CP(%) SP -->
      <tr>
        <td class="row-label">CP(%) SP</td>
        <!-- 승온1 → empty -->
        <td colspan="2"><div class="zbox empty"></div></td>
        <!-- 승온2 → empty -->
        <td colspan="2"><div class="zbox empty"></div></td>
        <!-- 침탄1 → BCF3_40048 -->
        <td colspan="2"><div class="zbox cyan BCF3_40048">BCF3_40048</div></td>
        <!-- 침탄2 → BCF3_40049 -->
        <td colspan="2"><div class="zbox cyan BCF3_40049">BCF3_40049</div></td>
        <!-- 확산1 → BCF3_40050 -->
        <td colspan="2"><div class="zbox cyan BCF3_40050">BCF3_40050</div></td>
        <!-- 확산2 → BCF3_40051 -->
        <td colspan="2"><div class="zbox cyan BCF3_40051">BCF3_40051</div></td>
        <!-- 강온 → empty -->
        <td colspan="2"><div class="zbox empty"></div></td>
        <!-- 로냉 → empty -->
        <td colspan="2"><div class="zbox empty"></div></td>
        <!-- 드레인 → empty -->
        <td colspan="2"><div class="zbox empty"></div></td>
      </tr>
          </tbody>
        </table>
      </div>

    </div><!-- /bcf-right-panel -->

  </div><!-- /group-1 -->
</div><!-- /page-wrap -->

<style>
@keyframes bcf3-spin { to { transform: rotate(360deg); } }

/* ── 에어사이클 깜빡 ── */
@keyframes bcf-air-blink {
  0%, 100% { opacity: 1;    filter: brightness(1);   }
  50%       { opacity: 0.25; filter: brightness(1.5); }
}
</style>
<script src="<%= ctx %>/js/tabulator/tabulator.js"></script>
<script>
/* ── BCF 탭 활성화 ── */
(function() {
  var cur = location.pathname.split('/').pop();
  document.querySelectorAll('.bcf-tab').forEach(function(a) {
    if (a.getAttribute('href').split('/').pop() === cur) a.classList.add('active');
  });
})();

/* ── PLC 폴링 ── */
(function() {
  'use strict';
  var ctx = '<%= ctx %>';
  var INTERVAL = 3000;

  /* DOM 스캔
     bcf3_숫자    → 비트(show/hide)
     BCF3_숫자    → 아날로그(→ bcf3_s_숫자 키)
     [data-tag]   → 자동운전 상태 아이템 (색+텍스트 갱신) */
  var bitElMap    = {};  // 'bcf3_12'      → [el, ...]
  var wordElMap   = {};  // 'bcf3_s_40046' → [el, ...]
  var statusElMap = {};  // 'bcf3_25'      → [el, ...]

  // 알람 이미지 초기 숨김 (PLC 수신 전 노출 방지)
  document.querySelectorAll('[class*="-alarm-"]:not(.bcf-alarm-panel)').forEach(function(el) { el.style.visibility = 'hidden'; });

  document.querySelectorAll('[class]').forEach(function(el) {
    el.className.split(/\s+/).forEach(function(cls) {
      if (/^bcf3_\d{1,4}$/.test(cls)) {
        if (!bitElMap[cls]) bitElMap[cls] = [];
        bitElMap[cls].push(el);
      } else if (/^bcf3_\d{5,}$/.test(cls) || /^BCF3_\d+$/.test(cls)) {
        var apiTag = 'bcf3_s_' + cls.slice(5);
        if (!wordElMap[apiTag]) wordElMap[apiTag] = [];
        wordElMap[apiTag].push(el);
      }
    });
  });

  document.querySelectorAll('[data-tag]').forEach(function(el) {
    var tags = el.getAttribute('data-tag').trim().split(/\s+/);
    el._statusTags = tags;  // OR 연산용 전체 태그 목록 저장
    tags.forEach(function(tag) {
      if (!statusElMap[tag]) statusElMap[tag] = [];
      statusElMap[tag].push(el);
    });
  });

  var allTags = Object.keys(wordElMap)
    .concat(Object.keys(bitElMap))
    .concat(Object.keys(statusElMap).filter(function(t) {
      return !bitElMap[t];  // 중복 방지
    }));

  /* 자동운전 항목 색+텍스트 갱신 */
  function updateStatusItem(el, val) {
    var isOn    = (val === 1 || val === true);
    var invert  = el.getAttribute('data-invert') === 'true';
    var isGray  = el.getAttribute('data-gray')   === 'true';
    var active  = invert ? !isOn : isOn;

    el.textContent = isOn
      ? (el.getAttribute('data-text-1') || el.getAttribute('data-text-0') || '')
      : (el.getAttribute('data-text-0') || '');

    el.classList.remove('state-red', 'state-green', 'state-gray');
    if (active) {
      el.classList.add('state-green');
    } else if (isGray && !isOn) {
      el.classList.add('state-gray');
    } else {
      el.classList.add('state-red');
    }
  }

  /* 데이터 반영 */
  var CP_TAG = /_(40052|40071)$/;
  function applyData(data) {
    /* 온도: raw 그대로, CP: ×0.001 (소수 3자리) */
    Object.keys(wordElMap).forEach(function(tag) {
      if (data[tag] == null) return;
      var raw = Number(data[tag]);
      var text;
      if (isNaN(raw)) {
        text = data[tag];
      } else if (CP_TAG.test(tag)) {
        text = (raw * 0.001).toFixed(3);
      } else {
        text = raw.toFixed(0);
      }
      wordElMap[tag].forEach(function(el) { el.textContent = text; });
    });

    /* 비트: 1→보임, 0→숨김 / bcf3_59 예외: 1→회전, 0→정지 */
    Object.keys(bitElMap).forEach(function(tag) {
      if (data[tag] == null) return;
      var isOn = (data[tag] === 1 || data[tag] === true);
      bitElMap[tag].forEach(function(el) {
        if (tag === 'bcf3_59') {
          el.style.visibility = 'visible';
          el.style.animation  = isOn ? 'bcf3-spin 3s linear infinite' : 'none';
        } else if (tag === 'bcf3_60') {
          el.style.visibility = isOn ? 'visible' : 'hidden';
          el.style.animation  = isOn
            ? (el.classList.contains('bcf-1-air-cycle') ? 'bcf-air-blink 2s ease-in-out infinite' : 'bcf3-spin 3s linear infinite')
            : 'none';
        } else {
          el.style.visibility = isOn ? 'visible' : 'hidden';
        }
      });
    });

    /* 자동운전 상태 아이템: 색+텍스트 (다중 tag는 OR 논리) */
    var _done = [];
    Object.keys(statusElMap).forEach(function(tag) {
      statusElMap[tag].forEach(function(el) {
        if (_done.indexOf(el) >= 0) return;
        _done.push(el);
        var tags = el._statusTags || [tag];
        var hasDef = tags.some(function(t) { return data[t] != null; });
        if (!hasDef) return;
        var val = tags.some(function(t) { return data[t] === 1 || data[t] === true; }) ? 1 : 0;
        updateStatusItem(el, val);
      });
    });

    /* 사이클 이미지: bcf3_39 or bcf3_40 중 하나라도 1이면 서서히 나타남 */
    var cycleOn = (data['bcf3_39'] === 1 || data['bcf3_40'] === 1);
    ['bcf3_39', 'bcf3_40'].forEach(function(tag) {
      if (!bitElMap[tag]) return;
      bitElMap[tag].forEach(function(el) {
        el.style.transition = 'opacity 1.5s ease-in-out';
        el.style.visibility = 'visible';
        el.style.opacity    = cycleOn ? '1' : '0';
      });
    });
  }

  /* PLC 폴링 (중첩 방지) */
  var busy = false;
  function fetchData() {
    if (busy) return;
    busy = true;
    fetch(ctx + '/monitor/snapshot')
    .then(function(r) { return r.ok ? r.json() : Promise.reject(r.status); })
    .then(function(data) { applyData(data); })
    .catch(function(err) { console.warn('[BCF3] PLC fetch 실패:', err); })
    .finally(function() { busy = false; });
  }

  /* 현재 경보 Tabulator (1호기 = plcId: 'dongwoo_03') */
  var alarmTable = new Tabulator('.alarm-body', {
    height:        '100%',
    layout:        'fitColumns',
    headerVisible: false,
    placeholder:   '현재 경보 없음',
    rowHeight:     36,
    data:          [],
    columns: [
      {
        title: '', field: 'dot', width: 22, resizable: false, headerSort: false,
        formatter: function() { return '<span class="alarm-dot"></span>'; }
      },
      {
        title: '시간', field: 'occurTime', width: 152, resizable: false, headerSort: false,
        formatter: function(cell) {
          var v = cell.getValue() || '';
          return '<span class="alarm-time-val">' + (v.length >= 16 ? v.substring(0, 16) : v) + '</span>';
        }
      },
      {
        title: '경보 내용', field: 'alarmMsg', headerSort: false,
        formatter: function(cell) { return cell.getValue() || '알람'; }
      }
    ]
  });

  function fetchAlarms() {
    fetch(ctx + '/alarm/active/list?limit=200')
      .then(function(r) { return r.ok ? r.json() : []; })
      .then(function(list) {
        var items = (Array.isArray(list) ? list : []).filter(function(a) {
          return a.plcId === 'dongwoo_03';
        });
        alarmTable.setData(items);
      })
      .catch(function() {});
  }

  /* 시작 */
  fetchData();
  fetchAlarms();
  setInterval(fetchData,  INTERVAL);
  setInterval(fetchAlarms, INTERVAL);
})();
</script>
<script>
/* 설비 상세 — 현재 호기 표시 · 글씨 칸 맞춤(보이는 크기 12px 목표) · 화면 높이 맞춤(스크롤 없이) */
(function () {
  var TARGET = 12;            /* 화면에서 보이는 글씨 목표 크기(px) */
  var SEL = '[class*="auto-item"], td.row-label, .tp-lbl, [class*="tpi-lbl"], [class*="zone-table"] thead th';
  function zoomOf(el) {
    var z = 1;
    for (var p = el; p && p !== document.documentElement; p = p.parentElement) {
      var v = parseFloat(getComputedStyle(p).zoom); if (v && v !== 1) z *= v;
    }
    return z;
  }
  function fitText(el, min) {
    el.style.fontSize = '';
    var base = parseFloat(getComputedStyle(el).fontSize);
    var fs = Math.min(Math.max(base, TARGET / zoomOf(el)), base * 1.4), n = 0;
    if (fs !== base) el.style.fontSize = fs + 'px';
    while ((el.scrollHeight > el.clientHeight + 2 || el.scrollWidth > el.clientWidth + 1) && fs > min && n++ < 40) {
      fs -= 0.5; el.style.fontSize = fs + 'px';
    }
  }
  function fitPage() {
    var pw = document.querySelector('.page-wrap'); if (!pw) return;
    /* 번호 막대(nav)는 줄이지 않음. 설비 화면은 최소 높이(HMIN) 기준으로만 줄이고,
       화면이 더 크면 확대하지 않고 패널 높이를 늘려 빈 공간을 채움 */
    var HMIN = 780;
    var nav = pw.querySelector('.bcf-nav');
    var kids = [].filter.call(pw.children, function (c) { return c.tagName !== 'SCRIPT' && c.tagName !== 'STYLE' && c !== nav; });
    var g = pw.querySelector('[class^="group-"]') || kids[0];
    kids.forEach(function (k) { k.style.zoom = ''; });
    if (nav) nav.style.zoom = '';
    g.style.height = '';
    pw.style.overflowY = 'hidden';
    var cs = getComputedStyle(pw);
    var padV = (parseFloat(cs.paddingTop) || 0) + (parseFloat(cs.paddingBottom) || 0);
    var navH = nav ? nav.offsetHeight + (parseFloat(getComputedStyle(nav).marginBottom) || 0) : 0;
    var avail = pw.clientHeight - padV - navH - 1;
    var z = Math.max(0.6, Math.min(1, avail / HMIN));
    for (var i = 0; i < 4; i++) {
      kids.forEach(function (k) { k.style.zoom = z < 1 ? z : ''; });
      g.style.height = Math.max(HMIN, Math.floor(avail / z)) + 'px';
      var over = pw.scrollHeight - pw.clientHeight;
      if (over <= 0 || z <= 0.6) break;
      z = Math.max(0.6, z * (avail - over) / avail);
    }
  }
  function markCurrent() {
    var m = location.pathname.match(/BCF_(\d+)/); if (!m) return;
    [].forEach.call(document.querySelectorAll('.bcf-tab'), function (t, i) {
      var on = (i + 1 === +m[1]); t.classList.toggle('active', on);
      if (on) t.setAttribute('aria-current', 'page'); else t.removeAttribute('aria-current');
    });
  }
  function run() {
    markCurrent();
    fitPage();
    [].forEach.call(document.querySelectorAll(SEL), function (e) { fitText(e, 9); });
    fitPage();
    [].forEach.call(document.querySelectorAll(SEL), function (e) { fitText(e, 9); });
  }
  window.addEventListener('load', function () { setTimeout(run, 150); setTimeout(run, 900); });
  window.addEventListener('resize', run);
})();
</script>
</body>
</html>
