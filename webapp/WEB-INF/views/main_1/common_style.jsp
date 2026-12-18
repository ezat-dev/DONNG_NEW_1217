<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String uri = request.getRequestURI();
    boolean isEzAttendPage = uri != null && (uri.endsWith("/ez_in_out/attend/list") || uri.endsWith("/ez_in_out/attend/record-list"));
    if (!isEzAttendPage && session.getAttribute("loginEmp") == null && session.getAttribute("loginUser") == null) {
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
<style>
:root {
  --bg:        #F0F4F8;
  --white:     #FFFFFF;
  --primary:   #3182CE;
  --primary-d: #2B6CB0;
  --primary-l: #EBF8FF;
  --primary-m: #BEE3F8;
  --green:     #2F855A;
  --green-l:   #F0FFF4;
  --orange:    #B4501B;
  --orange-l:  #FFFAF0;
  --red:       #C53030;
  --red-l:     #FFF5F5;
  --purple:    #6B46C1;
  --purple-l:  #FAF5FF;
  --text:      #2D3748;
  --muted:     #5a6572;
  --light:     #A0AEC0;
  --border:    #E2E8F0;
  --shadow:    0 1px 4px rgba(0,0,0,.07);
  --shadow-md: 0 4px 16px rgba(0,0,0,.10);
}
* { box-sizing: border-box; margin: 0; padding: 0; }
html, body { height: 100%; font-family: 'Segoe UI','Malgun Gothic',sans-serif; background: var(--bg); color: var(--text); }

.page-wrap { padding: 20px 24px 24px; height: 100vh; overflow-y: auto; background: #f3f4f6; }
.page-wrap::-webkit-scrollbar { width: 5px; }
.page-wrap::-webkit-scrollbar-thumb { background: var(--border); }

/* ══ 툴바 카드 — 트렌드 헤더 스타일을 모든 화면 공통으로 ══
   흰 카드(회색 테두리 · 2px) 안에 제목(18px) | 조작 버튼 한 줄, 필요하면 가는 선 아래에 둘째 줄(필터 · 탭).
   제목 아래 설명 글씨 없음. */
.page-header, .tb-card {
  flex-shrink: 0; margin-bottom: 10px; padding: 10px 12px;
  background: #fff; border: 1px solid #c7cdd4; border-radius: 2px;
  box-shadow: 0 1px 2px rgba(20,28,38,.06), 0 2px 6px rgba(20,28,38,.04);
}
.page-header { display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 10px; }
.page-header > div:first-child { display: flex; align-items: center; }
.page-title, .tb-title { margin: 0; font-size: 18px; font-weight: 700; letter-spacing: .02em; color: #1d2733; white-space: nowrap; }
.page-sub { display: none; }
.page-header .ph-meta { margin-left: 12px; font-size: 12px; font-weight: 400; letter-spacing: 0; color: #5a6572; }
.tb-sep { flex: 0 0 calc(100% + 24px); height: 1px; margin: 0 -12px; background: #e1e4e8; }
.tb-card > .tb-sep { margin: 10px -12px; }
/* 화면 전환 탭 — 헤더 카드 아래 · 표 위, 밑줄형 (선택: 굵은 글씨 + 진회색 밑줄) */
.pg-tabs { display: flex; gap: 0; margin: 0 0 10px; border-bottom: 1px solid #c7cdd4; }
.pg-tabs button { height: 36px; margin: 0 0 -1px; padding: 0 18px; border: 0; border-bottom: 2px solid transparent; border-radius: 0;
  background: none; font-size: 13px; font-weight: 500; line-height: 1; color: #5a6572; white-space: nowrap; cursor: pointer; box-shadow: none; }
.pg-tabs button:hover { color: #1d2733; }
.pg-tabs button.active { color: #1d2733; font-weight: 700; border-bottom-color: #343b45; background: none; }
.pg-tabs button:focus-visible { outline: 2px solid #1d2733; outline-offset: -2px; }
.tb-divider { width: 1px; min-height: 22px; align-self: center; background: #e1e4e8; }
.tb-row2 { flex: 1 0 100%; display: flex; align-items: center; gap: 10px; flex-wrap: wrap;
  margin: 0 !important; padding: 0 !important; border: 0 !important; background: none !important; box-shadow: none !important; }

/* 버튼 — 모서리 둥글림 없음 */
button, input[type="button"], input[type="submit"], .btn-primary, .btn-outline, .btn-sm { border-radius: 0 !important; }

/* 카드 */
.card {
  background: var(--white); border: 1px solid var(--border);
  box-shadow: var(--shadow); padding: 18px 20px;
}
.card-title {
  font-size: 13px; font-weight: 700; color: var(--text);
  margin-bottom: 14px; display: flex; align-items: center; gap: 8px;
}
.card-title::before { content:''; width:3px; height:15px; background:var(--primary); }

/* 테이블 */
.data-table { width: 100%; border-collapse: collapse; font-size: 13px; }
.data-table th {
  background: var(--bg); color: var(--muted); font-size: 12px;
  font-weight: 600; text-align: left; padding: 9px 12px;
  border-bottom: 2px solid var(--border); white-space: nowrap;
}
.data-table td {
  padding: 10px 12px; border-bottom: 1px solid var(--border);
  color: var(--text); vertical-align: middle;
}
.data-table tr:last-child td { border-bottom: none; }
.data-table tbody tr:hover { background: var(--primary-l); }

/* 버튼 */
/* ══ 버튼 색 통일 — 기본: 흰 바탕 · 회색 테두리 · 먹색 글씨 / 강조(저장 등): 진회색 바탕 · 흰 글씨.
   버튼 안에서만 --primary 를 진회색으로 바꿔서, 화면마다 파란색 호버·활성 표시도 함께 통일 */
button, label.btn-outline, .btn-primary, .btn-outline { --primary: #343b45; --primary-d: #1d2530; --primary-l: #f1f3f5; }
.btn-primary {
  padding: 7px 16px; border: 1px solid #343b45; background: #343b45; color: #fff;
  font-size: 13px; font-weight: 600; cursor: pointer; transition: background .13s, border-color .13s;
}
.btn-primary:hover { background: #1d2530; border-color: #1d2530; }
.btn-outline {
  padding: 7px 16px; border: 1px solid #c7cdd4; background: #fff; color: #1d2733;
  font-size: 13px; cursor: pointer; transition: background .13s, border-color .13s;
}
.btn-outline:hover { background: #f5f7f9; border-color: #9aa3ad; color: #1d2733; }
.btn-primary:disabled, .btn-outline:disabled { opacity: .5; cursor: default; }
.btn-sm { padding: 4px 10px; font-size: 12px; }
button.btn-tablet-toggle { border-color: #c7cdd4; color: #1d2733; }
button.btn-tablet-toggle.active { background: #343b45; border-color: #343b45; color: #fff; }
.page-wrap .pg-tabs button:not(.active) { color: #5a6572 !important; }
.page-wrap .pg-tabs button.active { color: #1d2733 !important; }
/* 엑셀 버튼 — 아이콘 + "XLS" */
.btn-xls { display: inline-flex; align-items: center; justify-content: center; gap: 6px; }
.xls-ic { display: block; flex-shrink: 0; pointer-events: none; }
label.btn-outline { display: inline-flex; align-items: center; justify-content: center; white-space: nowrap; }
.page-header .btn-primary, .page-header .btn-outline, .page-header .btn-tablet-toggle { height: 32px !important; padding: 0 14px; box-sizing: border-box; font-size: 13px; line-height: 1; }

/* 카드 */
.card {
  background: var(--white); border: 1px solid var(--border);
  box-shadow: var(--shadow); padding: 18px 20px;
}
.card-title {
  font-size: 13px; font-weight: 700; color: var(--text);
  margin-bottom: 14px; display: flex; align-items: center; gap: 8px;
}
.card-title::before { content:''; width:3px; height:15px; background:var(--primary); }

/* 테이블 */
.data-table { width: 100%; border-collapse: collapse; font-size: 13px; }
.data-table th {
  background: var(--bg); color: var(--muted); font-size: 12px;
  font-weight: 600; text-align: left; padding: 9px 12px;
  border-bottom: 2px solid var(--border); white-space: nowrap;
}
.data-table td {
  padding: 10px 12px; border-bottom: 1px solid var(--border);
  color: var(--text); vertical-align: middle;
}
.data-table tr:last-child td { border-bottom: none; }
.data-table tbody tr:hover { background: var(--primary-l); }


/* 배지 */
.badge {
  display: inline-flex; align-items: center; padding: 2px 8px;
  font-size: 12px; font-weight: 600;
  white-space: nowrap;
}
.badge-ok, .badge-warn, .badge-alarm, .badge-off, .badge-blue, .badge-purple {
  color: var(--text);
}

/* 폼 */
.form-row  { display: flex; gap: 12px; flex-wrap: wrap; align-items: flex-end; margin-bottom: 16px; }
.form-field { display: flex; flex-direction: column; gap: 4px; }
small { font-size: 12px; }
.form-label { font-size: 12px; color: var(--muted); font-weight: 600; }
.form-input, .form-select {
  padding: 7px 10px; border: 1px solid var(--border);
  font-size: 13px; color: var(--text);
  background: var(--white); outline: none; transition: border-color .13s;
}
.form-input:focus, .form-select:focus { border-color: var(--primary); }

/* 구분선 */
.divider { height: 1px; background: var(--border); margin: 16px 0; }
</style>
<script>
(function(){
  var base = (window.location.pathname.split('/sample_pro')[0] || '') + '/sample_pro';
  // 현재 페이지 URL 추출 (예: 'trend', 'equip/monitor')
  var path = window.location.pathname;
  var idx  = path.indexOf('/main_1/');
  if(idx < 0) return;  // main_1 페이지가 아니면 스킵
  var pageUrl = path.substring(idx + 8);  // '/main_1/' 이후

  fetch(base + '/perm/my')
    .then(function(r){ return r.json(); })
    .then(function(perms){
      window.__PERMS = perms || {};
      var p = perms[pageUrl];
      if(!p) return;  // DB에 없으면 전체 허용

      // 화면 숨김 (canView=N)
      if(p.canView === 'N'){
        document.body.innerHTML =
          '<div style="display:flex;align-items:center;justify-content:center;height:100vh;flex-direction:column;gap:12px;color:#5a6572">'
          + '<div style="font-size:18px;font-weight:700">접근 권한이 없습니다</div>'
          + '<div style="font-size:13px">관리자에게 권한을 요청하세요</div>'
          + '</div>';
        return;
      }
      // 버튼 숨김
      if(p.canAdd  === 'N') document.querySelectorAll('[data-perm="add"]').forEach(function(el){ el.style.display='none'; });
      if(p.canEdit === 'N') document.querySelectorAll('[data-perm="edit"]').forEach(function(el){ el.style.display='none'; });
      if(p.canDel  === 'N') document.querySelectorAll('[data-perm="del"]').forEach(function(el){ el.style.display='none'; });
    })
    .catch(function(){});
})();
</script>
