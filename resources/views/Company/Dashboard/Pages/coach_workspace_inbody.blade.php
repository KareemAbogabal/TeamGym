@extends('Company.Dashboard.homePageCompany')

@section('title', __('messages.body-analysis') . ' — ' . $client->fname . ' ' . $client->lname)

@section('class', 'coach-workspace-inbody')

@section('content')
<main class="cw-page">
  @php $logo = asset('images/header/Team-Gym.png'); @endphp

  <div class="cw-hero tg-hero">
    <div class="cw-hero__row">
      <div class="cw-client-head">
        <div class="cw-avatar cw-avatar--lg">
          <div class="cw-avatar__inner">
            <img src="{{ $client->img ? asset('images/subscribers/' . $client->img) : $logo }}"
                 alt="{{ $client->fname }}"
                 onerror="this.onerror=null;this.src='{{ $logo }}'">
          </div>
        </div>
        <div class="cw-client-head__body">
          <a href="{{ route('coachWorkspace.show', ['code_client' => $client->code]) }}" class="cw-back">
            <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-arrow-left') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-arrow-left') }}"></use></svg></i> {{ __('messages.coach-workspace') }}
          </a>
          <h1 class="cw-client-head__name">{{ $client->fname }} {{ $client->lname }}</h1>
          <p class="cw-client-head__meta">
            <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-heart-pulse') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-heart-pulse') }}"></use></svg></i> {{ __('messages.body-analysis') }}
          </p>
        </div>
      </div>
      <div class="cw-hero__actions">
        <div class="cw-field" style="margin:0;min-width:220px;">
          <label for="inbody-client">{{ __('messages.choose-a-client') }}</label>
          <select id="inbody-client" name="choose"
                  onchange="if (this.value) window.location = '{{ route('coachWorkspace.inbody', ['code_client' => '__CODE__']) }}'.replace('__CODE__', this.value);">
            @foreach ($clients as $c)
              <option value="{{ $c->code }}" @if($c->code === $client->code) selected @endif>{{ $c->fname }} {{ $c->lname }}</option>
            @endforeach
          </select>
        </div>
      </div>
    </div>
  </div>

  @if ($latest)
    <section class="cw-inbody">
      <header class="cw-inbody__head">
        <h2><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-heart-pulse') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-heart-pulse') }}"></use></svg></i> {{ __('messages.inbody-analysis-card') }}</h2>
        <span class="cw-inbody__date">{{ $latest->measured_at?->format('d M Y') }}</span>
      </header>

      <div class="cw-metrics">
        <div class="cw-metric cw-metric--primary">
          <span class="cw-metric__label">{{ __('messages.weight') }}</span>
          <span class="cw-metric__value">{{ $latest->weight }}</span>
          <span class="cw-metric__unit">kg</span>
        </div>
        <div class="cw-metric">
          <span class="cw-metric__label">BMI</span>
          <span class="cw-metric__value">{{ $latest->bmi }}</span>
          <span class="cw-metric__unit">kg/m²</span>
        </div>
        <div class="cw-metric">
          <span class="cw-metric__label">PBF</span>
          <span class="cw-metric__value">{{ $latest->pbf }}</span>
          <span class="cw-metric__unit">%</span>
        </div>
        <div class="cw-metric">
          <span class="cw-metric__label">SMM</span>
          <span class="cw-metric__value">{{ $latest->smm }}</span>
          <span class="cw-metric__unit">kg</span>
        </div>
        <div class="cw-metric">
          <span class="cw-metric__label">{{ __('messages.kcal') }}</span>
          <span class="cw-metric__value">{{ $latest->kcal }}</span>
          <span class="cw-metric__unit">kcal</span>
        </div>
        <div class="cw-metric">
          <span class="cw-metric__label">{{ __('messages.body-water') }}</span>
          <span class="cw-metric__value">{{ $latest->water }}</span>
          <span class="cw-metric__unit">L</span>
        </div>
        <div class="cw-metric">
          <span class="cw-metric__label">{{ __('messages.fat-mass') }}</span>
          <span class="cw-metric__value">{{ $latest->fat_mass }}</span>
          <span class="cw-metric__unit">kg</span>
        </div>
        <div class="cw-metric">
          <span class="cw-metric__label">{{ __('messages.protein') }}</span>
          <span class="cw-metric__value">{{ $latest->protein }}</span>
          <span class="cw-metric__unit">kg</span>
        </div>
      </div>

      <div class="cw-inbody__balance">
        <h3>{{ __('messages.lean-mass') }}</h3>
        <div class="cw-balance-grid">
          <div><span>{{ __('messages.arm-lean') }} (L)</span><span>{{ $latest->left_arm_lean }}</span></div>
          <div><span>{{ __('messages.arm-lean') }} (R)</span><span>{{ $latest->right_arm_lean }}</span></div>
          <div><span>{{ __('messages.leg-lean') }} (L)</span><span>{{ $latest->left_leg_lean }}</span></div>
          <div><span>{{ __('messages.leg-lean') }} (R)</span><span>{{ $latest->right_leg_lean }}</span></div>
        </div>
        <h3>{{ __('messages.fat-mass') }}</h3>
        <div class="cw-balance-grid">
          <div><span>{{ __('messages.arm-fat') }} (L)</span><span>{{ $latest->left_arm_fat }}</span></div>
          <div><span>{{ __('messages.arm-fat') }} (R)</span><span>{{ $latest->right_arm_fat }}</span></div>
          <div><span>{{ __('messages.leg-fat') }} (L)</span><span>{{ $latest->left_leg_fat }}</span></div>
          <div><span>{{ __('messages.leg-fat') }} (R)</span><span>{{ $latest->right_leg_fat }}</span></div>
        </div>
      </div>

      @if ($latest->image_path)
        <div class="inbody-card-img" style="margin-top:18px;">
          <img src="{{ asset($latest->image_path) }}" alt="InBody report" loading="lazy">
        </div>
      @endif
    </section>
  @else
    <div class="cw-empty">
      <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-file-medical') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-file-medical') }}"></use></svg></i>
      <p>{{ __('messages.no-inbody-selected') }}</p>
    </div>
  @endif

  <section class="cw-section">
    <div class="cw-section__head">
      <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-clock-rotate-left') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-clock-rotate-left') }}"></use></svg></i> {{ __('messages.client-inbody') }}</h2>
    </div>
    <x-components::table :header="[__('messages.date'), __('messages.weight'), 'BMI', 'PBF', 'SMM', __('messages.kcal')]">
      @forelse ($measurements as $m)
        <div class="row">
          <p>{{ $m->measured_at?->format('d M Y') }}</p>
          <p>{{ $m->weight }}</p>
          <p>{{ $m->bmi }}</p>
          <p>{{ $m->pbf }}</p>
          <p>{{ $m->smm }}</p>
          <p>{{ $m->kcal }}</p>
        </div>
      @empty
        <div class="row"><p class="empty-row">{{ __('messages.no-inbody') }}</p></div>
      @endforelse
    </x-components::table>
  </section>
</main>
@endsection
