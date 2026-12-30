const coachAnalysisPalette = ['#ffd14a', '#6fe0a1', '#ff8fa3', '#7fc8f8', '#c792ea', '#ffb14e', '#4dd0e1', '#f48fb1'];

function coachAnalysisOptions() {
  return {
    responsive: true,
    maintainAspectRatio: false,
    plugins: {
      legend: {
        labels: { color: '#c9c4b4', usePointStyle: true, boxWidth: 8 },
      },
    },
    scales: {
      x: {
        ticks: { color: '#9a947f', maxRotation: 45, minRotation: 45 },
        grid: { color: 'rgba(255,255,255,0.06)' },
      },
      y: {
        ticks: { color: '#9a947f' },
        grid: { color: 'rgba(255,255,255,0.06)' },
        beginAtZero: true,
      },
    },
  };
}

document.addEventListener('DOMContentLoaded', function () {
  const attendance = document.getElementById('attendanceChart');
  if (attendance && window.Chart) {
    let labels = [];
    let values = [];
    try {
      labels = JSON.parse(attendance.dataset.labels || '[]');
      values = JSON.parse(attendance.dataset.values || '[]');
    } catch (e) { /* keep empty */ }
    new Chart(attendance, {
      type: 'bar',
      data: {
        labels: labels,
        datasets: [{
          data: values,
          backgroundColor: 'rgba(255, 209, 74, 0.75)',
          borderColor: 'rgba(255, 209, 74, 1)',
          borderWidth: 1,
          borderRadius: 6,
        }],
      },
      options: coachAnalysisOptions(),
    });
  }

  const weight = document.getElementById('weightChart');
  if (weight && window.Chart) {
    let labels = [];
    let datasets = [];
    try {
      labels = JSON.parse(weight.dataset.labels || '[]');
      datasets = (JSON.parse(weight.dataset.datasets || '[]')).map((d, i) => ({
        label: d.label,
        data: d.data,
        borderColor: coachAnalysisPalette[i % coachAnalysisPalette.length],
        backgroundColor: 'transparent',
        tension: 0.35,
        pointRadius: 3,
        borderWidth: 2,
      }));
    } catch (e) { /* keep empty */ }
    new Chart(weight, {
      type: 'line',
      data: { labels: labels, datasets: datasets },
      options: coachAnalysisOptions(),
    });
  }
});