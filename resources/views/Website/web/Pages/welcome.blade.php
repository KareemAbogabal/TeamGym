@php($mobileAppDevice = \App\Support\MobileDevice::isMobile(request()->userAgent()))
<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <meta name="google" content="notranslate">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <link rel="icon" href="{{asset("images/header/Team-Gym.png")}}">
    @if ($mobileAppDevice)
      <link rel="manifest" href="{{ asset('manifest.webmanifest') }}">
      <link rel="apple-touch-icon" href="{{ asset('images/app-icon-192.png') }}">
      <meta name="theme-color" content="#0b111c">
      <meta name="apple-mobile-web-app-capable" content="yes">
      <meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">
    @endif
    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
    <link rel="stylesheet" href="{{asset("css/Website/web/components/header.css")}}">
    <link rel="stylesheet" href="{{asset("css/Website/web/components/footer.css")}}">
    <link rel="stylesheet" href="{{asset("css/Website/web/public.css")}}">
    <link rel="stylesheet" href="{{asset("css/notification.css")}}">
    <link rel="stylesheet" href="{{ asset('css/mobile-app/mobile-app.css') }}">
    @if ($mobileAppDevice)
      <link rel="stylesheet" href="{{ asset('css/mobile-app/mobile-transitions.css') }}">
    @endif
    <title>Team Gym</title>
  </head>
  <body class="{{ $mobileAppDevice ? 'mobile-app-device' : '' }}">
    @if ($client)
      <x-web::profile name="{{$client->fname}} {{$client->lname}}" state="{{$client->category}}" documentation="{{$client->documentation}}" img="{{$client->img}}" :lineages="$lineages" :muscles="$muscle" :fats="$fat" :water="$water" :client="$client"/>
    @endif
    <x-components::notifications />
    <header>
      @include('Website.web.Tires.nav')
    </header>
    @include('Website.web.Sections.welcome.section_1')
    @include('Website.web.Sections.welcome.section_2')
    @include('Website.web.Sections.welcome.section_3')
    @include('Website.web.Sections.welcome.section_4')
    @include('Website.web.Sections.welcome.app_download')
    @include('Website.web.Sections.welcome.section_5')
    @include('Website.web.Sections.footer')
    <script>
      let lableCanava = "{{__('messages.card-profile-lable')}}";
      let cardProfileMonths = [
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
    <script src="{{asset("js/app.js")}}"></script>
    <script src="{{asset("js/Website/Dashboard/pages/profileCard.js")}}"></script>
    <script src="{{asset("js/notification.js")}}"></script>
    <script>
      window.mobileAppInstallMessages = {
        ios: @json(__('messages.mobile-app-install-ios')),
        browser: @json(__('messages.mobile-app-install-browser')),
        desktop: @json(__('messages.mobile-app-install-desktop')),
        installed: @json(__('messages.mobile-app-installed')),
      };
      window.mobileAppPreviewMessages = {
        running: @json(__('messages.mobile-app-preview-running')),
        paused: @json(__('messages.mobile-app-preview-paused')),
      };
    </script>
    <script src="{{ asset('js/mobile-app/mobile-app.js') }}"></script>
  </body>
</html>
