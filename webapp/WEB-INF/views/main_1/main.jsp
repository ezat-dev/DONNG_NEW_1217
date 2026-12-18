<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("loginEmp") == null && session.getAttribute("loginUser") == null) {
        String loginUrl = request.getContextPath() + "/main_1/login";
%>
<!DOCTYPE html><html><head><script>
window.top.location.replace('<%=loginUrl%>');
</script></head><body></body></html>
<%
        return;
    }
%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>MES 사용자 포털</title>
<style>
:root {
  --bg:        #F0F4F8;
  --white:     #FFFFFF;
  --primary:   #3182CE;
  --primary-d: #2B6CB0;
  --primary-l: #EBF8FF;
  --primary-m: #BEE3F8;
  --green:     #38A169;
  --green-l:   #F0FFF4;
  --orange:    #DD6B20;
  --orange-l:  #FFFAF0;
  --red:       #E53E3E;
  --red-l:     #FFF5F5;
  --purple:    #6B46C1;
  --purple-l:  #FAF5FF;
  --text:      #2D3748;
  --muted:     #718096;
  --light:     #A0AEC0;
  --border:    #E2E8F0;
  --shadow:    0 1px 4px rgba(0,0,0,.08);
  --shadow-md: 0 4px 12px rgba(0,0,0,.10);
}
* { box-sizing: border-box; margin: 0; padding: 0; }
html, body { height: 100%; font-family: 'Segoe UI', 'Malgun Gothic', sans-serif; background: var(--bg); color: var(--text); }

/* ══ 레이아웃 ══ */
.layout { display: flex; height: 100vh; overflow: hidden; }

/* ══ 사이드바 ══
   YM SMART MES 프론트(Sidebar.css) 스타일 기준: 흰 배경 + 테두리 구분(그림자·그라디언트 없음),
   포인트 색 파랑 하나, 활성 항목은 연한 파랑 배경 + 진한 파랑 글자, 항목 40px / 라운드 6px.
   색은 사이드바 안에서만 쓰는 --sb-* 변수로 두어 상단바·본문 색에는 영향이 없다. */
.sidebar {
  --sb-bg:         #ffffff;
  --sb-border:     #e1e4e8;
  --sb-hover:      #f2f4f6;
  --sb-text:       #1b1f24;
  --sb-text-sub:   #57606a;
  --sb-item-fg:    #333a42;
  --sb-accent:     #2f5bb5;
  --sb-accent-dark:#234a94;
  --sb-active-bg:  rgba(47, 91, 181, .09);
  --sb-radius:     6px;

  width: 240px; flex-shrink: 0;
  background: var(--sb-bg);
  border-right: 1px solid var(--sb-border);
  display: flex; flex-direction: column;
  transition: width .2s ease;
  overflow: hidden; position: relative; z-index: 10;
}
.sidebar.collapsed { width: 64px; }

/* 로고 */
.sb-logo {
  display: flex; align-items: center; justify-content: center;
  padding: 12px 16px; border-bottom: 1px solid var(--sb-border);
  min-height: 62px; flex-shrink: 0; overflow: hidden;
  cursor: pointer;
  transition: background .13s;
}
.sb-logo:hover { background: var(--sb-hover); }
.sb-logo img { height: 34px; max-width: 180px; object-fit: contain; transition: max-width .2s; }
.sidebar.collapsed .sb-logo img { max-width: 32px; }

