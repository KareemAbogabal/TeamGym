document.addEventListener('DOMContentLoaded', () => {
  document.querySelectorAll('[data-follow]').forEach(target => {
    const value = target.getAttribute('data-follow');
    if (!value) return;
    if (target.closest('.main-card')) return;

    const cardTargets = [...document.querySelectorAll(`.main-card[data-follow="${value}"]`)];
    target.addEventListener('click', (event) => {
      if (!cardTargets.length) {
        target.classList.toggle('hidden');
        return;
      }
      event.stopPropagation();
      cardTargets.forEach(card => card.classList.toggle('show-main-card'));
    });
  });

  document.querySelectorAll('.main-card .close-profile').forEach(btn => {
    btn.addEventListener('click', (event) => {
      event.stopPropagation();
      const card = btn.closest('.main-card');
      if (card) card.classList.remove('show-main-card');
    });
  });
});
