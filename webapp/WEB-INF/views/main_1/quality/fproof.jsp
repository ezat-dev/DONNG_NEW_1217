<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common_style.jsp" %>
<style>/* 무채색 통일 — 이 화면의 강조색(파랑)을 진회색으로, 바깥 바탕을 공통 회색으로 */
:root{--primary:#343b45;--primary-d:#1d2530;--primary-l:#f1f3f5;--primary-m:#c7cdd4}
html,body{background:#f3f4f6}</style>
<style>
/* ══ F/PROOF SAVE ══
   알람 이력(YM 프론트 스타일)과 같은 틀 — 위 한 줄 제목 · 표 하나(머리 #e9edf1, 행 40px, 세로 구분선).
   글씨는 색 없이(먹색 · 회색과 굵기). 좌: 등록 가능 태그 → 우: F/PROOF 지정 알람 (행을 누르면 반대편으로 이동) */
.fp-page {
  --ink: #1d2733; --sub: #4d5966; --faint: #5a6572; --rule: #c7cdd4; --line: #d9dee3;
  --lift: 0 1px 2px rgba(20, 28, 38, .06), 0 2px 6px rgba(20, 28, 38, .04);
  height: 100vh; display: flex; flex-direction: column;
  padding: 20px 24px 24px; overflow: hidden;
  background: #f3f4f6; color: var(--ink); font-variant-numeric: tabular-nums;
}
.fp-page *, .fp-page *::before, .fp-page *::after { box-sizing: border-box; }

/* 위 한 줄 */
.fp-top { flex-shrink: 0; display: flex; align-items: center; gap: 14px; }
.fp-top.tb-card { padding: 10px 12px; }
.fp-title { margin: 0; font-size: 18px; font-weight: 700; letter-spacing: .02em; white-space: nowrap; }
.fp-equip-wrap { margin-left: auto; display: flex; align-items: center; gap: 8px; }
.fp-equip-label { font-size: 12px; color: var(--faint); }
.fp-equip-select {
  height: 32px; min-width: 140px; padding: 0 10px; border: 1px solid var(--rule); border-radius: 2px;
  background: #fff; color: var(--ink); font-family: inherit; font-size: 13px; outline: none; cursor: pointer;
}
.fp-equip-select:focus { border-color: var(--ink); }

/* 표 두 개 */
.fp-panels { flex: 1; min-height: 0; display: flex; gap: 12px; }
.fp-panel {
  flex: 1; min-width: 0; display: flex; flex-direction: column; overflow: hidden;
  border: 1px solid var(--rule); border-radius: 2px; background: #fff; box-shadow: var(--lift);
}
.fp-panel-hd {
  flex-shrink: 0; display: flex; align-items: center; justify-content: space-between;
  height: 36px; padding: 0 12px; border-bottom: 1px solid #b3bcc6; background: #e9edf1;
}
.fp-panel-title { font-size: 13px; font-weight: 600; color: var(--ink); }
.fp-badge { font-size: 12px; color: var(--sub); font-weight: 500; }

.fp-thead, .fp-item { display: grid; align-items: stretch; }
.fp-panel-left  .fp-thead, .fp-panel-left  .fp-item { grid-template-columns: 76px 140px 64px minmax(0, 1fr) 32px; }
.fp-panel-right .fp-thead, .fp-panel-right .fp-item { grid-template-columns: 32px 76px 140px 64px minmax(0, 1fr); }
.fp-thead { flex-shrink: 0; height: 30px; border-bottom: 1px solid var(--line); background: #f5f7f9; }
.fp-thead > span { display: block; padding: 0 10px; line-height: 30px; font-size: 12px; font-weight: 500; color: var(--faint); white-space: nowrap; }
.fp-thead > span + span, .fp-item > * + * { border-left: 1px solid var(--line); }

.fp-list { flex: 1; min-height: 0; overflow-y: auto; overscroll-behavior: contain; scrollbar-width: thin; scrollbar-color: #c3c9d0 transparent; }

/* 행 */
.fp-item {
  height: 40px; border-bottom: 1px solid var(--line); font-size: 13px; color: var(--sub);
  cursor: pointer; user-select: none; background: #fff;
}
.fp-item > * { display: block; min-width: 0; padding: 0 10px; line-height: 40px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
.fp-item:hover { background: #f7f8fa; }
.fp-seq { font-weight: 600; color: var(--ink); text-align: center; }
.fp-item-name { color: var(--sub); }
.fp-item-msg { color: var(--ink); }
.fp-arrow { padding: 0 !important; text-align: center; color: var(--faint); font-size: 15px; font-weight: 600; }
.fp-item:hover .fp-arrow { color: var(--ink); }

/* 등급 — 색 없이 굵기로 */
.fp-lv { text-align: center; font-size: 12px; font-weight: 400; color: var(--faint); }
.lv-3 { font-weight: 700; color: var(--ink); }
.lv-2 { font-weight: 600; color: var(--ink); }
.lv-1 { font-weight: 400; color: var(--faint); }

/* 방금 지정한 항목 */
.fp-item-new .fp-item-msg { font-weight: 600; }
.fp-save-tag {
  margin-left: 8px; padding: 0 6px; border: 1px solid var(--rule); border-radius: 2px;
  font-size: 12px; font-weight: 700; color: var(--ink); background: #f1f3f5;
}

/* 이동 애니메이션 */
@keyframes toRight { 0% { transform: translateX(0); opacity: 1; } 100% { transform: translateX(48px); opacity: 0; } }
@keyframes toLeft { 0% { transform: translateX(0); opacity: 1; } 100% { transform: translateX(-48px); opacity: 0; } }
@keyframes fadeSlideIn { 0% { transform: translateX(-16px); opacity: 0; } 100% { transform: translateX(0); opacity: 1; } }
@keyframes fadeSlideInR { 0% { transform: translateX(16px); opacity: 0; } 100% { transform: translateX(0); opacity: 1; } }
.fp-item.anim-out-r { animation: toRight .18s ease forwards; pointer-events: none; }
.fp-item.anim-out-l { animation: toLeft  .18s ease forwards; pointer-events: none; }
.fp-item.anim-in-r  { animation: fadeSlideIn  .2s ease both; }
.fp-item.anim-in-l  { animation: fadeSlideInR .2s ease both; }
@media (prefers-reduced-motion: reduce) {
  .fp-item.anim-out-r, .fp-item.anim-out-l, .fp-item.anim-in-r, .fp-item.anim-in-l { animation-duration: .01s; }
}

.fp-empty { display: grid; place-items: center; height: 100%; min-height: 80px; font-size: 13px; color: var(--faint); pointer-events: none; }
.fp-empty-txt { font-size: 13px; }

/* 가운데 화살표 */
.fp-mid { display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 6px; flex-shrink: 0; width: 20px; color: #5a6572; }
.fp-mid-arrow { font-size: 20px; line-height: 1; }

@media (max-height: 820px) {
  .fp-item { height: 34px; }
  .fp-item > * { line-height: 34px; }
}
</style>

<body>
<div class="page-wrap fp-page">

  <header class="fp-top tb-card">
    <h2 class="fp-title">F/PROOF SAVE</h2>
    <span class="tb-divider"></span>
    <div class="fp-equip-wrap">
      <label class="fp-equip-label" for="equipSelect">설비</label>
      <select class="fp-equip-select" id="equipSelect" onchange="loadList(this.value)">
        <option value="dongwoo_01">침탄 1호기</option>
        <option value="dongwoo_02">침탄 2호기</option>
        <option value="dongwoo_03">침탄 3호기</option>
        <option value="dongwoo_04">침탄 4호기</option>
        <option value="dongwoo_05">침탄 5호기</option>
        <option value="dongwoo_06">침탄 6호기</option>
        <option value="dongwoo_07">침탄 7호기</option>
        <option value="dongwoo_08">침탄 8호기</option>
        <option value="dongwoo_09">침탄 9호기</option>
        <option value="dongwoo_10">침탄 10호기</option>
        <option value="dongwoo_11">침탄 11호기</option>
        <option value="dongwoo_12">침탄 12호기</option>
      </select>
    </div>
  </header>

  <div class="fp-panels">

    <!-- 좌측: 미지정 태그 -->
    <section class="fp-panel fp-panel-left">
      <div class="fp-panel-hd">
        <span class="fp-panel-title" id="availPanelTitle">1호기 등록 가능 알람 태그</span>
        <span class="fp-badge badge-avail" id="availBadge">0건</span>
      </div>
      <div class="fp-thead"><span>태그</span><span>태그명</span><span>등급</span><span>알람 내용</span><span></span></div>
      <div class="fp-list" id="availList">
        <div class="fp-empty"><div class="fp-empty-txt">불러오는 중…</div></div>
      </div>
    </section>

    <!-- 중앙 화살표 -->
    <div class="fp-mid">
      <div class="fp-mid-arrow">›</div>
    </div>

    <!-- 우측: 지정된 태그 -->
    <section class="fp-panel fp-panel-right">
      <div class="fp-panel-hd">
        <span class="fp-panel-title">F/PROOF 지정 알람</span>
        <span class="fp-badge badge-sel" id="selBadge">0건</span>
      </div>
      <div class="fp-thead"><span></span><span>태그</span><span>태그명</span><span>등급</span><span>알람 내용</span></div>
      <div class="fp-list" id="selList">
        <div class="fp-empty"><div class="fp-empty-txt">지정된 알람이 없습니다</div></div>
      </div>
    </section>

  </div>
</div>

<script>
var ROOT       = '<%=request.getContextPath()%>';
var curPlc     = 'dongwoo_01';
var newlyAdded = {};

/* ─── 목록 로드 ─── */
function loadList(plcId) {
  curPlc = plcId;
  newlyAdded = {};
  var num = parseInt(plcId.replace('dongwoo_', ''), 10);
  document.getElementById('availPanelTitle').textContent = num + '호기 등록 가능 알람 태그';
  setLoading();
  fetch(ROOT + '/fproof/list?plcId=' + encodeURIComponent(plcId))
    .then(function(r) { return r.json(); })
    .then(function(res) {
      var selSet = {};
      (res.selected || []).forEach(function(id) { selSet[id] = true; });
      var avail = [], sel = [];
      (res.all || []).forEach(function(t) {
        selSet[t.tagId] ? sel.push(t) : avail.push(t);
      });
      renderList('availList', avail, 'right');
      renderList('selList',   sel,   'left');
      updateBadges(avail.length, sel.length);
    })
    .catch(function() { setError(); });
}

/* ─── 리스트 렌더링 ─── */
function renderList(listId, tags, dir) {
  var el = document.getElementById(listId);
  if (!tags.length) {
    el.innerHTML = emptyHtml(dir);
    return;
  }
  el.innerHTML = '';
  tags.forEach(function(t) { el.appendChild(buildItem(t, dir)); });
}

function buildItem(t, dir) {
  var div = document.createElement('div');
  div.className = 'fp-item';
  div.dataset.tagId = t.tagId;
  var lvText = t.level === 3 ? 'ERROR' : t.level === 2 ? 'WARN' : 'INFO';
  var arrow  = '<span class="fp-arrow">' + (dir === 'right' ? '›' : '‹') + '</span>';
  var isNew  = (dir === 'left') && newlyAdded[t.tagId];
  if (isNew) div.classList.add('fp-item-new');
  div.innerHTML =
    (dir === 'right' ? '' : arrow) +
    '<span class="fp-seq">' + esc(t.tagId) + '</span>' +
    '<span class="fp-item-name" title="' + esc(t.tagName) + '">' + esc(t.tagName) + '</span>' +
    '<span class="fp-lv lv-' + t.level + '">' + lvText + '</span>' +
    '<span class="fp-item-msg" title="' + esc(t.alarmMsg) + '">' + esc(t.alarmMsg) +
      (isNew ? '<span class="fp-save-tag">SAVE</span>' : '') + '</span>' +
    (dir === 'right' ? arrow : '');
  div.addEventListener('click', function() {
    dir === 'right' ? moveToSel(t, div) : moveToAvail(t, div);
  });
  return div;
}

/* ─── 좌→우 (지정) ─── */
function moveToSel(tag, el) {
  el.classList.add('anim-out-r');
  newlyAdded[tag.tagId] = true;
  post('/fproof/select', { tagId: tag.tagId, plcId: curPlc });
  el.addEventListener('animationend', function() {
    el.remove();
    appendItem('selList',   tag, 'left',  'anim-in-r');
    removeItem('availList', tag.tagId);
    updateBadges(
      document.getElementById('availList').querySelectorAll('.fp-item').length,
      document.getElementById('selList').querySelectorAll('.fp-item').length
    );
  }, { once: true });
}

/* ─── 우→좌 (해제) ─── */
function moveToAvail(tag, el) {
  el.style.transition = 'opacity .12s ease';
  el.style.opacity    = '0';
  el.style.pointerEvents = 'none';
  delete newlyAdded[tag.tagId];
  post('/fproof/deselect', { tagId: tag.tagId, plcId: curPlc });
  setTimeout(function() {
    el.remove();
    var selEl = document.getElementById('selList');
    if (!selEl.querySelectorAll('.fp-item').length) {
      selEl.innerHTML = emptyHtml('left');
    }
    appendItem('availList', tag, 'right', 'anim-in-l');
    updateBadges(
      document.getElementById('availList').querySelectorAll('.fp-item').length,
      document.getElementById('selList').querySelectorAll('.fp-item').length
    );
  }, 130);
}

/* ─── 헬퍼 ─── */
function appendItem(listId, tag, dir, animCls) {
  var el   = document.getElementById(listId);
  var item = buildItem(tag, dir);
  item.classList.add(animCls);
  // 빈 상태 제거
  var empty = el.querySelector('.fp-empty');
  if (empty) empty.remove();
  el.appendChild(item);
}

function removeItem(listId, tagId) {
  var el = document.getElementById(listId);
  if (!el.querySelectorAll('.fp-item').length) {
    // 이미 비어있으면 empty 표시
    var dir = listId === 'availList' ? 'right' : 'left';
    el.innerHTML = emptyHtml(dir);
  }
}

function updateBadges(availCnt, selCnt) {
  document.getElementById('availBadge').textContent = availCnt + '건';
  document.getElementById('selBadge').textContent   = selCnt   + '건';
}

function emptyHtml(dir) {
  var txt  = dir === 'right' ? '등록 가능한 태그가 없습니다' : '지정된 알람이 없습니다';
  return '<div class="fp-empty"><div class="fp-empty-txt">' + txt + '</div></div>';
}

function setLoading() {
  document.getElementById('availList').innerHTML = '<div class="fp-empty"><div class="fp-empty-txt">불러오는 중…</div></div>';
  document.getElementById('selList').innerHTML   = '<div class="fp-empty"><div class="fp-empty-txt">불러오는 중…</div></div>';
}

function setError() {
  document.getElementById('availList').innerHTML = '<div class="fp-empty"><div class="fp-empty-txt">로드 실패</div></div>';
  document.getElementById('selList').innerHTML   = '<div class="fp-empty"><div class="fp-empty-txt">로드 실패</div></div>';
}

function post(url, data) {
  fetch(ROOT + url, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(data)
  }).catch(function(e) { console.warn('fproof post error', e); });
}

function esc(s) {
  return String(s || '')
    .replace(/&/g,'&amp;').replace(/</g,'&lt;')
    .replace(/>/g,'&gt;').replace(/"/g,'&quot;');
}

/* ─── 초기 로드 ─── */
loadList('dongwoo_01');
</script>
</body>
</html>
