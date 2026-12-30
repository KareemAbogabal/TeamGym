@extends('Company.Dashboard.homePageCompany')

@section('title', __('messages.progress-analysis'))

@section('class', 'coach-workspace-analysis')

@section('content')
<main class="cw-page">
  @php $logo = asset('images/header/Team-Gym.png'); @endphp

  <div class="cw-hero tg-hero">
    <div class="cw-hero__row">
      <div>
        <a href="{{ route('coachWorkspace') }}" class="cw-back">
          <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-arrow-left') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-arrow-left') }}"></use></svg></i> {{ __('messages.coach-workspace') }}
        </a>
        <span class="cw-eyebrow" style="display:block;margin-top:12px;">
          <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-chart-line') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-chart-line') }}"></use></svg></i> {{ __('messages.coach-area') }}
        </span>
        <h1 class="cw-title">{{ __('messages.progress-analysis') }}</h1>
        <p class="cw-subtitle">{{ __('messages.analysis-desc') }}</p>
      </div>
      <div class="cw-hero__actions">
        <a href="{{ route('coachWorkspace') }}" class="btn tg-btn">
          <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-users') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-users') }}"></use></svg></i> {{ $stats['clients'] }} {{ __('messages.clients') }}
        </a>
      </div>
    </div>
  </div>

  <div class="cw-stats">
    <div class="cw-stat">
      <div class="cw-stat__icon"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-users') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-users') }}"></use></svg></i></div>
      <div class="cw-stat__body">
        <span class="cw-stat__value">{{ $stats['clients'] }}</span>
        <span class="cw-stat__label">{{ __('messages.active-clients') }}</span>
      </div>
    </div>
    <div class="cw-stat">
      <div class="cw-stat__icon"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-calendar-check') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-calendar-check') }}"></use></svg></i></div>
      <div class="cw-stat__body">
        <span class="cw-stat__value">{{ $stats['sessions'] }}</span>
        <span class="cw-stat__label">{{ __('messages.sessions-month') }}</span>
      </div>
    </div>
    <div class="cw-stat">
      <div class="cw-stat__icon"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-heart-pulse') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-heart-pulse') }}"></use></svg></i></div>
      <div class="cw-stat__body">
        <span class="cw-stat__value">{{ $stats['inbody'] }}</span>
        <span class="cw-stat__label">{{ __('messages.inbody-readings') }}</span>
      </div>
    </div>
    <div class="cw-stat">
      <div class="cw-stat__icon"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-bullseye') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-bullseye') }}"></use></svg></i></div>
      <div class="cw-stat__body">
        <span class="cw-stat__value">{{ $stats['goals'] > 0 ? $stats['achieved'] . ' / ' . $stats['goals'] : '—' }}</span>
        <span class="cw-stat__label">{{ __('messages.goals-achieved') }}</span>
      </div>
    </div>
  </div>

  <section class="cw-section">
    <div class="cw-section__head">
      <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-calendar-days') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-calendar-days') }}"></use></svg></i> {{ __('messages.attendance-overview') }}</h2>
      <span class="cw-section__hint">{{ __('messages.attendance-hint') }}</span>
    </div>
    <div class="cw-chart">
      <canvas id="attendanceChart"
              data-labels='@json(array_values($months))'
              data-values='@json(array_values($totalsByMonth))'></canvas>
    </div>
  </section>

  @if (!empty($trend['datasets']))
    <section class="cw-section">
      <div class="cw-section__head">
        <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-weight-scale') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-weight-scale') }}"></use></svg></i> {{ __('messages.weight-trend') }}</h2>
        <span class="cw-section__hint">{{ __('messages.weight-hint') }}</span>
      </div>
      <div class="cw-chart">
        <canvas id="weightChart"
                data-labels='@json($trend['labels'])'
                data-datasets='@json($trend['datasets'] ?? [])'></canvas>
      </div>
    </section>
  @endif

  <section class="cw-section">
    <div class="cw-section__head">
      <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-user-gear') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-user-gear') }}"></use></svg></i> {{ __('messages.client-progress') }}</h2>
      <span class="cw-section__hint">{{ __('messages.client-progress-hint') }}</span>
    </div>

    @if ($rows->isEmpty())
      <div class="cw-empty">
        <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-users-slash') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-users-slash') }}"></use></svg></i>
        <p>{{ __('messages.no-active-clients') }}</p>
      </div>
    @else
      <div class="cw-analysis-grid">
        @foreach ($rows as $row)
          @php
            $latest = $row['latest'];
            $deltaGood = [
              'weight' => $row['delta']['weight'] !== null && $row['delta']['weight'] <= 0,
              'pbf' => $row['delta']['pbf'] !== null && $row['delta']['pbf'] <= 0,
              'smm' => $row['delta']['smm'] !== null && $row['delta']['smm'] >= 0,
              'fat_mass' => $row['delta']['fat_mass'] !== null && $row['delta']['fat_mass'] <= 0,
            ];
          @endphp
          <div class="cw-analysis-card">
            <div class="cw-analysis-card__head">
              <a href="{{ route('coachWorkspace.show', ['code_client' => $row['client']->code]) }}" class="cw-avatar">
                <div class="cw-avatar__inner">
                  <img src="{{ $row['client']->img ? asset('images/subscribers/' . $row['client']->img) : $logo }}"
                       alt="{{ $row['name'] }}"
                       onerror="this.onerror=null;this.src='{{ $logo }}'"
                       loading="lazy">
                </div>
              </a>
              <div class="cw-analysis-card__title">
                <h3 class="cw-request-card__name">
                  <a href="{{ route('coachWorkspace.show', ['code_client' => $row['client']->code]) }}">{{ $row['name'] }}</a>
                </h3>
                <span class="cw-chip cw-chip--active">
                  <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-calendar-check') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-calendar-check') }}"></use></svg></i> {{ $row['sessionsLastMonth'] }} {{ __('messages.sessions-month') }}
                </span>
              </div>
              @if ($row['latest'])
                <span class="cw-chip cw-chip--gold"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-calendar-days') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-calendar-days') }}"></use></svg></i> {{ $row['latest']->measured_at?->format('d M Y') }}</span>
              @endif
            </div>

            @if ($latest)
              <div class="cw-metrics">
                <div class="cw-metric cw-metric--primary">
                  <span class="cw-metric__label">{{ __('messages.weight') }}</span>
                  <span class="cw-metric__value">{{ number_format((float) $latest->weight, 1) }}<span class="cw-metric__unit"> kg</span></span>
                  @include('Company.Dashboard.Pages.partials.delta_badge', ['value' => $row['delta']['weight'], 'good' => $deltaGood['weight']])
                </div>
                <div class="cw-metric">
                  <span class="cw-metric__label">{{ __('messages.body-fat') }}</span>
                  <span class="cw-metric__value">{{ number_format((float) $latest->pbf, 1) }}<span class="cw-metric__unit"> %</span></span>
                  @include('Company.Dashboard.Pages.partials.delta_badge', ['value' => $row['delta']['pbf'], 'good' => $deltaGood['pbf']])
                </div>
                <div class="cw-metric">
                  <span class="cw-metric__label">{{ __('messages.smm') }}</span>
                  <span class="cw-metric__value">{{ number_format((float) $latest->smm, 1) }}<span class="cw-metric__unit"> kg</span></span>
                  @include('Company.Dashboard.Pages.partials.delta_badge', ['value' => $row['delta']['smm'], 'good' => $deltaGood['smm']])
                </div>
                <div class="cw-metric">
                  <span class="cw-metric__label">{{ __('messages.fat-mass') }}</span>
                  <span class="cw-metric__value">{{ number_format((float) $latest->fat_mass, 1) }}<span class="cw-metric__unit"> kg</span></span>
                  @include('Company.Dashboard.Pages.partials.delta_badge', ['value' => $row['delta']['fat_mass'], 'good' => $deltaGood['fat_mass']])
                </div>
              </div>
            @else
              <div class="cw-empty" style="padding:14px;">
                <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-heart-pulse') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-heart-pulse') }}"></use></svg></i>
                <p>{{ __('messages.no-inbody-yet') }}</p>
              </div>
            @endif

            <div class="cw-analysis-card__goals">
              <div class="cw-analysis-card__goals-head">
                <span class="cw-chip">
                  <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-bullseye') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-bullseye') }}"></use></svg></i> {{ __('messages.goals') }}: {{ $row['achievedCount'] }} / {{ $row['goalsCount'] }}
                </span>
                @if ($row['progressPercent'] !== null)
                  <span class="cw-analysis-card__pct">{{ $row['progressPercent'] }}%</span>
                @endif
              </div>
              <div class="cw-progress">
                <div class="cw-progress__track">
                  <div class="cw-progress__fill" style="width: {{ $row['progressPercent'] ?? 0 }}%"></div>
                </div>
              </div>
              @if ($row['goalsCount'] === 0)
                <p class="ws-muted">{{ __('messages.no-goals') }}</p>
              @endif
            </div>
          </div>
        @endforeach
      </div>
    @endif
  </section>
</main>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script src="{{ asset('js/Company/pages/coach_analysis.js') }}"></script>
@endsection