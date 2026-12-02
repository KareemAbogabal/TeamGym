<div class="side-bar">
  @php
    $isCoach = \App\Support\Roles::isCoach(auth()->user()->job_role ?? '');
  @endphp
  <ul>
    @if ($isCoach)
      <li>
        <a href="{{route("dashboardCompany")}}">
          <svg width="40" height="40" viewBox="0 -2 64 64">
            <rect x="8" y="8" width="18" height="18" rx="4" fill="var(--colorSVG2)"/>
            <rect x="30" y="8" width="18" height="18" rx="4" fill="var(--colorSVG1)"/>
            <rect x="8" y="30" width="18" height="18" rx="4" fill="var(--colorSVG1)"/>
            <rect x="30" y="30" width="18" height="18" rx="4" fill="var(--colorSVG2)"/>
          </svg><p class="text-link">{{__('messages.dashboard')}}</p>
        </a>
      </li>
      <li>
        <a href="{{route("coachWorkspace")}}">
          <svg width="40" height="40" viewBox="0 0 508 508" xml:space="preserve">
            <g>
              <path style="fill:#FFD05B;" d="M308,260.4C308.4,260.8,308.4,260.8,308,260.4L308,260.4z"/>
              <path style="fill:#FFD05B;" d="M200,260.4C200,260.8,199.6,260.8,200,260.4L200,260.4z"/>
              <path style="fill:#FFD05B;" d="M361.6,161.2c-2.4-23.2-31.6-34.4-31.6-34.4c-11.6-28.4-36-13.2-36-13.2c-4.4-6-14.4-4.4-14.4-4.4c-12.4-2-11.6-7.6-11.6-7.6h-14l0,0h-14.4c0,0,0.8,5.6-11.6,7.6c0,0-10-1.6-14.4,4.4c0,0-24.4-15.2-36,13.2c0,0-28.8,11.6-31.6,34.4c0,0-5.2,10,3.6,12.4c0,0,12.8,26.8,51.6,32c0,0,5.2,7.6,16.4,9.6c0,0-0.8,1.2-1.6,3.2c-0.4,1.2-0.8,2.4-1.2,3.6c-0.8,3.2-1.6,6.8-0.8,10.4c0,0-12.8,25.6-14.4,27.6c0.4-0.4,0.8-1.2,1.2-1.2c-0.8,1.6-22.4,41.2-9.2,64.4c0,0-4.8,18-2,25.2c0,0-12.4,18-9.6,61.6c0,0,0,37.2-11.2,48c0,0-1.6,4.4-5.6,4.4c0,0-9.2,8,7.6,6l13.2,0.4c0,0,3.6-8,3.6-10.4c0,0,10.4-1.6,12-6c0,0,0.8-2-3.6-11.6c0,0,0.4-28.4,6.4-37.6c0,0,14.8-12.8,10-31.6v-22.4c0,0,6.8-7.2,10-18c0,0,7.6-10.8,8.4-13.6c0,0,23.6-7.6,20.4-53.6h2.8l0,0h2c-3.2,46.4,20.4,54,20.4,54c0.8,3.2,8.4,13.6,8.4,13.6c3.2,10.8,10,18,10,18V372c-4.8,18.8,10,31.6,10,31.6c6,9.2,6.4,37.6,6.4,37.6c-4.4,9.6-3.6,11.6-3.6,11.6c1.6,4.4,12,6,12,6c0,2.4,3.6,10.4,3.6,10.4l13.2-0.4c16.8,2,7.6-6,7.6-6c-4,0-5.6-4.4-5.6-4.4c-11.2-10.8-11.2-48-11.2-48c2.8-44-9.6-61.6-9.6-61.6c2.8-7.6-2-25.2-2-25.2c13.2-22.8-8.4-62.8-9.2-64.4c0,0,0.8,0.8,1.2,1.2c-1.6-2-14.4-27.6-14.4-27.6c0.8-3.6,0.4-7.6-0.8-10.4c-0.4-1.2-0.8-2.8-1.2-3.6c-0.8-2-1.6-3.2-1.6-3.2c11.2-2,16.4-9.6,16.4-9.6c39.2-5.2,51.6-32,51.6-32C366.8,171.2,361.6,161.2,361.6,161.2z"/>
            </g>
          </svg><p class="text-link">{{__('messages.coach-workspace')}}</p>
        </a>
      </li>
      @php
        $pendingCoachRequests = \App\Models\Coach\CoachAssignment::where('code_coach', auth()->user()->code)
          ->where('direction', 'client_to_coach')
          ->where('status', 'pending')
          ->count();
      @endphp
      <li>
        <a href="{{route("coachWorkspace.requests")}}">
          <svg width="40" height="40" viewBox="0 0 64 64" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M10 14 A4 4 0 0 1 14 10 H50 A4 4 0 0 1 54 14 V34 A4 4 0 0 1 50 38 H28 L16 50 V38 H14 A4 4 0 0 1 10 34 Z" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2" stroke-linejoin="round"/>
            <circle cx="22" cy="24" r="2" fill="var(--colorSVG1)"/>
            <circle cx="32" cy="24" r="2" fill="var(--colorSVG1)"/>
            <circle cx="42" cy="24" r="2" fill="var(--colorSVG1)"/>
          </svg><p class="text-link">{{__('messages.training-requests')}}</p>
          @if ($pendingCoachRequests > 0)
            <span class="side-badge">{{ $pendingCoachRequests }}</span>
          @endif
        </a>
      </a>
      </li>
      <li>
        <a href="{{route("coachWorkspace.analysis")}}">
          <svg width="40" height="40" viewBox="0 0 64 64" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M8 50 V16" stroke="var(--colorSVG1)" stroke-width="3" stroke-linecap="round"/>
            <path d="M8 50 H56" stroke="var(--colorSVG1)" stroke-width="3" stroke-linecap="round"/>
            <rect x="12" y="34" width="8" height="12" rx="2" fill="var(--colorSVG2)"/>
            <rect x="23" y="26" width="8" height="20" rx="2" fill="var(--colorSVG1)"/>
            <rect x="34" y="30" width="8" height="16" rx="2" fill="var(--colorSVG2)"/>
            <rect x="45" y="18" width="8" height="28" rx="2" fill="var(--colorSVG1)"/>
          </svg><p class="text-link">{{__('messages.analysis')}}</p>
        </a>
      </li>
      <li>
        <a href="{{route("settingsCompany")}}">
          <svg width="40" height="40" viewBox="0 8 64 64" fill="none">
            <g fill="var(--colorSVG1)">
              <path d="M32 20c1.1 0 2 .9 2 2v2a15 15 0 0 1 4.2 1.6l1.4-1.4a2 2 0 0 1 2.8 0l2.5 2.5a2 2 0 0 1 0 2.8l-1.4 1.4a15 15 0 0 1 1.6 4.2h2a2 2 0 0 1 2 2v3.5a2 2 0 0 1-2 2h-2a15 15 0 0 1-1.6 4.2l1.4 1.4a2 2 0 0 1 0 2.8l-2.5 2.5a2 2 0 0 1-2.8 0l-1.4-1.4a15 15 0 0 1-4.2 1.6v2a2 2 0 0 1-2 2h-3.5a2 2 0 0 1-2-2v-2a15 15 0 0 1-4.2-1.6l-1.4 1.4a2 2 0 0 1-2.8 0l-2.5-2.5a2 2 0 0 1 0-2.8l1.4-1.4a15 15 0 0 1-1.6-4.2h-2a2 2 0 0 1-2-2v-3.5a2 2 0 0 1 2-2h2a15 15 0 0 1 1.6-4.2l-1.4-1.4a2 2 0 0 1 0-2.8l2.5-2.5a2 2 0 0 1 2.8 0l1.4 1.4a15 15 0 0 1 4.2-1.6v-2c0-1.1.9-2 2-2h3.5z"/>
            </g>
            <circle cx="30.5" cy="38.5" r="6" fill="var(--colorSVG2)"/>
          </svg><p class="text-link">{{__('messages.settings')}}</p>
        </a>
      </li>
    @else
      <li>
        <a href="{{route("dashboardCompany")}}">
        <svg width="40" height="40" viewBox="0 -2 64 64">
          <rect x="8" y="8" width="18" height="18" rx="4" fill="var(--colorSVG2)"/>
          <rect x="30" y="8" width="18" height="18" rx="4" fill="var(--colorSVG1)"/>
          <rect x="8" y="30" width="18" height="18" rx="4" fill="var(--colorSVG1)"/>
          <rect x="30" y="30" width="18" height="18" rx="4" fill="var(--colorSVG2)"/>
        </svg><p class="text-link">{{__('messages.dashboard')}}</p>
      </a>
    </li>
    @can('admin')
      <li>
        <a href="{{route("users")}}">
          <svg width="40" height="40" viewBox="4 0 64 64" fill="none" xmlns="http://www.w3.org/2000/svg">
            <circle cx="32" cy="20" r="10" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2"/>
            <path d="M10 48 C10 40 22 36 32 36 C42 36 54 40 54 48 V52 H10 V48 Z" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2"/>
          </svg><p class="text-link">{{__('messages.users')}}</p>
        </a>
      </li>
      <li>
        <a href="{{route("history")}}" class="historys-link">
          <svg width="40" height="40" viewBox="4 0 64 64" xmlns="http://www.w3.org/2000/svg" aria-hidden="true" fill="none">
            <defs>
              <mask id="cutQuarter">
                <rect width="100%" height="100%" fill="white"/>
                <path d="M32 32 L32 6 A26 26 0 0 1 58 32 L32 32 Z" fill="black"/>
              </mask>
              <clipPath id="circleClip">
                <circle cx="32" cy="32" r="26" />
              </clipPath>
            </defs>
            <circle cx="32" cy="32" r="26" stroke="var(--colorSVG1)" stroke-width="2" fill="none"/>
            <g mask="url(#cutQuarter)" clip-path="url(#circleClip)">
              <circle cx="32" cy="32" r="18" fill="var(--colorSVG2)" />
            </g>
          </svg><p class="text-link">{{__('messages.history')}}</p>
        </a>
      </li>
      <li>
        <a href="{{route("analytics")}}">
          <svg width="40" height="40" viewBox="0 0 64 64" xmlns="http://www.w3.org/2000/svg" fill="none" aria-hidden="true">
            <polyline points="10,40 22,28 34,36 48,20" fill="none" stroke="var(--colorSVG1)" stroke-width="4" stroke-linecap="round" stroke-linejoin="round"/>
            <circle cx="10" cy="40" r="3" fill="var(--colorSVG2)"/>
            <circle cx="22" cy="28" r="3" fill="var(--colorSVG2)"/>
            <circle cx="34" cy="36" r="3" fill="var(--colorSVG2)"/>
            <circle cx="48" cy="20" r="3" fill="var(--colorSVG2)"/>
          </svg><p class="text-link">{{__('messages.analytics')}}</p>
        </a>
      </li>
    @endcan
    <li>
      <a href="{{route("records")}}" class="records-link">
        <svg width="40" height="40" viewBox="4 5 64 64" xmlns="http://www.w3.org/2000/svg" fill="none" aria-hidden="true">
          <rect x="12" y="14" width="18" height="10" rx="3" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2"/>
          <rect x="8" y="20" width="48" height="34" rx="4" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2"/>
          <rect x="16" y="28" width="32" height="3" rx="1.5" fill="var(--colorSVG1)"/>
          <rect x="16" y="34" width="26" height="3" rx="1.5" fill="var(--colorSVG1)"/>
          <rect x="16" y="40" width="20" height="3" rx="1.5" fill="var(--colorSVG1)"/>
          <g transform="translate(32,54) rotate(-45) scale(1.5)">
            <rect x="0" y="0" width="25" height="4" rx="1" fill="#ffffff"/>
            <rect x="12" y="0" width="3" height="4" rx="1" fill="#E5E7EB"/>
            <polygon points="0,0 0,4 -3,2" fill="#FBBF24"/>
          </g>
        </svg><p class="text-link">{{__('messages.records')}}</p>
      </a>
    </li>
    <li>
      <a href="{{route("requests")}}" class="requests-link">
        <svg width="16" height="20" viewBox="0 0 48 32" xmlns="http://www.w3.org/2000/svg" fill="none" preserveAspectRatio="xMidYMid meet">
          <rect x="2" y="2" width="40" height="28" rx="4" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2"/>
          <rect x="4" y="6" width="35" height="4" fill="var(--colorSVG1)"/>
          <rect x="6" y="14" width="6" height="6" rx="1" fill="var(--colorSVG1)"/>
          <rect x="16" y="16" width="4" height="2" fill="var(--colorSVG1)" />
          <rect x="22" y="16" width="4" height="2" fill="var(--colorSVG1)" />
          <rect x="28" y="16" width="4" height="2" fill="var(--colorSVG1)" />
          <rect x="34" y="16" width="4" height="2" fill="var(--colorSVG1)" />
        </svg><p class="text-link">{{__('messages.requests')}}</p>
      </a>
    </li>
    <li>
      <a href="{{route("customers")}}" class="customers-link">
        <svg width="40" height="40" viewBox="0 0 1024 1024" class="icon"  version="1.1" xmlns="http://www.w3.org/2000/svg">
          <path d="M512 505.6c-108.8 0-204.8-89.6-204.8-204.8S396.8 102.4 512 102.4c108.8 0 204.8 89.6 204.8 204.8S620.8 505.6 512 505.6z m0-358.4c-83.2 0-153.6 70.4-153.6 153.6s64 153.6 153.6 153.6 153.6-70.4 153.6-153.6S595.2 147.2 512 147.2z" fill="rgb(155, 138, 52)" />
          <path d="M832 864c0-211.2-147.2-377.6-326.4-377.6s-326.4 166.4-326.4 377.6H832z" fill="rgba(65, 55, 15, 0.43)" />
          <path d="M832 889.6H147.2v-25.6c0-224 160-403.2 352-403.2s352 179.2 352 396.8v25.6l-19.2 6.4z m-633.6-51.2h608C800 659.2 665.6 512 505.6 512c-166.4 0-294.4 147.2-307.2 326.4zM710.4 499.2c-12.8 0-25.6-12.8-25.6-25.6s12.8-25.6 25.6-25.6c64 0 121.6-51.2 121.6-121.6 0-51.2-32-96-83.2-115.2-12.8-6.4-19.2-19.2-12.8-32 6.4-12.8 19.2-19.2 32-12.8 70.4 19.2 115.2 83.2 115.2 160-6.4 96-83.2 172.8-172.8 172.8z" fill="rgb(155, 138, 52)" />
          <path d="M966.4 806.4h-57.6c-12.8 0-25.6-12.8-25.6-25.6s12.8-25.6 25.6-25.6h32c-12.8-140.8-115.2-249.6-236.8-249.6-12.8 0-25.6-12.8-25.6-25.6s12.8-25.6 25.6-25.6c160 0 288 147.2 288 326.4v25.6h-25.6z" fill="rgb(155, 138, 52)" />
          <path d="M300.8 499.2c-6.4 0-6.4 0 0 0-44.8 0-89.6-12.8-121.6-44.8-32-32-44.8-76.8-44.8-121.6 0-70.4 44.8-134.4 115.2-160 12.8-6.4 25.6 0 32 12.8 6.4 12.8 0 25.6-12.8 32-57.6 19.2-89.6 64-89.6 115.2 0 32 12.8 64 32 83.2 19.2 25.6 51.2 32 83.2 38.4 19.2 0 25.6 12.8 25.6 25.6s-6.4 19.2-19.2 19.2z" fill="rgb(155, 138, 52)" />
          <path d="M89.6 806.4H12.8v-25.6c0-179.2 128-320 288-320 12.8 0 25.6 12.8 25.6 25.6s-12.8 25.6-25.6 25.6C179.2 512 76.8 620.8 64 761.6h32c12.8 0 25.6 12.8 25.6 25.6-6.4 6.4-12.8 19.2-32 19.2z" fill="rgb(155, 138, 52)" />
        </svg><p class="text-link">{{__('messages.clients')}}</p>
      </a>
    </li>
    <li>
      <a href="{{route("contactUsCompany")}}" class="contact-us-link">
        <svg width="40" height="40" viewBox="0 0 64 64" xmlns="http://www.w3.org/2000/svg" fill="none" aria-hidden="true">
          <rect x="8" y="10" width="48" height="34" rx="8" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2"/>
          <path d="M22 44 L22 54 L32 44" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2" stroke-linejoin="round"/>
          <circle cx="24" cy="27" r="2.5" fill="var(--colorSVG1)"/>
          <circle cx="32" cy="27" r="2.5" fill="var(--colorSVG1)"/>
          <circle cx="40" cy="27" r="2.5" fill="var(--colorSVG1)"/>
        </svg><p class="text-link">{{__('messages.contact-us')}}</p>
      </a>
    </li>
    @can('coach')
      <li>
        <a href="{{route("coachManagement")}}">
          <svg width="40" height="40" viewBox="0 0 508 508" xml:space="preserve">
            <g>
              <path style="fill:#FFD05B;" d="M308,260.4C308.4,260.8,308.4,260.8,308,260.4L308,260.4z"/>
              <path style="fill:#FFD05B;" d="M200,260.4C200,260.8,199.6,260.8,200,260.4L200,260.4z"/>
              <path style="fill:#FFD05B;" d="M361.6,161.2c-2.4-23.2-31.6-34.4-31.6-34.4c-11.6-28.4-36-13.2-36-13.2c-4.4-6-14.4-4.4-14.4-4.4
                c-12.4-2-11.6-7.6-11.6-7.6h-14l0,0h-14.4c0,0,0.8,5.6-11.6,7.6c0,0-10-1.6-14.4,4.4c0,0-24.4-15.2-36,13.2
                c0,0-28.8,11.6-31.6,34.4c0,0-5.2,10,3.6,12.4c0,0,12.8,26.8,51.6,32c0,0,5.2,7.6,16.4,9.6c0,0-0.8,1.2-1.6,3.2
                c-0.4,1.2-0.8,2.4-1.2,3.6c-0.8,3.2-1.6,6.8-0.8,10.4c0,0-12.8,25.6-14.4,27.6c0.4-0.4,0.8-1.2,1.2-1.2
                c-0.8,1.6-22.4,41.2-9.2,64.4c0,0-4.8,18-2,25.2c0,0-12.4,18-9.6,61.6c0,0,0,37.2-11.2,48c0,0-1.6,4.4-5.6,4.4c0,0-9.2,8,7.6,6
                l13.2,0.4c0,0,3.6-8,3.6-10.4c0,0,10.4-1.6,12-6c0,0,0.8-2-3.6-11.6c0,0,0.4-28.4,6.4-37.6c0,0,14.8-12.8,10-31.6v-22.4
                c0,0,6.8-7.2,10-18c0,0,7.6-10.8,8.4-13.6c0,0,23.6-7.6,20.4-53.6h2.8l0,0h2c-3.2,46.4,20.4,54,20.4,54c0.8,3.2,8.4,13.6,8.4,13.6
                c3.2,10.8,10,18,10,18V372c-4.8,18.8,10,31.6,10,31.6c6,9.2,6.4,37.6,6.4,37.6c-4.4,9.6-3.6,11.6-3.6,11.6c1.6,4.4,12,6,12,6
                c0,2.4,3.6,10.4,3.6,10.4l13.2-0.4c16.8,2,7.6-6,7.6-6c-4,0-5.6-4.4-5.6-4.4c-11.2-10.8-11.2-48-11.2-48c2.8-44-9.6-61.6-9.6-61.6
                c2.8-7.6-2-25.2-2-25.2c13.2-22.8-8.4-62.8-9.2-64.4c0,0,0.8,0.8,1.2,1.2c-1.6-2-14.4-27.6-14.4-27.6c0.8-3.6,0.4-7.6-0.8-10.4
                c-0.4-1.2-0.8-2.8-1.2-3.6c-0.8-2-1.6-3.2-1.6-3.2c11.2-2,16.4-9.6,16.4-9.6c39.2-5.2,51.6-32,51.6-32
                C366.8,171.2,361.6,161.2,361.6,161.2z M212.8,195.6c-6.8-3.2-25.2-18-25.2-18c0-0.8-0.4-2-0.8-3.6l0,0c-1.2-3.2-2.8-7.6-2.8-7.6
                c0.8,0,2-0.8,3.6-1.6c2.4-1.6,5.2-3.6,5.2-3.6c1.6,9.2,17.2,19.2,17.2,19.2c3.2,3.6,7.6,14.4,7.6,14.4L212.8,195.6z M321.6,173.6
                L321.6,173.6c-0.4,1.6-0.8,3.2-0.8,3.6c0,0-18.8,14.8-25.2,18l-4.4-0.8c0,0,4.4-10.8,7.6-14.4c0,0,15.2-10.4,17.2-19.2
                c0,0,2.8,2,5.2,3.6c1.6,0.8,2.8,1.6,3.6,1.6C324,166,322.4,170.4,321.6,173.6z"/>
            </g>
            <g>
              <path style="fill:#F9B54C;" d="M254,151.6v9.6l6.8-2.4c30,5.6,37.2-10,37.2-10C277.6,165.2,258,154.4,254,151.6z"/>
              <path style="fill:#F9B54C;" d="M254,178c0,0,20,7.2,24.8,2.8c0,0-7.2,7.6-24.8,1.6L254,178L254,178z"/>
              <path style="fill:#F9B54C;" d="M254,197.6c0,0,14.8,2,19.6-2.4c0,0-3.2,8.4-19.6,6.8V197.6z"/>
              <path style="fill:#F9B54C;" d="M300.8,154.4c0,0-0.8,14.4-4.4,20.4c0,0-2,10-3.6,12.8c0,0,4-15.6,0-21.2
                C292.4,166.4,299.6,172,300.8,154.4z"/>
              <path style="fill:#F9B54C;" d="M333.2,152.4c-2,3.6-9.2,16.4-11.6,21.2c1.2-3.2,2.8-7.6,2.8-7.6c-0.8,0-2-0.8-3.6-1.6
                C320.8,164.8,330.4,156.8,333.2,152.4z"/>
              <path style="fill:#F9B54C;" d="M333.6,151.6c0,0.4-0.4,0.4-0.4,0.8C333.6,152,333.6,151.6,333.6,151.6z"/>
              <path style="fill:#F9B54C;" d="M254,129.2c0,0,11.6-11.2,24.8-12c0,0-19.2-1.2-24.4,8L254,129.2z"/>
              <path style="fill:#F9B54C;" d="M286.8,280.4c-0.4,0,26,21.2,25.2,43.6c0,0,2-42.4-3.6-47.6c0,0,2.4,13.2,1.2,24
                C309.6,300,295.6,282,286.8,280.4z"/>
              <path style="fill:#F9B54C;" d="M286,300c0,0-5.2,36.4,13.6,38.4c0,0,10.4-6,12-11.6c0,0-2,11.6-14.4,14.4
                C297.2,341.2,278,335.6,286,300z"/>
              <path style="fill:#F9B54C;" d="M338.4,140.8c0,0,24.4,12.8,11.2,25.6C350,166.4,357.2,154,338.4,140.8z"/>
              <path style="fill:#F9B54C;" d="M347.6,176c0,0-18.4,17.6-35.2,20C312,196,328.4,198.4,347.6,176z"/>
              <path style="fill:#F9B54C;" d="M303.6,113.6c0,0,11.2,7.6,10,19.6C313.6,133.2,310.4,118.4,303.6,113.6z"/>
              <path style="fill:#F9B54C;" d="M254,151.6v9.6l-6.8-2.4c-30,5.6-37.2-10-37.2-10C230.4,165.2,250,154.4,254,151.6z"/>
              <path style="fill:#F9B54C;" d="M254,178c0,0-20,7.2-24.8,2.8c0,0,7.2,7.6,24.8,1.6V178z"/>
              <path style="fill:#F9B54C;" d="M254,197.6c0,0-14.8,2-19.6-2.4c0,0,3.2,8.4,19.6,6.8V197.6z"/>
              <path style="fill:#F9B54C;" d="M207.2,154.4c0,0,0.8,14.4,4.4,20.4c0,0,2,10,3.6,12.8c0,0-4-15.6,0-21.2
                C215.6,166.4,208.4,172,207.2,154.4z"/>
              <path style="fill:#F9B54C;" d="M174.8,152.4c2,3.6,9.2,16.4,11.6,21.2c-1.2-3.2-2.8-7.6-2.8-7.6c0.8,0,2-0.8,3.6-1.6
                C187.2,164.8,177.6,156.8,174.8,152.4z"/>
              <path style="fill:#F9B54C;" d="M174.4,151.6c0,0.4,0.4,0.4,0.4,0.8C174.4,152,174.4,151.6,174.4,151.6z"/>
              <path style="fill:#F9B54C;" d="M254,129.2c0,0-11.6-11.2-24.8-12c0,0,19.2-1.2,24.4,8L254,129.2z"/>
              <path style="fill:#F9B54C;" d="M221.2,280.4c0.4,0-26,21.2-25.2,43.6c0,0-2-42.4,3.6-47.6c0,0-2.4,13.2-1.2,24
                C198.4,300,212.4,282,221.2,280.4z"/>
              <path style="fill:#F9B54C;" d="M222,300c0,0,5.2,36.4-13.6,38.4c0,0-10.4-6-12-11.6c0,0,2,11.6,14.4,14.4
                C210.8,341.2,230,335.6,222,300z"/>
              <path style="fill:#F9B54C;" d="M169.6,140.8c0,0-24.4,12.8-11.2,25.6C158,166.4,150.8,154,169.6,140.8z"/>
              <path style="fill:#F9B54C;" d="M160.4,176c0,0,18.4,17.6,35.2,20C196,196,179.6,198.4,160.4,176z"/>
              <path style="fill:#F9B54C;" d="M204.4,113.6c0,0-11.2,7.6-10,19.6C194.4,133.2,197.6,118.4,204.4,113.6z"/>
              <path style="fill:#F9B54C;" d="M306.4,367.2c0,0,4,18.4-3.2,29.2C302.8,396.4,313.2,389.2,306.4,367.2z"/>
              <path style="fill:#F9B54C;" d="M198.8,367.2c0,0-4,18.4,3.2,29.2C202.4,396.4,192,389.2,198.8,367.2z"/>
            </g>
            <path style="fill:#FF7058;" d="M292.4,230.4c-11.2,4-66,4-77.2,0c-0.8-0.4-2,0-2.4,1.2l0,0c-0.4,0.8,0,1.6,0.8,2.4
              c11.6,8.4,36.8,32,38.8,34.4h2.8c2-2.4,27.2-26,38.8-34.4c0.8-0.4,1.2-1.6,0.8-2.4l0,0C294.4,230.4,293.6,230,292.4,230.4z"/>
            <g>
              <path style="fill:#FFD05B;" d="M276.8,62c0,16.4-10.4,36.4-22.8,36.4c-12.8,0-22.8-20-22.8-36.4s10.4-22.4,22.8-22.4
                C266.8,39.2,276.8,45.6,276.8,62z"/>
              <path style="fill:#FFD05B;" d="M266.4,84.4H254h-12.4c0,0,0.8,19.2-6,22.4H254h18.4C265.6,103.6,266.4,84.4,266.4,84.4z"/>
              <path style="fill:#FFD05B;" d="M278,74.8c-2,2.8-5.2,4-7.2,2.4c-1.6-1.6-1.2-4.8,1.2-7.6c2-2.8,5.2-3.6,6.8-2.4
                C280.4,68.8,280,72,278,74.8z"/>
              <path style="fill:#FFD05B;" d="M230,74.8c2,2.8,5.2,4,7.2,2.4c1.6-1.6,1.2-4.8-1.2-7.6c-2-2.8-5.2-3.6-6.8-2.4
                C227.6,68.8,228,72,230,74.8z"/>
            </g>
          </svg><p class="text-link">{{__('messages.coaches')}}</p>
        </a>
      </li>
      
    @endcan
    <li>
      <a href="{{route("publications")}}">
        <svg width="40" height="40" viewBox="0 0 64 64" xmlns="http://www.w3.org/2000/svg" aria-hidden="true" fill="none">
          <rect x="6" y="8" width="52" height="48" rx="4" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2"/>
          <rect x="10" y="14" width="22" height="26" rx="3" fill="var(--colorSVG1)"/>
          <rect x="18" y="20" width="10" height="14" rx="2" fill="var(--colorSVG2)"/>
          <rect x="19" y="18" width="8" height="3" rx="1" fill="var(--colorSVG2)"/>
          <rect x="20" y="26" width="6" height="2" rx="1" fill="var(--colorSVG1)"/>
          <rect x="20" y="30" width="6" height="2" rx="1" fill="var(--colorSVG1)"/>
          <rect x="34" y="16" width="18" height="4" rx="2" fill="var(--colorSVG1)"/>
          <rect x="34" y="24" width="14" height="3" rx="1.5" fill="var(--colorSVG1)"/>
          <rect x="34" y="29" width="10" height="3" rx="1.5" fill="var(--colorSVG1)"/>
          <g transform="translate(44,12)">
            <rect x="0" y="0" width="10" height="6" rx="2" fill="var(--colorSVG1)"/>
            <circle cx="8" cy="3" r="1.2" fill="var(--colorSVG2)"/>
          </g>
          <g transform="translate(42,36)">
            <rect x="0" y="0" width="12" height="6" rx="2" fill="none" stroke="var(--colorSVG1)" stroke-width="1"/>
            <circle cx="3" cy="3" r="1.2" fill="var(--colorSVG1)"/>
            <rect x="6" y="2" width="4" height="1.5" rx="0.8" fill="var(--colorSVG1)"/>
          </g>
          <rect x="10" y="44" width="40" height="3" rx="1.5" fill="var(--colorSVG1)"/>
          <rect x="10" y="49" width="32" height="3" rx="1.5" fill="var(--colorSVG1)"/>
        </svg><p class="text-link">{{__('messages.publications')}}</p>
      </a>
    </li>
    <li>
      <a href="{{route("imports")}}" class="imports-link">
        <svg width="40" height="40" viewBox="5 0 64 64" xmlns="http://www.w3.org/2000/svg" aria-hidden="true" fill="none">
          <rect x="14" y="8" width="46" height="48" rx="3" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2"/>
          <line x1="20" y1="20" x2="54" y2="20" stroke="var(--colorSVG1)" stroke-width="2"/>
          <line x1="20" y1="28" x2="54" y2="28" stroke="var(--colorSVG1)" stroke-width="2"/>
          <line x1="20" y1="36" x2="46" y2="36" stroke="var(--colorSVG1)" stroke-width="2"/>
          <line x1="37" y1="2" x2="37" y2="14" stroke="var(--colorSVG1)" stroke-width="3" stroke-linecap="round"/>
          <polyline points="31,10 37,16 43,10" fill="none" stroke="var(--colorSVG1)" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"/>
        </svg><p class="text-link">{{__('messages.imports')}}</p>
      </a>
    </li>
    <li>
      <a href="{{route("settingsCompany")}}">
        <svg width="40" height="40" viewBox="0 8 64 64" fill="none">
          <g fill="var(--colorSVG1)">
            <path d="M32 20c1.1 0 2 .9 2 2v2a15 15 0 0 1 4.2 1.6l1.4-1.4a2 2 0 0 1 2.8 0l2.5 2.5a2 2 0 0 1 0 2.8l-1.4 1.4a15 15 0 0 1 1.6 4.2h2a2 2 0 0 1 2 2v3.5a2 2 0 0 1-2 2h-2a15 15 0 0 1-1.6 4.2l1.4 1.4a2 2 0 0 1 0 2.8l-2.5 2.5a2 2 0 0 1-2.8 0l-1.4-1.4a15 15 0 0 1-4.2 1.6v2a2 2 0 0 1-2 2h-3.5a2 2 0 0 1-2-2v-2a15 15 0 0 1-4.2-1.6l-1.4 1.4a2 2 0 0 1-2.8 0l-2.5-2.5a2 2 0 0 1 0-2.8l1.4-1.4a15 15 0 0 1-1.6-4.2h-2a2 2 0 0 1-2-2v-3.5a2 2 0 0 1 2-2h2a15 15 0 0 1 1.6-4.2l-1.4-1.4a2 2 0 0 1 0-2.8l2.5-2.5a2 2 0 0 1 2.8 0l1.4 1.4a15 15 0 0 1 4.2-1.6v-2c0-1.1.9-2 2-2h3.5z"/>
          </g>
          <circle cx="30.5" cy="38.5" r="6" fill="var(--colorSVG2)"/>
        </svg><p class="text-link">{{__('messages.settings')}}</p>
      </a>
    </li>
    @endif
  </ul>
  <form action="{{route("logOutEmployee")}}" method="post">
    @csrf
    <button type="submit" class="logout">
      <svg width="36" height="40" viewBox="0 5 48 30" fill="none" preserveAspectRatio="xMidYMid meet">
        <path d="M8 4 H26 M8 4 V34 H26" stroke="var(--colorSVG1)" stroke-width="2" fill="none" stroke-linejoin="round"/>
        <path d="M22 20 H42 M34 14 L42 20 L34 26" stroke="var(--colorSVG2)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
      </svg>{{__('messages.logout')}}
    </button>
  </form>
</div>
