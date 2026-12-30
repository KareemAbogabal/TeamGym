<nav class="mobile-app-bottom-nav" aria-label="{{ __('messages.mobile-app-navigation') }}">
  <a href="{{ route('dashboard') }}" class="{{ request()->routeIs('dashboard') ? 'is-active' : '' }}" @if(request()->routeIs('dashboard')) aria-current="page" @endif>
    <span class="material-symbols-outlined" aria-hidden="true">space_dashboard</span>
    <span>{{ __('messages.dashboard') }}</span>
  </a>
  <a href="{{ route('schedule') }}" class="{{ request()->routeIs('schedule') ? 'is-active' : '' }}" @if(request()->routeIs('schedule')) aria-current="page" @endif>
    <span class="material-symbols-outlined" aria-hidden="true">fitness_center</span>
    <span>{{ __('messages.class-schedule') }}</span>
  </a>
  <a href="{{ route('health') }}" class="{{ request()->routeIs('health') ? 'is-active' : '' }}" @if(request()->routeIs('health')) aria-current="page" @endif>
    <span class="material-symbols-outlined" aria-hidden="true">monitor_heart</span>
    <span>{{ __('messages.health-tracking') }}</span>
  </a>
  <a href="{{ route('burnMeter') }}" class="{{ request()->routeIs('burnMeter') ? 'is-active' : '' }}" @if(request()->routeIs('burnMeter')) aria-current="page" @endif>
    <span class="material-symbols-outlined" aria-hidden="true">local_fire_department</span>
    <span>{{ __('messages.meter') }}</span>
  </a>
  <a href="{{ route('settings') }}" class="{{ request()->routeIs('settings') ? 'is-active' : '' }}" @if(request()->routeIs('settings')) aria-current="page" @endif>
    <span class="material-symbols-outlined" aria-hidden="true">settings</span>
    <span>{{ __('messages.settings') }}</span>
  </a>
</nav>
