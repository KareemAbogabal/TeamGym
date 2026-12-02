<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <meta name="google" content="notranslate">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <meta name="description" content="{{ __('messages.meta-description-dashboard') }}">
    <link rel="icon" href="{{ asset('images/header/Team-Gym.png') }}">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="{{ asset('css/table.css') }}">
    <link rel="stylesheet" href="{{ asset('css/Company/pages/homePageCompany.css') }}">
    <link rel="stylesheet" href="{{ asset('css/notification.css') }}">
    <link rel="stylesheet" href="{{ asset('css/design-system.css') }}">
    @if (request()->routeIs('coachWorkspace*'))
        <link rel="stylesheet" href="{{ asset('css/Company/pages/coachWorkspace.css') }}">
    @endif
    <script>
        let lableCanava = "{{ __('messages.card-profile-lable') }}";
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

<body>
    <div class="blur-page"></div>
    <div class="main-blur"></div>
    <header>
        @include('Company.Dashboard.Tires.nav')
    </header>
    <x-components::notifications />
    @php
        $employee = Auth::guard('employee')->user();
    @endphp
    <main>
        <x-company::add-user data-follow="add-employee" />
        @include('Company.Dashboard.Tires.sideBar')
        <section class="section-@yield('class')">
            @yield('content')
        </section>
    </main>
    <script>
        const KEY = '{{ env('PUSHER_APP_KEY') }}';
        const CLUSTER = '{{ env('PUSHER_APP_CLUSTER') }}';
        window.USER_ID = {{ auth()->id() ?? 'null' }};
    </script>
    <script src="{{ asset('js/Company/pages/homePageCompany.js') }}"></script>
    <script src="{{ asset('js/Company/public.js') }}"></script>
    <script src="{{ asset('js/notification.js') }}"></script>
    <script src="{{ asset('js/design-system.js') }}"></script>
</body>

</html>
