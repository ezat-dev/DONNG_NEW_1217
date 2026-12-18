<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common_style.jsp" %>
<style>/* 무채색 통일 — 이 화면의 강조색(파랑)을 진회색으로, 바깥 바탕을 공통 회색으로 */
:root{--primary:#343b45;--primary-d:#1d2530;--primary-l:#f1f3f5;--primary-m:#c7cdd4}
html,body{background:#f3f4f6}</style>
<style>
/* 권한 부여 — 알람 이력 · 알람 랭킹과 같은 평평한 먹색/회색 스타일 (아이콘 · 색 스위치 · 원형 아바타 없음) */
.pm-page {
  --ink:#1d2733; --sub:#4d5966; --faint:#5a6572; --rule:#c7cdd4; --line:#d9dee3; --hair:#eceef1; --head:#e9edf1;
  --lift:0 1px 2px rgba(20,28,38,.06), 0 2px 6px rgba(20,28,38,.04);
  height:100vh; display:flex; flex-direction:column; padding:20px 24px 24px !important; overflow:hidden !important;
  background:#f3f4f6; color:var(--ink);
}
.pm-page *, .pm-page *::before, .pm-page *::after { box-sizing:border-box; }

/* 머리 */
.pm-top { flex-shrink:0; display:flex; align-items:center; gap:14px; }
.pm-top.tb-card { padding:10px 12px; }
.pm-title { margin:0; font-size:18px; font-weight:700; letter-spacing:.02em; white-space:nowrap; }
.pm-sub { font-size:13px; color:var(--faint); }
.pm-top-actions { margin-left:auto; display:flex; gap:8px; }
.pm-btn {
  height:32px; padding:0 14px; border:1px solid var(--rule); border-radius:2px; background:#fff; color:var(--ink);
  font-family:inherit; font-size:13px; font-weight:500; cursor:pointer; transition:background .13s, border-color .13s;
}
.pm-btn:hover { background:#f1f3f5; border-color:#9aa3ad; }
.pm-btn-primary { background:#343b45; border-color:#343b45; color:#fff; font-weight:600; }
.pm-btn-primary:hover { background:#1d2530; border-color:#1d2530; }
.pm-btn:focus-visible { outline:2px solid var(--ink); outline-offset:1px; }

/* 본문 2단 */
.pm-body { flex:1; min-height:0; display:grid; grid-template-columns:240px minmax(0,1fr); gap:10px; }
.pm-panel { min-height:0; display:flex; flex-direction:column; background:#fff; border:1px solid var(--rule); border-radius:2px; box-shadow:var(--lift); overflow:hidden; }
.pm-panel-hd {
  flex-shrink:0; display:flex; align-items:center; gap:10px; min-height:36px; padding:0 14px;
  background:var(--head); border-bottom:1px solid #b3bcc6; font-size:12px; font-weight:600;
}
.pm-panel-hd small { font-size:12px; font-weight:400; color:var(--faint); }

/* 사용자 목록 */
.pm-users { flex:1; min-height:0; overflow-y:auto; }
.user-item { display:block; padding:9px 14px; border-bottom:1px solid var(--hair); cursor:pointer; user-select:none; transition:background .1s; }
.user-item:hover { background:#f5f7f9; }
.user-item.active { background:#eef1f4; box-shadow:inset 3px 0 0 #343b45; }
.user-nm { font-size:13px; color:var(--sub); }
.user-item.active .user-nm { font-weight:600; color:var(--ink); }
.user-dp { margin-top:1px; font-size:12px; color:var(--faint); }
.pm-empty { padding:28px 14px; text-align:center; font-size:12.5px; color:var(--faint); }

/* 일괄 설정 */
.pm-bulk { flex-shrink:0; display:flex; align-items:center; flex-wrap:wrap; gap:6px 18px; padding:9px 14px; border-bottom:1px solid var(--line); font-size:12px; }
.pm-bulk-lbl { color:var(--faint); }
.pm-bulk-grp { display:inline-flex; align-items:center; gap:6px; color:var(--sub); }
.pm-link { padding:0; border:0; background:none; font:inherit; font-size:12px; color:var(--ink); text-decoration:underline; text-underline-offset:3px; cursor:pointer; }
.pm-link:hover { color:#000; }

/* 권한 표 */
.pm-table-wrap { flex:1; min-height:0; overflow:auto; }
.perm-table { width:100%; border-collapse:collapse; font-size:13px; }
.perm-table th {
  position:sticky; top:0; z-index:1; height:34px; padding:0 14px; background:var(--head); border-bottom:1px solid #b3bcc6;
  font-size:12px; font-weight:500; color:var(--ink); text-align:center; white-space:nowrap;
}
.perm-table th:first-child { text-align:left; }
.perm-table td { height:40px; padding:0 14px; border-bottom:1px solid var(--line); vertical-align:middle; text-align:center; }
.perm-table td:first-child { text-align:left; }
.perm-table tbody tr.pm-grp td { height:30px; background:#f5f7f9; border-bottom:1px solid var(--line); font-size:12px; font-weight:600; color:var(--sub); text-align:left; }
.perm-table tbody tr.pm-row:hover td { background:#f7f8fa; }
.page-name { font-weight:500; color:var(--ink); }
.page-url  { margin-top:1px; font-size:12px; color:var(--faint); }

/* 체크 — 네모 칸, 켜면 짙은 회색 */
.pm-chk { position:relative; display:inline-block; width:18px; height:18px; vertical-align:middle; cursor:pointer; }
.pm-chk input { position:absolute; inset:0; margin:0; opacity:0; cursor:pointer; }
.pm-chk span { position:absolute; inset:0; border:1px solid #9aa3ad; border-radius:2px; background:#fff; transition:background .12s, border-color .12s; }
.pm-chk input:checked + span { background:#343b45; border-color:#343b45; }
.pm-chk input:checked + span::after {
  content:''; position:absolute; left:5px; top:1.5px; width:5px; height:10px; border:solid #fff; border-width:0 2px 2px 0; transform:rotate(45deg);
}
.pm-chk input:focus-visible + span { outline:2px solid var(--ink); outline-offset:2px; }
.pm-chk:hover span { border-color:var(--ink); }
</style>
<body>
<div class="page-wrap pm-page">
  <header class="pm-top tb-card">
    <h2 class="pm-title">권한 부여</h2>
    <div class="pm-top-actions">
      <button class="pm-btn" onclick="allAllow()">전체 허용</button>
      <button class="pm-btn" onclick="allDeny()">전체 제한</button>
      <button class="pm-btn pm-btn-primary" onclick="savePerms()" data-perm="edit">저장</button>
    </div>
  </header>

  <div class="pm-body">
    <!-- 사용자 목록 -->
    <section class="pm-panel">
      <div class="pm-panel-hd">사용자 <small id="userCnt"></small></div>
      <div class="pm-users" id="userList"><div class="pm-empty">불러오는 중…</div></div>
    </section>

    <!-- 권한 표 -->
    <section class="pm-panel">
      <div class="pm-panel-hd" id="permTitle">권한 설정</div>
      <div id="noSel" class="pm-empty" style="padding:48px 14px">왼쪽에서 사용자를 선택하세요</div>
      <div id="permArea" style="display:none;flex:1;min-height:0;flex-direction:column">
        <div class="pm-bulk">
          <span class="pm-bulk-lbl">일괄 설정</span>
          <span class="pm-bulk-grp">화면 <button class="pm-link" onclick="colAllow('canView')">허용</button><button class="pm-link" onclick="colDeny('canView')">제한</button></span>
          <span class="pm-bulk-grp">추가 <button class="pm-link" onclick="colAllow('canAdd')">허용</button><button class="pm-link" onclick="colDeny('canAdd')">제한</button></span>
          <span class="pm-bulk-grp">수정 <button class="pm-link" onclick="colAllow('canEdit')">허용</button><button class="pm-link" onclick="colDeny('canEdit')">제한</button></span>
          <span class="pm-bulk-grp">삭제 <button class="pm-link" onclick="colAllow('canDel')">허용</button><button class="pm-link" onclick="colDeny('canDel')">제한</button></span>
        </div>
        <div class="pm-table-wrap">
          <table class="perm-table">
            <thead>
              <tr>
                <th style="width:260px">페이지</th>
                <th>화면 표시</th>
                <th>추가</th>
                <th>수정</th>
                <th>삭제</th>
              </tr>
            </thead>
            <tbody id="permBody"></tbody>
          </table>
        </div>
      </div>
    </section>
  </div>
</div>

<script>
var base = '${pageContext.request.contextPath}';
var selEmpId = null;
var permData = {};  // { pageUrl: {canView,canAdd,canEdit,canDel} }

var PAGES = [
  { group:'모니터링',     url:'main/monitor',         name:'메인 모니터링' },
  { group:'모니터링',     url:'equip/monitor',        name:'통신 모니터링' },
  { group:'모니터링',     url:'equip/detail',         name:'설비 상세' },
  { group:'모니터링',     url:'work/list',            name:'작업 목록' },
  { group:'모니터링',     url:'work/now1',            name:'공정현황-1' },
  { group:'모니터링',     url:'work/now2',            name:'공정현황-2' },
  { group:'모니터링',     url:'trend',                name:'트렌드' },
  { group:'모니터링',     url:'alarm/history',        name:'알람 이력' },
  { group:'모니터링',     url:'alarm/ranking',        name:'알람 랭킹' },
  { group:'설비보존관리', url:'calib/status',         name:'정기보전' },
  { group:'설비보존관리', url:'inspect/daily',        name:'일상점검일지' },
  { group:'설비보존관리', url:'auxiliary/inspection', name:'부대설비 점검표' },
  { group:'설비보존관리', url:'spare/parts',          name:'스페어파트' },
  { group:'설비보존관리', url:'facility/backup',      name:'BACKUP-DATA' },
  { group:'설비보존관리', url:'consumable/ledger',    name:'소모재 관리대장' },
  { group:'품질관리',     url:'inspect/fproof',       name:'F/PROOF SAVE' },
  { group:'품질관리',     url:'inspect/fprooflist',   name:'F/PROOF LIST' },
  { group:'기준정보',     url:'user/manage',          name:'사용자 관리' },
  { group:'기준정보',     url:'user/permission',      name:'권한 부여' }
];

function esc(s){ return String(s||'').replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;'); }

/* 사용자 목록 로드 */
fetch(base+'/emp/list')
  .then(function(r){ return r.json(); })
  .then(function(d){
    if(!d.success || !d.data){ document.getElementById('userList').innerHTML='<div class="pm-empty">불러오지 못했습니다.</div>'; return; }
    var html='';
    d.data.forEach(function(emp){
      html += '<div class="user-item" id="u_'+emp.emp_id+'" onclick="selectUser('+emp.emp_id+',\''+esc(emp.emp_name)+'\')">'
            + '<div class="user-nm">'+esc(emp.emp_name)+'</div>'
            + (emp.dept_name ? '<div class="user-dp">'+esc(emp.dept_name)+'</div>' : '')
            + '</div>';
    });
    document.getElementById('userList').innerHTML = html || '<div class="pm-empty">사용자 없음</div>';
    document.getElementById('userCnt').textContent = d.data.length ? d.data.length + '명' : '';
  })
  .catch(function(){ document.getElementById('userList').innerHTML='<div class="pm-empty">불러오지 못했습니다.</div>'; });

function showPerm(){
  document.getElementById('noSel').style.display = 'none';
  document.getElementById('permArea').style.display = 'flex';
}

function selectUser(empId, name) {
  selEmpId = empId;
  document.querySelectorAll('.user-item').forEach(function(el){ el.classList.remove('active'); });
  var el = document.getElementById('u_'+empId);
  if(el) el.classList.add('active');
  var _st = document.getElementById('subTitle'); if (_st) _st.textContent = name + ' 님 권한 설정';
  document.getElementById('permTitle').textContent = name + ' 권한';

  fetch(base+'/perm/list?empId='+empId)
    .then(function(r){ return r.json(); })
    .then(function(data){
      var list = Array.isArray(data) ? data : [];
      permData = {};
      list.forEach(function(p){ permData[p.pageUrl] = p; });
      renderPermTable();
      showPerm();
    })
    .catch(function(){ renderPermTable(); showPerm(); });
}

function chk(url, col, on){
  return '<td><label class="pm-chk"><input type="checkbox" data-url="'+url+'" data-col="'+col+'"'+(on?' checked':'')+'><span></span></label></td>';
}

function renderPermTable() {
  var html = '', lastGroup = '';
  PAGES.forEach(function(page){
    var p = permData[page.url] || {};
    if(page.group !== lastGroup){
      lastGroup = page.group;
      html += '<tr class="pm-grp"><td colspan="5">'+esc(page.group)+'</td></tr>';
    }
    html += '<tr class="pm-row">'
          + '<td><div class="page-name">'+esc(page.name)+'</div>'
          + '<div class="page-url">/main_1/'+page.url+'</div></td>'
          + chk(page.url, 'canView', p.canView !== 'N')
          + chk(page.url, 'canAdd',  p.canAdd  !== 'N')
          + chk(page.url, 'canEdit', p.canEdit !== 'N')
          + chk(page.url, 'canDel',  p.canDel  !== 'N')
          + '</tr>';
  });
  document.getElementById('permBody').innerHTML = html;
}

function collectPerms() {
  var result = [];
  PAGES.forEach(function(page){
    var getVal = function(col){
      var el = document.querySelector('input[data-url="'+page.url+'"][data-col="'+col+'"]');
      return el && el.checked ? 'Y' : 'N';
    };
    result.push({ pageUrl:page.url, canView:getVal('canView'), canAdd:getVal('canAdd'), canEdit:getVal('canEdit'), canDel:getVal('canDel') });
  });
  return result;
}

function colAllow(col){ document.querySelectorAll('input[data-col="'+col+'"]').forEach(function(el){ el.checked=true; }); }
function colDeny(col) { document.querySelectorAll('input[data-col="'+col+'"]').forEach(function(el){ el.checked=false; }); }
function allAllow()   { ['canView','canAdd','canEdit','canDel'].forEach(colAllow); }
function allDeny()    { ['canView','canAdd','canEdit','canDel'].forEach(colDeny); }

function savePerms() {
  if(!selEmpId){ alert('사용자를 선택하세요'); return; }
  fetch(base+'/perm/save', {
    method:'POST',
    headers:{'Content-Type':'application/json'},
    body: JSON.stringify({ empId: selEmpId, perms: collectPerms() })
  })
  .then(function(r){ return r.json(); })
  .then(function(d){
    if(d.success){ alert('저장되었습니다.'); }
    else { alert(d.error||'저장 실패'); }
  })
  .catch(function(){ alert('저장 실패'); });
}
</script>
</body>
</html>
