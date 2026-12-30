@extends('Company.Dashboard.homePageCompany')

@section('title', $client->fname . ' ' . $client->lname)

@section('class', 'coach-workspace-client')

@section('content')
<main class="cw-page">
  @php $logo = asset('images/header/Team-Gym.png'); @endphp

  {{-- Client hero + sub-navigation --}}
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
          <a href="{{ route('coachWorkspace') }}" class="cw-back">
            <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-arrow-left') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-arrow-left') }}"></use></svg></i> {{ __('messages.coach-workspace') }}
          </a>
          <h1 class="cw-client-head__name">{{ $client->fname }} {{ $client->lname }}</h1>
          <p class="cw-client-head__meta">
            <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-user') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-user') }}"></use></svg></i> {{ $client->code }}
            @if ($client->category)
              &middot; <span class="cw-chip cw-chip--gold">{{ $client->category }}</span>
            @endif
            @if ($activeAssignment)
              &middot; <span class="cw-chip cw-chip--active">{{ __('messages.active-coach') }}</span>
            @endif
          </p>
        </div>
      </div>
      <div class="cw-hero__actions">
        <a href="{{ route('coachWorkspace.workout', ['code_client' => $client->code]) }}" class="tg-btn tg-btn--primary">
          <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-dumbbell') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-dumbbell') }}"></use></svg></i> {{ __('messages.write-exercises') }}
        </a>
        <a href="{{ route('coachWorkspace.inbody', ['code_client' => $client->code]) }}" class="tg-btn tg-btn--ghost">
          <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-heart-pulse') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-heart-pulse') }}"></use></svg></i> {{ __('messages.body-analysis') }}
        </a>
      </div>
    </div>

    <div class="cw-tabs" style="margin-top:18px;">
      <a class="cw-tab is-active" href="{{ route('coachWorkspace.show', ['code_client' => $client->code]) }}">
        <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-house') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-house') }}"></use></svg></i> {{ __('messages.coach-workspace') }}
      </a>
      <a class="cw-tab" href="{{ route('coachWorkspace.workout', ['code_client' => $client->code]) }}">
        <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-dumbbell') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-dumbbell') }}"></use></svg></i> {{ __('messages.write-exercises') }}
      </a>
      <a class="cw-tab" href="{{ route('coachWorkspace.inbody', ['code_client' => $client->code]) }}">
        <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-heart-pulse') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-heart-pulse') }}"></use></svg></i> {{ __('messages.body-analysis') }}
      </a>
    </div>
  </div>

  {{-- Overview stats --}}
  <div class="cw-stats">
    <div class="cw-stat">
      <div class="cw-stat__icon"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-clipboard-list') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-clipboard-list') }}"></use></svg></i></div>
      <div class="cw-stat__body">
        <span class="cw-stat__value">{{ $workoutPlans->count() }}</span>
        <span class="cw-stat__label">{{ __('messages.workout-plans') }}</span>
      </div>
    </div>
    <div class="cw-stat">
      <div class="cw-stat__icon"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-utensils') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-utensils') }}"></use></svg></i></div>
      <div class="cw-stat__body">
        <span class="cw-stat__value">{{ $dietPlans->count() }}</span>
        <span class="cw-stat__label">{{ __('messages.diet-plans') }}</span>
      </div>
    </div>
    <div class="cw-stat">
      <div class="cw-stat__icon"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-bullseye') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-bullseye') }}"></use></svg></i></div>
      <div class="cw-stat__body">
        <span class="cw-stat__value">{{ $goals->count() }}</span>
        <span class="cw-stat__label">{{ __('messages.goals') }}</span>
      </div>
    </div>
    <div class="cw-stat">
      <div class="cw-stat__icon"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-note-sticky') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-note-sticky') }}"></use></svg></i></div>
      <div class="cw-stat__body">
        <span class="cw-stat__value">{{ $notes->count() }}</span>
        <span class="cw-stat__label">{{ __('messages.private-notes') }}</span>
      </div>
    </div>
  </div>

  {{-- Client overview summary --}}
  <section class="cw-section">
    <div class="cw-section__head">
      <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-circle-info') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-circle-info') }}"></use></svg></i> {{ __('messages.overview') }}</h2>
    </div>
    <div class="cw-grid-2">
      <div>
        <p><strong>{{ __('messages.last-visit') }}:</strong> {{ $progress->first()?->entrance_at?->format('d M Y H:i') ?: '-' }}</p>
        <p><strong>{{ __('messages.inbody') }}:</strong> {{ $inbodyLatest?->measured_at?->format('d M Y') ?: '-' }}</p>
        <p><strong>{{ __('messages.weight') }}:</strong> {{ $inbodyLatest?->weight ?: '-' }}</p>
      </div>
      <div>
        <p><strong>{{ __('messages.membership') }}:</strong> {{ $membershipSummary['current_plan'] ?: '-' }}</p>
        <p><strong>{{ __('messages.total') }}:</strong> {{ $paymentSummary['totals']['total'] }}</p>
        <p><strong>{{ __('messages.paid') }}:</strong> {{ $paymentSummary['totals']['paid'] }}</p>
        <p><strong>{{ __('messages.residual') }}:</strong> {{ $paymentSummary['totals']['remaining'] }}</p>
      </div>
    </div>
  </section>

  {{-- InBody comparison --}}
  @php
    $inbodyList = collect($inbody ?? []);
    $latestInbody = $inbodyList->first();
    $previousInbody = $inbodyList->skip(1)->first();
  @endphp
  @if ($latestInbody)
  <section class="cw-section">
    <div class="cw-section__head">
      <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-heart-pulse') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-heart-pulse') }}"></use></svg></i> {{ __('messages.inbody-comparison') }}</h2>
    </div>
    <x-components::table :header="[__('messages.metric'), __('messages.latest'), __('messages.previous'), __('messages.change')]">
      @foreach (['weight','bmi','pbf','smm'] as $metric)
        @php
          $latestValue = $latestInbody->{$metric};
          $previousValue = $previousInbody?->{$metric};
          $change = (is_numeric($latestValue) && is_numeric($previousValue)) ? round((float)$latestValue - (float)$previousValue, 2) : null;
        @endphp
        <div class="row">
          <p>{{ strtoupper($metric) }}</p>
          <p>{{ is_null($latestValue) ? '-' : $latestValue }}</p>
          <p>{{ is_null($previousValue) ? '-' : $previousValue }}</p>
          <p>{{ is_null($change) ? '-' : $change }}</p>
        </div>
      @endforeach
    </x-components::table>
    <p class="cw-muted">{{ __('messages.inbody-source') }}: {{ $latestInbody->source ?: '-' }}{{ $latestInbody->measured_at ? ' · ' . $latestInbody->measured_at->format('d M Y') : '' }}</p>
  </section>
  @endif

  <div class="cw-grid-2">
  {{-- Supplement purchases --}}
  <section class="cw-section">
    <div class="cw-section__head">
      <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-cart-shopping') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-cart-shopping') }}"></use></svg></i> {{ __('messages.supplement-purchases') }}</h2>
    </div>
    <x-components::table :header="[__('messages.order-name'), __('messages.date'), __('messages.amount'), __('messages.paid'), __('messages.residual'), __('messages.status')]">
      @forelse ($purchaseSummary['purchases'] as $purchase)
        <div class="row">
          <p>{{ $purchase['product_name'] }}</p>
          <p>{{ $purchase['purchased_at']?->format('d M Y') }}</p>
          <p>{{ $purchase['total'] }}</p>
          <p>{{ $purchase['paid'] }}</p>
          <p>{{ $purchase['remaining'] }}</p>
          <p><span class="cw-chip cw-chip--muted">{{ $purchase['payment_status'] }}</span></p>
        </div>
      @empty
        <div class="row"><p class="empty-row">{{ __('messages.no-purchases') }}</p></div>
      @endforelse
    </x-components::table>
  </section>

  {{-- Membership --}}
  <section class="cw-section">
    <div class="cw-section__head">
      <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-id-card') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-id-card') }}"></use></svg></i> {{ __('messages.membership') }}</h2>
    </div>
    @if (!empty($membershipSummary['memberships']))
      <x-components::table :header="[__('messages.package'), __('messages.status'), __('messages.start-date'), __('messages.end-date')]">
        @foreach ($membershipSummary['memberships'] as $m)
          <div class="row">
            <p>{{ $m['package_name'] }}</p>
            <p>{{ $m['status'] }}</p>
            <p>{{ $m['starts_at']?->format('d M Y') ?: '-' }}</p>
            <p>{{ $m['ends_at']?->format('d M Y') ?: __('messages.unavailable') }}</p>
          </div>
        @endforeach
      </x-components::table>
    @else
      <p class="cw-muted">{{ __('messages.no-membership-data') }}</p>
    @endif
    @if ($membershipSummary['system_subscription'])
      <p class="cw-muted">{{ __('messages.system-subscription') }}: {{ $membershipSummary['system_subscription']['plan_name'] }} ({{ __('messages.purchase-date') }}: {{ $membershipSummary['system_subscription']['purchase_date']?->format('d M Y') }}) — {{ __('messages.expiry-unavailable') }}</p>
    @endif
  </section>
  </div>

  {{-- Workout plans --}}
  <section class="cw-section">
    <div class="cw-section__head">
      <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-dumbbell') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-dumbbell') }}"></use></svg></i> {{ __('messages.workout-plans') }}</h2>
      <a class="tg-btn tg-btn--primary" href="{{ route('coachWorkspace.workout', ['code_client' => $client->code]) }}">
        <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-plus') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-plus') }}"></use></svg></i> {{ __('messages.add-workout-plan') }}
      </a>
    </div>

    <x-components::table :header="[__('messages.plan-title'), __('messages.status'), __('messages.date'), '']">
      @forelse ($workoutPlans as $plan)
        <div class="row">
          <p class="search">{{ $plan->title }}</p>
          <p><span class="cw-chip cw-chip--muted">{{ $plan->status }}</span></p>
          <p>{{ $plan->created_at?->format('d M Y') }}</p>
          <div class="content-row">
            <a class="tg-btn tg-btn--ghost" href="{{ route('coachWorkspace.workout.edit', ['code_client' => $client->code, 'plan' => $plan->id]) }}">
              {{ __('messages.edit-workout-plan') }}
            </a>
            <form method="post" action="{{ route('coachWorkspace.workout.status', ['code_client' => $client->code, 'plan' => $plan->id]) }}">
              @csrf
              <select name="status" onchange="this.form.submit()">
                @foreach (['active','paused','archived','draft'] as $s)
                  <option value="{{ $s }}" @if($plan->status === $s) selected @endif>{{ __('messages.status-' . $s) }}</option>
                @endforeach
              </select>
            </form>
          </div>
        </div>
      @empty
        <div class="row"><p class="empty-row">{{ __('messages.no-workout-plans') }}</p></div>
      @endforelse
    </x-components::table>

    @if ($workoutPlans->isNotEmpty())
      <div class="cw-plan-details" style="margin-top:16px;">
        @foreach ($workoutPlans as $plan)
          <details class="cw-plan">
            <summary>
              <span class="cw-plan__title">{{ $plan->title }}</span>
              <span class="cw-plan__meta">{{ $plan->status }} &middot; v{{ $plan->version }}</span>
            </summary>
            <div class="cw-plan__body">
              @if ($plan->description)
                <p class="ws-plan-desc">{{ $plan->description }}</p>
              @endif
              @foreach ($plan->days as $day)
                <div class="cw-day">
                  <h4 class="cw-day__name">{{ $day->day_name }}</h4>
                  @if ($day->coach_note)
                    <p class="ws-plan-desc">{{ $day->coach_note }}</p>
                  @endif
                  @forelse ($day->exercises as $ex)
                    <div class="cw-exercise-row">
                      <div class="cw-exercise-row__info">
                        <p class="cw-exercise-row__name">{{ $ex->exercise_name }}</p>
                        <p class="cw-exercise-row__stats">
                          @if ($ex->sets){{ __('messages.sets') }}: {{ $ex->sets }}@endif
                          @if ($ex->repetitions) &middot; {{ __('messages.repetitions') }}: {{ $ex->repetitions }}@endif
                          @if ($ex->weight) &middot; {{ __('messages.weight') }}: {{ $ex->weight }}@endif
                          @if ($ex->rest_seconds) &middot; {{ __('messages.rest-seconds') }}: {{ $ex->rest_seconds }}@endif
                          @if ($ex->duration_minutes) &middot; {{ __('messages.duration-minutes') }}: {{ $ex->duration_minutes }}@endif
                        </p>
                      </div>
                      <div class="cw-exercise-row__media">
                        @if ($ex->image_path)
                          <a href="{{ asset($ex->image_path) }}" target="_blank" rel="noopener">
                            <img src="{{ asset($ex->image_path) }}" alt="{{ $ex->exercise_name }}" loading="lazy">
                          </a>
                        @endif
                        @if ($ex->video_path)
                          <video controls preload="metadata" src="{{ asset($ex->video_path) }}" muted></video>
                        @endif
                      </div>
                      @if ($ex->latestCompletion)
                        <p class="cw-exercise-row__completion">
                          {{ __('messages.last-completion') }}
                          @if ($ex->latestCompletion->completion_type === 'substituted')
                            · {{ __('messages.substituted') }}
                          @endif
                          · {{ $ex->latestCompletion->performed_exercise_name }}
                        </p>
                      @endif
                      @if ($ex->is_locked && $plan->status === 'active')
                        <form method="post" action="{{ route('coachWorkspace.workout-exercise.reopen', ['code_client' => $client->code, 'exercise' => $ex->id]) }}">
                          @csrf
                          <button class="tg-btn tg-btn--primary" type="submit">{{ __('messages.allow-exercise-again') }}</button>
                        </form>
                      @endif
                    </div>
                  @empty
                    <p class="cw-muted">{{ __('messages.no-exercises') }}</p>
                  @endforelse
                </div>
              @endforeach
            </div>
          </details>
        @endforeach
      </div>
    @endif
  </section>

  {{-- Diet plans --}}
  <section class="cw-section">
    <div class="cw-section__head">
      <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-utensils') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-utensils') }}"></use></svg></i> {{ __('messages.diet-plans') }}</h2>
    </div>

    <details class="cw-disclosure">
      <summary><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-plus') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-plus') }}"></use></svg></i> {{ __('messages.add-diet-plan') }}</summary>
      <div class="cw-disclosure__body">
        <form method="post" class="cw-builder" action="{{ route('coachWorkspace.diet.store', ['code_client' => $client->code]) }}">
          @csrf
          <div class="cw-field">
            <label for="diet-title">{{ __('messages.plan-title') }}</label>
            <input id="diet-title" class="cw-input" type="text" name="title" required
                   placeholder="{{ __('messages.enter-plan-name') }}">
          </div>
          <div class="cw-field">
            <label for="diet-description">{{ __('messages.description') }}</label>
            <textarea id="diet-description" name="description" rows="2"></textarea>
          </div>
          <div class="cw-grid-fields">
            <label class="cw-mini"><span>{{ __('messages.target-calories') }}</span>
              <input type="number" step="0.01" min="0" name="target_calories"></label>
            <label class="cw-mini"><span>{{ __('messages.target-protein') }}</span>
              <input type="number" step="0.01" min="0" name="target_protein"></label>
            <label class="cw-mini"><span>{{ __('messages.target-carbs') }}</span>
              <input type="number" step="0.01" min="0" name="target_carbs"></label>
            <label class="cw-mini"><span>{{ __('messages.target-fats') }}</span>
              <input type="number" step="0.01" min="0" name="target_fats"></label>
          </div>

          <div class="cw-meals" id="cw-meals" data-seq="1">
            {{-- Initial meal (index 0) --}}
            <div class="cw-meal" data-meal data-meal-idx="0">
              <div class="cw-meal__head">
                <input class="cw-input" type="text" name="meals[0][meal_name]"
                       placeholder="{{ __('messages.enter-meal-name') }}">
                <button type="button" class="cw-icon-btn" data-remove-meal title="{{ __('messages.remove') }}">
                  <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-trash') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-trash') }}"></use></svg></i>
                </button>
              </div>
              <div class="cw-items" data-items data-seq="1">
                <div class="cw-item" data-item>
                  <input class="cw-input" type="text" name="meals[0][items][0][food_name]"
                         placeholder="{{ __('messages.enter-food-name') }}">
                  <input type="number" step="0.01" min="0" name="meals[0][items][0][quantity]" placeholder="{{ __('messages.quantity') }}">
                  <input type="text" name="meals[0][items][0][unit]" placeholder="{{ __('messages.unit') }}">
                  <input type="number" step="0.01" min="0" name="meals[0][items][0][calories]" placeholder="{{ __('messages.calories') }}">
                  <input type="number" step="0.01" min="0" name="meals[0][items][0][protein]" placeholder="{{ __('messages.protein') }}">
                  <input type="number" step="0.01" min="0" name="meals[0][items][0][carbs]" placeholder="{{ __('messages.carbs') }}">
                  <input type="number" step="0.01" min="0" name="meals[0][items][0][fats]" placeholder="{{ __('messages.fats') }}">
                  <button type="button" class="cw-icon-btn" data-remove-item title="{{ __('messages.remove') }}">
                    <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-xmark') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-xmark') }}"></use></svg></i>
                  </button>
                </div>
              </div>
              <button type="button" class="tg-btn tg-btn--ghost" data-add-item>
                <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-plus') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-plus') }}"></use></svg></i> {{ __('messages.add-item') }}
              </button>
            </div>
          </div>

          <div class="cw-add-row" style="margin-bottom:12px;">
            <button type="button" class="tg-btn tg-btn--ghost" id="cw-add-meal">
              <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-plus') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-plus') }}"></use></svg></i> {{ __('messages.add-meal') }}
            </button>
          </div>

          <div class="cw-field" style="max-width:240px;">
            <label for="diet-status">{{ __('messages.status') }}</label>
            <select id="diet-status" name="status">
              <option value="active">{{ __('messages.status-active') }}</option>
              <option value="paused">{{ __('messages.status-paused') }}</option>
              <option value="draft">{{ __('messages.status-draft') }}</option>
            </select>
          </div>

          <button type="submit" class="tg-btn tg-btn--primary">
            <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-floppy-disk') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-floppy-disk') }}"></use></svg></i> {{ __('messages.save') }}
          </button>
        </form>
      </div>
    </details>

    <x-components::table :header="[__('messages.plan-title'), __('messages.status'), __('messages.date'), '']">
      @forelse ($dietPlans as $plan)
        <div class="row">
          <p class="search">{{ $plan->title }}</p>
          <p><span class="cw-chip cw-chip--muted">{{ $plan->status }}</span></p>
          <p>{{ $plan->created_at?->format('d M Y') }}</p>
          <div class="content-row">
            <form method="post" action="{{ route('coachWorkspace.diet.status', ['code_client' => $client->code, 'plan' => $plan->id]) }}">
              @csrf
              <select name="status" onchange="this.form.submit()">
                @foreach (['active','paused','archived','draft'] as $s)
                  <option value="{{ $s }}" @if($plan->status === $s) selected @endif>{{ __('messages.status-' . $s) }}</option>
                @endforeach
              </select>
            </form>
          </div>
        </div>
      @empty
        <div class="row"><p class="empty-row">{{ __('messages.no-diet-plans') }}</p></div>
      @endforelse
    </x-components::table>
  </section>

  {{-- Goals --}}
  <section class="cw-section">
    <div class="cw-section__head">
      <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-bullseye') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-bullseye') }}"></use></svg></i> {{ __('messages.goals') }}</h2>
    </div>

    <details class="cw-disclosure">
      <summary><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-plus') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-plus') }}"></use></svg></i> {{ __('messages.add-goal') }}</summary>
      <div class="cw-disclosure__body">
        <form method="post" action="{{ route('coachWorkspace.goal.store', ['code_client' => $client->code]) }}">
          @csrf
          <div class="cw-field">
            <label for="goal-title">{{ __('messages.plan-title') }}</label>
            <input id="goal-title" class="cw-input" type="text" name="title" required placeholder="Goal title">
          </div>
          <div class="cw-field">
            <label for="goal-description">{{ __('messages.description') }}</label>
            <textarea id="goal-description" name="description" rows="2"></textarea>
          </div>
          <div class="cw-grid-fields">
            <label class="cw-mini"><span>{{ __('messages.target-value') }}</span>
              <input type="number" step="0.01" name="target_value"></label>
            <label class="cw-mini"><span>{{ __('messages.unit') }}</span>
              <input type="text" name="unit"></label>
            <label class="cw-mini"><span>{{ __('messages.start-date') }}</span>
              <input type="date" name="start_date"></label>
            <label class="cw-mini"><span>{{ __('messages.target-date') }}</span>
              <input type="date" name="target_date"></label>
          </div>
          <div class="cw-field" style="max-width:240px;">
            <label for="goal-status">{{ __('messages.status') }}</label>
            <select id="goal-status" name="status">
              <option value="active">{{ __('messages.status-active') }}</option>
              <option value="pending">{{ __('messages.status-pending') }}</option>
              <option value="completed">{{ __('messages.status-completed') }}</option>
              <option value="abandoned">{{ __('messages.status-abandoned') }}</option>
            </select>
          </div>
          <button type="submit" class="tg-btn tg-btn--primary">
            <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-floppy-disk') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-floppy-disk') }}"></use></svg></i> {{ __('messages.save') }}
          </button>
        </form>
      </div>
    </details>

    <x-components::table :header="[__('messages.profile-goal'), __('messages.current-value'), __('messages.target-value'), __('messages.status'), '']">
      @forelse ($goals as $goal)
        <div class="row">
          <p class="search">{{ $goal->title }}</p>
          <p>
            <form method="post" class="inline-form"
                  action="{{ route('coachWorkspace.goal.update', ['code_client' => $client->code, 'goal' => $goal->id]) }}">
              @csrf
              <input type="number" step="0.01" name="current_value" value="{{ $goal->current_value }}"
                     onchange="this.form.submit()">
            </form>
          </p>
          <p>{{ $goal->target_value }} {{ $goal->unit }}</p>
          <p><span class="cw-chip cw-chip--muted">{{ $goal->status }}</span></p>
          <div class="content-row">
            <form method="post" action="{{ route('coachWorkspace.goal.destroy', ['code_client' => $client->code, 'goal' => $goal->id]) }}">
              @csrf
              <button type="submit" class="btn tg-btn tg-btn--danger">
                <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-trash') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-trash') }}"></use></svg></i> {{ __('messages.end') }}
              </button>
            </form>
          </div>
        </div>
      @empty
        <div class="row"><p class="empty-row">{{ __('messages.no-goals') }}</p></div>
      @endforelse
    </x-components::table>
  </section>

  {{-- Private notes --}}
  <section class="cw-section">
    <div class="cw-section__head">
      <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-note-sticky') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-note-sticky') }}"></use></svg></i> {{ __('messages.private-notes') }}</h2>
    </div>

    <details class="cw-disclosure">
      <summary><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-plus') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-plus') }}"></use></svg></i> {{ __('messages.add-note') }}</summary>
      <div class="cw-disclosure__body">
        <form method="post" action="{{ route('coachWorkspace.note.store', ['code_client' => $client->code]) }}">
          @csrf
          <div class="cw-field">
            <label for="note-text">{{ __('messages.private-notes') }}</label>
            <textarea id="note-text" name="note" rows="3" required></textarea>
          </div>
          <div class="cw-field" style="max-width:240px;">
            <label for="note-visibility">{{ __('messages.visibility') }}</label>
            <select id="note-visibility" name="visibility">
              <option value="private">private</option>
              <option value="public">public</option>
            </select>
          </div>
          <button type="submit" class="tg-btn tg-btn--primary">
            <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-floppy-disk') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-floppy-disk') }}"></use></svg></i> {{ __('messages.save') }}
          </button>
        </form>
      </div>
    </details>

    @if ($notes->isEmpty())
      <div class="cw-empty">
        <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-note-sticky') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-note-sticky') }}"></use></svg></i>
        <p>{{ __('messages.no-notes') }}</p>
      </div>
    @else
      <div class="cw-note-list">
        @foreach ($notes as $note)
          <div class="cw-note">
            <div class="cw-note__body">
              <p class="cw-note__text">{{ $note->note }}</p>
              <p class="cw-note__meta">
                <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.regular-clock') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#regular-clock') }}"></use></svg></i> {{ $note->created_at?->format('d M Y H:i') }}
                &middot; {{ $note->visibility }}
              </p>
            </div>
            <form method="post" action="{{ route('coachWorkspace.note.destroy', ['code_client' => $client->code, 'note' => $note->id]) }}">
              @csrf
              <button type="submit" class="cw-icon-btn" title="{{ __('messages.remove') }}">
                <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-trash') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-trash') }}"></use></svg></i>
              </button>
            </form>
          </div>
        @endforeach
      </div>
    @endif
  </section>

  {{-- Progress --}}
  <div class="cw-grid-2">
    <section class="cw-section">
      <div class="cw-section__head">
        <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-clipboard-check') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-clipboard-check') }}"></use></svg></i> {{ __('messages.attendance-history') }}</h2>
      </div>
      <x-components::table :header="['#', __('messages.attendance-entrance'), __('messages.attendance-exit'), __('messages.status')]">
        @forelse ($progress as $i => $s)
          <div class="row">
            <p>{{ $i + 1 }}</p>
            <p>{{ $s->entrance_at?->format('d M Y H:i') }}</p>
            <p>{{ $s->exit_at?->format('d M Y H:i') }}</p>
            <p><span class="cw-chip cw-chip--muted">{{ $s->status }}</span></p>
          </div>
        @empty
          <div class="row"><p class="empty-row">{{ __('messages.no-attendance') }}</p></div>
        @endforelse
      </x-components::table>
    </section>

    <section class="cw-section">
      <div class="cw-section__head">
        <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-heart-pulse') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-heart-pulse') }}"></use></svg></i> {{ __('messages.client-inbody') }}</h2>
        <a href="{{ route('coachWorkspace.inbody', ['code_client' => $client->code]) }}" class="tg-btn tg-btn--ghost">
          <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-arrow-right') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-arrow-right') }}"></use></svg></i> {{ __('messages.body-analysis') }}
        </a>
      </div>
      <x-components::table :header="[__('messages.date'), __('messages.weight'), 'BMI', 'PBF', 'SMM']">
        @forelse ($inbody as $m)
          <div class="row">
            <p>{{ $m->measured_at?->format('d M Y') }}</p>
            <p>{{ $m->weight }}</p>
            <p>{{ $m->bmi }}</p>
            <p>{{ $m->pbf }}</p>
            <p>{{ $m->smm }}</p>
          </div>
        @empty
          <div class="row"><p class="empty-row">{{ __('messages.no-inbody') }}</p></div>
        @endforelse
      </x-components::table>
    </section>
  </div>
