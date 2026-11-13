(function () {
  const canvas = document.getElementById("requestTrendChart");

  if (!canvas || typeof Chart === "undefined") {
    return;
  }

  const trend = JSON.parse(canvas.dataset.chart);
  const context = canvas.getContext("2d");

  const renderChart = () => {
    // Colors come from the active theme, so the chart is rebuilt on every theme change.
    const styles = getComputedStyle(document.documentElement);
    const color = (name) => styles.getPropertyValue(name).trim();

    const areaFill = (hex) => {
      const gradient = context.createLinearGradient(0, 0, 0, canvas.parentElement.clientHeight);
      gradient.addColorStop(0, hex + "66");
      gradient.addColorStop(1, hex + "00");
      return gradient;
    };

    const series = (label, data, hex) => ({
      label: label,
      data: data,
      borderColor: hex,
      backgroundColor: areaFill(hex),
      pointBackgroundColor: hex,
      fill: true,
      tension: 0.4,
      borderWidth: 2,
      pointRadius: 3,
      pointHoverRadius: 6
    });

    const existing = Chart.getChart(canvas);

    if (existing) {
      existing.destroy();
    }

    Chart.defaults.color = color("--bs-secondary-color");
    Chart.defaults.font.family = color("--bs-body-font-family");

    new Chart(canvas, {
      type: "line",
      data: {
        labels: trend.labels,
        datasets: [
          series("Submitted", trend.submitted, color("--bs-primary-text-emphasis")),
          series("Completed", trend.completed, color("--bs-success-text-emphasis"))
        ]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        interaction: { mode: "index", intersect: false },
        plugins: {
          legend: { position: "bottom", labels: { usePointStyle: true, boxWidth: 8 } }
        },
        scales: {
          x: { grid: { display: false } },
          y: { beginAtZero: true, grid: { color: color("--bs-border-color") } }
        }
      }
    });
  };

  renderChart();
  document.addEventListener("forge:themechange", renderChart);
})();
