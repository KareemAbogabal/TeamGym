(function () {
  const panel = document.getElementById('workout-timer-panel');
  const exerciseTitle = document.getElementById('workout-timer-exercise');
  const hoursInput = document.getElementById('workout-timer-hours');
  const minutesInput = document.getElementById('workout-timer-minutes');
  const secondsInput = document.getElementById('workout-timer-seconds');
  const timeInputs = document.getElementById('workout-timer-inputs');
  const error = document.getElementById('workout-timer-error');
  const toggleButton = document.getElementById('workout-timer-toggle');
  const resetButton = document.getElementById('workout-timer-reset');
  const countdown = document.getElementById('workout-timer-countdown');
  const arc = document.getElementById('workout-timer-arc');
  if (!panel || !hoursInput || !minutesInput || !secondsInput || !timeInputs || !arc || !countdown) return;

  let activeExercise = '';
  let activeContext = {};
  let durationMs = 0;
  let elapsedMs = 0;
  let startedAt = 0;
  let animationFrame = null;
  let running = false;
  let timerSessionActive = false;
  let activeStartButton = null;
  let deadlineAtMs = 0;

  function formatDuration(totalSeconds) {
    const hours = Math.floor(totalSeconds / 3600);
    const minutes = Math.floor((totalSeconds % 3600) / 60);
    const seconds = totalSeconds % 60;
    return `${String(hours).padStart(2, '0')}:${String(minutes).padStart(2, '0')}:${String(seconds).padStart(2, '0')}`;
  }

  function renderTimer(now) {
    if (!running) return;
    elapsedMs = Math.min(durationMs, deadlineAtMs
      ? durationMs - Math.max(0, deadlineAtMs - Date.now())
      : now - startedAt);
    const remaining = Math.max(0, durationMs - elapsedMs);
    const totalSeconds = Math.ceil(remaining / 1000);
    countdown.textContent = formatDuration(totalSeconds);
    arc.style.strokeDashoffset = String(100 * elapsedMs / durationMs);

    if (elapsedMs >= durationMs) {
      finishTimer('timer');
      return;
    }
    animationFrame = requestAnimationFrame(renderTimer);
  }

  function dispatchCompletion(reason) {
    window.dispatchEvent(new CustomEvent('workouttimer:completed', {
      detail: Object.assign({ exerciseName: activeExercise, reason: reason }, activeContext),
    }));
  }

  function finishTimer(reason) {
    if (animationFrame) cancelAnimationFrame(animationFrame);
    animationFrame = null;
    running = false;
    timerSessionActive = false;
    elapsedMs = durationMs;
    countdown.textContent = '00:00:00';
    arc.style.strokeDashoffset = '100';
    toggleButton.textContent = window.workoutScheduleLabels.finished;
    toggleButton.disabled = true;
    resetButton.disabled = false;

    if (activeStartButton) {
      activeStartButton.dataset.timerState = 'ending';
      activeStartButton.textContent = window.workoutScheduleLabels.end;
      activeStartButton.disabled = true;
    }
    dispatchCompletion(reason);
  }

  function startTimer(resumeState) {
    let durationSeconds;
    if (resumeState) {
      durationSeconds = Number(resumeState.durationSeconds);
    } else {
      const hours = Number(hoursInput.value);
      const minutes = Number(minutesInput.value);
      const seconds = Number(secondsInput.value);
      durationSeconds = hours * 3600 + minutes * 60 + seconds;
      const invalidHours = !/^\d{1,2}$/.test(hoursInput.value) || !Number.isSafeInteger(hours);
      const invalidMinutes = !/^\d{1,2}$/.test(minutesInput.value) || !Number.isInteger(minutes) || minutes > 59;
      const invalidSeconds = !/^\d{1,2}$/.test(secondsInput.value) || !Number.isInteger(seconds) || seconds > 59;
      const invalidDuration = !Number.isSafeInteger(durationSeconds * 1000) || durationSeconds < 1;
      if (invalidHours || invalidMinutes || invalidSeconds || invalidDuration) {
        error.hidden = false;
        const invalidInput = invalidHours
          ? hoursInput
          : invalidMinutes || invalidDuration
            ? minutesInput
            : secondsInput;
        invalidInput.focus();
        return false;
      }
    }

    if (animationFrame) cancelAnimationFrame(animationFrame);
    durationMs = durationSeconds * 1000;
    deadlineAtMs = resumeState
      ? Date.parse(resumeState.endsAt)
      : 0;
    elapsedMs = resumeState
      ? Math.max(0, durationMs - Math.max(0, deadlineAtMs - Date.now()))
      : 0;
    startedAt = performance.now() - elapsedMs;
    running = true;
    error.hidden = true;
    timeInputs.hidden = true;
    countdown.hidden = false;
    toggleButton.disabled = false;
    resetButton.disabled = false;
    toggleButton.textContent = window.workoutScheduleLabels.pause;
    countdown.textContent = formatDuration(Math.ceil((durationMs - elapsedMs) / 1000));
    arc.style.strokeDashoffset = String(100 * elapsedMs / durationMs);
    if (activeStartButton) {
      activeStartButton.dataset.timerState = 'running';
      activeStartButton.textContent = window.workoutScheduleLabels.end;
      activeStartButton.disabled = false;
    }
    animationFrame = requestAnimationFrame(renderTimer);
    timerSessionActive = true;
    window.dispatchEvent(new CustomEvent(resumeState ? 'workouttimer:resumed' : 'workouttimer:started', {
      detail: Object.assign({
        exerciseName: activeExercise,
        durationSeconds: durationSeconds,
      }, activeContext),
    }));
    return true;
  }

  window.requestWorkoutTimer = function (name, context, startButton, resumeState) {
    activeExercise = name || '';
    activeContext = context || {};
    activeStartButton = startButton || null;
    exerciseTitle.textContent = activeExercise;
    panel.scrollIntoView({ behavior: 'smooth', block: 'center' });

    error.hidden = true;
    if (!startTimer(resumeState)) activeStartButton = null;
  };

  window.pauseWorkoutTimer = function () {
    if (!running) return;
    elapsedMs = Math.min(durationMs, deadlineAtMs
      ? durationMs - Math.max(0, deadlineAtMs - Date.now())
      : performance.now() - startedAt);
    running = false;
    deadlineAtMs = 0;
    if (animationFrame) cancelAnimationFrame(animationFrame);
    animationFrame = null;
    toggleButton.textContent = window.workoutScheduleLabels.resume;
  };

  window.resumeWorkoutTimer = function () {
    if (running || !durationMs || elapsedMs >= durationMs) return;
    startedAt = performance.now() - elapsedMs;
    running = true;
    toggleButton.textContent = window.workoutScheduleLabels.pause;
    animationFrame = requestAnimationFrame(renderTimer);
  };

  window.resumePersistedWorkoutTimer = function () {
    const button = Array.from(document.querySelectorAll('[data-start-workout][data-timer-ends-at]'))
      .find((candidate) => candidate.dataset.timerEndsAt);
    if (!button || !button.dataset.timerEndsAt) return;
    const endsAt = Date.parse(button.dataset.timerEndsAt);
    const durationSeconds = Number(button.dataset.timerDurationSeconds);
    if (!Number.isFinite(endsAt) || !Number.isFinite(durationSeconds) || endsAt <= Date.now()) return;

    const context = button.dataset.activityCode
      ? { activityCode: button.dataset.activityCode }
      : { planDayId: button.dataset.planDayId };
    window.requestWorkoutTimer(
      button.dataset.exerciseName,
      context,
      button,
      { endsAt: button.dataset.timerEndsAt, durationSeconds: durationSeconds },
    );
  };

  window.syncWorkoutTimerDeadline = function (endsAt) {
    const parsedDeadline = Date.parse(endsAt);
    if (!running || !Number.isFinite(parsedDeadline)) return;
    deadlineAtMs = parsedDeadline;
  };

  window.endWorkoutTimer = function () {
    if (!running && !timerSessionActive) return;
    finishTimer('manual');
  };

  window.retryWorkoutCompletion = function () {
    if (!activeStartButton || activeStartButton.dataset.timerState !== 'ending') return;
    activeStartButton.disabled = true;
    dispatchCompletion('retry');
  };

  document.querySelectorAll('[data-start-workout]').forEach((button) => {
    button.addEventListener('click', (event) => {
      event.preventDefault();
      event.stopPropagation();
      if (button.dataset.timerState === 'running') {
        window.endWorkoutTimer();
        return;
      }
      if (button.dataset.timerState === 'ending') {
        window.retryWorkoutCompletion();
        return;
      }
      if (button.dataset.timerState === 'completed') return;
      const context = button.dataset.activityCode
        ? { activityCode: button.dataset.activityCode }
        : button.dataset.planDayId
          ? { planDayId: button.dataset.planDayId }
          : {};
      window.requestWorkoutTimer(button.dataset.exerciseName, context, button);
    });
  });

  [hoursInput, minutesInput, secondsInput].forEach((input) => {
    input.addEventListener('input', () => {
      input.value = input.value.replace(/\D/g, '').slice(0, 2);
      error.hidden = true;
    });
    input.addEventListener('focus', () => input.select());
    input.addEventListener('blur', () => {
      input.value = input.value.padStart(2, '0') || '00';
    });
  });
  toggleButton.addEventListener('click', () => {
    if (running) window.pauseWorkoutTimer();
    else window.resumeWorkoutTimer();
  });
  resetButton.addEventListener('click', () => {
    if (animationFrame) cancelAnimationFrame(animationFrame);
    animationFrame = null;
    if (timerSessionActive || (activeStartButton && activeStartButton.dataset.timerState !== 'completed')) {
      timerSessionActive = false;
      window.dispatchEvent(new CustomEvent('workouttimer:cancelled', {
        detail: Object.assign({ exerciseName: activeExercise }, activeContext),
      }));
    }
    const resetContext = Object.assign({ exerciseName: activeExercise }, activeContext);
    if (activeStartButton && activeStartButton.dataset.timerState !== 'completed') {
      activeStartButton.dataset.timerState = 'idle';
      activeStartButton.textContent = window.workoutScheduleLabels.start;
      activeStartButton.disabled = false;
    }
    activeStartButton = null;
    window.dispatchEvent(new CustomEvent('workouttimer:reset', { detail: resetContext }));
    running = false;
    elapsedMs = 0;
    durationMs = 0;
    deadlineAtMs = 0;
    timeInputs.hidden = false;
    countdown.hidden = true;
    countdown.textContent = '00:00:00';
    error.hidden = true;
    toggleButton.disabled = true;
    resetButton.disabled = true;
    toggleButton.textContent = window.workoutScheduleLabels.pause;
    arc.style.strokeDashoffset = '0';
  });
})();
