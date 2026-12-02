@extends('Company.Dashboard.homePageCompany')

@section('title', __('messages.coach-workspace'))

@section('class', 'coach-workspace')

@section('content')
<main class="cw-page">
  @php $logo = asset('images/header/Team-Gym.png'); @endphp

  {{-- Hero --}}
  <div class="cw-hero">
    <div class="cw-hero__row">
      <div>
        <span class="cw-eyebrow"><i class="fa-solid fa-dumbbell"></i> {{ __('messages.coach-area') }}</span>
        <h1 class="cw-title">{{ __('messages.coach-workspace') }}</h1>
        <p class="cw-subtitle">{{ __('messages.coach-workspace-desc') }}</p>
      </div>
      <div class="cw-hero__actions">
        <a href="{{ route('coachWorkspace.requests') }}" class="tg-btn tg-btn--ghost">
          <i class="fa-solid fa-envelope"></i> {{ __('messages.training-requests') }}
          @if (($pendingRequests ?? 0) > 0)
            <span class="ws-badge">{{ $pendingRequests }}</span>
          @endif
        </a>
        <button type="button" class="tg-btn tg-btn--primary" data-follow="coach-summon">
          <i class="fa-solid fa-user-plus"></i> {{ __('messages.coach-requests-client') }}
        </button>
      </div>
    </div>
  </div>

  {{-- Stats --}}
  <div class="cw-stats">
    <div class="cw-stat">
      <div class="cw-stat__icon"><i class="fa-solid fa-users"></i></div>
      <div class="cw-stat__body">
        <span class="cw-stat__value">{{ $activeClientCount ?? $assignments->total() }}</span>
        <span class="cw-stat__label">{{ __('messages.active-clients') }}</span>
      </div>
    </div>
    <div class="cw-stat">
      <div class="cw-stat__icon"><i class="fa-solid fa-envelope-open-text"></i></div>
      <div class="cw-stat__body">
        <span class="cw-stat__value">{{ $pendingRequests ?? 0 }}</span>
        <span class="cw-stat__label">{{ __('messages.training-requests') }}</span>
      </div>
    </div>
    <div class="cw-stat">
      <div class="cw-stat__icon"><i class="fa-solid fa-clipboard-list"></i></div>
      <div class="cw-stat__body">
        <span class="cw-stat__value">{{ $workoutPlansCount ?? 0 }}</span>
        <span class="cw-stat__label">{{ __('messages.workout-plans') }}</span>
      </div>
    </div>
    <div class="cw-stat">
      <div class="cw-stat__icon"><i class="fa-solid fa-utensils"></i></div>
      <div class="cw-stat__body">
        <span class="cw-stat__value">{{ $dietPlansCount ?? 0 }}</span>
        <span class="cw-stat__label">{{ __('messages.diet-plans') }}</span>
      </div>
    </div>
    @if ($profile)
      <div class="cw-stat">
        <div class="cw-stat__icon"><i class="fa-solid fa-gauge-high"></i></div>
        <div class="cw-stat__body">
          <span class="cw-stat__value">{{ $activeClientCount ?? $assignments->total() }}/{{ $profile->max_active_clients }}</span>
          <span class="cw-stat__label">{{ __('messages.capacity') }}</span>
        </div>
      </div>
    @endif
  </div>

  {{-- Request-client dialog --}}
  <x-components::main-card state="coach-summon" dataFollow="coach-summon" extraClass="cw-dialog">
    <div class="body-card">
      <p class="cw-dialog__title"><i class="fa-solid fa-user-plus"></i> {{ __('messages.coach-requests-client') }}</p>
      <form id="coach-summon-form" method="post" action="{{ route('coachManagement.requestClient') }}">
        @csrf
        <div class="cw-field">
          <label for="summon-client">{{ __('messages.choose-client') }}</label>
          <select id="summon-client" name="code_client" required>
            <option value="">{{ __('messages.choose-client') }}</option>
            @foreach ($clients as $c)
              <option value="{{ $c->code }}">{{ $c->fname }} {{ $c->lname }}</option>
            @endforeach
          </select>
        </div>
        <div class="cw-field">
          <label for="summon-reason">{{ __('messages.reason-optional') }}</label>
          <input id="summon-reason" type="text" name="reason" placeholder="{{ __('messages.reason-optional') }}">
        </div>
        <div class="button-row-card">
          <div class="buttons">
            <x-components::close-button />
            <button type="submit" class="tg-btn tg-btn--primary"><i class="fa-solid fa-paper-plane"></i> {{ __('messages.request') }}</button>
          </div>
        </div>
      </form>
    </div>
  </x-components::main-card>

  {{-- Filters --}}
  <section class="cw-section">
    <form method="get" action="{{ route('coachWorkspace') }}" class="cw-filter-form" style="display:flex;gap:.5rem;flex-wrap:wrap;margin-bottom:1rem;">
      <input type="search" name="q" value="{{ $q ?? '' }}" placeholder="{{ __('messages.search') }}" class="tg-input">
      <select name="sort" class="tg-select">
        <option value="name" @selected(($sort ?? 'name') === 'name')>{{ __('messages.name') }}</option>
        <option value="recent_attendance" @selected(($sort ?? '') === 'recent_attendance')>{{ __('messages.recent-attendance') }}</option>
        <option value="recent_inbody" @selected(($sort ?? '') === 'recent_inbody')>{{ __('messages.recent-inbody') }}</option>
        <option value="attention" @selected(($sort ?? '') === 'attention')>{{ __('messages.attention') }}</option>
      </select>
      <select name="status" class="tg-select">
        <option value="active" @selected(($statusFilter ?? 'active') === 'active')>{{ __('messages.active') }}</option>
        <option value="ended" @selected(($statusFilter ?? '') === 'ended')>{{ __('messages.ended') }}</option>
        <option value="all" @selected(($statusFilter ?? '') === 'all')>{{ __('messages.all') }}</option>
      </select>
      <select name="attendance" class="tg-select">
        <option value="all" @selected(($attendanceFilter ?? 'all') === 'all')>{{ __('messages.attendance') }}</option>
        <option value="inside" @selected(($attendanceFilter ?? '') === 'inside')>{{ __('messages.inside') }}</option>
        <option value="outside" @selected(($attendanceFilter ?? '') === 'outside')>{{ __('messages.outside') }}</option>
        <option value="inactive" @selected(($attendanceFilter ?? '') === 'inactive')>{{ __('messages.inactive') }}</option>
      </select>
      <select name="inbody" class="tg-select">
        <option value="all" @selected(($inbodyFilter ?? 'all') === 'all')>{{ __('messages.inbody') }}</option>
        <option value="stale" @selected(($inbodyFilter ?? '') === 'stale')>{{ __('messages.outdated') }}</option>
        <option value="current" @selected(($inbodyFilter ?? '') === 'current')>{{ __('messages.current') }}</option>
      </select>
      <select name="plan" class="tg-select">
        <option value="all" @selected(($planFilter ?? 'all') === 'all')>{{ __('messages.plans') }}</option>
        <option value="missing_workout" @selected(($planFilter ?? '') === 'missing_workout')>{{ __('messages.missing-workout') }}</option>
        <option value="missing_diet" @selected(($planFilter ?? '') === 'missing_diet')>{{ __('messages.missing-diet') }}</option>
        <option value="missing_both" @selected(($planFilter ?? '') === 'missing_both')>{{ __('messages.missing-both') }}</option>
      </select>
      <label><input type="checkbox" name="attention" value="1" @checked($attentionOnly ?? false)> {{ __('messages.attention') }}</label>
      <button type="submit" class="tg-btn tg-btn--primary">{{ __('messages.filter') }}</button>
    </form>
  </section>

  {{-- Active clients --}}
  <section class="cw-section">
    <div class="cw-section__head">
      <h2 class="cw-section__title"><i class="fa-solid fa-users"></i> {{ __('messages.active-clients-list') }}</h2>
      <span class="cw-section__hint">{{ $assignments->total() }} {{ __('messages.clients') }}</span>
    </div>

    @if ($assignments->isEmpty())
      <div class="cw-empty">
        <i class="fa-solid fa-users-slash"></i>
        <p>{{ __('messages.no-active-clients') }}</p>
      </div>
    @else
      <div class="cw-client-grid">
        @foreach ($assignments as $assignment)
          @if ($assignment->client)
            <div class="cw-client-card">
              <a class="cw-avatar" href="{{ route('coachWorkspace.show', ['code_client' => $assignment->client->code]) }}">
                <div class="cw-avatar__inner">
                  <img src="{{ $assignment->client->img ? asset('images/subscribers/' . $assignment->client->img) : $logo }}"
                       alt="{{ $assignment->client->fname }}"
                       onerror="this.onerror=null;this.src='{{ $logo }}'"
                       loading="lazy">
                </div>
              </a>
              @php
                $clientCode = $assignment->client->code;
                $isInside = in_array($clientCode, $openClientCodes ?? [], true);
                $lastVisit = ($lastAttendanceByClient ?? collect())->get($clientCode);
                $latestInbody = ($latestInbodyByClient ?? collect())->get($clientCode);
                $hasWorkout = in_array($clientCode, $activeWorkoutCodes ?? [], true);
                $hasDiet = in_array($clientCode, $activeDietCodes ?? [], true);
                $isAttention = in_array($clientCode, $attentionCodes ?? [], true);
              @endphp
              <div class="cw-client-card__body">
                <h3 class="cw-client-card__name">
                  <a href="{{ route('coachWorkspace.show', ['code_client' => $assignment->client->code]) }}">
                    {{ $assignment->client->fname }} {{ $assignment->client->lname }}
                  </a>
                </h3>
                <p class="cw-client-card__meta">
                  <span class="cw-chip cw-chip--gold">{{ $assignment->client->category }}</span>
                  <span>{{ __('messages.coach-since') }}
                    {{ $assignment->started_at ? $assignment->started_at->format('d M Y') : '-' }}</span>
                </p>
                <p class="cw-client-card__meta">
                  <span class="cw-chip {{ $isInside ? 'cw-chip--inside' : 'cw-chip--outside' }}">{{ $isInside ? __('messages.inside') : __('messages.outside') }}</span>
                  <span>{{ __('messages.last-visit') }}: {{ $lastVisit ? \Carbon\Carbon::parse($lastVisit)->format('d M Y') : '-' }}</span>
                </p>
                <p class="cw-client-card__meta">
                  <span>{{ __('messages.inbody') }}: {{ $latestInbody && $latestInbody->measured_at ? $latestInbody->measured_at->format('d M Y') : '-' }}</span>
                  @if ($latestInbody && $latestInbody->weight) <span>{{ $latestInbody->weight }} kg</span> @endif
                </p>
                <p class="cw-client-card__meta">
                  <span>{{ __('messages.workout') }}: {{ $hasWorkout ? __('messages.active') : __('messages.missing') }}</span>
                  <span>{{ __('messages.diet') }}: {{ $hasDiet ? __('messages.active') : __('messages.missing') }}</span>
                  @if ($isAttention) <span class="cw-chip cw-chip--attention">{{ __('messages.attention') }}</span> @endif
                </p>
              </div>
              <div class="cw-client-card__actions">
                <a href="{{ route('coachWorkspace.show', ['code_client' => $assignment->client->code]) }}"
                   class="cw-icon-btn" title="{{ __('messages.client-workspace') }}">
                  <i class="fa-solid fa-arrow-right"></i>
                </a>
                <a href="{{ route('coachWorkspace.workout', ['code_client' => $assignment->client->code]) }}"
                   class="cw-icon-btn cw-icon-btn--gold" title="{{ __('messages.write-exercises') }}">
                  <i class="fa-solid fa-dumbbell"></i>
                </a>
              </div>
            </div>
          @endif
        @endforeach
      </div>
      <div class="cw-pagination" style="margin-top:1rem;">
        {{ $assignments->links() }}
      </div>
    @endif
  </section>
</main>
@endsection
