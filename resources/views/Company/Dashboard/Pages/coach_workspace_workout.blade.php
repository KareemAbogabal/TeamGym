@extends('Company.Dashboard.homePageCompany')

@section('title', __('messages.write-exercises') . ' — ' . $client->fname . ' ' . $client->lname)

@section('class', 'coach-workspace-workout')

@section('content')
<main class="cw-page">
  @php $logo = asset('images/header/Team-Gym.png'); @endphp

  {{-- Hero / client header --}}
  <div class="cw-hero">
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
            <i class="fa-solid fa-arrow-left"></i> {{ __('messages.client-workspace') }}
          </a>
          <h1 class="cw-client-head__name">{{ $client->fname }} {{ $client->lname }}</h1>
          <p class="cw-client-head__meta">
            <i class="fa-solid fa-dumbbell"></i> {{ __('messages.write-exercises') }}
          </p>
        </div>
      </div>
      <div class="cw-hero__actions">
        <span class="cw-chip cw-chip--gold"><i class="fa-solid fa-user"></i> {{ $client->code }}</span>
      </div>
    </div>

    <nav class="cw-tabs" style="margin-top:18px;">
      <a class="cw-tab" href="{{ route('coachWorkspace.show', ['code_client' => $client->code]) }}">
        <i class="fa-solid fa-house"></i> {{ __('messages.coach-workspace') }}
      </a>
      <a class="cw-tab is-active" href="{{ route('coachWorkspace.workout', ['code_client' => $client->code]) }}">
        <i class="fa-solid fa-dumbbell"></i> {{ __('messages.write-exercises') }}
      </a>
      <a class="cw-tab" href="{{ route('coachWorkspace.inbody', ['code_client' => $client->code]) }}">
        <i class="fa-solid fa-heart-pulse"></i> {{ __('messages.body-analysis') }}
      </a>
    </nav>
  </div>

  <form id="cw-workout-form" method="post" enctype="multipart/form-data"
        action="{{ route('coachWorkspace.workout.store', ['code_client' => $client->code]) }}">
    @csrf

    <div class="cw-editor__layout">
      {{-- Left: builder --}}
      <div>
        {{-- Plan details --}}
        <section class="cw-section">
          <div class="cw-section__head">
            <h2 class="cw-section__title"><i class="fa-solid fa-circle-info"></i> {{ __('messages.plan-details') }}</h2>
          </div>

          <div class="cw-field">
            <label for="cw-title">{{ __('messages.plan-title') }}</label>
            <input id="cw-title" class="cw-input" type="text" name="title" required
                   placeholder="{{ __('messages.enter-plan-name') }}" value="{{ old('title') }}">
          </div>

          <div class="cw-field">
            <label for="cw-description">{{ __('messages.description') }}</label>
            <textarea id="cw-description" name="description" rows="3"
                      placeholder="{{ __('messages.write-exercises-desc') }}">{{ old('description') }}</textarea>
          </div>

          <div class="cw-field" style="max-width:240px;">
            <label for="cw-status">{{ __('messages.status') }}</label>
            <select id="cw-status" name="status">
              <option value="active">{{ __('messages.status-active') }}</option>
              <option value="paused">{{ __('messages.status-paused') }}</option>
              <option value="draft">{{ __('messages.status-draft') }}</option>
            </select>
          </div>
        </section>

        {{-- Days builder --}}
        <section class="cw-section">
          <div class="cw-section__head">
            <h2 class="cw-section__title"><i class="fa-solid fa-list-check"></i> {{ __('messages.exercises') }}</h2>
            <button type="button" class="tg-btn tg-btn--ghost" id="cw-add-day">
              <i class="fa-solid fa-plus"></i> {{ __('messages.add-day') }}
            </button>
          </div>

          <div class="cw-days" id="cw-days">
            {{-- Initial day (index 0) --}}
            <div class="cw-day-card" data-day data-day-idx="0">
              <div class="cw-day-card__head">
                <span class="cw-day-card__badge" data-day-badge>{{ __('messages.day') }} 1</span>
                <input class="cw-input" type="text" name="days[0][day_name]"
                       placeholder="{{ __('messages.enter-day-name') }}">
                <button type="button" class="cw-icon-btn" data-remove-day title="{{ __('messages.remove') }}">
                  <i class="fa-solid fa-trash"></i>
                </button>
              </div>
              <div class="cw-field" style="margin-bottom:12px;">
                <input class="cw-input" type="text" name="days[0][coach_note]"
                       placeholder="{{ __('messages.day-note-optional') }}">
              </div>
              <div class="cw-exercises" data-exercises data-seq="1">
                {{-- Initial exercise (index 0) --}}
                <div class="cw-exercise-card" data-exercise>
                  <div class="cw-exercise-card__top">
                    <input class="cw-input" type="text" name="days[0][exercises][0][exercise_name]" required
                           placeholder="{{ __('messages.enter-exercise-name') }}">
                    <button type="button" class="cw-icon-btn" data-remove-exercise title="{{ __('messages.remove') }}">
                      <i class="fa-solid fa-xmark"></i>
                    </button>
                  </div>
                  <div class="cw-mini-grid">
                    <label class="cw-mini"><span>{{ __('messages.sets') }}</span>
                      <input type="number" min="0" name="days[0][exercises][0][sets]"></label>
                    <label class="cw-mini"><span>{{ __('messages.repetitions') }}</span>
                      <input type="number" min="0" name="days[0][exercises][0][repetitions]"></label>
                    <label class="cw-mini"><span>{{ __('messages.weight') }}</span>
                      <input type="number" step="0.01" min="0" name="days[0][exercises][0][weight]"></label>
                    <label class="cw-mini"><span>{{ __('messages.rest-seconds') }}</span>
                      <input type="number" min="0" name="days[0][exercises][0][rest_seconds]"></label>
                    <label class="cw-mini"><span>{{ __('messages.duration-minutes') }}</span>
                      <input type="number" min="0" name="days[0][exercises][0][duration_minutes]"></label>
                  </div>
                  <div class="cw-media">
                    <label class="cw-drop" data-drop>
                      <i class="fa-regular fa-image"></i>
                      <span>{{ __('messages.upload-image') }}</span>
                      <input type="file" accept="image/*" name="days[0][exercises][0][image]" data-media>
                    </label>
                    <label class="cw-drop" data-drop>
                      <i class="fa-regular fa-circle-play"></i>
                      <span>{{ __('messages.upload-video') }}</span>
                      <input type="file" accept="video/*" name="days[0][exercises][0][video]" data-media>
                    </label>
                  </div>
                </div>
              </div>
              <button type="button" class="tg-btn tg-btn--ghost" data-add-exercise>
                <i class="fa-solid fa-plus"></i> {{ __('messages.add-exercise') }}
              </button>
            </div>
          </div>
        </section>
      </div>

      {{-- Right: summary --}}
      <aside class="cw-sticky">
        <h3><i class="fa-solid fa-clipboard-check"></i> {{ __('messages.plan-summary') }}</h3>
        <div class="cw-summary">
          <div><span>{{ __('messages.days') }}</span><strong id="cw-count-days">1</strong></div>
          <div><span>{{ __('messages.exercises') }}</span><strong id="cw-count-exercises">1</strong></div>
        </div>
        <button type="submit" class="tg-btn tg-btn--primary" style="width:100%;justify-content:center;">
          <i class="fa-solid fa-floppy-disk"></i> {{ __('messages.save-workout-plan') }}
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
        <input class="cw-input" type="text" name="days[__DAY__][day_name]"
               placeholder="{{ __('messages.enter-day-name') }}">
        <button type="button" class="cw-icon-btn" data-remove-day title="{{ __('messages.remove') }}">
          <i class="fa-solid fa-trash"></i>
        </button>
      </div>
      <div class="cw-field" style="margin-bottom:12px;">
        <input class="cw-input" type="text" name="days[__DAY__][coach_note]"
               placeholder="{{ __('messages.day-note-optional') }}">
      </div>
      <div class="cw-exercises" data-exercises data-seq="0"></div>
      <button type="button" class="tg-btn tg-btn--ghost" data-add-exercise>
        <i class="fa-solid fa-plus"></i> {{ __('messages.add-exercise') }}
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
          <i class="fa-solid fa-xmark"></i>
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
        <label class="cw-drop" data-drop>
          <i class="fa-regular fa-image"></i>
          <span>{{ __('messages.upload-image') }}</span>
          <input type="file" accept="image/*" name="days[__DAY__][exercises][__EX__][image]" data-media>
        </label>
        <label class="cw-drop" data-drop>
          <i class="fa-regular fa-circle-play"></i>
          <span>{{ __('messages.upload-video') }}</span>
          <input type="file" accept="video/*" name="days[__DAY__][exercises][__EX__][video]" data-media>
        </label>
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

    var daySeq = 1;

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
      if (!input || !input.files || !input.files[0]) return;
      var drop = input.closest('[data-drop]');
      var old = drop.querySelector('[data-preview]');
      if (old) old.remove();
      var url = URL.createObjectURL(input.files[0]);
      var el = document.createElement(input.files[0].type.indexOf('video') === 0 ? 'video' : 'img');
      el.setAttribute('data-preview', '1');
      el.src = url;
      if (el.tagName === 'VIDEO') { el.muted = true; el.playsInline = true; }
      drop.appendChild(el);
      drop.setAttribute('data-filled', '1');
    });

    renumber();
    updateSummary();
  })();
</script>
@endsection
