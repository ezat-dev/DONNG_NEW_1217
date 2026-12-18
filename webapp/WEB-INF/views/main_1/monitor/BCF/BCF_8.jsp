
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../../common_style.jsp" %>
<% String ctx = request.getContextPath(); %>
<link rel="stylesheet" href="<%= ctx %>/css/bcf7/style.css">
<link rel="stylesheet" href="<%= ctx %>/css/tabulator/tabulator.css">
<style>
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
.bcf-tab .tab-num  { font-size: 15px; font-weight: 800; line-height: 1; }
.bcf-tab .tab-lbl  { font-size: 9px;  letter-spacing: .4px; }
.bcf-tab:hover     { background: var(--bg); color: var(--text); border-color: var(--border); }
.bcf-tab.active    {
  background: linear-gradient(135deg, var(--primary), var(--primary-d, #1a56db));
  color: #fff; border-color: transparent;
  box-shadow: 0 2px 8px rgba(37,99,235,.35);
}

.page-wrap { overflow-x: hidden; width: 100%; }
.group-2, .group-2 * {
  box-sizing: border-box;
  font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
}
.group-2 {
  position: relative;
  width: 100%;
  height: 894px;
  overflow: hidden;
}

.bcf7-auto-panel {
  position: absolute;
  left:   1330px;
  top:    0;
  right:  0;
  height: 395px;
  display: flex;
  flex-direction: column;
  border: 1.5px solid #2aada0;
  border-radius: 3px;
  overflow: hidden;
}
.bcf7-auto-title {
  background: #3dbdb0;
  color: #fff;
  font-size: 11px;
  font-weight: 700;
  text-align: center;
  padding: 3px 0;
  letter-spacing: 1px;
  flex-shrink: 0;
}
.bcf7-auto-grid {
  flex: 1;
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 2px;
  padding: 3px;
  overflow-y: hidden;
}
.bcf7-auto-item {
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 3px;
  border: 1px solid #5a9a30;
  font-size: 9px;
  font-weight: 700;
  background: #85c25f;
  color: #fff;
  text-align: center;
  padding: 2px 3px;
  line-height: 1.2;
}
.bcf7-auto-item.state-red    { background: #ff2222; color: #fff; border-color: #cc0000; }
.bcf7-auto-item.state-green  { background: #85c25f; color: #fff; border-color: #5a9a30; }
.bcf7-auto-item.state-gray   { background: #d9d9d9; color: #333; border-color: #999; }
.bcf7-auto-item.state-yellow { background: #f5c400; color: #333; border-color: #c8a000; }

.bcf7-bottom-panel {
  position: absolute;
  left:   0;
  top:    570px;
  right:  0;
  height: 270px;
  display: flex;
  flex-direction: row;
  gap: 4px;
  padding: 3px;
  overflow: hidden;
}

.bcf7-zone-panel {
  flex: 3;
  min-width: 0;
  border: 1.5px solid #888;
  border-radius: 3px;
  overflow: hidden;
  background: #e8e8e8;
}
.bcf7-zone-table {
  width: 100%;
  height: 100%;
  border-collapse: collapse;
  font-size: 12px;
  font-family: 'Malgun Gothic', '맑은 고딕', sans-serif;
  table-layout: fixed;
}
.bcf7-zone-table th,
.bcf7-zone-table td {
  border: 1px solid #90b8d0;
  text-align: center;
  padding: 1px 2px;
  white-space: nowrap;
  overflow: hidden;
}
.bcf7-zone-table thead tr th {
  background: #2a9d91;
  color: #fff;
  font-weight: 700;
  font-size: 12px;
  letter-spacing: .6px;
  padding: 5px 0;
}
.bcf7-zone-table thead tr th.th-empty {
  background: #1f9086;
  border: none;
}
.bcf7-zone-table thead tr th.th-red    { background: #c84040; color: #fff; }
.bcf7-zone-table thead tr th.th-yellow { background: #a08000; color: #fff; }
.bcf7-zone-table tbody tr td { background: #fff; }
.bcf7-zone-table tbody tr td.row-label {
  background: #c0d8ec;
  font-weight: 700;
  color: #0d2a42;
  text-align: left;
  padding-left: 5px;
  font-size: 10px;
  white-space: nowrap;
}

.zbox7 {
  display: block;
  width: 90%;
  margin: 1px auto;
  height: 20px;
  line-height: 20px;
  border-radius: 3px;
  background: #ffbbbb;
  border: 1.5px solid #d04040;
  font-size: 11px;
  font-weight: 700;
  color: #4a0000;
  text-align: center;
}
.zbox7.yellow { background: #fffcc0; border-color: #b0a000; color: #3a3000; }
.zbox7.cyan   { background: #b8eeff; border-color: #30a0cc; color: #002a44; }
.zbox7.empty  { background: #f4f4f4; border-color: #ccc;    color: #aaa; font-weight: 400; }

.bcf7-temp-panel {
  flex: 0 0 130px;
  display: flex;
  flex-direction: column;
  border: 1.5px solid #2aada0;
  border-radius: 3px;
  overflow: hidden;
}
.bcf7-panel-title {
  background: #3dbdb0;
  color: #fff;
  font-size: 11px;
  font-weight: 700;
  text-align: center;
  padding: 3px 0;
  letter-spacing: 1px;
}
.bcf7-tp-list {
  flex: 1;
  display: flex;
  flex-direction: column;
  padding: 4px;
  gap: 3px;
  background: #eafaf8;
  border-top: 1px solid #2aada0;
}
.bcf7-tp-item {
  flex: 1;
  display: flex;
  align-items: center;
  gap: 3px;
  padding: 0 4px;
  border-radius: 3px;
  border: 1px solid #b8e8e2;
  background: #fff;
}
.bcf7-tpi-lbl {
  flex: 0 0 38px;
  font-size: 10px;
  font-weight: 700;
  color: #b91c1c;
  white-space: nowrap;
  overflow: hidden;
}
.bcf7-tpi-lbl.blue { color: #1d4ed8; }
.bcf7-tpi-val {
  flex: 1;
  height: 22px;
  line-height: 22px;
  border-radius: 2px;
  background: #9ccc8d;
  border: 1px solid #6aaa50;
  font-size: 12px;
  font-weight: 700;
  color: #1a4000;
  text-align: center;
  font-variant-numeric: tabular-nums;
  min-width: 0;
}
.bcf7-tpi-val.blue { background: #bfdbfe; border-color: #3b82f6; color: #1e3a8a; }
.bcf7-tpi-unit {
  flex: 0 0 14px;
  font-size: 10px;
  font-weight: 700;
  color: #1a5c52;
  text-align: right;
}

.bcf7-alarm-panel {
  flex: 2;
  min-width: 0;
  border: 1.5px solid #2aada0;
  border-radius: 3px;
  overflow: hidden;
  display: flex;
  flex-direction: column;
}
.bcf7-alarm-body {
  flex: 1;
  min-height: 0;
  border-top: 1px solid #e8b0c0;
  overflow: hidden;
  position: relative;
}
.bcf7-alarm-body .tabulator,
.bcf7-alarm-body .tabulator-tableHolder { background: #fff0f3; border: none; }
.bcf7-alarm-body .tabulator-row,
.bcf7-alarm-body .tabulator-row.tabulator-row-even { background: #fff0f3; border-bottom: 1px solid #f8d5de; min-height: 52px; }
.bcf7-alarm-body .tabulator-row:hover { background: #fce0e6 !important; }
.bcf7-alarm-body .tabulator-cell { border-right: none; padding: 5px 6px; color: #3a0012; font-family: '맑은 고딕','Malgun Gothic',sans-serif; font-size: 15px; font-weight: 700; white-space: normal; word-break: break-word; line-height: 1.35; align-items: flex-start; overflow: hidden; }
.bcf7-alarm-body .tabulator-placeholder span { background: #fff0f3; color: #990022; font-family: '맑은 고딕','Malgun Gothic',sans-serif; font-size: 13px; }
.alarm-dot { display: inline-block; width: 10px; height: 10px; border-radius: 50%; background: #dd2244; vertical-align: middle; animation: alarm-pulse 1.2s ease-in-out infinite; }
.alarm-time-val { color: #990022; font-size: 14px; font-weight: 700; letter-spacing: .3px; font-variant-numeric: tabular-nums; }
@keyframes alarm-pulse {
  0%, 100% { opacity: 1;   box-shadow: 0 0 5px #dd2244; }
  50%       { opacity: 0.25; box-shadow: none; }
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
/* 하단 패널을 아래 끝까지 늘려 남는 공간 활용 */
body [class*="bottom-panel"] { height: auto; bottom: 0; }
body [class*="zbox"] { height: 26px; line-height: 26px; font-size: 12px; }
/* 설비 상세 추가 정리 */
body [class*="alarm-body"] .tabulator-placeholder span { font-size: 13px !important; font-weight: 600; }
/* 자동운전 조건 패널 높이 확장 — 아래 여백까지 늘리고 글씨 키움 */
body [class*="auto-panel"] { height: 562px; }
body [class*="auto-item"] { font-size: 13px; }
body [class*="auto-title"] { font-size: 13px; padding: 4px 0; }
/* 하단 온도 입력칸 · tp-val 정리 */
body .bcf7-temp-panel { flex: 0 0 160px; }
body .bcf7-tpi-lbl { flex: 0 0 46px; font-size: 12px; }
body .bcf7-tpi-val { height: 30px; line-height: 28px; font-size: 14px; }
body .bcf7-tpi-unit { flex: 0 0 18px; font-size: 12px; }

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
body .bcf7-bottom-panel { height: auto; bottom: 0; }
body .bcf6-zone-table thead tr th.th-empty, body .bcf7-zone-table thead tr th.th-empty { width: 92px !important; }
body [class*="tpi-unit"], body [class*="tp-unit"] { font-size: 11px; }
body .bcf7-zone-table th, body .bcf7-zone-table td { padding-top: 0; padding-bottom: 0; }
body .zbox7 { height: 18px; line-height: 18px; margin: 0 auto; }
body .bcf7-tpi-val { height: 24px; line-height: 22px; }
</style>

<body>
<div class="page-wrap">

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

  <div class="group-2">

    <!-- 기존 설비 작화 (변경 없음) -->
    <div class="bcf-7-deatil">
      <img class="bcf-7-obj-1" src="<%= ctx %>/img/bcf7/bcf-7-obj-10.png" />
      <img class="bcf-7-obj-2" src="<%= ctx %>/img/bcf7/bcf-7-obj-20.png" />
      <img class="bcf-7-obj-3" src="<%= ctx %>/img/bcf7/bcf-7-obj-30.png" />
      <img class="bcf-7-tray-1 bcf8_23" src="<%= ctx %>/img/bcf7/bcf-7-tray-10.png" />
      <img class="bcf-7-tray-2 bcf8_7" src="<%= ctx %>/img/bcf7/bcf-7-tray-20.png" />
      <img class="bcf-7-obj-4" src="<%= ctx %>/img/bcf7/bcf-7-obj-40.png" />
      <img class="bcf-7-obj-5" src="<%= ctx %>/img/bcf7/bcf-7-obj-50.png" />
      <img class="bcf-7-obj-6" src="<%= ctx %>/img/bcf7/bcf-7-obj-60.png" />
      <img class="bcf-7-obj-7" src="<%= ctx %>/img/bcf7/bcf-7-obj-70.png" />
      <img class="bcf-7-pipe-off" src="<%= ctx %>/img/bcf7/bcf-7-pipe-off0.png" />
      <img class="bcf-7-pipe-on bcf8_218" src="<%= ctx %>/img/bcf7/bcf-7-pipe-on0.png" />
      <div class="bcf-7-obj-8"></div>
      <img class="bcf-7-pen-off" src="<%= ctx %>/img/bcf7/bcf-7-pen-off0.png" />
      <img class="bcf-7-pen-on bcf8_96" src="<%= ctx %>/img/bcf7/bcf-7-pen-on0.png" />
      <img class="bcf-7-propel-1 bcf8_96" src="<%= ctx %>/img/bcf7/bcf-7-propel-10.png" />
      <img class="bcf-7-door-open-1 bcf8_11" src="<%= ctx %>/img/bcf7/bcf-7-door-open-10.png" />
      <img class="bcf-7-door-close-1 bcf8_11" src="<%= ctx %>/img/bcf7/bcf-7-door-close-10.png" />
      <img class="bcf-7-bong-1" src="<%= ctx %>/img/bcf7/bcf-7-bong-10.png" />
      <img class="bcf-7-bong-2 bcf8_18" src="<%= ctx %>/img/bcf7/bcf-7-bong-20.png" />
      <img class="bcf-7-bong-3 bcf8_11" src="<%= ctx %>/img/bcf7/bcf-7-bong-30.png" />
      <img class="bcf-7-door-open-3 bcf8_17" src="<%= ctx %>/img/bcf7/bcf-7-door-open-30.png" />
      <img class="bcf-7-door-close-3 bcf8_17" src="<%= ctx %>/img/bcf7/bcf-7-door-close-30.png" />
      <img class="bcf-7-bong-4" src="<%= ctx %>/img/bcf7/bcf-7-bong-40.png" />
      <img class="bcf-7-bong-5 bcf8_35" src="<%= ctx %>/img/bcf7/bcf-7-bong-50.png" />
      <img class="bcf-7-bong-6 bcf8_18" src="<%= ctx %>/img/bcf7/bcf-7-bong-60.png" />
      <img class="bcf-7-motor-off-3" src="<%= ctx %>/img/bcf7/bcf-7-motor-off-30.png" />
      <img class="bcf-7-motor-green-3 bcf8_224" src="<%= ctx %>/img/bcf7/bcf-7-motor-green-30.png" />
      <img class="bcf-7-motor-yellow-3 bcf8_223" src="<%= ctx %>/img/bcf7/bcf-7-motor-yellow-30.png" />
      <div class="bcf-7-oil"></div>
      <img class="bcf-7-elv-1" src="<%= ctx %>/img/bcf7/bcf-7-elv-10.png" />
      <img class="bcf-7-tray-7 bcf8_15" src="<%= ctx %>/img/bcf7/bcf-7-tray-70.png" />
      <img class="bcf-7-air-cycle bcf8_33" src="<%= ctx %>/img/bcf7/bcf-7-air-cycle0.png" />
      <div class="bcf-7-auto-box-2 bcf8_269"></div>
      <div class="bcf-7-straight-box-2 bcf8_33"></div>
      <div class="bcf-7-auto-box-1 bcf8_224"></div>
      <div class="bcf-7-straight-box-1 bcf8_223"></div>
      <div class="bcf-7-dt-3 bcf8_15"></div>
      <div class="bcf-7-sw-red-1"></div>
      <div class="bcf-7-sw-green-1 bcf8_140"></div>
      <div class="bcf-7-sw-red-2"></div>
      <div class="bcf-7-sw-green-2 bcf8_38"></div>
      <div class="bcf-7-flame-red-2"></div>
      <div class="bcf-7-flame-green-2 bcf8_39"></div>
      <img class="bcf-7-stick-off-1" src="<%= ctx %>/img/bcf7/bcf-7-stick-off-10.png" />
      <img class="bcf-7-stick-on-1 bcf8_1" src="<%= ctx %>/img/bcf7/bcf-7-stick-on-10.png" />
      <img class="bcf-7-stick-off-2" src="<%= ctx %>/img/bcf7/bcf-7-stick-off-20.png" />
      <img class="bcf-7-stick-on-2 bcf8_1" src="<%= ctx %>/img/bcf7/bcf-7-stick-on-20.png" />
      <img class="bcf-7-point-1" src="<%= ctx %>/img/bcf7/bcf-7-point-10.png" />
      <img class="bcf-7-mini-1 bcf8_20" src="<%= ctx %>/img/bcf7/bcf-7-mini-10.png" />
      <img class="bcf-7-stick-1" src="<%= ctx %>/img/bcf7/bcf-7-stick-10.png" />
      <img class="bcf-7-mini-2 bcf8_19" src="<%= ctx %>/img/bcf7/bcf-7-mini-20.png" />
      <img class="bcf-7-jog-green-1" src="<%= ctx %>/img/bcf7/bcf-7-jog-green-10.png" />
      <img class="bcf-7-jog-off-1" src="<%= ctx %>/img/bcf7/bcf-7-jog-off-10.png" />
      <img class="bcf-7-jog-yellow-1 bcf8_86 bcf8_7" src="<%= ctx %>/img/bcf7/bcf-7-jog-yellow-10.png" />
      <img class="bcf-7-jog-green-2" src="<%= ctx %>/img/bcf7/bcf-7-jog-green-20.png" />
      <img class="bcf-7-jog-off-2" src="<%= ctx %>/img/bcf7/bcf-7-jog-off-20.png" />
      <img class="bcf-7-jog-yellow-2" src="<%= ctx %>/img/bcf7/bcf-7-jog-yellow-20.png" />
      <img class="bcf-7-jog-off-3" src="<%= ctx %>/img/bcf7/bcf-7-jog-off-30.png" />
      <img class="bcf-7-motor-green-1 bcf8_85 bcf8_7" src="<%= ctx %>/img/bcf7/bcf-7-motor-green-10.png" />
      <img class="bcf-7-motor-off-1 bcf8_9" src="<%= ctx %>/img/bcf7/bcf-7-motor-off-10.png" />
      <img class="bcf-7-motor-yellow-1 bcf8_89 bcf8_10 bcf8_46" src="<%= ctx %>/img/bcf7/bcf-7-motor-yellow-10.png" />
      <img class="bcf-7-motor-green-2 bcf8_85 bcf8_101" src="<%= ctx %>/img/bcf7/bcf-7-motor-green-20.png" />
      <img class="bcf-7-motor-off-2 bcf8_6" src="<%= ctx %>/img/bcf7/bcf-7-motor-off-20.png" />
      <img class="bcf-7-motor-yellow-2 bcf8_86 bcf8_6" src="<%= ctx %>/img/bcf7/bcf-7-motor-yellow-20.png" />
      <img class="bcf-7-sensor-off-1" src="<%= ctx %>/img/bcf7/bcf-7-sensor-off-10.png" />
      <img class="bcf-7-sensor-on-1 bcf8_26" src="<%= ctx %>/img/bcf7/bcf-7-sensor-on-10.png" />
      <img class="bcf-7-door-close-2 bcf8_13" src="<%= ctx %>/img/bcf7/bcf-7-door-close-20.png" />
      <img class="bcf-7-door-open-2 bcf8_13" src="<%= ctx %>/img/bcf7/bcf-7-door-open-20.png" />
      <img class="bcf-7-obj-9" src="<%= ctx %>/img/bcf7/bcf-7-obj-90.png" />
      <img class="bcf-7-elv-2" src="<%= ctx %>/img/bcf7/bcf-7-elv-20.png" />
      <img class="bcf-7-tray-3 bcf8_23" src="<%= ctx %>/img/bcf7/bcf-7-tray-30.png" />
      <img class="bcf-7-tray-4 bcf8_7" src="<%= ctx %>/img/bcf7/bcf-7-tray-40.png" />
      <img class="bcf-7-tray-5 bcf8_116" src="<%= ctx %>/img/bcf7/bcf-7-tray-50.png" />
      <img class="bcf-7-tray-6 bcf8_117" src="<%= ctx %>/img/bcf7/bcf-7-tray-60.png" />
      <img class="bcf-7-tray-8 bcf8_22" src="<%= ctx %>/img/bcf7/bcf-7-tray-80.png" />
      <img class="bcf-7-bong-7" src="<%= ctx %>/img/bcf7/bcf-7-bong-70.png" />
      <img class="bcf-7-bong-8 bcf8_14" src="<%= ctx %>/img/bcf7/bcf-7-bong-80.png" />
      <img class="bcf-7-bong-9 bcf8_15 bcf8_51" src="<%= ctx %>/img/bcf7/bcf-7-bong-90.png" />
      <img class="bcf-7-obj-10" src="<%= ctx %>/img/bcf7/bcf-7-obj-100.png" />
      <img class="bcf-7-obj-11 bcf8_27" src="<%= ctx %>/img/bcf7/bcf-7-obj-110.png" />
      <img class="bcf-7-firepipe-off bcf8_342" src="<%= ctx %>/img/bcf7/bcf-7-firepipe-off0.png" />
      <img class="bcf-7-rotate-1 bcf8_110 bcf8_111" src="<%= ctx %>/img/bcf7/bcf-7-rotate-10.png" />
      <img class="bcf-7-rotate-2 bcf8_110 bcf8_111 bcf8_46 bcf8_10" src="<%= ctx %>/img/bcf7/bcf-7-rotate-20.png" />
      <img class="bcf-7-rotate-3" src="<%= ctx %>/img/bcf7/bcf-7-rotate-30.png" />
      <img class="bcf-7-arrow-1 bcf8_30 bcf8_14" src="<%= ctx %>/img/bcf7/bcf-7-arrow-10.png" />
      <img class="bcf-7-arrow-2 bcf8_30 bcf8_15" src="<%= ctx %>/img/bcf7/bcf-7-arrow-20.png" />
      <div class="bcf-7-dt-1 bcf8_116"></div>
      <div class="bcf-7-dt-2 bcf8_117"></div>
    </div>

    <!-- ═══ [우측] 자동운전 조건 - 2열 10행 ═══ -->
    <div class="bcf7-auto-panel">
      <div class="bcf7-auto-title">자동운전 조건</div>
      <div class="bcf7-auto-grid">
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_210" data-gray="true">출구문열림SV</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_212" data-gray="true">출구문닫힘SV</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_215" data-gray="true">본실 처리품 유무</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_217" data-gray="true">유조 처리품 유무</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_230" data-gray="true">본처리실 히터 ON</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_231" data-gray="true">본처리실 히터 OFF</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_232" data-gray="true">유조 히터 ON</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_233" data-gray="true">유조 히터 OFF</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_234" data-gray="true">본처리실 FAN ON</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_235" data-gray="true">본처리실 FAN OFF</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_236" data-gray="true">아지테이터 수동</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_237" data-gray="true">아지테이터 자동</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_238" data-gray="true">아지테이터 OFF</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_239" data-gray="true">열교환기 펌프 수동</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_240" data-gray="true">열교환기 펌프 자동</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_241" data-gray="true">열교환기 펌프 OFF</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_242" data-gray="true">ENRICH GAS 수동</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_243" data-gray="true">ENRICH GAS 자동</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_244" data-gray="true">ENRICH GAS OFF</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_245" data-gray="true">NH3 GAS 수동</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_246" data-gray="true">NH3 GAS 자동</div>
        <div class="bcf7-auto-item state-gray" data-tag="bcf8_247" data-gray="true">NH3 GAS OFF</div>
      </div>
    </div>

    <!-- ═══ [하단] 존구간(좌) + 온도CP(중) + 현재경보(우) ═══ -->
    <div class="bcf7-bottom-panel">

      <!-- 좌: 존구간 테이블 -->
      <div class="bcf7-zone-panel">
        <table class="bcf7-zone-table">
          <thead>
            <tr>
              <th class="th-empty" style="width:70px;"></th>
              <th>승온1</th>
              <th>승온2</th>
              <th class="th-red">침탄1</th>
              <th class="th-red">침탄2</th>
              <th>확산1</th>
              <th>확산2</th>
              <th>강온</th>
              <th>유조</th>
              <th>드랍</th>
            </tr>
          </thead>
          <tbody>
            <tr>
              <td class="row-label">시간(min) PV</td>
              <td><div class="zbox7 BCF6_16">--</div></td>
              <td><div class="zbox7 BCF6_17">--</div></td>
              <td><div class="zbox7 BCF6_18">--</div></td>
              <td><div class="zbox7 BCF6_19">--</div></td>
              <td><div class="zbox7 BCF6_20">--</div></td>
              <td><div class="zbox7 BCF6_21">--</div></td>
              <td><div class="zbox7 BCF6_22">--</div></td>
              <td><div class="zbox7 BCF6_24">--</div></td>
              <td><div class="zbox7 BCF6_26">--</div></td>
            </tr>
            <tr>
              <td class="row-label">시간(min) SP</td>
              <td><div class="zbox7 yellow BCF6_31">--</div></td>
              <td><div class="zbox7 yellow BCF6_32">--</div></td>
              <td><div class="zbox7 yellow BCF6_33">--</div></td>
              <td><div class="zbox7 yellow BCF6_34">--</div></td>
              <td><div class="zbox7 yellow BCF6_35">--</div></td>
              <td><div class="zbox7 yellow BCF6_36">--</div></td>
              <td><div class="zbox7 yellow BCF6_37">--</div></td>
              <td><div class="zbox7 yellow BCF6_38">--</div></td>
              <td><div class="zbox7 yellow BCF6_39">--</div></td>
            </tr>
            <tr>
              <td class="row-label">온도(°C) SP</td>
              <td><div class="zbox7 yellow BCF6_41">--</div></td>
              <td><div class="zbox7 yellow BCF6_42">--</div></td>
              <td><div class="zbox7 yellow BCF6_43">--</div></td>
              <td><div class="zbox7 yellow BCF6_44">--</div></td>
              <td><div class="zbox7 yellow BCF6_45">--</div></td>
              <td><div class="zbox7 yellow BCF6_46">--</div></td>
              <td><div class="zbox7 yellow BCF6_47">--</div></td>
              <td><div class="zbox7 yellow BCF6_48">--</div></td>
              <td><div class="zbox7 empty"></div></td>
            </tr>
            <tr>
              <td class="row-label">온도(°C) PV</td>
              <td><div class="zbox7 BCF6_49">--</div></td>
              <td><div class="zbox7 BCF6_49">--</div></td>
              <td><div class="zbox7 BCF6_49">--</div></td>
              <td><div class="zbox7 BCF6_49">--</div></td>
              <td><div class="zbox7 BCF6_49">--</div></td>
              <td><div class="zbox7 BCF6_49">--</div></td>
              <td><div class="zbox7 BCF6_49">--</div></td>
              <td><div class="zbox7 BCF6_50">--</div></td>
              <td><div class="zbox7 empty"></div></td>
            </tr>
            <tr>
              <td class="row-label">CP(%) SP</td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 yellow BCF6_51">--</div></td>
              <td><div class="zbox7 yellow BCF6_52">--</div></td>
              <td><div class="zbox7 yellow BCF6_53">--</div></td>
              <td><div class="zbox7 yellow BCF6_54">--</div></td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 empty"></div></td>
            </tr>
            <tr>
              <td class="row-label">CP(%) PV</td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 cyan BCF6_55">--</div></td>
              <td><div class="zbox7 cyan BCF6_55">--</div></td>
              <td><div class="zbox7 cyan BCF6_55">--</div></td>
              <td><div class="zbox7 cyan BCF6_55">--</div></td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 empty"></div></td>
            </tr>
            <tr>
              <td class="row-label">NH3(%) SP</td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 yellow BCF6_56">--</div></td>
              <td><div class="zbox7 yellow BCF6_57">--</div></td>
              <td><div class="zbox7 yellow BCF6_58">--</div></td>
              <td><div class="zbox7 yellow BCF6_59">--</div></td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 empty"></div></td>
            </tr>
            <tr>
              <td class="row-label">NH3(%) PV</td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 cyan BCF6_60">--</div></td>
              <td><div class="zbox7 cyan BCF6_60">--</div></td>
              <td><div class="zbox7 cyan BCF6_60">--</div></td>
              <td><div class="zbox7 cyan BCF6_60">--</div></td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 empty"></div></td>
              <td><div class="zbox7 empty"></div></td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- 중: 온도 및 CP (세로 목록) -->
      <div class="bcf7-temp-panel">
        <div class="bcf7-panel-title">온도 및 CP</div>
        <div class="bcf7-tp-list">
          <div class="bcf7-tp-item">
            <span class="bcf7-tpi-lbl">침탄실</span>
            <div class="bcf7-tpi-val bcf8_44611">--</div>
            <span class="bcf7-tpi-unit">℃</span>
          </div>
          <div class="bcf7-tp-item">
            <span class="bcf7-tpi-lbl">유조</span>
            <div class="bcf7-tpi-val bcf8_44612">--</div>
            <span class="bcf7-tpi-unit">℃</span>
          </div>
          <div class="bcf7-tp-item">
            <span class="bcf7-tpi-lbl blue">CP</span>
            <div class="bcf7-tpi-val blue bcf8_44613">--</div>
            <span class="bcf7-tpi-unit">%</span>
          </div>
          <div class="bcf7-tp-item">
            <span class="bcf7-tpi-lbl blue">침탄SP</span>
            <div class="bcf7-tpi-val blue bcf8_40003">--</div>
            <span class="bcf7-tpi-unit">%</span>
          </div>
          <div class="bcf7-tp-item">
            <span class="bcf7-tpi-lbl blue">유조SP</span>
            <div class="bcf7-tpi-val blue bcf8_40004">--</div>
            <span class="bcf7-tpi-unit">%</span>
          </div>
          <div class="bcf7-tp-item">
            <span class="bcf7-tpi-lbl blue">CPSP</span>
            <div class="bcf7-tpi-val blue bcf8_40007">--</div>
            <span class="bcf7-tpi-unit">%</span>
          </div>
        </div>
      </div>

      <!-- 우: 현재 경보 -->
      <div class="bcf7-alarm-panel">
        <div class="bcf7-panel-title">현재 경보</div>
        <div class="bcf7-alarm-body"></div>
      </div>

    </div><!-- /bcf7-bottom-panel -->

  </div><!-- /group-2 -->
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
  document.querySelectorAll('[class*="-alarm-"]:not([class*="-alarm-panel"]):not([class*="-alarm-body"])').forEach(function(el) { el.style.visibility = 'hidden'; });

  document.querySelectorAll('[class]').forEach(function(el) {
    el.className.split(/\s+/).forEach(function(cls) {
      var mLow = cls.match(/^bcf8_(\d+)$/);
      if (mLow) {
        if (parseInt(mLow[1], 10) >= 40000) {
          var apiTag = 'bcf8_s_' + mLow[1];
          if (!wordElMap[apiTag]) wordElMap[apiTag] = [];
          wordElMap[apiTag].push(el);
        } else {
          if (!bitElMap[cls]) bitElMap[cls] = [];
          bitElMap[cls].push(el);
        }
      } else if (/^BCF8_\d+$/.test(cls)) {
        var apiTag = 'bcf8_s_' + cls.slice(5);
        if (!wordElMap[apiTag]) wordElMap[apiTag] = [];
        wordElMap[apiTag].push(el);
      } else if (/^BCF6_\d+$/.test(cls)) {
        var apiTag = 'bcf8_s_' + cls.slice(5);
        if (!wordElMap[apiTag]) wordElMap[apiTag] = [];
        wordElMap[apiTag].push(el);
      }
    });
  });

  var statusElMap = {};
  document.querySelectorAll('[data-tag]').forEach(function(el) {
    var tag = el.getAttribute('data-tag');
    if (/^bcf8_\d+$/.test(tag)) {
      if (!statusElMap[tag]) statusElMap[tag] = [];
      statusElMap[tag].push(el);
    }
  });

  var allTags = Object.keys(wordElMap).concat(Object.keys(bitElMap))
    .concat(Object.keys(statusElMap).filter(function(t) { return !bitElMap[t]; }));

  var CP_TAG = /_(44613|40003|40004|40007|15|26)$/;

  function updateStatusItem(el, val) {
    var isOn = (val === 1 || val === true);
    var isGray = el.getAttribute('data-gray') === 'true';
    el.classList.remove('state-red', 'state-green', 'state-gray');
    el.classList.add(isOn ? 'state-green' : (isGray ? 'state-gray' : 'state-red'));
  }

  function applyData(data) {
    /* zone table 값 확인 로그 */
    var z = function(n) { return data['bcf8_s_' + n]; };
    console.log('[BCF8 시간PV]  승온1:%o 승온2:%o 침탄1:%o 침탄2:%o 확산1:%o 확산2:%o 강온:%o 유조:%o 드랍:%o', z(16),z(17),z(18),z(19),z(20),z(21),z(22),z(24),z(26));
    console.log('[BCF8 시간SP]  승온1:%o 승온2:%o 침탄1:%o 침탄2:%o 확산1:%o 확산2:%o 강온:%o 유조:%o 드랍:%o', z(31),z(32),z(33),z(34),z(35),z(36),z(37),z(38),z(39));
    console.log('[BCF8 온도SP]  승온1:%o 승온2:%o 침탄1:%o 침탄2:%o 확산1:%o 확산2:%o 강온:%o 유조:%o',       z(41),z(42),z(43),z(44),z(45),z(46),z(47),z(48));
    console.log('[BCF8 온도PV]  본체(49):%o 유조(50):%o', z(49),z(50));
    console.log('[BCF8 CP/NH3]  cpSP침탄1:%o 침탄2:%o 확산1:%o 확산2:%o | cpPV:%o | nh3SP침탄1:%o 침탄2:%o 확산1:%o 확산2:%o | nh3PV:%o', z(51),z(52),z(53),z(54),z(55),z(56),z(57),z(58),z(59),z(60));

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
      bitElMap[tag].forEach(function(el) { el.style.visibility = isOn ? 'visible' : 'hidden'; });
    });
    Object.keys(statusElMap).forEach(function(tag) {
      if (data[tag] == null) return;
      statusElMap[tag].forEach(function(el) { updateStatusItem(el, data[tag]); });
    });
  }

  var busy = false;
  function fetchData() {
    if (busy) return;
    busy = true;
    fetch(ctx + '/monitor/snapshot')
    .then(function(r) { return r.ok ? r.json() : Promise.reject(r.status); })
    .then(function(data) { applyData(data); })
    .catch(function(err) { console.warn('[BCF8] PLC fetch 실패:', err); })
    .finally(function() { busy = false; });
  }

  var alarmTable = new Tabulator('.bcf7-alarm-body', {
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
          return a.plcId === 'dongwoo_08';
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