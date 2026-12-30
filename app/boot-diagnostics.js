// Makes startup and login failures visible instead of silently swallowing them.
(() => {
  const status = () => document.getElementById('loginStatus');
  const show = (message) => {
    const el = status();
    if (!el) return;
    el.textContent = message;
    el.className = 'status error';
  };
  window.__INCHSTONES_APP_READY__ = false;
  window.addEventListener('error', (event) => {
    const target = event.target;
    if (target && target !== window && (target.tagName === 'SCRIPT' || target.tagName === 'LINK')) {
      show(`A required application file did not load (${target.src || target.href || target.tagName}). Reload the page. If it continues, send support this message.`);
      return;
    }
    if (event.message) show(`The application could not start: ${event.message}`);
  }, true);
  window.addEventListener('unhandledrejection', (event) => {
    const reason = event.reason;
    show(`The application encountered an unexpected error: ${reason?.message || String(reason || 'Unknown error')}`);
  });
  document.addEventListener('submit', (event) => {
    if (event.target?.id === 'loginForm' && !window.__INCHSTONES_APP_READY__) {
      event.preventDefault();
      show('The sign-in application did not finish loading, so your credentials were not submitted. Reload the page. If it continues, send support this message.');
    }
  }, true);
  window.setTimeout(() => {
    if (!window.__INCHSTONES_APP_READY__ && status()?.textContent === '') {
      show('Inchstones is taking too long to start. Your sign-in was not attempted. Check your connection and reload the page.');
    }
  }, 8000);
})();
