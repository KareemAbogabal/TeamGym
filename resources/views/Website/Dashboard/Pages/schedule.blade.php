@extends('Website.Dashboard.homePage')

@section('title', "Class Schedule")

@section('class', "class-schedule")

@section('content')
  <main>
    <div class="schedule-exercises">
      <section class="workout-timer-panel" id="workout-timer-panel" aria-live="polite">
        <div class="workout-timer-panel__header">
          <div>
            <p>{{ __('messages.workout-timer') }}</p>
            <h2 id="workout-timer-exercise">{{ __('messages.select-exercise') }}</h2>
          </div>
        </div>
        <div class="workout-timer-panel__display" id="workout-timer-display">
          <div class="workout-timer-gauge">
            <div class="workout-timer-gauge__wrap">
              <svg viewBox="0 0 340 340" role="img" aria-label="{{ __('messages.workout-timer') }}">
                <defs>
                  <linearGradient id="workoutTimerGradient" x1="0" x2="1">
                    <stop offset="0" stop-color="#168BFF"/>
                    <stop offset="1" stop-color="#39D6FF"/>
                  </linearGradient>
                  <filter id="workoutTimerGlow" x="-50%" y="-50%" width="200%" height="200%">
                    <feGaussianBlur stdDeviation="6" result="blur"/>
                    <feMerge><feMergeNode in="blur"/><feMergeNode in="SourceGraphic"/></feMerge>
                  </filter>
                </defs>
                <g transform="translate(170,170)">
                  <circle r="140" fill="none" stroke="rgba(255,255,255,0.12)" stroke-width="12"/>
                  <circle id="workout-timer-arc" r="140" fill="none" stroke="url(#workoutTimerGradient)"
                          stroke-width="18" stroke-linecap="round" pathLength="100"
                          stroke-dasharray="100" stroke-dashoffset="0" filter="url(#workoutTimerGlow)"
                          transform="rotate(-90)"/>
                </g>
              </svg>
              <div class="workout-timer-gauge__center">
                <div class="workout-timer-inputs" id="workout-timer-inputs">
                  <input id="workout-timer-hours" type="text" inputmode="numeric" maxlength="2"
                         pattern="[0-9]{1,2}" value="00" aria-label="{{ __('messages.timer-hours') }}">
                  <span aria-hidden="true">:</span>
                  <input id="workout-timer-minutes" type="text" inputmode="numeric" maxlength="2"
                         pattern="[0-9]{1,2}" value="45" aria-label="{{ __('messages.timer-minutes') }}">
                  <span aria-hidden="true">:</span>
                  <input id="workout-timer-seconds" type="text" inputmode="numeric" maxlength="2"
                         pattern="[0-9]{1,2}" value="00" aria-label="{{ __('messages.timer-seconds') }}">
                </div>
                <span id="workout-timer-countdown" hidden>00:45:00</span>
              </div>
            </div>
          </div>
          <p id="workout-timer-error" role="alert" hidden>{{ __('messages.timer-minimum-45') }}</p>
          <div class="workout-timer-panel__controls">
            <button type="button" class="tg-btn tg-btn--primary" id="workout-timer-toggle" disabled>{{ __('messages.pause') }}</button>
            <button type="button" class="tg-btn tg-btn--ghost" id="workout-timer-reset" disabled>{{ __('messages.reset') }}</button>
          </div>
        </div>
      </section>
      @php
        $todayExercises = [];
        $otherExercises = [];
        $elementsJson = [];
        if ($activities) {
          foreach ($activities as $item) {
            if ($item->statement == "true" && $item->day == $day) {
              $todayExercises[] = $item;
            } else {
              $otherExercises[] = $item;
            }
          }
        }
        $allCards = array_merge($todayExercises, $otherExercises);
        foreach ($allCards as $item) {
          $elementsData = [];
          foreach ($item->elements as $el) {
            $atts = [];
            foreach ($el->attachments as $a) {
              $atts[] = [
                'img' => $a->img ? asset($a->img) : '',
                'video' => $a->video ? asset($a->video) : '',
              ];
            }
            $elementsData[] = [
              'name' => $el->name,
              'ratio' => $el->ratio,
              'sets' => $el->sets,
              'attachments' => $atts,
            ];
          }
          $elementsJson[$item->code] = json_encode($elementsData);
        }
      @endphp

      <div class="schedule-section">
        <h2 class="schedule-section-title">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <circle cx="12" cy="12" r="10"/>
            <polyline points="12 6 12 12 16 14"/>
          </svg>
          {{__('messages.today-s-exercises') ?? "Today's Exercises"}}
        </h2>
        <div class="schedule-cards">
          @forelse ($todayExercises as $item)
            <div class="exercise-card {{ $item->statement == 'true' ? 'active' : '' }}"
              data-code="{{$item->code}}"
              data-name="{{$item->name}}"
              data-description="{{$item->description}}"
              data-statement="{{$item->statement}}"
              data-code-attachments="{{$item->code_attachments}}"
              data-elements="{{$elementsJson[$item->code]}}"
              data-today="1"
              data-locked="0"
              data-timer-ends-at="{{ $item->workout_timer_ends_at?->toIso8601String() }}"
              data-timer-duration-seconds="{{ $item->workout_timer_duration_seconds }}"
            >
              <div class="exercise-card-header">
                <div class="exercise-card-info">
                  <div class="exercise-card-title-row">
                    <h3 class="exercise-card-name">{{$item->name}}</h3>
                    @if ($item->statement == 'true')
                      <button type="button" class="exercise-card__start tg-btn tg-btn--primary"
                              data-start-workout data-exercise-name="{{ $item->name }}" data-activity-code="{{ $item->code }}">
                        {{ __('messages.start') }}
                      </button>
                    @endif
                  </div>
                  <p class="exercise-card-coach">{{__('messages.couch')}}: {{$item->employee->fname}} {{$item->employee->lname}}</p>
                </div>
                <div class="exercise-card-badge today">
                  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/>
                    <polyline points="22 4 12 14.01 9 11.01"/>
                  </svg>
                </div>
              </div>
              @if ($item->elements->isNotEmpty())
                <div class="exercise-card__variations">
                  <p class="exercise-card__variations-title">{{ __('messages.exercise-variations') }}</p>
                  <ul>
                    @foreach ($item->elements as $variation)
                      <li>
                        <strong data-exercise-shape-name>{{ $variation->name }}</strong>
                        @if ($variation->ratio !== '')
                          <span>{{ __('messages.number-groups') }}: {{ $variation->ratio }}</span>
                        @endif
                        @if ($variation->sets !== '')
                          <span>{{ __('messages.number-repetitions') }}: {{ $variation->sets }}</span>
                        @endif
                      </li>
                    @endforeach
                  </ul>
                </div>
              @endif
              <div class="exercise-card-footer">
                <p>{{__('messages.time')}}: {{$start}} - {{$end}}</p>
                <span class="exercise-card-expand">
                  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="6 9 12 15 18 9"/>
                  </svg>
                </span>
              </div>
            </div>
          @empty
            @if ($plannedExercises->isEmpty())
              <div class="schedule-empty">
                <p>{{__('messages.start-your-workout-today') ?? "No exercises scheduled for today"}}</p>
              </div>
            @endif
          @endforelse

          @foreach ($plannedExerciseGroups as $exerciseGroup)
            @php
              $firstPlannedExercise = $exerciseGroup->first();
              $plan = $firstPlannedExercise->day->plan;
              $groupHasPendingExercises = $exerciseGroup->contains(fn ($exercise) => !$exercise->is_locked);
            @endphp
            <details class="plan-exercise-group" @if($loop->first && $exerciseGroup->count() <= 4) open @endif>
              <summary class="plan-exercise-group__header">
                <div class="plan-exercise-group__title">
                  <div class="plan-exercise-group__title-row">
                    <h3>{{ $plan->title }}</h3>
                    @if ($groupHasPendingExercises)
                      <button type="button" class="tg-btn tg-btn--primary plan-exercise-group__start"
                              data-start-workout data-exercise-name="{{ $plan->title }}"
                              data-plan-day-id="{{ $firstPlannedExercise->day->id }}"
                              data-timer-ends-at="{{ $firstPlannedExercise->day->workout_timer_ends_at?->toIso8601String() }}"
                              data-timer-duration-seconds="{{ $firstPlannedExercise->day->workout_timer_duration_seconds }}">
                        {{ __('messages.start') }}
                      </button>
                    @else
                      <button type="button" class="tg-btn tg-btn--primary plan-exercise-group__start" disabled>
                        {{ __('messages.exercise-completed') }}
                      </button>
                    @endif
                  </div>
                  <p>{{ __('messages.coach-workout-plan') }} · {{ $plan->coach?->fname }} {{ $plan->coach?->lname }}</p>
                </div>
                <span class="plan-exercise-card__day">{{ __('messages.' . strtolower($firstPlannedExercise->day->day_name)) }}</span>
                <span class="plan-exercise-group__count">{{ $exerciseGroup->count() }}</span>
                <svg class="plan-exercise-group__chevron" viewBox="0 0 16 16" aria-hidden="true">
                  <path d="m3 6 5 5 5-5" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/>
                </svg>
              </summary>
              <div class="plan-exercise-group__items">
                @foreach ($exerciseGroup as $plannedExercise)
                  <article class="plan-exercise-card{{ $plannedExercise->is_locked ? ' is-locked' : '' }}">
                    <div class="plan-exercise-card__header">
                      <button type="button" class="plan-exercise-card__exercise-name"
                              data-open-exercise-media
                              data-exercise-name="{{ $plannedExercise->exercise_name }}"
                              data-image="{{ $plannedExercise->image_path ? asset($plannedExercise->image_path) : '' }}"
                              data-video="{{ $plannedExercise->video_path ? asset($plannedExercise->video_path) : '' }}"
                              data-no-media="{{ __('messages.no-exercise-media') }}">
                        {{ $plannedExercise->exercise_name }}
                      </button>
                    </div>
                    <div class="plan-exercise-card__details">
                      @if ($plannedExercise->sets !== null)
                        <span>{{ __('messages.sets') }}: {{ $plannedExercise->sets }}</span>
                      @endif
                      @if ($plannedExercise->repetitions !== null)
                        <span>{{ __('messages.repetitions') }}: {{ $plannedExercise->repetitions }}</span>
                      @endif
                      @if ($plannedExercise->weight !== null)
                        <span>{{ __('messages.weight') }}: {{ $plannedExercise->weight }}</span>
                      @endif
                      @if ($plannedExercise->duration_minutes !== null)
                        <span>{{ __('messages.minutes') }}: {{ $plannedExercise->duration_minutes }}</span>
                      @endif
                    </div>
                    @if ($plannedExercise->coach_note || $plannedExercise->day->coach_note)
                      <p class="plan-exercise-card__note">{{ $plannedExercise->coach_note ?: $plannedExercise->day->coach_note }}</p>
                    @endif
                    @if ($plannedExercise->is_locked)
                      <p class="plan-exercise-card__completion">
                        {{ __('messages.exercise-completed') }}
                        @if ($plannedExercise->latestCompletion)
                          · {{ $plannedExercise->latestCompletion->performed_exercise_name }}
                        @endif
                      </p>
                    @else
                      <div class="plan-exercise-card__actions">
                        <form method="post" action="{{ route('schedule.workout-exercise.complete', ['exercise' => $plannedExercise->id]) }}">
                          @csrf
                          <input type="hidden" name="completion_type" value="assigned">
                          <button class="tg-btn tg-btn--primary" type="submit">{{ __('messages.complete-exercise') }}</button>
                        </form>
                        <details class="plan-exercise-card__substitute">
                          <summary>{{ __('messages.substitute-exercise') }}</summary>
                          <form method="post" action="{{ route('schedule.workout-exercise.complete', ['exercise' => $plannedExercise->id]) }}">
                            @csrf
                            <input type="hidden" name="completion_type" value="substituted">
                            <label>
                              <span>{{ __('messages.performed-exercise-name') }}</span>
                              <input type="text" name="performed_exercise_name" maxlength="255" required>
                            </label>
                            <button class="tg-btn tg-btn--primary" type="submit">{{ __('messages.record-substitute') }}</button>
                          </form>
                        </details>
                      </div>
                    @endif
                  </article>
                @endforeach
              </div>
            </details>
          @endforeach
        </div>
        @if (count($todayExercises) > 0)
          <button class="btn-end-workout tg-btn tg-btn--primary" type="button">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <circle cx="12" cy="12" r="10"/>
              <line x1="9" y1="9" x2="15" y2="15"/>
              <line x1="15" y1="9" x2="9" y2="15"/>
            </svg>
            {{__('messages.end-workout') ?? "End Workout"}}
          </button>
        @endif
      </div>

      <div class="schedule-section">
        <h2 class="schedule-section-title">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <rect x="3" y="4" width="18" height="18" rx="2" ry="2"/>
            <line x1="16" y1="2" x2="16" y2="6"/>
            <line x1="8" y1="2" x2="8" y2="6"/>
            <line x1="3" y1="10" x2="21" y2="10"/>
          </svg>
          {{__('messages.other-exercises') ?? "Other Exercises"}}
        </h2>
        <div class="schedule-cards">
          @forelse ($otherExercises as $item)
            <div class="exercise-card {{ $item->statement == 'true' ? '' : 'unactive completed' }}"
              data-code="{{$item->code}}"
              data-name="{{$item->name}}"
              data-description="{{$item->description}}"
              data-statement="{{$item->statement}}"
              data-code-attachments="{{$item->code_attachments}}"
              data-elements="{{$elementsJson[$item->code]}}"
              data-today="0"
            >
              <div class="exercise-card-header">
                <div class="exercise-card-info">
                  <h3 class="exercise-card-name">{{$item->name}}</h3>
                  <p class="exercise-card-coach">{{__('messages.couch')}}: {{$item->employee->fname}} {{$item->employee->lname}}</p>
                </div>
                <div class="exercise-card-badge other">
                  <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="10"/>
                    <line x1="12" y1="8" x2="12" y2="12"/>
                    <line x1="12" y1="16" x2="12.01" y2="16"/>
                  </svg>
                </div>
              </div>
              @if ($item->elements->isNotEmpty())
                <div class="exercise-card__variations">
                  <p class="exercise-card__variations-title">{{ __('messages.exercise-variations') }}</p>
                  <ul>
                    @foreach ($item->elements as $variation)
                      <li>
                        <strong data-exercise-shape-name>{{ $variation->name }}</strong>
                        @if ($variation->ratio !== '')
                          <span>{{ __('messages.number-groups') }}: {{ $variation->ratio }}</span>
                        @endif
                        @if ($variation->sets !== '')
                          <span>{{ __('messages.number-repetitions') }}: {{ $variation->sets }}</span>
                        @endif
                      </li>
                    @endforeach
                  </ul>
                </div>
              @endif
              <div class="exercise-card-footer">
                <p>{{__('messages.time')}}: {{$start}} - {{$end}}</p>
                <span class="exercise-card-expand">
                  <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="6 9 12 15 18 9"/>
                  </svg>
                </span>
              </div>
            </div>
          @empty
            <div class="schedule-empty">
              <p>{{__('messages.no-other-exercises') ?? "No other exercises"}}</p>
            </div>
          @endforelse
        </div>
      </div>
    </div>

    <div class="exercise-detail-panel" id="exerciseDetailPanel" role="dialog" aria-modal="true" aria-labelledby="exercise-detail-title">
      <x-components::close-button label="{{ __('messages.close') }}" extraClass="exercise-detail-close" />
      <div class="detail-header">
        <h1 class="detail-name" id="exercise-detail-title"></h1>
        <p class="detail-description"></p>
        <p class="detail-time">{{__('messages.time')}}: {{$start}} - {{$end}}</p>
      </div>

      <x-components::table :header="[__('messages.exercise-name'), __('messages.number-of-groups'), __('messages.number-of-sets'), __('messages.details')]">
        <div class="body shapes-body">
        </div>
      </x-components::table>

      <div class="detail-media">
        <div class="media-container">
          <img src="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7" alt="Exercise" class="detail-img">
        </div>
      </div>

      <div class="detail-actions">
        <button class="btn-exercises-go" type="button">{{__('messages.go')}}</button>
      </div>
    </div>
  </main>

  <div class="content-table">
    <h1>{{__('messages.foods')}}</h1>
    <input type="text" class="search-input" placeholder="{{__('messages.search')}}">
  </div>
  <div class="main">
    <x-components::table :header="[__('messages.name'), __('messages.often'), __('messages.quantity'), __('messages.date')]">
      @if ($foods)
        @foreach ($foods as $item)
          @foreach ($item->elements as $element)
            <div class="row">
              <p class="search">{{$element->name}}</p>
              <p>{{$element->name}}</p>
              <p>{{$element->ratio}}</p>
              <p>{{$element->created_at}}</p>
            </div>
          @endforeach
        @endforeach
      @endif
    </x-components::table>
  </div>
  <script>
    let hour = 1;
    let tGo = @json(__('messages.go'));
    let completedToday = @json($completedToday ?? false);
    let defaultExerciseImg = '{{asset("images/exercises/defult.jpeg")}}';
    window.workoutScheduleLabels = {
      start: @json(__('messages.start')),
      end: @json(__('messages.end')),
      completed: @json(__('messages.exercise-completed')),
      pause: @json(__('messages.pause')),
      resume: @json(__('messages.resume')),
      finished: @json(__('messages.timer-finished')),
      exerciseStartFailed: @json(__('messages.exercise-start-failed')),
      exerciseEndFailed: @json(__('messages.exercise-end-failed')),
      noExerciseMedia: @json(__('messages.no-exercise-media'))
    };
  </script>
  <script src="{{ asset('js/Website/Dashboard/pages/workoutSchedule.js') }}"></script>
  <script src="{{asset("js/Website/Dashboard/pages/schedule.js")}}"></script>
@endsection
