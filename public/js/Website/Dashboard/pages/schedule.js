let exerciseCards = document.querySelectorAll('.exercise-card');
let detailPanel = document.getElementById('exerciseDetailPanel');
let detailName = detailPanel ? detailPanel.querySelector('.detail-name') : null;
let detailDescription = detailPanel ? detailPanel.querySelector('.detail-description') : null;
let shapesBody = detailPanel ? detailPanel.querySelector('.shapes-body') : null;
let detailMedia = detailPanel ? detailPanel.querySelector('.detail-media') : null;
let mediaContainer = detailPanel ? detailPanel.querySelector('.media-container') : null;
let detailImg = detailPanel ? detailPanel.querySelector('.detail-img') : null;
let detailCloseButton = detailPanel ? detailPanel.querySelector('.exercise-detail-close') : null;
let btnExercisesGo = detailPanel ? detailPanel.querySelector('.btn-exercises-go') : null;
let input = document.querySelector('.search-input');
let rows = document.querySelectorAll('.table .row');
let isRunning = false;
let hasStarted = false;
let started = false;
let selectedCode = null;
let selectedElements = [];
let currentMediaBtn = null;

exerciseCards.forEach(card => {
  card.addEventListener('click', (e) => {
    if (e.target.closest('.shape-media-btn')) return;
    const isLocked = card.classList.contains('locked') || card.getAttribute('data-locked') === '1';
    const isUnactive = card.classList.contains('unactive');
    if (isLocked) {
      card.classList.add('reject');
      setTimeout(() => card.classList.remove('reject'), 710);
      const name = card.getAttribute('data-name');
      window.TeamGymNotify({ type: 'warning', message: 'workout-day-completed', title: name || undefined });
      return;
    }
    if (isUnactive) {
      card.classList.add('reject');
      setTimeout(() => card.classList.remove('reject'), 710);
      const name = card.getAttribute('data-name');
      window.TeamGymNotify({ type: 'warning', message: 'exercise-locked', title: name || undefined });
      return;
    }

    exerciseCards.forEach(c => c.classList.remove('selected'));
    card.classList.add('selected');

    const name = card.getAttribute('data-name');
    const description = card.getAttribute('data-description');
    const code = card.getAttribute('data-code');
    const statement = card.getAttribute('data-statement');
    let elements = [];
    try {
      elements = JSON.parse(card.getAttribute('data-elements'));
    } catch (err) {}

    const clickedVariation = e.target.closest('[data-exercise-shape-name]');
    if (clickedVariation) {
      const variationName = clickedVariation.textContent.trim();
      const variation = elements.find(element => element.name === variationName);
      const attachment = variation && variation.attachments && variation.attachments[0]
        ? variation.attachments[0]
        : {};
      showExerciseMedia(
        variationName,
        attachment.img,
        attachment.video,
        window.workoutScheduleLabels.noExerciseMedia
      );
      return;
    }

    selectedCode = code;
    selectedElements = elements;

    if (detailName) detailName.textContent = name || '';
    if (detailDescription) detailDescription.textContent = description || '';

    if (detailPanel) detailPanel.classList.remove('media-only');
    if (detailMedia) detailMedia.classList.remove('visible');
    currentMediaBtn = null;
    if (mediaContainer) {
      mediaContainer.replaceChildren();
      mediaContainer.classList.remove('has-multiple-media');
      detailImg = null;
    }

    if (shapesBody) shapesBody.innerHTML = '';
    elements.forEach((el, idx) => {
      const row = document.createElement('div');
      row.className = 'row';

      const pName = document.createElement('p');
      pName.textContent = el.name || '';
      pName.className = 'search';
      row.appendChild(pName);

      const pRatio = document.createElement('p');
      pRatio.textContent = el.ratio || '';
      row.appendChild(pRatio);

      const pSets = document.createElement('p');
      pSets.textContent = el.sets || '';
      row.appendChild(pSets);

      const btnsWrap = document.createElement('div');
      btnsWrap.className = 'shape-media-btns';

      const attachments = el.attachments || [];
      const hasImg = attachments.length > 0 && attachments[0].img && attachments[0].img !== '';
      const hasVideo = attachments.length > 0 && attachments[0].video && attachments[0].video !== '';

      const imgBtn = document.createElement('button');
      imgBtn.type = 'button';
      imgBtn.className = 'shape-media-btn';
      imgBtn.title = 'Show image';
      imgBtn.innerHTML = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="18" height="18" rx="2" ry="2"/><circle cx="8.5" cy="8.5" r="1.5"/><polyline points="21 15 16 10 5 21"/></svg>';
      if (!hasImg) {
        imgBtn.style.opacity = '0.3';
        imgBtn.style.pointerEvents = 'none';
      }
      imgBtn.addEventListener('click', (ev) => {
        ev.stopPropagation();
        showImage(attachments[0].img);
        btnsWrap.querySelectorAll('.shape-media-btn').forEach(b => b.classList.remove('active-btn'));
        imgBtn.classList.add('active-btn');
        shapesBody.querySelectorAll('.row').forEach(r => r.classList.remove('active-row'));
        row.classList.add('active-row');
        currentMediaBtn = imgBtn;
      });
      btnsWrap.appendChild(imgBtn);

      const videoBtn = document.createElement('button');
      videoBtn.type = 'button';
      videoBtn.className = 'shape-media-btn';
      videoBtn.title = 'Show video';
      videoBtn.innerHTML = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="23 7 16 12 23 17 23 7"/><rect x="1" y="5" width="15" height="14" rx="2" ry="2"/></svg>';
      if (!hasVideo) {
        videoBtn.style.opacity = '0.3';
        videoBtn.style.pointerEvents = 'none';
      }
      videoBtn.addEventListener('click', (ev) => {
        ev.stopPropagation();
        showVideo(attachments[0].video);
        btnsWrap.querySelectorAll('.shape-media-btn').forEach(b => b.classList.remove('active-btn'));
        videoBtn.classList.add('active-btn');
        shapesBody.querySelectorAll('.row').forEach(r => r.classList.remove('active-row'));
        row.classList.add('active-row');
        currentMediaBtn = videoBtn;
      });
      btnsWrap.appendChild(videoBtn);

      row.appendChild(btnsWrap);
      shapesBody.appendChild(row);
    });

    showDetailPanel();

    if (btnExercisesGo) {
      if (statement === 'true') {
        btnExercisesGo.textContent = tGo || 'Go';
        started = true;
      } else {
        started = false;
      }
    }
  });
});