/* 스크롤 영역 */
.sb-body {
  flex: 1; min-height: 0; overflow-y: auto; overflow-x: hidden;
  padding: 8px;
  scrollbar-width: thin; scrollbar-color: #d5dae3 transparent;
}
.sb-body::-webkit-scrollbar { width: 4px; }
.sb-body::-webkit-scrollbar-thumb { background: #d5dae3; border-radius: 2px; }

/* 대분류 제목 — 진한 굵은 글자. 소분류(보통 굵기)와 구분되는 "구역 제목" */
.sb-group-header {
  position: relative;
  display: flex; align-items: center; gap: 9px;
  height: 36px; margin: 0 0 2px; padding: 0 8px 0 12px;
  border-radius: var(--sb-radius);
  cursor: pointer; user-select: none;
  color: var(--sb-text);
  transition: background .13s;
}
.sb-group-header:hover { background: var(--sb-hover); }
/* 대분류가 바뀌는 지점의 구분선 */
.sb-group-body + .sb-group-header { margin-top: 14px; }
.sb-group-body + .sb-group-header::before {
  content: ''; position: absolute; left: 0; right: 0; top: -8px;
  border-top: 1px solid var(--sb-border);
}
.sb-group-cat-icon {
  width: 20px; height: 20px; flex-shrink: 0;
  display: flex; align-items: center; justify-content: center;
  color: var(--sb-text);
}
.sb-group-name {
  flex: 1; font-size: 13px; font-weight: 700;
  color: inherit; white-space: nowrap;
}
.sb-group-chevron {
  display: flex; color: currentColor; opacity: .7;
  transition: transform .15s ease;
}
.sb-group-header.closed .sb-group-chevron { transform: rotate(-90deg); }

/* 그룹 바디 */
.sb-group-body { overflow: hidden; transition: max-height .25s ease; }
.sb-group-body.open   { max-height: 600px; }
.sb-group-body.closed { max-height: 0; }

/* 준비중 아이템 */
.sb-item.coming-soon {
  cursor: default; pointer-events: none;
  color: var(--sb-text); background: transparent;
}
.sb-item.coming-soon .sb-icon { opacity: .5; }
.sb-item.coming-soon .sb-label { font-size: 12px; font-style: italic; color: var(--sb-text-sub); }
.sb-item.coming-soon .sb-label::after { content: '…'; margin-left: 3px; opacity: .6; }

/* 메뉴 아이템 */
.sb-item {
  position: relative;
  display: flex; align-items: center; gap: 12px;
  min-height: 40px; margin: 0 0 2px; padding: 0 10px 0 12px;
  border-radius: var(--sb-radius); cursor: pointer;
  color: var(--sb-item-fg); text-decoration: none;
  font-size: 14px; font-weight: 400;
  white-space: nowrap; overflow: hidden;
  transition: background .13s, color .13s;
}
.sb-item:hover { background: var(--sb-hover); color: var(--sb-text); }
.sb-item.active {
  background: var(--sb-active-bg);
  color: var(--sb-accent-dark); font-weight: 600;
}
/* 아이콘(YM과 같은 Tabler 선 아이콘) — 평소엔 회색, 활성일 때 파랑 */
.sb-icon {
  width: 22px; height: 22px; flex-shrink: 0;
  display: flex; align-items: center; justify-content: center;
  color: #6b7480; transition: color .13s;
}
.sb-item:hover .sb-icon { color: var(--sb-text); }
.sb-item.active .sb-icon { color: var(--sb-accent-dark); }
.sb-icon svg, .sb-group-cat-icon svg, .sb-group-chevron svg { display: block; flex-shrink: 0; }
.sb-label { flex: 1; min-width: 0; overflow: hidden; text-overflow: ellipsis; }
.sb-badge {
  font-size: 11px; line-height: 18px; min-width: 18px; text-align: center;
  background: #cf3b32; color: #fff;
  padding: 0 6px; border-radius: 9px; font-weight: 700;
}

/* 하단 — 사용자 · 로그아웃(YM 사이드바와 같은 자리), 아래에 메뉴 접기 */
.sb-footer { border-top: 1px solid var(--sb-border); padding: 8px; flex-shrink: 0; display: flex; flex-direction: column; gap: 4px; }
.sb-user { display: flex; align-items: center; gap: 8px; min-height: 40px; padding: 0 4px 0 12px; }
.sb-user-name { flex: 1; min-width: 0; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; font-size: 13px; font-weight: 600; color: var(--sb-text); }
.sb-icon-btn {
  width: 32px; height: 32px; flex-shrink: 0; display: flex; align-items: center; justify-content: center;
  border: none; background: none; border-radius: var(--sb-radius); color: var(--sb-text-sub); cursor: pointer;
  transition: background .13s, color .13s;
}
.sb-icon-btn:hover { background: var(--sb-hover); color: #cf3b32; }
.btn-collapse {
  width: 100%; display: flex; align-items: center; gap: 12px;
  height: 36px; padding: 0 10px 0 12px; border: none; background: none;
  cursor: pointer; color: var(--sb-text-sub); font-size: 13px;
  border-radius: var(--sb-radius); transition: background .13s, color .13s;
  white-space: nowrap; overflow: hidden;
}
.btn-collapse:hover { background: var(--sb-hover); color: var(--sb-text); }
.collapse-icon { width: 22px; height: 22px; flex-shrink: 0; display: flex; align-items: center; justify-content: center; }
.collapse-icon svg { display: block; }
.collapse-icon .ic-expand { display: none; }
.sidebar.collapsed .collapse-icon .ic-expand { display: block; }
.sidebar.collapsed .collapse-icon .ic-collapse { display: none; }

/* 접힘 상태: 아이콘만. 대분류 제목은 가는 구분선으로 줄이고, 닫힌 그룹도 아이콘은 보이게 한다 */
.sidebar.collapsed .sb-body { padding: 8px 8px; }
.sidebar.collapsed .sb-group-header {
  height: 0; margin: 8px 4px; padding: 0; overflow: hidden;
  border-top: 1px solid var(--sb-border); border-radius: 0; pointer-events: none;
}
.sidebar.collapsed .sb-group-header::before { display: none; }
.sidebar.collapsed .sb-group-header > * { display: none; }
.sidebar.collapsed .sb-group-header.empty { display: none; }
.sidebar.collapsed .sb-group-body.closed { max-height: none; }
.sidebar.collapsed .sb-item { justify-content: center; padding: 0; gap: 0; }
.sidebar.collapsed .sb-label { display: none; }
.sidebar.collapsed .sb-badge {
  position: absolute; top: 3px; right: 3px;
  font-size: 9px; line-height: 14px; min-width: 14px; padding: 0 4px;
}
.sidebar.collapsed .btn-collapse { justify-content: center; padding: 0; gap: 0; }
.sidebar.collapsed .sb-user { justify-content: center; padding: 0; }
.sidebar.collapsed .sb-user-name { display: none; }
.sidebar.collapsed .btn-collapse > span:not(.collapse-icon) { display: none; }

/* 키보드 포커스 & 움직임 줄이기 */
.sidebar a:focus-visible,
.sidebar button:focus-visible,
.sidebar .sb-group-header:focus-visible {
  outline: 2px solid var(--sb-accent); outline-offset: -2px;
}
@media (prefers-reduced-motion: reduce) {
  .sidebar, .sidebar * { transition: none !important; }
}

/* ══ 메인 영역 ══ */
.main-area { flex: 1; display: flex; flex-direction: column; overflow: hidden; }

/* iframe 영역 */
.frame-wrap { flex: 1; overflow: hidden; }
.frame-wrap iframe { width: 100%; height: 100%; border: none; display: block; }

/* ── AUTO 키오스크 전용 헤더 ── */
.kiosk-bar {
  height:62px; flex-shrink:0; display:none;
  background:linear-gradient(90deg,#1a2744,#162040);
  border-bottom:2px solid #2d4a7a;
  align-items:center; justify-content:space-between;
  padding:0 22px; position:relative;
}
.kiosk-bar.active { display:flex; }
.k-left  { display:flex; align-items:center; gap:12px; }
.k-right { display:flex; align-items:center; gap:10px; }
.k-dot {
  width:11px; height:11px; border-radius:50%; background:#38A169; flex-shrink:0;
  animation:kpulse 1.4s ease-in-out infinite;
}
@keyframes kpulse { 0%,100%{opacity:1} 50%{opacity:.3} }
.k-name { font-size:18px; font-weight:800; color:#fff; letter-spacing:1.2px; }
.k-time { font-size:16px; font-weight:700; color:#90CDF4; min-width:80px; text-align:right; }
.k-divider { width:1px; height:28px; background:rgba(255,255,255,.18); margin:0 2px; }
.k-btn {
  padding:6px 16px; border-radius:14px;
  background:rgba(255,255,255,.12); color:#fff;
  border:1px solid rgba(255,255,255,.22);
  font-size:13px; font-weight:700; cursor:pointer; transition:background .13s;
}
.k-btn:hover { background:rgba(255,255,255,.24); }
.k-btn.stop { background:rgba(220,38,38,.22); border-color:rgba(220,38,38,.4); }
.k-btn.stop:hover { background:rgba(220,38,38,.45); }
.k-progress { position:absolute; bottom:0; left:0; right:0; height:3px; background:rgba(255,255,255,.08); }
.k-progress-fill { height:100%; width:0%; background:#38A169; }
</style>
</head>
<body>
<svg width="0" height="0" style="position:absolute" aria-hidden="true"><defs>
<symbol id="i-activity" viewBox="0 0 24 24"><path d="M3 12h4l3 8l4 -16l3 8h4"/></symbol>
<symbol id="i-database" viewBox="0 0 24 24"><path d="M12 6m-8 0a8 3 0 1 0 16 0a8 3 0 1 0 -16 0"/><path d="M4 6v6a8 3 0 0 0 16 0v-6"/><path d="M4 12v6a8 3 0 0 0 16 0v-6"/></symbol>
<symbol id="i-settings" viewBox="0 0 24 24"><path d="M10.325 4.317c.426 -1.756 2.924 -1.756 3.35 0a1.724 1.724 0 0 0 2.573 1.066c1.543 -.94 3.31 .826 2.37 2.37a1.724 1.724 0 0 0 1.065 2.572c1.756 .426 1.756 2.924 0 3.35a1.724 1.724 0 0 0 -1.066 2.573c.94 1.543 -.826 3.31 -2.37 2.37a1.724 1.724 0 0 0 -2.572 1.065c-.426 1.756 -2.924 1.756 -3.35 0a1.724 1.724 0 0 0 -2.573 -1.066c-1.543 .94 -3.31 -.826 -2.37 -2.37a1.724 1.724 0 0 0 -1.065 -2.572c-1.756 -.426 -1.756 -2.924 0 -3.35a1.724 1.724 0 0 0 1.066 -2.573c-.94 -1.543 .826 -3.31 2.37 -2.37c1 .608 2.296 .07 2.572 -1.065z"/><path d="M9 12a3 3 0 1 0 6 0a3 3 0 0 0 -6 0"/></symbol>
<symbol id="i-certificate" viewBox="0 0 24 24"><path d="M15 15m-3 0a3 3 0 1 0 6 0a3 3 0 1 0 -6 0"/><path d="M13 17.5v4.5l2 -1.5l2 1.5v-4.5"/><path d="M10 19h-5a2 2 0 0 1 -2 -2v-10c0 -1.1 .9 -2 2 -2h14a2 2 0 0 1 2 2v10a2 2 0 0 1 -1 1.73"/><path d="M6 9l12 0"/><path d="M6 12l3 0"/><path d="M6 15l2 0"/></symbol>
<symbol id="i-chart-pie" viewBox="0 0 24 24"><path d="M10 3.2a9 9 0 1 0 10.8 10.8a1 1 0 0 0 -1 -1h-6.8a2 2 0 0 1 -2 -2v-7a.9 .9 0 0 0 -1 -.8"/><path d="M15 3.5a9 9 0 0 1 5.5 5.5h-4.5a1 1 0 0 1 -1 -1v-4.5"/></symbol>
<symbol id="i-device-desktop-analytics" viewBox="0 0 24 24"><path d="M3 4m0 1a1 1 0 0 1 1 -1h16a1 1 0 0 1 1 1v10a1 1 0 0 1 -1 1h-16a1 1 0 0 1 -1 -1z"/><path d="M7 20h10"/><path d="M9 16v4"/><path d="M15 16v4"/><path d="M9 12v-4"/><path d="M12 12v-1"/><path d="M15 12v-2"/><path d="M12 12v-1"/></symbol>
<symbol id="i-chart-bar" viewBox="0 0 24 24"><path d="M3 13a1 1 0 0 1 1 -1h4a1 1 0 0 1 1 1v6a1 1 0 0 1 -1 1h-4a1 1 0 0 1 -1 -1z"/><path d="M15 9a1 1 0 0 1 1 -1h4a1 1 0 0 1 1 1v10a1 1 0 0 1 -1 1h-4a1 1 0 0 1 -1 -1z"/><path d="M9 5a1 1 0 0 1 1 -1h4a1 1 0 0 1 1 1v14a1 1 0 0 1 -1 1h-4a1 1 0 0 1 -1 -1z"/><path d="M4 20h14"/></symbol>
<symbol id="i-settings-automation" viewBox="0 0 24 24"><path d="M10.325 4.317c.426 -1.756 2.924 -1.756 3.35 0a1.724 1.724 0 0 0 2.573 1.066c1.543 -.94 3.31 .826 2.37 2.37a1.724 1.724 0 0 0 1.065 2.572c1.756 .426 1.756 2.924 0 3.35a1.724 1.724 0 0 0 -1.066 2.573c.94 1.543 -.826 3.31 -2.37 2.37a1.724 1.724 0 0 0 -2.572 1.065c-.426 1.756 -2.924 1.756 -3.35 0a1.724 1.724 0 0 0 -2.573 -1.066c-1.543 .94 -3.31 -.826 -2.37 -2.37a1.724 1.724 0 0 0 -1.065 -2.572c-1.756 -.426 -1.756 -2.924 0 -3.35a1.724 1.724 0 0 0 1.066 -2.573c-.94 -1.543 .826 -3.31 2.37 -2.37c1 .608 2.296 .07 2.572 -1.065z"/><path d="M10 9v6l5 -3z"/></symbol>
<symbol id="i-clipboard-list" viewBox="0 0 24 24"><path d="M9 5h-2a2 2 0 0 0 -2 2v12a2 2 0 0 0 2 2h10a2 2 0 0 0 2 -2v-12a2 2 0 0 0 -2 -2h-2"/><path d="M9 3m0 2a2 2 0 0 1 2 -2h2a2 2 0 0 1 2 2v0a2 2 0 0 1 -2 2h-2a2 2 0 0 1 -2 -2z"/><path d="M9 12l.01 0"/><path d="M13 12l2 0"/><path d="M9 16l.01 0"/><path d="M13 16l2 0"/></symbol>
<symbol id="i-timeline" viewBox="0 0 24 24"><path d="M4 16l6 -7l5 5l5 -6"/><path d="M15 14m-1 0a1 1 0 1 0 2 0a1 1 0 1 0 -2 0"/><path d="M10 9m-1 0a1 1 0 1 0 2 0a1 1 0 1 0 -2 0"/><path d="M4 16m-1 0a1 1 0 1 0 2 0a1 1 0 1 0 -2 0"/><path d="M20 8m-1 0a1 1 0 1 0 2 0a1 1 0 1 0 -2 0"/></symbol>
<symbol id="i-chart-line" viewBox="0 0 24 24"><path d="M4 19l16 0"/><path d="M4 15l4 -6l4 2l4 -5l4 4"/></symbol>
<symbol id="i-bell" viewBox="0 0 24 24"><path d="M10 5a2 2 0 1 1 4 0a7 7 0 0 1 4 6v3a4 4 0 0 0 2 3h-16a4 4 0 0 0 2 -3v-3a7 7 0 0 1 4 -6"/><path d="M9 17v1a3 3 0 0 0 6 0v-1"/></symbol>
<symbol id="i-list-numbers" viewBox="0 0 24 24"><path d="M11 6h9"/><path d="M11 12h9"/><path d="M12 18h8"/><path d="M4 16a2 2 0 1 1 4 0c0 .591 -.5 1 -1 1.5l-3 2.5h4"/><path d="M6 10v-6l-2 2"/></symbol>
<symbol id="i-tool" viewBox="0 0 24 24"><path d="M7 10h3v-3l-3.5 -3.5a6 6 0 0 1 8 8l6 6a2 2 0 0 1 -3 3l-6 -6a6 6 0 0 1 -8 -8l3.5 3.5"/></symbol>
<symbol id="i-checklist" viewBox="0 0 24 24"><path d="M9.615 20h-2.615a2 2 0 0 1 -2 -2v-12a2 2 0 0 1 2 -2h8a2 2 0 0 1 2 2v8"/><path d="M14 19l2 2l4 -4"/><path d="M9 8h4"/><path d="M9 12h2"/></symbol>
<symbol id="i-clipboard-text" viewBox="0 0 24 24"><path d="M9 5h-2a2 2 0 0 0 -2 2v12a2 2 0 0 0 2 2h10a2 2 0 0 0 2 -2v-12a2 2 0 0 0 -2 -2h-2"/><path d="M9 3m0 2a2 2 0 0 1 2 -2h2a2 2 0 0 1 2 2v0a2 2 0 0 1 -2 2h-2a2 2 0 0 1 -2 -2z"/><path d="M9 12h6"/><path d="M9 16h6"/></symbol>
<symbol id="i-components" viewBox="0 0 24 24"><path d="M3 12l3 3l3 -3l-3 -3z"/><path d="M15 12l3 3l3 -3l-3 -3z"/><path d="M9 6l3 3l3 -3l-3 -3z"/><path d="M9 18l3 3l3 -3l-3 -3z"/></symbol>
<symbol id="i-droplet" viewBox="0 0 24 24"><path d="M7.502 19.423c2.602 2.105 6.395 2.105 8.996 0c2.602 -2.105 3.262 -5.708 1.566 -8.546l-4.89 -7.26c-.42 -.625 -1.287 -.803 -1.936 -.397a1.376 1.376 0 0 0 -.41 .397l-4.893 7.26c-1.695 2.838 -1.035 6.441 1.567 8.546z"/></symbol>
<symbol id="i-shield-check" viewBox="0 0 24 24"><path d="M11.46 20.846a12 12 0 0 1 -7.96 -14.846a12 12 0 0 0 8.5 -3a12 12 0 0 0 8.5 3a12 12 0 0 1 -.09 7.06"/><path d="M15 19l2 2l4 -4"/></symbol>
<symbol id="i-list-search" viewBox="0 0 24 24"><path d="M15 15m-4 0a4 4 0 1 0 8 0a4 4 0 1 0 -8 0"/><path d="M18.5 18.5l2.5 2.5"/><path d="M4 6h16"/><path d="M4 12h4"/><path d="M4 18h4"/></symbol>
<symbol id="i-user" viewBox="0 0 24 24"><path d="M8 7a4 4 0 1 0 8 0a4 4 0 0 0 -8 0"/><path d="M6 21v-2a4 4 0 0 1 4 -4h4a4 4 0 0 1 4 4v2"/></symbol>
<symbol id="i-shield-lock" viewBox="0 0 24 24"><path d="M12 3a12 12 0 0 0 8.5 3a12 12 0 0 1 -8.5 15a12 12 0 0 1 -8.5 -15a12 12 0 0 0 8.5 -3"/><path d="M12 11m-1 0a1 1 0 1 0 2 0a1 1 0 1 0 -2 0"/><path d="M12 12l0 2.5"/></symbol>
<symbol id="i-chevron-down" viewBox="0 0 24 24"><path d="M6 9l6 6l6 -6"/></symbol>
<symbol id="i-logout" viewBox="0 0 24 24"><path d="M14 8v-2a2 2 0 0 0 -2 -2h-7a2 2 0 0 0 -2 2v12a2 2 0 0 0 2 2h7a2 2 0 0 0 2 -2v-2"/><path d="M9 12h12l-3 -3"/><path d="M18 15l3 -3"/></symbol>
<symbol id="i-layout-sidebar-left-collapse" viewBox="0 0 24 24"><path d="M4 4m0 2a2 2 0 0 1 2 -2h12a2 2 0 0 1 2 2v12a2 2 0 0 1 -2 2h-12a2 2 0 0 1 -2 -2z"/><path d="M9 4v16"/><path d="M15 10l-2 2l2 2"/></symbol>
<symbol id="i-layout-sidebar-left-expand" viewBox="0 0 24 24"><path d="M4 4m0 2a2 2 0 0 1 2 -2h12a2 2 0 0 1 2 2v12a2 2 0 0 1 -2 2h-12a2 2 0 0 1 -2 -2z"/><path d="M9 4v16"/><path d="M14 10l2 2l-2 2"/></symbol>
<symbol id="i-packages" viewBox="0 0 24 24"><path d="M7 16.5l-5 -3l5 -3l5 3v5.5l-5 3z"/><path d="M2 13.5v5.5l5 3"/><path d="M7 16.545l5 -3.03"/><path d="M17 16.5l-5 -3l5 -3l5 3v5.5l-5 3z"/><path d="M12 19l5 3"/><path d="M17 16.5l5 -3"/><path d="M12 13.5v-5.5l-5 -3l5 -3l5 3v5.5"/><path d="M7 5.03v5.455"/><path d="M12 8l5 -3"/></symbol>
</defs></svg>
<div class="layout">

  <!-- ══ 사이드바 ══ -->
  <nav class="sidebar" id="sidebar">

    <div class="sb-logo" onclick="go('${pageContext.request.contextPath}/main_1/equip/monitor','통신 모니터링',null)">
      <img src="${pageContext.request.contextPath}/img/동우 로고 디자인.png" alt="로고">
    </div>

    <div class="sb-body">

      <%-- 제품관리
      <div class="sb-group-header closed empty" onclick="toggleGroup(this)">
        <span class="sb-group-cat-icon">📦</span>
        <span class="sb-group-name">제품관리</span>
        <span class="sb-group-chevron"><svg class="ic" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-chevron-down"/></svg></span>
      </div>
      <div class="sb-group-body closed">
      </div>
      --%>

      <%-- 생산관리
      <div class="sb-group-header closed empty" onclick="toggleGroup(this)">
        <span class="sb-group-cat-icon">🏭</span>
        <span class="sb-group-name">생산관리</span>
        <span class="sb-group-chevron"><svg class="ic" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-chevron-down"/></svg></span>
      </div>
      <div class="sb-group-body closed">
      </div>
      --%>

      <%-- 생산공정관리
      <div class="sb-group-header closed empty" onclick="toggleGroup(this)">
        <span class="sb-group-cat-icon">⚙️</span>
        <span class="sb-group-name">생산공정관리</span>
        <span class="sb-group-chevron"><svg class="ic" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-chevron-down"/></svg></span>
      </div>
      <div class="sb-group-body closed">
      </div>
      --%>

      <!-- 모니터링 -->
      <div class="sb-group-header open" onclick="toggleGroup(this)">
        <span class="sb-group-cat-icon"><svg class="ic" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-activity"/></svg></span>
        <span class="sb-group-name">모니터링</span>
        <span class="sb-group-chevron"><svg class="ic" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-chevron-down"/></svg></span>
      </div>
      <div class="sb-group-body open">
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/equip/monitor','통신 모니터링',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-device-desktop-analytics"/></svg></div><span class="sb-label">통신 모니터링</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/main/monitor','메인 모니터링',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-chart-bar"/></svg></div><span class="sb-label">메인 모니터링</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/equip/detail','설비 상세',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-settings-automation"/></svg></div><span class="sb-label">설비 상세</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/work/list','작업LIST',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-clipboard-list"/></svg></div><span class="sb-label">작업LIST</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/work/now1','공정현황-1',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-timeline"/></svg></div><span class="sb-label">공정현황-1</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/work/now2','공정현황-2',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-packages"/></svg></div><span class="sb-label">공정현황-2</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/trend','트렌드',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-chart-line"/></svg></div><span class="sb-label">트렌드</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/alarm/history','알람 이력',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-bell"/></svg></div><span class="sb-label">알람 이력</span><span class="sb-badge" id="alarmBadge">0</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/alarm/ranking','알람 랭킹',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-list-numbers"/></svg></div><span class="sb-label">알람 랭킹</span>
        </a>
      </div>

      <!-- 설비보존관리 -->
      <div class="sb-group-header open" onclick="toggleGroup(this)">
        <span class="sb-group-cat-icon"><svg class="ic" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-settings"/></svg></span>
        <span class="sb-group-name">설비보존관리</span>
        <span class="sb-group-chevron"><svg class="ic" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-chevron-down"/></svg></span>
      </div>
      <div class="sb-group-body open">
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/calib/status','정기보전',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-tool"/></svg></div><span class="sb-label">정기보전</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/inspect/daily','일상점검일지',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-checklist"/></svg></div><span class="sb-label">일상점검일지</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/auxiliary/inspection','부대설비 점검표',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-clipboard-text"/></svg></div><span class="sb-label">부대설비 점검표</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/spare/parts','스페어파트',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-components"/></svg></div><span class="sb-label">스페어파트</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/facility/backup','BACKUP-DATA',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-database"/></svg></div><span class="sb-label">BACKUP-DATA</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/consumable/ledger','유류·소모재 관리대장',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-droplet"/></svg></div><span class="sb-label">유류·소모재 관리대장</span>
        </a>
      </div>

      <!-- 품질관리 -->
      <div class="sb-group-header open" onclick="toggleGroup(this)">
        <span class="sb-group-cat-icon"><svg class="ic" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-certificate"/></svg></span>
        <span class="sb-group-name">품질관리</span>
        <span class="sb-group-chevron"><svg class="ic" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-chevron-down"/></svg></span>
      </div>
      <div class="sb-group-body open">
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/inspect/fproof','F/PROOF SAVE',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-shield-check"/></svg></div><span class="sb-label">F/PROOF SAVE</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/inspect/fprooflist','F/PROOF LIST',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-list-search"/></svg></div><span class="sb-label">F/PROOF LIST</span>
        </a>
      </div>

      <!-- 경영정보 -->
      <div class="sb-group-header closed empty" onclick="toggleGroup(this)">
        <span class="sb-group-cat-icon"><svg class="ic" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-chart-pie"/></svg></span>
        <span class="sb-group-name">경영정보</span>
        <span class="sb-group-chevron"><svg class="ic" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-chevron-down"/></svg></span>
      </div>
      <div class="sb-group-body closed">
        <%-- <a class="sb-item coming-soon" href="#"><div class="sb-icon">·</div><span class="sb-label">준비중</span></a> --%>
      </div>

      <!-- 기준정보 -->
      <div class="sb-group-header open" onclick="toggleGroup(this)">
        <span class="sb-group-cat-icon"><svg class="ic" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-database"/></svg></span>
        <span class="sb-group-name">기준정보</span>
        <span class="sb-group-chevron"><svg class="ic" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-chevron-down"/></svg></span>
      </div>
      <div class="sb-group-body open">
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/user/manage','사용자 관리',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-user"/></svg></div><span class="sb-label">사용자 관리</span>
        </a>
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/user/permission','권한 부여',this);return false;">
          <div class="sb-icon"><svg class="ic" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-shield-lock"/></svg></div><span class="sb-label">권한 부여</span>
        </a>
        <%-- 제품 등록
        <a class="sb-item" href="#" onclick="go('${pageContext.request.contextPath}/main_1/management/productInsert','제품 등록',this);return false;">
          <div class="sb-icon">🔐</div><span class="sb-label">제품 등록</span>
        </a>
        --%>
      </div>

      <%-- 작업지시
      <div class="sb-group-header closed empty" onclick="toggleGroup(this)">
        <span class="sb-group-cat-icon">📝</span>
        <span class="sb-group-name">작업지시</span>
        <span class="sb-group-chevron"><svg class="ic" width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-chevron-down"/></svg></span>
      </div>
      <div class="sb-group-body closed">
      </div>
      --%>

    </div>

    <div class="sb-footer">
      <div class="sb-user">
        <span class="sb-user-name" id="userName">사용자</span>
        <button type="button" class="sb-icon-btn" onclick="if(confirm('로그아웃하시겠습니까?')) doLogout();" aria-label="로그아웃" title="로그아웃"><svg class="ic" width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-logout"/></svg></button>
      </div>
      <button class="btn-collapse" onclick="toggleSidebar()" aria-label="메뉴 접기" title="메뉴 접기">
        <span class="collapse-icon"><svg class="ic ic-collapse" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-layout-sidebar-left-collapse"/></svg><svg class="ic ic-expand" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><use href="#i-layout-sidebar-left-expand"/></svg></span>
        <span style="font-size:13px;white-space:nowrap">메뉴 접기</span>
      </button>
    </div>
  </nav>

  <!-- ══ 메인 영역 ══ -->
  <div class="main-area">
    <!-- AUTO 전용 헤더 (평소엔 숨김) -->
    <div class="kiosk-bar" id="kioskBar">
      <div class="k-left">
        <div class="k-dot"></div>
        <div class="k-name" id="kName">AUTO</div>
      </div>
      <div class="k-right">
        <div class="k-time" id="kTime">--:--:--</div>
        <div class="k-divider"></div>
        <button class="k-btn" onclick="toggleKioskFs()">⛶ 전체화면</button>
        <button class="k-btn stop" onclick="stopAutoKiosk()">&#9646; 종료</button>
      </div>
      <div class="k-progress"><div class="k-progress-fill" id="kBar"></div></div>
    </div>

    <div class="frame-wrap">
      <iframe id="pageFrame" src="${pageContext.request.contextPath}/main_1/equip/monitor" allowfullscreen allow="fullscreen"></iframe>
    </div>
  </div>

</div>


<script>
function go(url, title, el) {
  document.getElementById('pageFrame').src = url;
  document.querySelectorAll('.sb-item').forEach(function(i){ i.classList.remove('active'); });
  if(el) el.classList.add('active');
}
function toggleSidebar() {
  document.getElementById('sidebar').classList.toggle('collapsed');
}
function toggleGroup(header) {
  var isOpen = header.classList.contains('open');
  header.classList.toggle('open', !isOpen);
  header.classList.toggle('closed', isOpen);
  var body = header.nextElementSibling;
  body.classList.toggle('open', !isOpen);
  body.classList.toggle('closed', isOpen);
}
function pad(n){ return String(n).padStart(2,'0'); }
document.querySelector('.sb-item').classList.add('active');

/* 로그인 유저 이름 로드 */
fetch('${pageContext.request.contextPath}/emp/me')
  .then(function(r){ return r.json(); })
  .then(function(d){
    if(d.success && d.data){
      var name = d.data.emp_name || d.data.id || '사용자';
      document.getElementById('userName').textContent = name;
    }
  });

var OV_URLS = {
  1: '${pageContext.request.contextPath}/main_1/main/monitor',
  2: '${pageContext.request.contextPath}/main_1/main/monitor2'
};
function goOverview(num) {
  document.getElementById('pageFrame').src = OV_URLS[num];
  document.querySelectorAll('.sb-item').forEach(function(i){ i.classList.remove('active'); });
}

function doLogout(){
  fetch('${pageContext.request.contextPath}/user/logout', {method:'POST'})
    .catch(function(){})
    .finally(function(){
      location.href = '${pageContext.request.contextPath}/main_1/login';
    });
}

/* ── AUTO 키오스크 ── */
var _autoRunning    = false;
var _autoTimer      = null;
var _autoFsTimer    = null;
var _autoIdx        = 0;
var _autoSavedSrc   = '';
var _autoRafId      = null;
var _autoBarStart   = null;
var _autoClockTimer = null;
var AUTO_KIOSK_PAGES = [
  { url:'${pageContext.request.contextPath}/main_1/main/monitor',  name:'OVERVIEW-1' },
  { url:'${pageContext.request.contextPath}/main_1/main/monitor2', name:'OVERVIEW-2' },
  { url:'${pageContext.request.contextPath}/main_1/work/now1',     name:'현재 작업-1' },
  { url:'${pageContext.request.contextPath}/main_1/work/now2',     name:'현재 작업-2' }
];
var AUTO_KIOSK_URLS = AUTO_KIOSK_PAGES.map(function(p){ return p.url; });

function _autoShowPage(i) {
  var p = AUTO_KIOSK_PAGES[i];
  document.getElementById('pageFrame').src = p.url;
  document.getElementById('kName').textContent = p.name;
  _startKioskBar();
}

function _startKioskBar() {
  if (_autoRafId) cancelAnimationFrame(_autoRafId);
  _autoBarStart = null;
  var fill = document.getElementById('kBar');
  fill.style.width = '0%';
  function step(ts) {
    if (!_autoBarStart) _autoBarStart = ts;
    var pct = Math.min((ts - _autoBarStart) / 16000 * 100, 100);
    fill.style.width = pct + '%';
    if (pct < 100) _autoRafId = requestAnimationFrame(step);
  }
  _autoRafId = requestAnimationFrame(step);
}

function _kioskTick() {
  var d = new Date(), p = function(n){ return String(n).padStart(2,'0'); };
  document.getElementById('kTime').textContent =
    p(d.getHours()) + ':' + p(d.getMinutes()) + ':' + p(d.getSeconds());
}

function toggleKioskFs() {
  if (!document.fullscreenElement) {
    try { document.documentElement.requestFullscreen().catch(function(){}); } catch(e) {}
  } else {
    try { document.exitFullscreen(); } catch(e) {}
  }
}

function startAutoKiosk() {
  if (_autoRunning) return;
  _autoRunning = true;
  _autoIdx = 0;
  var frame = document.getElementById('pageFrame');

  _autoSavedSrc   = frame.src;

  /* 사이드바 숨김, 키오스크 헤더 표시 */
  document.getElementById('sidebar').style.display = 'none';
  document.getElementById('kioskBar').classList.add('active');

  /* 시계 시작 */
  _kioskTick();
  _autoClockTimer = setInterval(_kioskTick, 1000);

  /* 전체화면 요청 — 비활성화
  clearTimeout(_autoFsTimer);
  _autoFsTimer = setTimeout(function() {
    try {
      if (document.documentElement.requestFullscreen)
        document.documentElement.requestFullscreen().catch(function(){});
      else if (document.documentElement.webkitRequestFullscreen)
        document.documentElement.webkitRequestFullscreen();
    } catch(e) {}
  }, 5000);
  */

  /* 첫 페이지 */
  _autoShowPage(0);

  /* 16초마다 순환 */
  _autoTimer = setInterval(function() {
    _autoIdx = (_autoIdx + 1) % AUTO_KIOSK_PAGES.length;
    _autoShowPage(_autoIdx);
  }, 16000);

  document.addEventListener('fullscreenchange', _onFscChange);
}

function stopAutoKiosk() {
  _autoRunning = false;
  if (_autoTimer)      { clearInterval(_autoTimer);        _autoTimer = null; }
  if (_autoFsTimer)    { clearTimeout(_autoFsTimer);       _autoFsTimer = null; }
  if (_autoClockTimer) { clearInterval(_autoClockTimer);   _autoClockTimer = null; }
  if (_autoRafId)      { cancelAnimationFrame(_autoRafId); _autoRafId = null; }
  document.removeEventListener('fullscreenchange', _onFscChange);
  try { if (document.fullscreenElement) document.exitFullscreen(); } catch(e) {}

  /* 키오스크 헤더 숨김, 사이드바 복구 */
  document.getElementById('kioskBar').classList.remove('active');
  document.getElementById('sidebar').style.display = '';

  /* 이전 페이지 복구 */
  var frame = document.getElementById('pageFrame');
  frame.src = _autoSavedSrc || AUTO_KIOSK_URLS[0];
}

function _onFscChange() {
  if (!document.fullscreenElement && _autoRunning) stopAutoKiosk();
}
</script>
</body>
</html>


