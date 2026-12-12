// Publication entries: Abstract / Cite dropdowns, Citation/BibTeX tabs, copy button.
(function () {
  var root = document.getElementById('pubs');
  if (!root) return;

  // Click a figure to enlarge it; click anywhere or press Esc to close.
  function closeBox() { var b = document.querySelector('.pub-lightbox'); if (b) b.remove(); }
  document.addEventListener('keydown', function (e) { if (e.key === 'Escape') closeBox(); });

  root.addEventListener('click', function (e) {
    var fig = e.target.closest('a.pub-fig');
    if (fig) {
      e.preventDefault();
      var img = fig.querySelector('img');
      var box = document.createElement('div');
      box.className = 'pub-lightbox';
      box.innerHTML = '<img><p></p>';
      box.querySelector('img').src = fig.href;
      box.querySelector('img').alt = img.alt;
      box.querySelector('p').textContent = img.alt;
      box.addEventListener('click', closeBox);
      document.body.appendChild(box);
      return;
    }
    var btn = e.target.closest('button.pub-btn');
    if (btn) {
      var pub = btn.closest('.pub');
      var panel = document.getElementById(btn.dataset.target);
      var open = panel.hasAttribute('hidden');           // will it open?
      pub.querySelectorAll('.pub-panel').forEach(function (p) { p.hidden = true; });
      pub.querySelectorAll('button.pub-btn').forEach(function (b) { b.setAttribute('aria-expanded', 'false'); });
      if (open) { panel.hidden = false; btn.setAttribute('aria-expanded', 'true'); }
      return;
    }

    var tab = e.target.closest('.pub-tab');
    if (tab) {
      var box = tab.closest('.pub-cite');
      box.querySelectorAll('.pub-tab').forEach(function (t) { t.classList.toggle('active', t === tab); });
      box.querySelectorAll('.pub-pane').forEach(function (p) { p.classList.toggle('active', p.dataset.pane === tab.dataset.pane); });
      box.querySelector('.pub-copy span').textContent = tab.dataset.pane === 'cit' ? 'Copy citation' : 'Copy BibTeX';
      return;
    }

    var copy = e.target.closest('.pub-copy');
    if (copy) {
      var text = copy.closest('.pub-cite').querySelector('.pub-pane.active pre').textContent;
      var label = copy.querySelector('span');
      var done = function () {
        var old = label.textContent;
        label.textContent = 'Copied!';
        setTimeout(function () { label.textContent = old; }, 1500);
      };
      if (navigator.clipboard && window.isSecureContext) {
        navigator.clipboard.writeText(text).then(done);
      } else {                                           // fallback for plain http
        var ta = document.createElement('textarea');
        ta.value = text; document.body.appendChild(ta); ta.select();
        document.execCommand('copy'); document.body.removeChild(ta); done();
      }
    }
  });
})();