function findTodayCard(activityCode) {
  return Array.from(document.querySelectorAll('.exercise-card[data-today="1"]'))
    .find(card => card.getAttribute('data-code') === String(activityCode));
}

function lockRemainingTodayCards(activeCode) {
  document.querySelectorAll('.exercise-card[data-today="1"]').forEach(card => {
    if (card.classList.contains('unactive')) return;
    const active = activeCode && card.getAttribute('data-code') === String(activeCode);
    if (active) return;
    card.classList.add('locked');
    card.setAttribute('data-locked', '1');
    const button = card.querySelector('[data-start-workout]');
    if (button) button.disabled = true;
  });
}

function findWorkoutStartButton(detail) {
  if (detail.activityCode) {
    const card = findTodayCard(detail.activityCode);
    return card ? card.querySelector('[data-start-workout]') : null;
  }
  if (detail.planDayId) {
    return Array.from(document.querySelectorAll('[data-start-workout][data-plan-day-id]'))
      .find(button => button.dataset.planDayId === String(detail.planDayId)) || null;
  }
  return null;
}

function setOtherWorkoutButtonsDisabled(activeButton, disabled) {
  document.querySelectorAll('[data-start-workout]').forEach(button => {
    if (button === activeButton) return;
    if (button.dataset.timerState === 'completed') return;
    button.disabled = disabled;
  });
}

function showImage(src) {
  if (!detailMedia || !mediaContainer) return;
  mediaContainer.querySelectorAll('video').forEach(video => {
    video.pause();
    video.remove();
  });
  let image = mediaContainer.querySelector('img');
  if (!image) {
    image = document.createElement('img');
    image.className = 'detail-img';
    mediaContainer.appendChild(image);
  }
  image.src = src || defaultExerciseImg || '';
  image.alt = detailName ? detailName.textContent : '';
  image.style.display = 'block';
  detailImg = image;
  mediaContainer.classList.remove('has-multiple-media');
  detailMedia.classList.add('visible');
}

