@extends('Company.Dashboard.homePageCompany')

@section('title', __('messages.write-exercises') . ' — ' . $client->fname . ' ' . $client->lname)

@section('class', 'coach-workspace-workout')

@section('content')
<main class="cw-page">
  @php $logo = asset('images/header/Team-Gym.png'); @endphp
  @php
    $editing = isset($plan);
    $planTitle = old('title', $editing ? $plan->title : '');
    $planDescription = old('description', $editing ? $plan->description : '');
    $planStatus = old('status', $editing ? $plan->status : 'active');
    $formDays = old('days');
    if (!is_array($formDays)) {
      $formDays = $editing
        ? $plan->days->all()
        : [['day_name' => '', 'coach_note' => '', 'exercises' => [['exercise_name' => '']]]];
    }
  @endphp

  {{-- Hero / client header --}}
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
            <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-arrow-left') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-arrow-left') }}"></use></svg></i> {{ __('messages.client-workspace') }}
          </a>
          <h1 class="cw-client-head__name">{{ $client->fname }} {{ $client->lname }}</h1>
          <p class="cw-client-head__meta">
            <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-dumbbell') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-dumbbell') }}"></use></svg></i> {{ __('messages.write-exercises') }}
          </p>
        </div>
      </div>
      <div class="cw-hero__actions">
        <span class="cw-chip cw-chip--gold"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-user') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-user') }}"></use></svg></i> {{ $client->code }}</span>
      </div>
    </div>

    <div class="cw-tabs">
      <a class="cw-tab" href="{{ route('coachWorkspace.show', ['code_client' => $client->code]) }}">
        <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-house') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-house') }}"></use></svg></i> {{ __('messages.coach-workspace') }}
      </a>
      <a class="cw-tab is-active" href="{{ route('coachWorkspace.workout', ['code_client' => $client->code]) }}">
        <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-dumbbell') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-dumbbell') }}"></use></svg></i> {{ __('messages.write-exercises') }}
      </a>
      <a class="cw-tab" href="{{ route('coachWorkspace.inbody', ['code_client' => $client->code]) }}">
        <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-heart-pulse') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-heart-pulse') }}"></use></svg></i> {{ __('messages.body-analysis') }}
      </a>
    </div>
  </div>

  <form id="cw-workout-form" method="post" enctype="multipart/form-data"
        action="{{ $editing
          ? route('coachWorkspace.workout.update', ['code_client' => $client->code, 'plan' => $plan->id])
          : route('coachWorkspace.workout.store', ['code_client' => $client->code]) }}">
    @csrf
    @if ($editing)
      @method('PUT')
    @endif

    <div class="cw-editor__layout">
      {{-- Left: builder --}}
      <div class="cw-editor__builder">
        {{-- Plan details --}}
        <section class="cw-section">
          <div class="cw-section__head">
            <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-circle-info') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-circle-info') }}"></use></svg></i> {{ __('messages.plan-details') }}</h2>
          </div>

          <div class="cw-field">
            <label for="cw-title">{{ __('messages.plan-title') }}</label>
            <input id="cw-title" class="cw-input" type="text" name="title" required
                   placeholder="{{ __('messages.enter-plan-name') }}" value="{{ $planTitle }}">
          </div>

          <div class="cw-field">
            <label for="cw-description">{{ __('messages.description') }}</label>
            <textarea id="cw-description" name="description" rows="3"
                      placeholder="{{ __('messages.write-exercises-desc') }}">{{ $planDescription }}</textarea>
          </div>

          <div class="cw-field" style="max-width:240px;">
            <label for="cw-status">{{ __('messages.status') }}</label>
            <select id="cw-status" name="status">
              @foreach (['active', 'paused', 'draft', 'archived'] as $status)
                @if ($status !== 'archived' || $editing)
                  <option value="{{ $status }}" @selected($planStatus === $status)>
                    {{ __('messages.status-' . $status) }}
                  </option>
                @endif
              @endforeach
            </select>
          </div>
        </section>

        {{-- Days builder --}}
        <section class="cw-section">
          <div class="cw-section__head">
            <h2 class="cw-section__title"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-list-check') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-list-check') }}"></use></svg></i> {{ __('messages.exercises') }}</h2>
            <button type="button" class="tg-btn tg-btn--ghost" id="cw-add-day">
              <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-plus') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-plus') }}"></use></svg></i> {{ __('messages.add-day') }}
            </button>
          </div>

          <div class="cw-days" id="cw-days">
            @foreach ($formDays as $dayIndex => $day)
              @php
                $dayExercises = data_get($day, 'exercises', []);
                if ($dayExercises instanceof \Illuminate\Support\Collection) $dayExercises = $dayExercises->all();
                if (!is_array($dayExercises)) $dayExercises = [];
                $exerciseIndices = array_map('intval', array_keys($dayExercises));
              @endphp
              <div class="cw-day-card" data-day data-day-idx="{{ $dayIndex }}">
                @if (data_get($day, 'id'))
                  <input type="hidden" name="days[{{ $dayIndex }}][id]" value="{{ data_get($day, 'id') }}">
                @endif
                <div class="cw-day-card__head">
                  <span class="cw-day-card__badge" data-day-badge>{{ __('messages.day') }} {{ $loop->iteration }}</span>
                  <select class="cw-input" name="days[{{ $dayIndex }}][day_name]" required>
                    <option value="">{{ __('messages.select-weekday') }}</option>
                    @foreach (['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'] as $weekday)
                      <option value="{{ $weekday }}" @selected(data_get($day, 'day_name') === $weekday)>
                        {{ __('messages.' . strtolower($weekday)) }}
                      </option>
                    @endforeach
                  </select>
                  <button type="button" class="cw-icon-btn" data-remove-day title="{{ __('messages.remove') }}">
                    <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-trash') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-trash') }}"></use></svg></i>
                  </button>
                </div>
                <div class="cw-field" style="margin-bottom:12px;">
                  <input class="cw-input" type="text" name="days[{{ $dayIndex }}][coach_note]"
                         value="{{ data_get($day, 'coach_note') }}"
                         placeholder="{{ __('messages.day-note-optional') }}">
                </div>
                <div class="cw-exercises" data-exercises data-seq="{{ count($exerciseIndices) ? max($exerciseIndices) + 1 : 0 }}">
                  @foreach ($dayExercises as $exerciseIndex => $exercise)
                    @php
                      $imagePath = data_get($exercise, 'image_path');
                      $videoPath = data_get($exercise, 'video_path');
                      $imageSelection = data_get($exercise, 'image_library', '');
                      $videoSelection = data_get($exercise, 'video_library', '');
                      $legacyImageFilename = $imagePath
                        ? 'legacy-' . substr(hash('sha256', $imagePath), 0, 20) . '.' . strtolower(pathinfo($imagePath, PATHINFO_EXTENSION))
                        : null;
                      $legacyVideoFilename = $videoPath
                        ? 'legacy-' . substr(hash('sha256', $videoPath), 0, 20) . '.' . strtolower(pathinfo($videoPath, PATHINFO_EXTENSION))
                        : null;
                      foreach ($mediaFiles['images'] as $mediaFile) {
                        if ($mediaFile['path'] === $imagePath || $mediaFile['filename'] === $legacyImageFilename) $imageSelection = $mediaFile['filename'];
                      }
                      foreach ($mediaFiles['videos'] as $mediaFile) {
                        if ($mediaFile['path'] === $videoPath || $mediaFile['filename'] === $legacyVideoFilename) $videoSelection = $mediaFile['filename'];
                      }
                    @endphp
                    <div class="cw-exercise-card" data-exercise>
                      @if (data_get($exercise, 'id'))
                        <input type="hidden" name="days[{{ $dayIndex }}][exercises][{{ $exerciseIndex }}][id]" value="{{ data_get($exercise, 'id') }}">
                      @endif
                      <div class="cw-exercise-card__top">
                        <input class="cw-input" type="text" name="days[{{ $dayIndex }}][exercises][{{ $exerciseIndex }}][exercise_name]" required
                               value="{{ data_get($exercise, 'exercise_name') }}" placeholder="{{ __('messages.enter-exercise-name') }}">
                        <button type="button" class="cw-icon-btn" data-remove-exercise title="{{ __('messages.remove') }}">
                          <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-xmark') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-xmark') }}"></use></svg></i>
                        </button>
                      </div>
                      <div class="cw-mini-grid">
                        <label class="cw-mini"><span>{{ __('messages.sets') }}</span>
                          <input type="number" min="0" name="days[{{ $dayIndex }}][exercises][{{ $exerciseIndex }}][sets]" value="{{ data_get($exercise, 'sets') }}"></label>
                        <label class="cw-mini"><span>{{ __('messages.repetitions') }}</span>
                          <input type="number" min="0" name="days[{{ $dayIndex }}][exercises][{{ $exerciseIndex }}][repetitions]" value="{{ data_get($exercise, 'repetitions') }}"></label>
                        <label class="cw-mini"><span>{{ __('messages.weight') }}</span>
                          <input type="number" step="0.01" min="0" name="days[{{ $dayIndex }}][exercises][{{ $exerciseIndex }}][weight]" value="{{ data_get($exercise, 'weight') }}"></label>
                        <label class="cw-mini"><span>{{ __('messages.rest-seconds') }}</span>
                          <input type="number" min="0" name="days[{{ $dayIndex }}][exercises][{{ $exerciseIndex }}][rest_seconds]" value="{{ data_get($exercise, 'rest_seconds') }}"></label>
                        <label class="cw-mini"><span>{{ __('messages.duration-minutes') }}</span>
                          <input type="number" min="0" name="days[{{ $dayIndex }}][exercises][{{ $exerciseIndex }}][duration_minutes]" value="{{ data_get($exercise, 'duration_minutes') }}"></label>
                      </div>
                      <div class="cw-media">
                        <div class="cw-media-choice">
                          <label class="cw-media-label">{{ __('messages.choose-library-image') }}</label>
                          <select class="cw-input" name="days[{{ $dayIndex }}][exercises][{{ $exerciseIndex }}][image_library]" data-library-media="image">
                            <option value="">{{ __('messages.no-library-media') }}</option>
                            @foreach ($mediaFiles['images'] as $mediaFile)
                              <option value="{{ $mediaFile['filename'] }}" data-media-url="{{ asset($mediaFile['path']) }}" @selected($imageSelection === $mediaFile['filename'])>{{ $mediaFile['filename'] }}</option>
                            @endforeach
                          </select>
                          <div class="cw-library-preview" data-library-preview></div>
                          @if ($imagePath)
                            <a class="cw-current-media" href="{{ asset($imagePath) }}" target="_blank" rel="noopener" data-current-media>
                              <img src="{{ asset($imagePath) }}" alt="{{ data_get($exercise, 'exercise_name') }}" loading="lazy">
                            </a>
                          @endif
                          <label class="cw-drop" data-drop>
                            <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.regular-image') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#regular-image') }}"></use></svg></i>
                            <span>{{ __('messages.upload-image') }}</span>
                            <input type="file" accept="image/*" name="days[{{ $dayIndex }}][exercises][{{ $exerciseIndex }}][image]" data-media="image">
                          </label>
                          @if ($editing)
                            <label class="cw-remove-media"><input type="checkbox" name="days[{{ $dayIndex }}][exercises][{{ $exerciseIndex }}][remove_image]" value="1" @checked((bool) data_get($exercise, 'remove_image')) data-remove-media="image"> {{ __('messages.remove-current-media') }}</label>
                          @endif
                        </div>
                        <div class="cw-media-choice">
                          <label class="cw-media-label">{{ __('messages.choose-library-video') }}</label>
                          <select class="cw-input" name="days[{{ $dayIndex }}][exercises][{{ $exerciseIndex }}][video_library]" data-library-media="video">
                            <option value="">{{ __('messages.no-library-media') }}</option>
                            @foreach ($mediaFiles['videos'] as $mediaFile)
                              <option value="{{ $mediaFile['filename'] }}" data-media-url="{{ asset($mediaFile['path']) }}" @selected($videoSelection === $mediaFile['filename'])>{{ $mediaFile['filename'] }}</option>
                            @endforeach
                          </select>
                          <div class="cw-library-preview" data-library-preview></div>
                          @if ($videoPath)
                            <video class="cw-current-media" controls preload="metadata" src="{{ asset($videoPath) }}" muted data-current-media></video>
                          @endif
                          <label class="cw-drop" data-drop>
                            <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.regular-circle-play') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#regular-circle-play') }}"></use></svg></i>
                            <span>{{ __('messages.upload-video') }}</span>
                            <input type="file" accept="video/*" name="days[{{ $dayIndex }}][exercises][{{ $exerciseIndex }}][video]" data-media="video">
                          </label>
                          @if ($editing)
                            <label class="cw-remove-media"><input type="checkbox" name="days[{{ $dayIndex }}][exercises][{{ $exerciseIndex }}][remove_video]" value="1" @checked((bool) data_get($exercise, 'remove_video')) data-remove-media="video"> {{ __('messages.remove-current-media') }}</label>
                          @endif
                        </div>
                      </div>
                    </div>
                  @endforeach
                </div>
                <button type="button" class="tg-btn tg-btn--ghost" data-add-exercise>
                  <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-plus') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-plus') }}"></use></svg></i> {{ __('messages.add-exercise') }}
                </button>
              </div>
            @endforeach
          </div>
        </section>
      </div>

      {{-- Right: summary --}}
      <aside class="cw-sticky">
        <h3><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-clipboard-check') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-clipboard-check') }}"></use></svg></i> {{ __('messages.plan-summary') }}</h3>
        <div class="cw-summary">
          <div><span>{{ __('messages.days') }}</span><strong id="cw-count-days">1</strong></div>
          <div><span>{{ __('messages.exercises') }}</span><strong id="cw-count-exercises">1</strong></div>
        </div>
        <button type="submit" class="tg-btn tg-btn--primary" style="width:100%;justify-content:center;">
          <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-floppy-disk') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-floppy-disk') }}"></use></svg></i> {{ $editing ? __('messages.update-workout-plan') : __('messages.save-workout-plan') }}
        </button>
        <p class="cw-muted" style="margin-top:12px;">{{ __('messages.exercise-media-tip') }}</p>
      </aside>
    </div>
  </form>

  {{-- Day template --}}
  <template id="cw-day-template">
    <div class="cw-day-card" data-day data-day-idx="__DAY__">
      <div class="cw-day-card__head">
        <span class="cw-day-card__badge" data-day-badge>{{ __('messages.day') }}</span>
        <select class="cw-input" name="days[__DAY__][day_name]" required>
          <option value="">{{ __('messages.select-weekday') }}</option>
          <option value="Monday">{{ __('messages.monday') }}</option>
          <option value="Tuesday">{{ __('messages.tuesday') }}</option>
          <option value="Wednesday">{{ __('messages.wednesday') }}</option>
          <option value="Thursday">{{ __('messages.thursday') }}</option>
          <option value="Friday">{{ __('messages.friday') }}</option>
          <option value="Saturday">{{ __('messages.saturday') }}</option>
          <option value="Sunday">{{ __('messages.sunday') }}</option>
        </select>
        <button type="button" class="cw-icon-btn" data-remove-day title="{{ __('messages.remove') }}">
          <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-trash') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-trash') }}"></use></svg></i>
        </button>
      </div>
      <div class="cw-field" style="margin-bottom:12px;">
        <input class="cw-input" type="text" name="days[__DAY__][coach_note]"
               placeholder="{{ __('messages.day-note-optional') }}">
      </div>
      <div class="cw-exercises" data-exercises data-seq="0"></div>
      <button type="button" class="tg-btn tg-btn--ghost" data-add-exercise>
        <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-plus') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-plus') }}"></use></svg></i> {{ __('messages.add-exercise') }}
      </button>
    </div>
  </template>

  {{-- Exercise template --}}
  <template id="cw-exercise-template">
    <div class="cw-exercise-card" data-exercise>
      <div class="cw-exercise-card__top">
        <input class="cw-input" type="text" name="days[__DAY__][exercises][__EX__][exercise_name]" required
               placeholder="{{ __('messages.enter-exercise-name') }}">
        <button type="button" class="cw-icon-btn" data-remove-exercise title="{{ __('messages.remove') }}">
          <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-xmark') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-xmark') }}"></use></svg></i>
        </button>
      </div>
      <div class="cw-mini-grid">
        <label class="cw-mini"><span>{{ __('messages.sets') }}</span>
          <input type="number" min="0" name="days[__DAY__][exercises][__EX__][sets]"></label>
        <label class="cw-mini"><span>{{ __('messages.repetitions') }}</span>
          <input type="number" min="0" name="days[__DAY__][exercises][__EX__][repetitions]"></label>
        <label class="cw-mini"><span>{{ __('messages.weight') }}</span>
          <input type="number" step="0.01" min="0" name="days[__DAY__][exercises][__EX__][weight]"></label>
        <label class="cw-mini"><span>{{ __('messages.rest-seconds') }}</span>
          <input type="number" min="0" name="days[__DAY__][exercises][__EX__][rest_seconds]"></label>
        <label class="cw-mini"><span>{{ __('messages.duration-minutes') }}</span>
          <input type="number" min="0" name="days[__DAY__][exercises][__EX__][duration_minutes]"></label>
      </div>
      <div class="cw-media">
        <div class="cw-media-choice">
          <label class="cw-media-label">{{ __('messages.choose-library-image') }}</label>
          <select class="cw-input" name="days[__DAY__][exercises][__EX__][image_library]" data-library-media="image">
            <option value="">{{ __('messages.no-library-media') }}</option>
            @foreach ($mediaFiles['images'] as $mediaFile)
              <option value="{{ $mediaFile['filename'] }}" data-media-url="{{ asset($mediaFile['path']) }}">{{ $mediaFile['filename'] }}</option>
            @endforeach
          </select>
          <div class="cw-library-preview" data-library-preview></div>
          <label class="cw-drop" data-drop>
            <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.regular-image') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#regular-image') }}"></use></svg></i>
            <span>{{ __('messages.upload-image') }}</span>
            <input type="file" accept="image/*" name="days[__DAY__][exercises][__EX__][image]" data-media="image">
          </label>
          @if ($editing)
            <label class="cw-remove-media"><input type="checkbox" name="days[__DAY__][exercises][__EX__][remove_image]" value="1" data-remove-media="image"> {{ __('messages.remove-current-media') }}</label>
          @endif
        </div>
        <div class="cw-media-choice">
          <label class="cw-media-label">{{ __('messages.choose-library-video') }}</label>
          <select class="cw-input" name="days[__DAY__][exercises][__EX__][video_library]" data-library-media="video">
            <option value="">{{ __('messages.no-library-media') }}</option>
            @foreach ($mediaFiles['videos'] as $mediaFile)
              <option value="{{ $mediaFile['filename'] }}" data-media-url="{{ asset($mediaFile['path']) }}">{{ $mediaFile['filename'] }}</option>
            @endforeach
          </select>
          <div class="cw-library-preview" data-library-preview></div>
          <label class="cw-drop" data-drop>
            <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.regular-circle-play') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#regular-circle-play') }}"></use></svg></i>
            <span>{{ __('messages.upload-video') }}</span>
            <input type="file" accept="video/*" name="days[__DAY__][exercises][__EX__][video]" data-media="video">
          </label>
          @if ($editing)
            <label class="cw-remove-media"><input type="checkbox" name="days[__DAY__][exercises][__EX__][remove_video]" value="1" data-remove-media="video"> {{ __('messages.remove-current-media') }}</label>
          @endif
        </div>
      </div>
    </div>
  </template>
