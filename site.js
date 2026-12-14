(function () {
  const root = document.documentElement;
  const toggle = document.getElementById('themeToggle');
  const saved = localStorage.getItem('essay-theme');
  if (saved === 'dark' || saved === 'light') {
    root.setAttribute('data-theme', saved);
  }

  function currentTheme() {
    const attr = root.getAttribute('data-theme');
    if (attr) return attr;
    return window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light';
  }

  function syncButton() {
    if (!toggle) return;
    const mode = currentTheme();
    toggle.textContent = mode === 'dark' ? 'Light mode' : 'Dark mode';
  }

  syncButton();
  if (toggle) {
    toggle.addEventListener('click', function () {
      const next = currentTheme() === 'dark' ? 'light' : 'dark';
      root.setAttribute('data-theme', next);
      localStorage.setItem('essay-theme', next);
      syncButton();
    });
  }

  const progress = document.getElementById('progressBar');
  const sections = Array.from(document.querySelectorAll('article section[id]'));
  const tocLinks = Array.from(document.querySelectorAll('.toc ol a'));

  function onScroll() {
    if (progress) {
      const scrollTop = window.scrollY || document.documentElement.scrollTop;
      const maxScroll = document.documentElement.scrollHeight - window.innerHeight;
      const pct = maxScroll > 0 ? Math.min(100, Math.max(0, (scrollTop / maxScroll) * 100)) : 0;
      progress.style.width = pct + '%';
    }

    if (sections.length && tocLinks.length) {
      let activeId = sections[0].id;
      for (const sec of sections) {
        const rect = sec.getBoundingClientRect();
        if (rect.top <= 130) activeId = sec.id;
      }
      for (const link of tocLinks) {
        link.classList.toggle('active', link.getAttribute('href') === '#' + activeId);
      }
    }
  }

  window.addEventListener('scroll', onScroll, { passive: true });
  onScroll();
})();