</main>

{{-- Diet item template --}}
<template id="cw-item-template">
  <div class="cw-item" data-item>
    <input class="cw-input" type="text" name="meals[__MEAL__][items][__ITEM__][food_name]"
           placeholder="{{ __('messages.enter-food-name') }}">
    <input type="number" step="0.01" min="0" name="meals[__MEAL__][items][__ITEM__][quantity]" placeholder="{{ __('messages.quantity') }}">
    <input type="text" name="meals[__MEAL__][items][__ITEM__][unit]" placeholder="{{ __('messages.unit') }}">
    <input type="number" step="0.01" min="0" name="meals[__MEAL__][items][__ITEM__][calories]" placeholder="{{ __('messages.calories') }}">
    <input type="number" step="0.01" min="0" name="meals[__MEAL__][items][__ITEM__][protein]" placeholder="{{ __('messages.protein') }}">
    <input type="number" step="0.01" min="0" name="meals[__MEAL__][items][__ITEM__][carbs]" placeholder="{{ __('messages.carbs') }}">
    <input type="number" step="0.01" min="0" name="meals[__MEAL__][items][__ITEM__][fats]" placeholder="{{ __('messages.fats') }}">
    <button type="button" class="cw-icon-btn" data-remove-item title="{{ __('messages.remove') }}">
      <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-xmark') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-xmark') }}"></use></svg></i>
    </button>
  </div>
