@php
  $mobileAppDevice = \App\Support\MobileDevice::isMobile(request()->userAgent());
  $desktopBurnMeter = request()->routeIs('burnMeter') && !$mobileAppDevice;
@endphp
<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta http-equiv="X-UA-Compatible" content="ie=edge">
  <meta name="google" content="notranslate">
  <meta name="csrf-token" content="{{ csrf_token() }}">
  <meta name="description" content="{{ __('messages.meta-description-dashboard') }}">
  <link rel="icon" href="{{asset("images/header/Team-Gym.png")}}">
  @if ($mobileAppDevice)
    <link rel="manifest" href="{{ asset('manifest.webmanifest') }}">
    <link rel="apple-touch-icon" href="{{ asset('images/app-icon-192.png') }}">
    <meta name="theme-color" content="#0f0f0f">
    <meta name="apple-mobile-web-app-capable" content="yes">
    <meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
  @endif
  <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Oxanium:wght@200..800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="{{asset("css/table.css")}}">
  <link rel="stylesheet" href="{{asset("css/Website/Dashboard/pages/homePage.css")}}">
  <link rel="stylesheet" href="{{asset("css/notification.css")}}">
  <link rel="stylesheet" href="{{asset("css/design-system.css")}}">
  @if ($mobileAppDevice)
    <link rel="stylesheet" href="{{ asset('css/mobile-app/mobile-app.css') }}">
    <link rel="stylesheet" href="{{ asset('css/mobile-app/mobile-transitions.css') }}">
  @endif
  <script src="https://cdn.jsdelivr.net/npm/gsap@3.12.5/dist/gsap.min.js"></script>
  <script>
    let lableCanava = "{{__('messages.card-profile-lable')}}";
    let months = [
      "{{ __('messages.card-profile-Jan') }}",
      "{{ __('messages.card-profile-Feb') }}",
      "{{ __('messages.card-profile-Mar') }}",
      "{{ __('messages.card-profile-Apr') }}",
      "{{ __('messages.card-profile-May') }}",
      "{{ __('messages.card-profile-Jun') }}",
      "{{ __('messages.card-profile-Jul') }}",
      "{{ __('messages.card-profile-Aug') }}",
      "{{ __('messages.card-profile-Sep') }}",
      "{{ __('messages.card-profile-Oct') }}",
      "{{ __('messages.card-profile-Nov') }}",
      "{{ __('messages.card-profile-Dec') }}",
    ];
  </script>
  <title>Team Gym | @yield('title')</title>
</head>
<body
  class="{{ $mobileAppDevice ? 'mobile-app-device mobile-app-dashboard' : '' }}{{ $desktopBurnMeter ? ' desktop-burn-meter-unsupported' : '' }}"
  @if($mobileAppDevice)
    data-mobile-app-logout-url="{{ route('logOutClient') }}"
    data-mobile-app-login-url="{{ route('loginPage') }}"
  @endif
>
  <div class="main-blur"></div>
  @if ($mobileAppDevice)
    <div class="mobile-app-topbar">
      <img src="{{ asset('images/header/Team-Gym.png') }}" alt="">
      <span>{{ __('messages.mobile-app-name') }}</span>
      <button class="mobile-app-topbar-install" id="mobile-app-install" type="button" aria-label="{{ __('messages.mobile-app-install') }}" title="{{ __('messages.mobile-app-install') }}">
        <span class="material-symbols-outlined" aria-hidden="true">download</span>
      </button>
      <form class="mobile-app-logout-form" action="{{ route('logOutClient') }}" method="post">
        @csrf
        <button type="submit" aria-label="{{ __('messages.logout') }}" title="{{ __('messages.logout') }}">
          <span class="material-symbols-outlined" aria-hidden="true">logout</span>
        </button>
      </form>
      <span class="mobile-app-topbar-status" id="mobile-app-install-status" role="status" aria-live="polite"></span>
    </div>
  @endif
  <header>
    @include('Website.Dashboard.Tires.nav')
  </header>
  <x-components::notifications />
  <main>
    @include('Website.Dashboard.Tires.sideBar')
    <section
      class="section-@yield('class')"
      @if($desktopBurnMeter)
        data-desktop-step-warning="{{ __('messages.desktop-step-tracking-warning') }}"
      @endif
    >
      @yield('content')
    </section>
  </main>
  @if ($mobileAppDevice)
    @include('Website.Dashboard.Tires.mobileBottomNav')
    <script>
      window.mobileAppInstallMessages = {
        ios: @json(__('messages.mobile-app-install-ios')),
        browser: @json(__('messages.mobile-app-install-browser')),
        desktop: @json(__('messages.mobile-app-install-desktop')),
        installed: @json(__('messages.mobile-app-installed')),
      };
    </script>
  @endif
  <script src="{{asset("js/Website/Dashboard/homePage.js")}}"></script>
  <script src="{{asset("js/notification.js")}}"></script>
  <script src="{{asset("js/design-system.js")}}"></script>
  @if ($mobileAppDevice)
    <script src="{{ asset('js/mobile-app/mobile-app.js') }}"></script>
  @endif
</body>
</html>