(function () {
  var norm = function (s) {
    return s.normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/đ/gi, 'd').toLowerCase();
  };
  var chooser = document.querySelector('[data-docs-chooser]');
  if (chooser) {
    var saved = null;
    try { saved = localStorage.getItem('heykit-lang'); } catch (e) {}
    var l = saved === 'vi' || saved === 'en' ? saved : /^vi/i.test(navigator.language || '') ? 'vi' : 'en';
    location.replace(l + '/');
    return;
  }
  var input = document.getElementById('doc-search');
  var list = document.getElementById('doc-results');
  if (!input || !list || !window.HK_INDEX) return;
  var none = list.getAttribute('data-none');
  var run = function () {
    var terms = norm(input.value).split(/\s+/).filter(Boolean);
    list.textContent = '';
    list.hidden = terms.length === 0;
    if (terms.length === 0) return;
    var hits = window.HK_INDEX.filter(function (r) {
      var hay = norm(r[0] + ' ' + r[1]);
      return terms.every(function (t) { return hay.indexOf(t) >= 0; });
    }).slice(0, 12);
    if (hits.length === 0) {
      var li = document.createElement('li');
      li.textContent = none;
      list.appendChild(li);
    }
    hits.forEach(function (r) {
      var li = document.createElement('li');
      var a = document.createElement('a');
      a.href = r[2];
      a.textContent = r[1] ? r[0] + ' / ' + r[1] : r[0];
      li.appendChild(a);
      list.appendChild(li);
    });
  };
  input.addEventListener('input', run);
  input.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') { input.value = ''; run(); }
  });
  document.addEventListener('keydown', function (e) {
    var t = e.target;
    var typing = t && (t.tagName === 'INPUT' || t.tagName === 'TEXTAREA');
    if (e.key === '/' && !typing) { e.preventDefault(); input.focus(); }
  });
})();
