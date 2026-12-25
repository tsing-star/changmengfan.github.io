/* 主题切换、中英文切换与移动端导航 */
(function () {
  var root = document.documentElement;
  var THEME_KEY = 'cmf-theme';
  var LANG_KEY = 'cmf-lang';

  function setTheme(theme) {
    root.setAttribute('data-theme', theme);
    try { localStorage.setItem(THEME_KEY, theme); } catch (e) {}
  }
  function setLang(lang) {
    root.setAttribute('lang', lang === 'en' ? 'en' : 'zh-CN');
    var nodes = document.querySelectorAll('[data-en]');
    for (var i = 0; i < nodes.length; i++) {
      var el = nodes[i];
      if (el.dataset.zh === undefined) el.dataset.zh = el.textContent;
      el.textContent = lang === 'en' ? el.dataset.en : el.dataset.zh;
    }
    var btn = document.getElementById('lang-toggle');
    if (btn) btn.textContent = lang === 'en' ? '中' : 'EN';
    var brand = document.querySelector('[data-i18n-brand]');
    if (brand) brand.textContent = lang === 'en' ? 'Chang Mengfan' : '常梦凡';
    try { localStorage.setItem(LANG_KEY, lang); } catch (e) {}
  }

  var savedTheme = 'light';
  try { savedTheme = localStorage.getItem(THEME_KEY) || 'light'; } catch (e) {}
  setTheme(savedTheme);

  var savedLang = 'zh';
  try { savedLang = localStorage.getItem(LANG_KEY) || 'zh'; } catch (e) {}
  setLang(savedLang);

  var themeBtn = document.getElementById('theme-toggle');
  if (themeBtn) themeBtn.addEventListener('click', function () {
    setTheme(root.getAttribute('data-theme') === 'dark' ? 'light' : 'dark');
  });

  var langBtn = document.getElementById('lang-toggle');
  if (langBtn) langBtn.addEventListener('click', function () {
    setLang(root.getAttribute('lang') === 'en' ? 'zh' : 'en');
  });

  // 高亮当前栏目
  var path = window.location.pathname;
  var links = document.querySelectorAll('#site-nav a[data-key]');
  var active = '';
  for (var j = 0; j < links.length; j++) {
    var href = links[j].getAttribute('href');
    if (path === href || path.indexOf(href) === 0) { active = links[j].dataset.key; break; }
  }
  if (active) {
    for (var k = 0; k < links.length; k++) {
      if (links[k].dataset.key === active) links[k].classList.add('active');
    }
  }

  // 移动端菜单
  var menuBtn = document.getElementById('menu-toggle');
  var nav = document.getElementById('site-nav');
  if (menuBtn && nav) menuBtn.addEventListener('click', function () {
    nav.classList.toggle('open');
  });

  var yearEl = document.getElementById('year');
  if (yearEl) yearEl.textContent = String(new Date().getFullYear());
})();
