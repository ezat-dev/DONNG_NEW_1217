
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../../common_style.jsp" %>
<% String ctx = request.getContextPath(); %>
<link rel="stylesheet" href="<%= ctx %>/css/bcf1/style.css">
<link rel="stylesheet" href="<%= ctx %>/css/tabulator/tabulator.css">
<style>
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

/* 헤더 행: 침탄실 DT ℃ | 유조 DT ℃ | CP DT % | 침탄SP DT ℃ | 유조SP DT ℃ | CP SP DT % */
.tp-header {
  display: flex;
  align-items: stretch;
  background: #d0f0ec;
  border-top: 1px solid #2aada0;
}

/* 각 그룹 (레이블 + DT박스 + ℃박스) */
.tp-group {
  display: flex;
  align-items: center;
  gap: 2px;
  padding: 2px 3px;
  border-right: 1.5px solid #2aada0;
  flex: 1;
}
.tp-group:last-child { border-right: none; }

/* 레이블 칩 */
.tp-lbl {
  font-size: 9px;
  font-weight: 700;
  padding: 1px 3px;
  border-radius: 2px;
  white-space: nowrap;
  flex-shrink: 0;
}
.tp-lbl.red   { background: #ffcccc; color: #cc0000; border: 1px solid #cc0000; }
.tp-lbl.green { background: #cceecc; color: #006600; border: 1px solid #006600; }
.tp-lbl.blue  { background: #cce4ff; color: #003399; border: 1px solid #003399; }

/* 단위 텍스트 (DT, ℃, %) */
.tp-unit {
  font-size: 9px;
  color: #1a5c52;
  font-weight: 700;
  white-space: nowrap;
  flex-shrink: 0;
}

/* 값 박스 */
.tp-val {
  flex: 1;
  min-width: 22px;
  height: 15px;
  line-height: 15px;
  border-radius: 2px;
  background: #9ccc8d;
  border: 1px solid #6aaa50;
  font-size: 9px;
  color: #1a4000;
  text-align: center;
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
  border-top: 1px solid #e8b0c0;
  overflow: hidden;
  position: relative;
}
.alarm-body .tabulator,
.alarm-body .tabulator-tableHolder { background: #fff0f3; border: none; }
.alarm-body .tabulator-row,
.alarm-body .tabulator-row.tabulator-row-even { background: #fff0f3; border-bottom: 1px solid #f8d5de; min-height: 52px; }
.alarm-body .tabulator-row:hover { background: #fce0e6 !important; }
.alarm-body .tabulator-cell { border-right: none; padding: 5px 6px; color: #3a0012; font-family: '맑은 고딕','Malgun Gothic',sans-serif; font-size: 15px; font-weight: 700; white-space: normal; word-break: break-word; line-height: 1.35; align-items: flex-start; overflow: hidden; }
.alarm-body .tabulator-placeholder span { background: #fff0f3; color: #990022; font-family: '맑은 고딕','Malgun Gothic',sans-serif; font-size: 13px; }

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
  flex: 1;             /* 균등 분배 → 전체 높이에 맞게 */
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 3px;
  border: 1px solid #555;
  font-size: 10px;
  font-weight: 700;
  background: #d9d9d9;
  color: #333;
  text-align: center;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  padding: 0 3px;
}
.auto-row               { flex: 1; display: flex; gap: 2px; }
.auto-item.left.active  { background: #ff0000; color: #fff; border-color: #cc0000; }
.auto-item.right.active { background: #99cc00; color: #000; border-color: #669900; }
.auto-item:not(.active) { opacity: 0.4; }

/* ══════════════════════════════
   존별 구간 데이터 테이블
   ══════════════════════════════ */
.bcf-zone-panel {
  border: 1.5px solid #7a9ab0;
  border-radius: 3px;
  overflow: hidden;
  flex-shrink: 0;
  height: 250px;  /* ← 원하는 높이로 조정 */
}
.bcf-zone-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 12px;
  font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
  table-layout: fixed;
  height: 250px;
}
.bcf-zone-table th,
.bcf-zone-table td {
  border: 1px solid #aac4d8;
  text-align: center;
  padding: 1px 2px;
  white-space: nowrap;
  overflow: hidden;
}
.bcf-zone-table thead tr:first-child th {
  background: #2a9d91;
  color: #fff;
  font-size: 12px;
  font-weight: 700;
  letter-spacing: .6px;
  padding: 4px 0;
}
.bcf-zone-table thead tr:nth-child(2) th {
  background: #5bbdb5;
  color: #fff;
  font-weight: 700;
  font-size: 11px;
  padding: 3px 0;
}
.bcf-zone-table tbody tr td { background: #fff; }
.bcf-zone-table tbody tr td.row-label {
  background: #d0e6f0;
  font-weight: 700;
  color: #0a2a4a;
  text-align: left;
  padding-left: 5px;
  width: 72px;
  font-size: 11px;
}
/* 존 값 박스 */
.zbox {
  display: block;
  width: 90%;
  margin: 1px auto;
  height: 20px;
  line-height: 20px;
  border-radius: 3px;
  background: #ffaaaa;
  border: 1.5px solid #e05050;
  font-size: 11px;
  font-weight: 700;
  color: #5a0000;
  text-align: center;
}
.zbox.yellow { background: #fffaaa; border-color: #c8c000; color: #5a5000; }
.zbox.cyan   { background: #aaeeff; border-color: #40aacc; color: #003a5c; }
.zbox.empty  { background: #f0f0f0; border-color: #ccc;    color: #aaa; }
.alarm-dot { display: inline-block; width: 10px; height: 10px; border-radius: 50%; background: #dd2244; vertical-align: middle; animation: alarm-pulse 1.2s ease-in-out infinite; }
.alarm-time-val { color: #990022; font-size: 14px; font-weight: 700; letter-spacing: .3px; font-variant-numeric: tabular-nums; }
@keyframes alarm-pulse {
  0%, 100% { opacity: 1;   box-shadow: 0 0 5px #dd2244; }
  50%       { opacity: 0.25; box-shadow: none; }
}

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
/* 온도/CP 헤더 — 높이를 키우고 글씨 정리 */
body .tp-title { font-size: 12px; padding: 3px 0; }
body .tp-group { padding: 5px 5px; gap: 4px; }
body .tp-lbl { padding: 2px 6px; font-size: 12px; }
body .tp-unit { font-size: 12px; }
body .tp-val { height: 24px; line-height: 22px; font-size: 13px; font-weight: 700; min-width: 40px; }
/* 10호기 자동운전 준비조건 — left/right + active 구조도 왼쪽 굵은 띠로 통일 */
body .auto-item { font-size: 11px; padding: 0 4px 0 9px; }
body .auto-item.left.active, body .auto-item.right.active { background: #fff; color: #1d2733; border-color: #d9dee3; }
body .auto-item.left.active::before { background: #d14343; animation: autoBarSlow 3.6s ease-in-out infinite; }
body .auto-item.right.active::before { background: #2e9e5b; }
body .auto-item:not(.active) { opacity: .4; color: #5a6572; }
body .auto-item:not(.active)::before { background: #aab2bb; animation: none; }
@media (prefers-reduced-motion: reduce) { body .auto-item.left.active::before { animation: none; } }
/* tp-header 플랫 톤 — 청록 바탕 · 구분선 제거, 현재값(PV)과 설정값(SP) 구분 */
body .tp-header { background: #fff; border-top: none; }
body .tp-group { border-right: 1px solid #e3e7eb; }
body .tp-group:nth-child(3) { border-right: 1px solid #aab2bb; }
body .tp-group:last-child { border-right: none; }
body .tp-group:nth-child(n+4) { background: #f5f7f9; }
body .tp-lbl.red, body .tp-lbl.green, body .tp-lbl.blue { padding-left: 6px; line-height: 1.1; border-left: 3px solid #aab2bb; }
body .tp-lbl.red { border-left-color: #d14343; }
body .tp-lbl.green { border-left-color: #2e9e5b; }
body .tp-lbl.blue { border-left-color: #3b6fb6; }
body .tp-group:nth-child(n+4) .tp-val { color: #4d5966; font-weight: 600; }
body .tp-unit { color: #5a6572; font-weight: 400; }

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

/* 10호기 — 왼쪽(온도 및 CP · 현재 경보)을 줄이고 자동운전 준비조건은 넓혀 글씨를 한 줄로 */
body .bcf-auto-panel { flex: 0 0 372px; }
body .bcf-auto-panel .auto-item { white-space: nowrap; word-break: normal; overflow-wrap: normal; padding: 0 6px; line-height: 1.2; }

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
      <img class="bcf-1-pipe-on bcf10_131" src="<%= ctx %>/img/bcf1/bcf-1-pipe-on0.png" />
      <div class="bcf-oil bcf10_12"></div>
      <img class="bcf-1-elv-2" src="<%= ctx %>/img/bcf1/bcf-1-elv-20.png" />
      <img class="bcf-1-elv-1" src="<%= ctx %>/img/bcf1/bcf-1-elv-10.png" />
      <img class="bcf-1-propel-1" src="<%= ctx %>/img/bcf1/bcf-1-propel-10.png" />
      <img class="bcf-1-arrow bcf10_38 bcf10_4" src="<%= ctx %>/img/bcf1/bcf-1-arrow0.png" />
      <img class="bcf-1-obj-2" src="<%= ctx %>/img/bcf1/bcf-1-obj-20.png" />
      <img class="bcf-1-obj-3" src="<%= ctx %>/img/bcf1/bcf-1-obj-30.png" />
      <img class="bcf-1-firepipe-off bcf10_29" src="<%= ctx %>/img/bcf1/bcf-1-firepipe-off0.png" />
      <img class="bcf-1-firepipe-on  bcf10_29" src="<%= ctx %>/img/bcf1/bcf-1-firepipe-on0.png" />
      <img class="bcf-1-phone-off-2" src="<%= ctx %>/img/bcf1/bcf-1-phone-off-20.png" />
      <img class="bcf-1-phone-on-2 bcf10_14" src="<%= ctx %>/img/bcf1/bcf-1-phone-on-20.png" />
      <img class="bcf-1-phone-off-1" src="<%= ctx %>/img/bcf1/bcf-1-phone-off-10.png" />
      <img class="bcf-1-phone-on-1 bcf10_13" src="<%= ctx %>/img/bcf1/bcf-1-phone-on-10.png" />
      <img class="bcf-1-obj-4" src="<%= ctx %>/img/bcf1/bcf-1-obj-40.png" />
      <img class="bcf-1-jog-gray" src="<%= ctx %>/img/bcf1/bcf-1-jog-gray0.png" />
      <img class="bcf-1-jog-red" src="<%= ctx %>/img/bcf1/bcf-1-jog-red0.png" />
      <img class="bcf-1-jog-green" src="<%= ctx %>/img/bcf1/bcf-1-jog-green0.png" />
      <img class="bcf-1-obj-5" src="<%= ctx %>/img/bcf1/bcf-1-obj-50.png" />
      <img class="bcf-1-stick-off-1 bcf10_132" src="<%= ctx %>/img/bcf1/bcf-1-stick-off-10.png" />
      <img class="bcf-1-stick-on-1 bcf10_132" src="<%= ctx %>/img/bcf1/bcf-1-stick-on-10.png" />
      <img class="bcf-1-stick-off-2 bcf10_132" src="<%= ctx %>/img/bcf1/bcf-1-stick-off-20.png" />
      <img class="bcf-1-stick-on-2 bcf10_132" src="<%= ctx %>/img/bcf1/bcf-1-stick-on-20.png" />
      <img class="bcf-1-obj-6" src="<%= ctx %>/img/bcf1/bcf-1-obj-60.png" />
      <img class="bcf-1-obj-7" src="<%= ctx %>/img/bcf1/bcf-1-obj-70.png" />
      <img class="bcf-1-motor-off" src="<%= ctx %>/img/bcf1/bcf-1-motor-off0.png" />
      <img class="bcf-1-motor-on bcf10_46" src="<%= ctx %>/img/bcf1/bcf-1-motor-on0.png" />
      <img class="bcf-1-pen-off" src="<%= ctx %>/img/bcf1/bcf-1-pen-off0.png" />
      <img class="bcf-1-pen-on bcf10_22" src="<%= ctx %>/img/bcf1/bcf-1-pen-on0.png" />
      <img class="bcf-1-tray-1 bcf10_54" src="<%= ctx %>/img/bcf1/bcf-1-tray-10.png" />
      <img class="bcf-1-tray-2 bcf10_52" src="<%= ctx %>/img/bcf1/bcf-1-tray-20.png" />
      <img class="bcf-1-tray-3 bcf10_53" src="<%= ctx %>/img/bcf1/bcf-1-tray-30.png" />
      <img class="bcf-1-bong-1" src="<%= ctx %>/img/bcf1/bcf-1-bong-10.png" />
      <img class="bcf-1-bong-2 bcf10_34" src="<%= ctx %>/img/bcf1/bcf-1-bong-20.png" />
      <img class="bcf-1-bong-3 bcf10_33" src="<%= ctx %>/img/bcf1/bcf-1-bong-30.png" />
      <img class="bcf-1-door-open-1  bcf10_2" src="<%= ctx %>/img/bcf1/bcf-1-door-open-10.png" />
      <img class="bcf-1-door-close-1  bcf10_2" src="<%= ctx %>/img/bcf1/bcf-1-door-close-10.png" />
      <img class="bcf-1-bong-4" src="<%= ctx %>/img/bcf1/bcf-1-bong-40.png" />
      <img class="bcf-1-bong-5 bcf10_2" src="<%= ctx %>/img/bcf1/bcf-1-bong-50.png" />
      <img class="bcf-1-bong-6 bcf10_2" src="<%= ctx %>/img/bcf1/bcf-1-bong-60.png" />
      <img class="bcf-1-door-close-2" src="<%= ctx %>/img/bcf1/bcf-1-door-close-20.png" />
      <img class="bcf-1-door-open-2" src="<%= ctx %>/img/bcf1/bcf-1-door-open-20.png" />
      <img class="bcf-1-air-cycle bcf10_60" src="<%= ctx %>/img/bcf1/bcf-1-air-cycle0.png" />
      <img class="bcf-1-sensor-off-1" src="<%= ctx %>/img/bcf1/bcf-1-sensor-off-10.png" />
      <img class="bcf-1-sensor-on-1 bcf10_9" src="<%= ctx %>/img/bcf1/bcf-1-sensor-on-10.png" />
      <img class="bcf-1-sensor-off-2" src="<%= ctx %>/img/bcf1/bcf-1-sensor-off-20.png" />
      <img class="bcf-1-sensor-on-2" src="<%= ctx %>/img/bcf1/bcf-1-sensor-on-20.png" />
      <img class="bcf-1-cycle bcf10_39 bcf10_40" src="<%= ctx %>/img/bcf1/bcf-1-cycle0.png" />
      <img class="bcf-1-rotate-1 bcf10_" src="<%= ctx %>/img/bcf1/bcf-1-rotate-10.png" />
      <img class="bcf-1-rotate-2 bcf10_" src="<%= ctx %>/img/bcf1/bcf-1-rotate-20.png" />
      <img class="bcf-1-rotate-3 bcf10_39 bcf10_40" src="<%= ctx %>/img/bcf1/bcf-1-rotate-30.png" />
      <img class="bcf-1-alarm-1 bcf10_74" src="<%= ctx %>/img/bcf1/bcf-1-alarm-10.png" />
      <img class="bcf-1-alarm-2 bcf10_85" src="<%= ctx %>/img/bcf1/bcf-1-alarm-20.png" />
      <img class="bcf-1-alarm-3 bcf10_76" src="<%= ctx %>/img/bcf1/bcf-1-alarm-30.png" />
      <img class="bcf-1-alarm-4 bcf10_90" src="<%= ctx %>/img/bcf1/bcf-1-alarm-40.png" />
      <img class="bcf-1-alarm-5 bcf10_88" src="<%= ctx %>/img/bcf1/bcf-1-alarm-50.png" />
      <img class="bcf-1-alarm-6 bcf10_66" src="<%= ctx %>/img/bcf1/bcf-1-alarm-60.png" />
      <img class="bcf-1-alarm-7 bcf10_67" src="<%= ctx %>/img/bcf1/bcf-1-alarm-70.png" />
      <img class="bcf-1-alarm-8 bcf10_79" src="<%= ctx %>/img/bcf1/bcf-1-alarm-80.png" />
      <img class="bcf-1-alarm-9 bcf10_69" src="<%= ctx %>/img/bcf1/bcf-1-alarm-90.png" />
      <img class="bcf-1-alarm-10 bcf10_81" src="<%= ctx %>/img/bcf1/bcf-1-alarm-100.png" />
      <img class="bcf-1-alarm-11 bcf10_80" src="<%= ctx %>/img/bcf1/bcf-1-alarm-110.png" />
      <img class="bcf-1-alarm-12 bcf10_72" src="<%= ctx %>/img/bcf1/bcf-1-alarm-120.png" />
      <img class="bcf-1-alarm-13 bcf10_83" src="<%= ctx %>/img/bcf1/bcf-1-alarm-130.png" />
      <img class="bcf-1-alarm-14 bcf10_71" src="<%= ctx %>/img/bcf1/bcf-1-alarm-140.png" />
      <!-- <img class="bcf-1-enrich-gray bcf10_139" src="<%= ctx %>/img/bcf1/bcf-1-enrich-gray0.png" /> -->
      <!-- <img class="bcf-1-enrich-red" src="<%= ctx %>/img/bcf1/bcf-1-enrich-red0.png" /> -->
      <!-- <img class="bcf-1-enrich-green bcf10_27" src="<%= ctx %>/img/bcf1/bcf-1-enrich-green0.png" />
      <img class="bcf-1-amm-gray bcf10_141" src="<%= ctx %>/img/bcf1/bcf-1-amm-gray0.png" />
      <img class="bcf-1-amm-red" src="<%= ctx %>/img/bcf1/bcf-1-amm-red0.png" />
      <img class="bcf-1-amm-green bcf10_28" src="<%= ctx %>/img/bcf1/bcf-1-amm-green0.png" />
      <div class="bcf-1-enrich-off-box bcf10_138"></div>
      <div class="bcf-1-enrich-on-box bcf10_139"></div>
      <div class="bcf-1-amm-off-box  bcf10_140"></div>
      <div class="bcf-1-amm-on-box bcf10_141"></div> -->
      <div class="bcf-1-jog-stop-box"></div>
      <div class="bcf-1-jog-manual-box bcf10_57 bcf10_59"></div>
      <div class="bcf-1-jog-on-box bcf10_56 bcf10_58"></div>
      <div class="bcf-1-stop-box-1"></div>
      <div class="bcf-1-manual-box-1 bcf10_136"></div>
      <div class="bcf-1-auto-box-1 bcf10_137"></div>
      <div class="bcf-1-stop-box-2"></div>
      <div class="bcf-1-manual-box-2 bcf10_134"></div>
      <div class="bcf-1-auto-box-2"></div>
      <div class="bcf-1-1-sok-box bcf10_41"></div>
      <div class="bcf-1-2-sok-box bcf10_48"></div>
      <div class="bcf-1-3-sok-box bcf10_49"></div>
      <div class="bcf-1-dt-2 bcf10_3 bcf10_40004"></div>
      <div class="bcf-1-dt-1 bcf10_51 bcf10_40002"></div>
      <div class="bcf-1-ro-on bcf10_52"></div>
      <div class="bcf-1-ro-off"></div>
      <div class="bcf-1-dt-3 bcf10_53 bcf10_40060"></div>
      <!-- <div class="bcf-1-flamesw-box bcf10_17"></div>
      <div class="bcf-1-flame-box bcf10_18"></div>
      <div class="bcf-1-fire-box bcf10_16"></div> -->
      <img class="bcf-1-fire-1 bcf10_30" src="<%= ctx %>/img/bcf1/bcf-1-fire-10.png" />
      <img class="bcf-1-fire-2  bcf10_16" src="<%= ctx %>/img/bcf1/bcf-1-fire-20.png" />
    </div>

    <!-- ═══════════════════════════════════════
         오른쪽 패널 (신규)
         ═══════════════════════════════════════ -->
    <div class="bcf-right-panel">

      <!-- 상단: [온도CP + 현재경보] + [자동운전 준비조건] -->
      <div class="bcf-top-row">

        <!-- 왼쪽: 온도CP 한줄 + 현재경보 -->
        <div class="bcf-left-col">

          <!-- 온도 및 CP: 타이틀 1행 + 헤더/값 1행 -->
          <div class="bcf-temp-panel">
            <div class="tp-title">온도 및 CP</div>
            <div class="tp-header">

              <!-- 침탄실 ℃ -->
              <div class="tp-group">
                <span class="tp-lbl red">침탄실</span>
                <div class="tp-val bcf10_40046">--</div>
                <span class="tp-unit">℃</span>
              </div>

              <!-- 유조 ℃ -->
              <div class="tp-group">
                <span class="tp-lbl green">유조</span>
                <div class="tp-val bcf10_40047">--</div>
                <span class="tp-unit">℃</span>
              </div>

              <!-- CP % -->
              <div class="tp-group">
                <span class="tp-lbl blue">CP</span>
                <div class="tp-val blue bcf10_40052">--</div>
                <span class="tp-unit">%</span>
              </div>

              <!-- 침탄SP ℃ -->
              <div class="tp-group">
                <span class="tp-lbl red">침탄SP</span>
                <div class="tp-val bcf10_40069">--</div>
                <span class="tp-unit">℃</span>
              </div>

              <!-- 유조SP ℃ -->
              <div class="tp-group">
                <span class="tp-lbl green">유조SP</span>
                <div class="tp-val bcf10_40070">--</div>
                <span class="tp-unit">℃</span>
              </div>

              <!-- CPSP % -->
              <div class="tp-group">
                <span class="tp-lbl blue">CP SP</span>
                <div class="tp-val blue bcf10_40071">--</div>
                <span class="tp-unit">%</span>
              </div>

            </div><!-- /tp-header -->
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
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_25" data-side="left">수동 SS</div>
              <div class="auto-item right"        data-tag="bcf10_25" data-side="right">자동 SS</div>
            </div>
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_20" data-side="left">DC POWER OFF</div>
              <div class="auto-item right"        data-tag="bcf10_20" data-side="right">DC POWER ON</div>
            </div>
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_19" data-side="left">비상정지</div>
              <div class="auto-item right"        data-tag="bcf10_19" data-side="right">비상정지 해제</div>
            </div>
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_15" data-side="left">배기 파이로트 OFF</div>
              <div class="auto-item right"        data-tag="bcf10_15" data-side="right">배기 파이로트 ON</div>
            </div>
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_18" data-side="left">입구문 파이로트 OFF</div>
              <div class="auto-item right"        data-tag="bcf10_18" data-side="right">입구문 파이로트 ON</div>
            </div>
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_17" data-side="left">입구문 커튼SW OFF</div>
              <div class="auto-item right"        data-tag="bcf10_17" data-side="right">입구문 커튼SW ON</div>
            </div>
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_22" data-side="left">팬 정지</div>
              <div class="auto-item right"        data-tag="bcf10_22" data-side="right">팬 가동</div>
            </div>
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_1" data-side="left">입구문 열림</div>
              <div class="auto-item right"        data-tag="bcf10_1" data-side="right">입구문 닫힘</div>
            </div>
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_4" data-side="left">E/V 하강</div>
              <div class="auto-item right"        data-tag="bcf10_4" data-side="right">E/V 상승</div>
            </div>
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_7" data-side="left">중간문 열림</div>
              <div class="auto-item right"        data-tag="bcf10_7" data-side="right">중간문 닫힘</div>
            </div>
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_10" data-side="left">로내롤러 자동조깅 OFF</div>
              <div class="auto-item right"        data-tag="bcf10_10" data-side="right">로내롤러 자동조깅 ON</div>
            </div>
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_53" data-side="left">장입 자동스텝 미준비</div>
              <div class="auto-item right"        data-tag="bcf10_53" data-side="right">장입 자동스텝 준비</div>
            </div>
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_54" data-side="left">본체 자동스텝 미준비</div>
              <div class="auto-item right"        data-tag="bcf10_54" data-side="right">본체 자동스텝 준비</div>
            </div>
            <div class="auto-row">
              <div class="auto-item left active" data-tag="bcf10_55" data-side="left">추출 자동스텝 미준비</div>
              <div class="auto-item right"        data-tag="bcf10_55" data-side="right">추출 자동스텝 준비</div>
            </div>
          </div>
        </div>

      </div><!-- /bcf-top-row -->

      <!-- 존별 구간 데이터 테이블 -->
      <div class="bcf-zone-panel">
        <table class="bcf-zone-table">
          <thead>
            <tr>
              <th rowspan="2" style="width:72px; font-size:10px;">구분</th>
              <th colspan="2">승온1</th>
              <th colspan="2">승온2</th>
              <th colspan="2">침탄1</th>
              <th colspan="2">침탄2</th>
              <th colspan="2">확산1</th>
              <th colspan="2">확산2</th>
              <th colspan="2">강온</th>
              <th colspan="2">로냉</th>
              <th colspan="2">드레인</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td class="row-label">시간(min) PV</td>
              <td colspan="2"><div class="zbox bcf10_40015">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40016">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40017">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40018">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40019">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40020">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40021">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40023">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40025">--</div></td>
            </tr>
            <tr>
              <td class="row-label">시간(min) SP</td>
              <td colspan="2"><div class="zbox yellow bcf10_40028">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40029">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40030">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40031">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40032">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40033">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40034">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40035">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40036">--</div></td>
            </tr>
            <tr>
              <td class="row-label">온도(℃) PV</td>
              <td colspan="2"><div class="zbox bcf10_40046">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40046">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40046">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40046">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40046">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40046">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40046">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40047">--</div></td>
              <td colspan="2"><div class="zbox bcf10_40047">--</div></td>
            </tr>
            <tr>
              <td class="row-label">온도(℃) SP</td>
              <td colspan="2"><div class="zbox yellow bcf10_40038">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40039">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40040">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40041">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40042">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40043">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40044">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40070">--</div></td>
              <td colspan="2"><div class="zbox yellow bcf10_40070">--</div></td>
            </tr>
            <tr>
              <td class="row-label">CP(%) PV</td>
              <td colspan="2"><div class="zbox empty"></div></td>
              <td colspan="2"><div class="zbox empty"></div></td>
              <td colspan="2"><div class="zbox cyan bcf10_40052">--</div></td>
              <td colspan="2"><div class="zbox cyan bcf10_40052">--</div></td>
              <td colspan="2"><div class="zbox cyan bcf10_40052">--</div></td>
              <td colspan="2"><div class="zbox cyan bcf10_40052">--</div></td>
              <td colspan="2"><div class="zbox empty"></div></td>
              <td colspan="2"><div class="zbox empty"></div></td>
              <td colspan="2"><div class="zbox empty"></div></td>
            </tr>
            <tr>
              <td class="row-label">CP(%) SP</td>
              <td colspan="2"><div class="zbox empty"></div></td>
              <td colspan="2"><div class="zbox empty"></div></td>
              <td colspan="2"><div class="zbox cyan bcf10_40048">--</div></td>
              <td colspan="2"><div class="zbox cyan bcf10_40049">--</div></td>
              <td colspan="2"><div class="zbox cyan bcf10_40050">--</div></td>
              <td colspan="2"><div class="zbox cyan bcf10_40051">--</div></td>
              <td colspan="2"><div class="zbox empty"></div></td>
              <td colspan="2"><div class="zbox empty"></div></td>
              <td colspan="2"><div class="zbox empty"></div></td>
            </tr>
          </tbody>
        </table>
      </div>

    </div><!-- /bcf-right-panel -->

  </div><!-- /group-1 -->
</div><!-- /page-wrap -->

<script src="<%= ctx %>/js/tabulator/tabulator.js"></script>
<script>
(function() {
  var cur = location.pathname.split('/').pop();
  document.querySelectorAll('.bcf-tab').forEach(function(a) {
    if (a.getAttribute('href').split('/').pop() === cur) a.classList.add('active');
  });
})();

(function() {
  'use strict';
  var ctx = '<%= ctx %>';
  var INTERVAL = 3000;
  var bitElMap = {}, wordElMap = {};

  // 알람 이미지 초기 숨김 (PLC 수신 전 노출 방지)
  document.querySelectorAll('[class*="-alarm-"]:not(.bcf-alarm-panel)').forEach(function(el) { el.style.visibility = 'hidden'; });

  document.querySelectorAll('[class]').forEach(function(el) {
    el.className.split(/\s+/).forEach(function(cls) {
      var mLow = cls.match(/^bcf10_(\d+)$/);
      if (mLow) {
        if (parseInt(mLow[1], 10) >= 40000) {
          var apiTag = 'bcf10_s_' + mLow[1];
          if (!wordElMap[apiTag]) wordElMap[apiTag] = [];
          wordElMap[apiTag].push(el);
        } else {
          if (!bitElMap[cls]) bitElMap[cls] = [];
          bitElMap[cls].push(el);
        }
      }
    });
  });

  /* 자동운전 준비조건 left/right 쌍 */
  var autoElMap = {};
  document.querySelectorAll('[data-tag][data-side]').forEach(function(el) {
    var tag  = el.getAttribute('data-tag');
    var side = el.getAttribute('data-side');
    if (!autoElMap[tag]) autoElMap[tag] = {};
    autoElMap[tag][side] = el;
  });

  var allTags = Object.keys(wordElMap).concat(Object.keys(bitElMap));
  Object.keys(autoElMap).forEach(function(tag) {
    if (allTags.indexOf(tag) === -1) allTags.push(tag);
  });

  /* CP 값: ×0.001 스케일링 */
  var CP_TAG = /_(40048|40049|40050|40051|40052|40071)$/;

  function applyData(data) {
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
    Object.keys(bitElMap).forEach(function(tag) {
      if (data[tag] == null) return;
      var isOn = (data[tag] === 1 || data[tag] === true);
      bitElMap[tag].forEach(function(el) {
        if (tag === 'bcf10_60') {
          el.style.visibility = isOn ? 'visible' : 'hidden';
          el.style.animation  = isOn
            ? (el.classList.contains('bcf-1-air-cycle') ? 'bcf-air-blink 2s ease-in-out infinite' : 'bcf10-spin 3s linear infinite')
            : 'none';
        } else {
          el.style.visibility = isOn ? 'visible' : 'hidden';
        }
      });
    });

    /* 사이클 이미지: bcf10_39 or bcf10_40 중 하나라도 1이면 서서히 나타남 */
    var cycleOn = (data['bcf10_39'] === 1 || data['bcf10_40'] === 1);
    ['bcf10_39', 'bcf10_40'].forEach(function(tag) {
      if (!bitElMap[tag]) return;
      bitElMap[tag].forEach(function(el) {
        el.style.transition = 'opacity 1.5s ease-in-out';
        el.style.visibility = 'visible';
        el.style.opacity    = cycleOn ? '1' : '0';
      });
    });

    Object.keys(autoElMap).forEach(function(tag) {
      if (data[tag] == null) return;
      var isOn = (data[tag] === 1 || data[tag] === true);
      var pair = autoElMap[tag];
      if (pair.left)  pair.left.classList.toggle('active',  !isOn);
      if (pair.right) pair.right.classList.toggle('active',  isOn);
    });
  }

  var busy = false;
  function fetchData() {
    if (busy) return;
    busy = true;
    fetch(ctx + '/monitor/snapshot')
    .then(function(r) { return r.ok ? r.json() : Promise.reject(r.status); })
    .then(function(data) { applyData(data); })
    .catch(function(err) { console.warn('[BCF10] PLC fetch 실패:', err); })
    .finally(function() { busy = false; });
  }

  var alarmTable = new Tabulator('.alarm-body', {
    height: '100%', layout: 'fitColumns', headerVisible: false,
    placeholder: '현재 경보 없음', rowHeight: 36, data: [],
    columns: [
      { title: '', field: 'dot', width: 22, resizable: false, headerSort: false,
        formatter: function() { return '<span class="alarm-dot"></span>'; } },
      { title: '시간', field: 'occurTime', width: 152, resizable: false, headerSort: false,
        formatter: function(cell) {
          var v = cell.getValue() || '';
          return '<span class="alarm-time-val">' + (v.length >= 16 ? v.substring(0, 16) : v) + '</span>';
        } },
      { title: '경보 내용', field: 'alarmMsg', headerSort: false,
        formatter: function(cell) { return cell.getValue() || '알람'; } }
    ]
  });

  function fetchAlarms() {
    fetch(ctx + '/alarm/active/list?limit=200')
      .then(function(r) { return r.ok ? r.json() : []; })
      .then(function(list) {
        alarmTable.setData((Array.isArray(list) ? list : []).filter(function(a) {
          return a.plcId === 'dongwoo_10';
        }));
      })
      .catch(function() {});
  }

  fetchData(); fetchAlarms();
  setInterval(fetchData,   INTERVAL);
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
    var HMIN = 800;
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