</main>

<script>
  (function () {
    var daysWrap = document.getElementById('cw-days');
    var dayTpl = document.getElementById('cw-day-template');
    var exTpl = document.getElementById('cw-exercise-template');
    var countDays = document.getElementById('cw-count-days');
    var countEx = document.getElementById('cw-count-exercises');
    if (!daysWrap || !dayTpl || !exTpl) return;

    var daySeq = 0;
    daysWrap.querySelectorAll('[data-day-idx]').forEach(function (day) {
      daySeq = Math.max(daySeq, parseInt(day.getAttribute('data-day-idx') || '0', 10) + 1);
    });

    function setNames(root, dayIdx, exIdx) {
      root.querySelectorAll('[name]').forEach(function (el) {
        var n = el.getAttribute('name').replace(/__DAY__/g, dayIdx);
        if (exIdx !== undefined) n = n.replace(/__EX__/g, exIdx);
        el.setAttribute('name', n);
      });
      var day = root.matches('[data-day]') ? root : root.closest('[data-day]');
      if (day) day.setAttribute('data-day-idx', dayIdx);
    }

    function makeExercise(dayIdx, exIdx) {
      var node = exTpl.content.firstElementChild.cloneNode(true);
      setNames(node, dayIdx, exIdx);
      return node;
    }

    function makeDay(dayIdx) {
      var node = dayTpl.content.firstElementChild.cloneNode(true);
      setNames(node, dayIdx);
      var box = node.querySelector('[data-exercises]');
      box.dataset.seq = 1;
      box.appendChild(makeExercise(dayIdx, 0));
      return node;
    }

    function renumber() {
      daysWrap.querySelectorAll('[data-day]').forEach(function (day, i) {
        var badge = day.querySelector('[data-day-badge]');
        if (badge) badge.textContent = '{{ __('messages.day') }} ' + (i + 1);
      });
    }

    function updateSummary() {
      countDays.textContent = daysWrap.querySelectorAll('[data-day]').length;
      countEx.textContent = daysWrap.querySelectorAll('[data-exercise]').length;
    }

    function updateLibraryPreview(select) {
      var choice = select.closest('.cw-media-choice');
      var preview = choice.querySelector('[data-library-preview]');
      var current = choice.querySelector('[data-current-media]');
      var fileInput = choice.querySelector('[data-media]');
      var removeInput = choice.querySelector('[data-remove-media]');
      preview.replaceChildren();

      if (fileInput && fileInput.files && fileInput.files.length) {
        if (current) current.hidden = true;
        return;
      }

      if (select.value) {
        if (current) current.hidden = true;
        var option = select.options[select.selectedIndex];
        var media = document.createElement(select.dataset.libraryMedia === 'video' ? 'video' : 'img');
        media.src = option.dataset.mediaUrl;
        if (media.tagName === 'VIDEO') {
          media.controls = true;
          media.muted = true;
          media.preload = 'metadata';
        }
        preview.appendChild(media);
        return;
      }

      if (current) current.hidden = Boolean(removeInput && removeInput.checked);
    }

    function addExercise(day) {
      var dayIdx = day.getAttribute('data-day-idx');
      var box = day.querySelector('[data-exercises]');
      var seq = parseInt(box.dataset.seq || '0', 10);
      box.dataset.seq = seq + 1;
      box.appendChild(makeExercise(dayIdx, seq));
      updateSummary();
    }

    document.getElementById('cw-add-day').addEventListener('click', function () {
      daysWrap.appendChild(makeDay(daySeq++));
      renumber();
      updateSummary();
    });

    daysWrap.addEventListener('click', function (e) {
      var add = e.target.closest('[data-add-exercise]');
      if (add) { addExercise(add.closest('[data-day]')); return; }

      var rmEx = e.target.closest('[data-remove-exercise]');
      if (rmEx) { rmEx.closest('[data-exercise]').remove(); updateSummary(); return; }

      var rmDay = e.target.closest('[data-remove-day]');
      if (rmDay) { rmDay.closest('[data-day]').remove(); renumber(); updateSummary(); }
    });

    daysWrap.addEventListener('change', function (e) {
      var input = e.target.closest('[data-media]');
      if (input && input.files && input.files[0]) {
        var drop = input.closest('[data-drop]');
        var old = drop.querySelector('[data-preview]');
        if (old) {
          URL.revokeObjectURL(old.src);
          old.remove();
        }
        var url = URL.createObjectURL(input.files[0]);
        var el = document.createElement(input.files[0].type.indexOf('video') === 0 ? 'video' : 'img');
        el.setAttribute('data-preview', '1');
        el.src = url;
        if (el.tagName === 'VIDEO') { el.muted = true; el.playsInline = true; }
        drop.appendChild(el);
        drop.setAttribute('data-filled', '1');

        var choice = input.closest('.cw-media-choice');
        var librarySelect = choice.querySelector('[data-library-media]');
        if (librarySelect) librarySelect.value = '';
        var removeInput = choice.querySelector('[data-remove-media]');
        if (removeInput) removeInput.checked = false;
        if (librarySelect) updateLibraryPreview(librarySelect);
        return;
      }

      var librarySelect = e.target.closest('[data-library-media]');
      if (librarySelect) {
        var mediaChoice = librarySelect.closest('.cw-media-choice');
        var fileInput = mediaChoice.querySelector('[data-media]');
        if (fileInput) fileInput.value = '';
        var preview = mediaChoice.querySelector('[data-preview]');
        if (preview) {
          URL.revokeObjectURL(preview.src);
          preview.remove();
        }
        var removeCheckbox = mediaChoice.querySelector('[data-remove-media]');
        if (removeCheckbox) removeCheckbox.checked = false;
        var previewDrop = mediaChoice.querySelector('[data-drop]');
        if (previewDrop) previewDrop.removeAttribute('data-filled');
        updateLibraryPreview(librarySelect);
        return;
      }

      var removeCheckbox = e.target.closest('[data-remove-media]');
      if (removeCheckbox) {
        var removeChoice = removeCheckbox.closest('.cw-media-choice');
        if (removeCheckbox.checked) {
          var selectedFile = removeChoice.querySelector('[data-media]');
          if (selectedFile) selectedFile.value = '';
          var selectedLibrary = removeChoice.querySelector('[data-library-media]');
          if (selectedLibrary) selectedLibrary.value = '';
          var removePreview = removeChoice.querySelector('[data-preview]');
          if (removePreview) {
            URL.revokeObjectURL(removePreview.src);
            removePreview.remove();
          }
          var removeDrop = removeChoice.querySelector('[data-drop]');
          if (removeDrop) removeDrop.removeAttribute('data-filled');
        }
        updateLibraryPreview(removeChoice.querySelector('[data-library-media]'));
      }
    });

    daysWrap.querySelectorAll('[data-library-media]').forEach(updateLibraryPreview);
    renumber();
    updateSummary();
  })();
</script>
@endsection
