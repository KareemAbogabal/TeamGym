(() => {
  const installButton = document.getElementById('mobile-app-install');
  const installStatus = document.getElementById('mobile-app-install-status');
  const appConfig = document.body.dataset;
  const isMobileAppDevice = document.body.classList.contains('mobile-app-device');
  const workoutSessionsKey = 'teamGymMobileWorkoutSessions';
  let deferredInstallPrompt = null;
  let activeWorkoutSessionId = null;
  let logoutSent = false;
  let pendingNavigation = false;

  function isStandalone() {
    return window.matchMedia('(display-mode: standalone)').matches || window.navigator.standalone === true;
  }

  function notify(message) {
    if (window.TeamGymNotify) {
      window.TeamGymNotify({ type: 'error', message });
    } else {
      console.error(message);
    }
  }

  function readWorkoutSessions() {
    try {
      const saved = window.localStorage.getItem(workoutSessionsKey);
      const sessions = saved ? JSON.parse(saved) : [];
      if (!Array.isArray(sessions)) throw new Error('Stored workout sessions are not an array.');
      return sessions;
    } catch (error) {
      console.error('Unable to read local workout sessions.', error);
      return null;
    }
  }

  function writeWorkoutSessions(sessions) {
    try {
      window.localStorage.setItem(workoutSessionsKey, JSON.stringify(sessions.slice(-100)));
      return true;
    } catch (error) {
      console.error('Unable to save the local workout session.', error);
      notify('workout-session-local-save-failed');
      return false;
    }
  }

  function finishActiveWorkout(status) {
    if (!activeWorkoutSessionId) return;
    const sessions = readWorkoutSessions();
    if (!sessions) return;
    const session = sessions.find((item) => item.id === activeWorkoutSessionId);
    if (session) {
      session.endedAt = new Date().toISOString();
      session.status = status;
      writeWorkoutSessions(sessions);
    }
    activeWorkoutSessionId = null;
  }

  function startWorkoutSession(event) {
    finishActiveWorkout('interrupted');
    const sessions = readWorkoutSessions();
    if (!sessions) return;

    const id = window.crypto && typeof window.crypto.randomUUID === 'function'
      ? window.crypto.randomUUID()
      : `${Date.now()}-${Math.random().toString(36).slice(2)}`;
    sessions.push({
      id,
      exerciseName: event.detail && event.detail.exerciseName ? event.detail.exerciseName : '',
      startedAt: new Date().toISOString(),
      status: 'in_progress',
    });

    if (writeWorkoutSessions(sessions)) activeWorkoutSessionId = id;
  }

  function installApp() {
    if (!isMobileAppDevice) {
      if (installStatus) installStatus.textContent = window.mobileAppInstallMessages.desktop;
      return;
    }

    if (deferredInstallPrompt) {
      deferredInstallPrompt.prompt();
      deferredInstallPrompt.userChoice.then(() => {
        deferredInstallPrompt = null;
      }).catch((error) => {
        console.error('The app install prompt could not be completed.', error);
      });
      return;
    }

    if (!installStatus) return;
    const isIos = /iPhone|iPad|iPod/i.test(navigator.userAgent);
    installStatus.textContent = isIos
      ? window.mobileAppInstallMessages.ios
      : window.mobileAppInstallMessages.browser;
  }

  function markInstalled() {
    if (!installButton) return;
    installButton.disabled = true;
    if (installButton.classList.contains('mobile-app-topbar-install')) {
      installButton.innerHTML = '<span class="material-symbols-outlined" aria-hidden="true">check</span>';
      installButton.setAttribute('aria-label', window.mobileAppInstallMessages.installed);
      installButton.title = window.mobileAppInstallMessages.installed;
      return;
    }
    installButton.textContent = window.mobileAppInstallMessages.installed;
  }

  function initializeAppPreview() {
    const preview = document.querySelector('.mobile-app-preview');
    if (!preview) return;

    const tabButtons = Array.from(preview.querySelectorAll('[data-preview-tab]'));
    const panels = Array.from(preview.querySelectorAll('[data-preview-panel]'));
    tabButtons.forEach((button) => {
      button.addEventListener('click', () => {
        const selectedTab = button.dataset.previewTab;
        tabButtons.forEach((tab) => {
          const isActive = tab === button;
          tab.classList.toggle('is-active', isActive);
          if (isActive) tab.setAttribute('aria-current', 'page');
          else tab.removeAttribute('aria-current');
        });
        panels.forEach((panel) => {
          panel.hidden = panel.dataset.previewPanel !== selectedTab;
        });
      });
    });

    const workoutButton = preview.querySelector('[data-preview-workout-toggle]');
    const timer = preview.querySelector('[data-preview-timer]');
    const workoutCard = preview.querySelector('.mobile-app-preview-workout');
    const status = preview.querySelector('[data-preview-status]');
    if (!workoutButton || !timer || !workoutCard || !status) return;

    let elapsedSeconds = 0;
    let running = false;
    let intervalId = null;

    workoutButton.addEventListener('click', () => {
      if (running) {
        running = false;
        window.clearInterval(intervalId);
        intervalId = null;
        workoutButton.textContent = workoutButton.dataset.labelResume;
        workoutButton.setAttribute('aria-pressed', 'false');
        workoutCard.classList.remove('is-running');
        status.textContent = window.mobileAppPreviewMessages.paused;
        return;
      }

      running = true;
      workoutButton.textContent = workoutButton.dataset.labelPause;
      workoutButton.setAttribute('aria-pressed', 'true');
      workoutCard.classList.add('is-running');
      status.textContent = window.mobileAppPreviewMessages.running;
      intervalId = window.setInterval(() => {
        elapsedSeconds += 1;
        const minutes = String(Math.floor(elapsedSeconds / 60)).padStart(2, '0');
        const seconds = String(elapsedSeconds % 60).padStart(2, '0');
        timer.textContent = `${minutes}:${seconds}`;
      }, 1000);
    });
  }

  function attemptLogoutOnHide() {
    if (!appConfig.mobileAppLogoutUrl || pendingNavigation || logoutSent) return;
    logoutSent = true;
    finishActiveWorkout('interrupted');
    const tokenElement = document.querySelector('meta[name="csrf-token"]');
    const token = tokenElement ? tokenElement.content : '';
    const body = new URLSearchParams({ _token: token });
    let queued = false;

    if (navigator.sendBeacon) {
      queued = navigator.sendBeacon(
        appConfig.mobileAppLogoutUrl,
        new Blob([body.toString()], { type: 'application/x-www-form-urlencoded;charset=UTF-8' })
      );
    }

    if (!queued) {
      fetch(appConfig.mobileAppLogoutUrl, {
        method: 'POST',
        credentials: 'same-origin',
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8',
          'X-CSRF-TOKEN': token,
        },
        body,
        keepalive: true,
      }).catch((error) => console.error('Automatic mobile app logout failed.', error));
    }

    try {
      window.sessionStorage.setItem('teamGymMobileLoggedOutOnHide', '1');
    } catch (error) {
      console.error('Unable to save the mobile logout state.', error);
    }
  }

  function redirectAfterBackgroundLogout() {
    if (!appConfig.mobileAppLoginUrl) return;
    try {
      if (window.sessionStorage.getItem('teamGymMobileLoggedOutOnHide') !== '1') return;
      window.sessionStorage.removeItem('teamGymMobileLoggedOutOnHide');
      window.location.replace(appConfig.mobileAppLoginUrl);
    } catch (error) {
      console.error('Unable to restore the mobile login state.', error);
    }
  }

  if (isMobileAppDevice && 'serviceWorker' in navigator) {
    navigator.serviceWorker.register('/service-worker.js')
      .catch((error) => console.error('The mobile app service worker could not be registered.', error));
  }

  initializeAppPreview();

  if (installButton) {
    if (isMobileAppDevice && isStandalone()) {
      markInstalled();
    } else {
      installButton.addEventListener('click', installApp);
    }
  }

  window.addEventListener('beforeinstallprompt', (event) => {
    if (!isMobileAppDevice) return;
    event.preventDefault();
    deferredInstallPrompt = event;
  });

  window.addEventListener('appinstalled', () => {
    if (!isMobileAppDevice) return;
    deferredInstallPrompt = null;
    markInstalled();
    if (installStatus) installStatus.textContent = '';
  });

  window.addEventListener('workouttimer:started', startWorkoutSession);
  window.addEventListener('workouttimer:completed', () => finishActiveWorkout('completed'));
  window.addEventListener('workouttimer:cancelled', () => finishActiveWorkout('cancelled'));

  document.addEventListener('click', (event) => {
    const link = event.target.closest('a[href]');
    if (!link || link.target === '_blank' || event.metaKey || event.ctrlKey || event.shiftKey || event.altKey) return;
    const destination = new URL(link.href, window.location.href);
    if (destination.origin === window.location.origin && destination.href !== window.location.href) {
      pendingNavigation = true;
    }
  }, true);

  document.addEventListener('submit', () => {
    pendingNavigation = true;
  }, true);

  document.addEventListener('visibilitychange', () => {
    if (document.visibilityState === 'hidden') attemptLogoutOnHide();
    else redirectAfterBackgroundLogout();
  });

  window.addEventListener('pagehide', () => {
    if (pendingNavigation) {
      finishActiveWorkout('interrupted');
      return;
    }
    attemptLogoutOnHide();
  });
  window.addEventListener('pageshow', redirectAfterBackgroundLogout);
})();
