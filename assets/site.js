function detectOs(ua, platform, touchPoints) {
  if (/iphone|ipad|ipod|android/i.test(ua))
    return "other";
  if (/^mac/i.test(platform) && touchPoints > 1)
    return "other";
  if (/^win/i.test(platform) || /windows/i.test(ua))
    return "win";
  if (/^mac/i.test(platform) || /mac os x/i.test(ua))
    return "mac";
  return "other";
}
(function () {
  var root = document.documentElement;
  var saved = null;
  try { saved = localStorage.getItem('heykit-lang'); } catch (e) {}
  if (!root.hasAttribute('data-static-lang')) {
    root.lang = saved === 'vi' || saved === 'en' ? saved : /^vi/i.test(navigator.language || '') ? 'vi' : 'en';
  }
  root.setAttribute('data-os', detectOs(navigator.userAgent, navigator.platform || '', navigator.maxTouchPoints || 0));
  document.addEventListener('DOMContentLoaded', function () {
    document.querySelectorAll('[data-set]').forEach(function (b) {
      b.addEventListener('click', function () {
        var l = b.getAttribute('data-set');
        try { localStorage.setItem('heykit-lang', l); } catch (e) {}
        if (!root.hasAttribute('data-static-lang')) root.lang = l;
      });
    });
  });
})();