function showVideo(src) {
  if (!detailMedia || !mediaContainer) return;
  if (!src || src === '') return;
  const image = mediaContainer.querySelector('img');
  if (image) image.style.display = 'none';
  let video = mediaContainer.querySelector('video');
  if (!video) {
    video = document.createElement('video');
    video.setAttribute('controls', '');
    video.setAttribute('controlsList', 'nodownload');
    mediaContainer.appendChild(video);
  }
  video.src = src;
  video.style.display = 'block';
  mediaContainer.classList.remove('has-multiple-media');
  detailMedia.classList.add('visible');
}

function showDetailPanel() {
  if (!detailPanel) return;
  document.body.classList.add('exercise-detail-open');
  detailPanel.classList.remove('visible');
  void detailPanel.offsetWidth;
  detailPanel.classList.add('visible');
}

function showExerciseMedia(name, image, video, noMediaMessage) {
  if (!detailPanel || !detailName || !detailMedia || !mediaContainer) return;
  detailName.textContent = name || '';
  if (detailDescription) detailDescription.textContent = '';
  if (shapesBody) shapesBody.replaceChildren();
  mediaContainer.replaceChildren();
  mediaContainer.classList.toggle('has-multiple-media', Boolean(image && video));
  detailPanel.classList.add('media-only');

  if (image) {
    const imageElement = document.createElement('img');
    imageElement.className = 'detail-img';
    imageElement.src = image;
    imageElement.alt = name || '';
    imageElement.loading = 'lazy';
    mediaContainer.appendChild(imageElement);
    detailImg = imageElement;
  } else {
    detailImg = null;
  }

  if (video) {
    const videoElement = document.createElement('video');
    videoElement.src = video;
    videoElement.controls = true;
    videoElement.setAttribute('controlsList', 'nodownload');
    videoElement.preload = 'metadata';
    mediaContainer.appendChild(videoElement);
  }

  if (!image && !video) {
    const emptyMessage = document.createElement('p');
    emptyMessage.textContent = noMediaMessage || '';
    mediaContainer.appendChild(emptyMessage);
  }

  detailMedia.classList.add('visible');
  showDetailPanel();
}

document.querySelectorAll('[data-open-exercise-media]').forEach(button => {
  button.addEventListener('click', event => {
    event.preventDefault();
    event.stopPropagation();
    showExerciseMedia(
      button.dataset.exerciseName,
      button.dataset.image,
      button.dataset.video,
      button.dataset.noMedia
    );
  });
});

document.querySelectorAll('.plan-exercise-card').forEach(card => {
  card.addEventListener('click', event => {
    if (event.target.closest('button, a, input, select, textarea, form, summary')) return;
    const exerciseName = card.querySelector('[data-open-exercise-media]');
    if (!exerciseName) return;
    showExerciseMedia(
      exerciseName.dataset.exerciseName,
      exerciseName.dataset.image,
      exerciseName.dataset.video,
      exerciseName.dataset.noMedia
    );
  });
});

function closeDetailPanel() {
  if (!detailPanel) return;
  detailPanel.classList.remove('visible', 'media-only');
  document.body.classList.remove('exercise-detail-open');
  if (mediaContainer) {
    mediaContainer.querySelectorAll('video').forEach(video => video.pause());
  }
}

if (detailCloseButton) {
  detailCloseButton.addEventListener('click', closeDetailPanel);
}

document.addEventListener('keydown', event => {
  if (event.key === 'Escape' && detailPanel && detailPanel.classList.contains('visible')) {
    closeDetailPanel();
  }
});

if (btnExercisesGo) {
  btnExercisesGo.addEventListener('click', () => {
    if (started && selectedCode) {
      if (!hasStarted) {
        const selectedCard = Array.from(document.querySelectorAll('.exercise-card'))
          .find(card => card.getAttribute('data-code') === selectedCode);
        window.requestWorkoutTimer(
          selectedCard ? selectedCard.getAttribute('data-name') : '',
          { activityCode: selectedCode },
          selectedCard ? selectedCard.querySelector('[data-start-workout]') : null,
        );
      } else {
        if (isRunning) {
          window.pauseWorkoutTimer();
          isRunning = false;
          btnExercisesGo.textContent = window.workoutScheduleLabels.resume;
        } else {
          window.resumeWorkoutTimer();
          isRunning = true;
          btnExercisesGo.textContent = window.workoutScheduleLabels.pause;
        }
      }
    }
  });
}