</template>

{{-- Diet meal template --}}
<template id="cw-meal-template">
  <div class="cw-meal" data-meal data-meal-idx="__MEAL__">
    <div class="cw-meal__head">
      <input class="cw-input" type="text" name="meals[__MEAL__][meal_name]"
             placeholder="{{ __('messages.enter-meal-name') }}">
      <button type="button" class="cw-icon-btn" data-remove-meal title="{{ __('messages.remove') }}">
        <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-trash') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-trash') }}"></use></svg></i>
      </button>
    </div>
    <div class="cw-items" data-items data-seq="0"></div>
    <button type="button" class="tg-btn tg-btn--ghost" data-add-item>
      <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-plus') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-plus') }}"></use></svg></i> {{ __('messages.add-item') }}
    </button>
  </div>
</template>

<script>
  (function () {
    var mealsWrap = document.getElementById('cw-meals');
    var mealTpl = document.getElementById('cw-meal-template');
    var itemTpl = document.getElementById('cw-item-template');
    if (!mealsWrap || !mealTpl || !itemTpl) return;

    var mealSeq = 1;

    function applyNames(root, mealIdx, itemIdx) {
      root.querySelectorAll('[name]').forEach(function (el) {
        var n = el.getAttribute('name').replace(/__MEAL__/g, mealIdx);
        if (itemIdx !== undefined) n = n.replace(/__ITEM__/g, itemIdx);
        el.setAttribute('name', n);
      });
      if (root.hasAttribute('data-meal-idx')) root.setAttribute('data-meal-idx', mealIdx);
    }

    function makeItem(mealIdx, itemIdx) {
      var node = itemTpl.content.firstElementChild.cloneNode(true);
      applyNames(node, mealIdx, itemIdx);
      return node;
    }

    function makeMeal(mealIdx) {
      var node = mealTpl.content.firstElementChild.cloneNode(true);
      applyNames(node, mealIdx);
      var items = node.querySelector('[data-items]');
      items.dataset.seq = 1;
      items.appendChild(makeItem(mealIdx, 0));
      return node;
    }

    function addItem(meal) {
      var mealIdx = meal.getAttribute('data-meal-idx');
      var items = meal.querySelector('[data-items]');
      var seq = parseInt(items.dataset.seq || '0', 10);
      items.dataset.seq = seq + 1;
      items.appendChild(makeItem(mealIdx, seq));
    }

    document.getElementById('cw-add-meal').addEventListener('click', function () {
      mealsWrap.appendChild(makeMeal(mealSeq++));
    });

    mealsWrap.addEventListener('click', function (e) {
      var add = e.target.closest('[data-add-item]');
      if (add) { addItem(add.closest('[data-meal]')); return; }

      var rmItem = e.target.closest('[data-remove-item]');
      if (rmItem) { rmItem.closest('[data-item]').remove(); return; }

      var rmMeal = e.target.closest('[data-remove-meal]');
      if (rmMeal) { rmMeal.closest('[data-meal]').remove(); }
    });
  })();
</script>
@endsection
