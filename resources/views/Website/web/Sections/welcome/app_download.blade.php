<section class="mobile-app-download-section" aria-label="{{ __('messages.mobile-app-download-title') }}">
  <x-web::header
    title="{{ __('messages.mobile-app-download-title') }}"
    paragraph="{{ __('messages.mobile-app-download-description') }}"
  />
  <div class="mobile-app-download-card">
    <div class="mobile-app-download-copy">
      <span class="mobile-app-download-eyebrow">{{ __('messages.mobile-app-download-eyebrow') }}</span>
      <div class="mobile-app-feature-list">
        <span>
          <span class="mobile-app-feature-icon">
            <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M4 9v6M7 7v10M17 7v10M20 9v6M7 12h10" /></svg>
          </span>
          {{ __('messages.class-schedule') }}
        </span>
        <span>
          <span class="mobile-app-feature-icon">
            <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><rect x="3.5" y="5" width="17" height="14" rx="2" /><path d="M6.5 12h3l2-4 3.2 8 1.7-4h1.1" /></svg>
          </span>
          {{ __('messages.health-tracking') }}
        </span>
        <span>
          <span class="mobile-app-feature-icon">
            <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M12 22c4.2 0 7-2.7 7-6.4 0-3.1-1.6-5.3-4.3-8.1.1 2.2-.8 3.2-1.8 3.8C12.8 7.7 10.7 4.9 7 3c.4 3.8-2 5.2-2 9.5 0 5.5 2.9 9.5 7 9.5Z" /><path d="M12 22c-1.8-1-2.8-2.4-2.8-4.1 0-1.6.9-2.7 2.5-4.2.4 1.4 1.3 2 2.2 2.6.9 1.1.9 2.4.3 3.6-.4.8-1.1 1.5-2.2 2.1Z" /></svg>
          </span>
          {{ __('messages.meter') }}
        </span>
        <span>
          <span class="mobile-app-feature-icon">
            <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><rect x="3" y="3" width="8" height="8" rx="1.5" /><rect x="13" y="3" width="8" height="5" rx="1.5" /><rect x="13" y="10" width="8" height="11" rx="1.5" /><rect x="3" y="13" width="8" height="8" rx="1.5" /></svg>
          </span>
          {{ __('messages.dashboard') }}
        </span>
        <span>
          <span class="mobile-app-feature-icon">
            <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M4 6h16M4 12h16M4 18h16" /><circle cx="9" cy="6" r="2" /><circle cx="15" cy="12" r="2" /><circle cx="7" cy="18" r="2" /></svg>
          </span>
          {{ __('messages.settings') }}
        </span>
      </div>
      <button class="mobile-app-install-button" id="mobile-app-install" type="button">
        <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M12 3v11m0 0 4-4m-4 4-4-4" /><path d="M5 16v4h14v-4" /></svg>
        {{ __('messages.mobile-app-install') }}
      </button>
      <p class="mobile-app-install-status" id="mobile-app-install-status" aria-live="polite"></p>
      <p class="mobile-app-install-hint">{{ __('messages.mobile-app-install-hint') }}</p>
    </div>
    <div class="mobile-app-preview" role="region" aria-label="{{ __('messages.mobile-app-preview-label') }}">
      <div class="mobile-app-preview-phone">
        <div class="mobile-app-phone-speaker"></div>
        <div class="mobile-app-phone-screen">
          <div class="mobile-app-preview-statusbar">
            <span>9:41</span>
            <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M4 18h2v2H4zm4-4h2v6H8zm4-4h2v10h-2zm4-4h2v14h-2z" fill="currentColor" stroke="none" /></svg>
            <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M3 9a14 14 0 0 1 18 0M6.5 12.5a8.5 8.5 0 0 1 11 0M10 16a3.2 3.2 0 0 1 4 0" /><path d="M12 19h.01" /></svg>
            <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><rect x="3" y="6.5" width="17" height="11" rx="2" /><path d="M21 10v4" /><path d="M6 9.5h11v5H6z" fill="currentColor" stroke="none" /></svg>
          </div>
          <div class="mobile-app-preview-header">
            <div>
              <span>{{ __('messages.mobile-app-preview-label') }}</span>
              <h3>{{ __('messages.mobile-app-preview-title') }}</h3>
            </div>
            <span class="mobile-app-preview-avatar" aria-hidden="true">
              <svg class="mobile-app-icon" viewBox="0 0 24 24" focusable="false"><circle cx="12" cy="8" r="3.2" /><path d="M5.5 20a6.5 6.5 0 0 1 13 0" /></svg>
            </span>
          </div>

          <div class="mobile-app-preview-panel" data-preview-panel="today">
            <div class="mobile-app-preview-workout">
              <div class="mobile-app-preview-workout-heading">
                <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="m13.5 2-9 12h6l-.5 8 9-12h-6z" fill="currentColor" stroke="none" /></svg>
                <span>{{ __('messages.mobile-app-preview-workout-name') }}</span>
              </div>
              <p>{{ __('messages.mobile-app-preview-workout-description') }}</p>
              <div class="mobile-app-preview-timer">
                <strong data-preview-timer>00:00</strong>
                <span>{{ __('messages.mobile-app-preview-minutes') }}</span>
              </div>
              <button
                type="button"
                class="mobile-app-preview-start"
                data-preview-workout-toggle
                data-label-pause="{{ __('messages.mobile-app-preview-pause') }}"
                data-label-resume="{{ __('messages.mobile-app-preview-resume') }}"
                aria-pressed="false"
              >{{ __('messages.mobile-app-preview-start') }}</button>
              <p class="mobile-app-preview-status" data-preview-status aria-live="polite">{{ __('messages.mobile-app-preview-ready') }}</p>
            </div>
            <div class="mobile-app-preview-stats">
              <div>
                <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M4 9v6M7 7v10M17 7v10M20 9v6M7 12h10" /></svg>
                <strong>04</strong>
                <small>{{ __('messages.mobile-app-preview-exercises') }}</small>
              </div>
              <div>
                <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M12 22c4.2 0 7-2.7 7-6.4 0-3.1-1.6-5.3-4.3-8.1.1 2.2-.8 3.2-1.8 3.8C12.8 7.7 10.7 4.9 7 3c.4 3.8-2 5.2-2 9.5 0 5.5 2.9 9.5 7 9.5Z" /><path d="M12 22c-1.8-1-2.8-2.4-2.8-4.1 0-1.6.9-2.7 2.5-4.2.4 1.4 1.3 2 2.2 2.6.9 1.1.9 2.4.3 3.6-.4.8-1.1 1.5-2.2 2.1Z" /></svg>
                <strong>320</strong>
                <small>{{ __('messages.kcal') }}</small>
              </div>
            </div>
          </div>

          <div class="mobile-app-preview-panel" data-preview-panel="progress" hidden>
            <div class="mobile-app-preview-panel-title">
              <span>{{ __('messages.mobile-app-preview-progress-title') }}</span>
              <strong>72%</strong>
            </div>
            <div class="mobile-app-preview-progress"><span></span></div>
            <div class="mobile-app-preview-week" aria-hidden="true">
              <span style="--bar-height: 45%"><i>M</i></span>
              <span style="--bar-height: 76%"><i>T</i></span>
              <span style="--bar-height: 58%"><i>W</i></span>
              <span style="--bar-height: 92%"><i>T</i></span>
              <span style="--bar-height: 38%"><i>F</i></span>
              <span style="--bar-height: 66%"><i>S</i></span>
              <span style="--bar-height: 28%"><i>S</i></span>
            </div>
            <p class="mobile-app-preview-note">{{ __('messages.mobile-app-preview-progress-note') }}</p>
          </div>

          <div class="mobile-app-preview-panel mobile-app-preview-profile" data-preview-panel="profile" hidden>
            <svg class="mobile-app-icon mobile-app-preview-profile-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><circle cx="12" cy="8" r="3.2" /><path d="M5.5 20a6.5 6.5 0 0 1 13 0" /></svg>
            <strong>{{ __('messages.mobile-app-preview-profile-title') }}</strong>
            <p>{{ __('messages.mobile-app-preview-profile-note') }}</p>
          </div>

          <nav class="mobile-app-preview-nav" aria-label="{{ __('messages.mobile-app-navigation') }}">
            <button type="button" class="is-active" data-preview-tab="today" aria-current="page">
              <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><rect x="3.5" y="5" width="17" height="16" rx="2" /><path d="M7.5 3v4M16.5 3v4M3.5 9h17m-11 5 2 2 4-4" /></svg>
              <span>{{ __('messages.mobile-app-preview-today') }}</span>
            </button>
            <button type="button" data-preview-tab="progress">
              <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M4 20V5m0 15h17M8 16v-3m4 3V8m4 8v-5m4 5V6" /></svg>
              <span>{{ __('messages.mobile-app-preview-progress') }}</span>
            </button>
            <button type="button" data-preview-tab="profile">
              <svg class="mobile-app-icon" viewBox="0 0 24 24" aria-hidden="true" focusable="false"><circle cx="12" cy="8" r="3.2" /><path d="M5.5 20a6.5 6.5 0 0 1 13 0" /></svg>
              <span>{{ __('messages.mobile-app-preview-profile') }}</span>
            </button>
          </nav>
        </div>
        <span class="mobile-app-phone-home-indicator"></span>
      </div>
      <span class="mobile-app-preview-glow" aria-hidden="true"></span>
    </div>
  </div>
</section>