window.addEventListener('workouttimer:started', (event) => {
  const detail = event.detail || {};
  const { activityCode, planDayId } = detail;
  if (!activityCode && !planDayId) return;
  if (hasStarted) {
    isRunning = true;
    if (btnExercisesGo) btnExercisesGo.textContent = window.workoutScheduleLabels.pause;
    return;
  }

  hasStarted = true;
  isRunning = true;
  const activeButton = findWorkoutStartButton(detail);
  setOtherWorkoutButtonsDisabled(activeButton, true);
  if (btnExercisesGo) btnExercisesGo.textContent = window.workoutScheduleLabels.pause;
  window.pauseWorkoutTimer();
  const timerToggle = document.getElementById('workout-timer-toggle');
  if (timerToggle) timerToggle.disabled = true;
  if (activeButton) activeButton.disabled = true;
  const resetButton = document.getElementById('workout-timer-reset');
  if (resetButton) resetButton.disabled = true;

  const data = new FormData();
  data.append('duration_seconds', event.detail.durationSeconds);
  const startUrl = activityCode
    ? '/start-exercise-timer'
    : `/schedule/workout-plan-days/${encodeURIComponent(planDayId)}/timer/start`;
  if (activityCode) data.append('code', activityCode);
  fetch(startUrl, {
    method: 'POST',
    headers: {
      'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').getAttribute('content')
    },
    body: data
  }).then(response => {
    if (!response.ok) throw new Error('Unable to start the assigned exercise.');
    return response.json();
  }).then(result => {
    window.syncWorkoutTimerDeadline(result.ends_at);
    window.resumeWorkoutTimer();
    if (timerToggle) timerToggle.disabled = false;
    if (activeButton) activeButton.disabled = false;
    if (resetButton) resetButton.disabled = false;
  }).catch(error => {
    console.error(error);
    if (resetButton) {
      resetButton.disabled = false;
      resetButton.click();
    }
    if (timerToggle) timerToggle.disabled = false;
    hasStarted = false;
    isRunning = false;
    setOtherWorkoutButtonsDisabled(activeButton, false);
    if (activeButton) {
      activeButton.dataset.timerState = 'idle';
      activeButton.textContent = window.workoutScheduleLabels.start;
      activeButton.disabled = false;
    }
    if (btnExercisesGo) btnExercisesGo.textContent = tGo;
    window.TeamGymNotify({ type: 'error', message: window.workoutScheduleLabels.exerciseStartFailed });
  });
});

window.addEventListener('workouttimer:resumed', (event) => {
  const detail = event.detail || {};
  if (!detail.activityCode && !detail.planDayId) return;
  hasStarted = true;
  isRunning = true;
  setOtherWorkoutButtonsDisabled(findWorkoutStartButton(detail), true);
  if (btnExercisesGo) btnExercisesGo.textContent = window.workoutScheduleLabels.pause;
});

window.addEventListener('workouttimer:completed', (event) => {
  const detail = event.detail || {};
  const { activityCode, planDayId } = detail;
  if (planDayId) {
    const button = findWorkoutStartButton(detail);
    fetch(`/schedule/workout-plan-days/${encodeURIComponent(planDayId)}/complete`, {
      method: 'POST',
      headers: {
        'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').getAttribute('content')
      }
    }).then(response => {
      if (!response.ok) throw new Error('Unable to finish this workout plan.');
      return response.json();
    }).then(result => {
      if (!result.completed) throw new Error('The workout plan was not marked as finished.');
      if (button) {
        button.dataset.timerState = 'completed';
        button.textContent = window.workoutScheduleLabels.completed;
        button.disabled = true;
      }
      window.location.reload();
    }).catch(error => {
      console.error(error);
      if (button) {
        button.dataset.timerState = 'ending';
        button.textContent = window.workoutScheduleLabels.end;
        button.disabled = false;
      }
      window.TeamGymNotify({ type: 'error', message: window.workoutScheduleLabels.exerciseEndFailed });
    });
    return;
  }
  if (!activityCode) return;

  isRunning = false;
  if (btnExercisesGo) {
    btnExercisesGo.textContent = window.workoutScheduleLabels.finished;
    btnExercisesGo.disabled = true;
  }
  const card = findTodayCard(activityCode);
  const button = card ? card.querySelector('[data-start-workout]') : null;
  const data = new FormData();
  data.append('code', activityCode);
  fetch('/end-exercise-day', {
    method: 'POST',
    headers: {
      'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').getAttribute('content')
    },
    body: data
  }).then(response => {
    if (!response.ok) throw new Error('Unable to finish the assigned exercise.');
    return response.json();
  }).then(result => {
    if (!result.ended) throw new Error('The assigned exercise was not marked as finished.');
    if (card) {
      card.classList.add('completed', 'locked');
      card.setAttribute('data-locked', '1');
      if (button) {
        button.dataset.timerState = 'completed';
        button.textContent = window.workoutScheduleLabels.completed;
        button.disabled = true;
      }
    }
    hasStarted = false;
    isRunning = false;
    setOtherWorkoutButtonsDisabled(button, false);
    if (btnExercisesGo) {
      btnExercisesGo.disabled = false;
      btnExercisesGo.textContent = tGo;
    }
    const resetButton = document.getElementById('workout-timer-reset');
    if (resetButton) resetButton.click();
  }).catch(error => {
    console.error(error);
    if (button) {
      button.dataset.timerState = 'ending';
      button.textContent = window.workoutScheduleLabels.end;
      button.disabled = false;
    }
    window.TeamGymNotify({ type: 'error', message: window.workoutScheduleLabels.exerciseEndFailed });
  });
});

window.addEventListener('workouttimer:cancelled', (event) => {
  const detail = event.detail || {};
  const { activityCode, planDayId } = detail;
  if (!activityCode && !planDayId) return;
  const button = findWorkoutStartButton(detail);
  if (!button) return;
  button.dataset.timerState = 'idle';
  button.textContent = window.workoutScheduleLabels.start;
  button.disabled = false;
  hasStarted = false;
  isRunning = false;
  setOtherWorkoutButtonsDisabled(button, false);
  if (btnExercisesGo) {
    btnExercisesGo.disabled = false;
    btnExercisesGo.textContent = tGo;
  }
  document.querySelectorAll('.exercise-card[data-today="1"]').forEach(card => {
    if (card.getAttribute('data-locked') === '1') return;
    card.classList.remove('locked');
    const startButton = card.querySelector('[data-start-workout]');
    if (startButton) startButton.disabled = false;
  });
  const data = new FormData();
  const cancelUrl = activityCode
    ? '/cancel-exercise-timer'
    : `/schedule/workout-plan-days/${encodeURIComponent(planDayId)}/timer/cancel`;
  if (activityCode) data.append('code', activityCode);
  fetch(cancelUrl, {
    method: 'POST',
    headers: {
      'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').getAttribute('content')
    },
    body: data
  }).then(response => {
    if (!response.ok) throw new Error('Unable to cancel the exercise timer.');
    return response.json();
  }).catch(error => {
    console.error(error);
    window.TeamGymNotify({ type: 'error', message: window.workoutScheduleLabels.exerciseEndFailed });
  });
});

window.resumePersistedWorkoutTimer();

if (input) {
  input.addEventListener('input', () => {
    const term = input.value.trim().toLowerCase();
    rows.forEach(row => {
      const text = Array.from(row.children).map(el => el.textContent.trim().toLowerCase()).join(' ');
      row.style.display = text.includes(term) ? 'flex' : 'none';
    });
  });
}

let btnEndWorkout = document.querySelector('.btn-end-workout');

if (btnEndWorkout) {
  btnEndWorkout.addEventListener('click', () => {
    const confirmMsg = window.TeamGymTranslate
      ? window.TeamGymTranslate('confirm-end-workout')
      : 'Do you want to end your workout for today?';
    if (!window.confirm(confirmMsg)) return;
    btnEndWorkout.disabled = true;
    const data = new FormData();
    fetch('/end-workout-day', {
      method: 'POST',
      headers: {
        'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').getAttribute('content')
      },
      body: data
    }).then(r => r.json()).then(d => {
      lockRemainingTodayCards();
      btnEndWorkout.style.display = 'none';
      window.TeamGymNotify({ type: 'success', message: 'workout-ended' });
    }).catch(err => {
      btnEndWorkout.disabled = false;
      console.error(err);
    });
  });
}
