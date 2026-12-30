let html = document.querySelector("html");
let products = document.querySelectorAll(".product");
let showDetailsProductBtn = document.querySelectorAll(".show-details-product");
let char = document.querySelectorAll(".chart");
let productDetailsCard = document.querySelector('.main-card[data-state="product-details"]');
let productDetailsChart = document.querySelector(".popup-product-chart");

function openProductDetails(product) {
  if (!product || !productDetailsCard) return;
  const name = product.getAttribute("data-name") || "";
  const img = product.getAttribute("data-img") || "";
  const amount = Number(product.getAttribute("data-amount") || 0);
  const paid = Number(product.getAttribute("data-paid") || 0);
  let registries = [];
  try {
    registries = JSON.parse(product.getAttribute("data-registries") || "[]");
  } catch (e) {
    registries = [];
  }

  const unit = typeof EGP_LABEL !== "undefined" ? EGP_LABEL : "EGP";
  const nameEl = productDetailsCard.querySelector(".product-details-name");
  const imgEl = productDetailsCard.querySelector(".product-details-img");
  if (nameEl) nameEl.textContent = name;
  if (imgEl) imgEl.src = img;
  const amountEl = productDetailsCard.querySelector(".popup-product-amount");
  const paidEl = productDetailsCard.querySelector(".popup-product-paid");
  const residualEl = productDetailsCard.querySelector(".popup-product-residual");
  if (amountEl) amountEl.textContent = `${amount} ${unit}`;
  if (paidEl) paidEl.textContent = `${paid} ${unit}`;
  if (residualEl) residualEl.textContent = `${Math.max(amount - paid, 0)} ${unit}`;

  const body = productDetailsCard.querySelector(".table .body");
  if (body) {
    body.innerHTML = "";
    registries.forEach((r) => {
      const row = document.createElement("div");
      row.className = "row";
      const content = document.createElement("div");
      content.className = "content";
      [r.name, r.paymonth, `${r.amount} ${unit}`, r.date].forEach((value, i) => {
        const cell = document.createElement("p");
        if (i === 0) cell.className = "search";
        cell.textContent = value ?? "--";
        content.appendChild(cell);
      });
      row.appendChild(content);
      body.appendChild(row);
    });
  }

  productDetailsCard.classList.add("show-main-card");

  if (productDetailsChart && typeof Chart !== "undefined") {
    if (productDetailsChart._chart) productDetailsChart._chart.destroy();
    productDetailsChart._chart = new Chart(productDetailsChart, {
      type: 'doughnut',
      data: {
        datasets: [{
          data: [paid, Math.max(amount - paid, 0)],
          hoverOffset: 4,
          backgroundColor: [
            'rgba(126, 255, 100, 1)',
            'rgba(255, 97, 97, 1)',
          ],
          borderWidth: 0,
          cutout: '80%',
        }]
      },
      options: {}
    });
  }
}

showDetailsProductBtn.forEach((button, index) => {
  button.onclick = () => openProductDetails(products[index]);
});

if (productDetailsCard) {
  productDetailsCard.querySelectorAll(".close-profile").forEach(btn => {
    btn.addEventListener("click", (e) => {
      e.stopPropagation();
      productDetailsCard.classList.remove("show-main-card");
    });
  });
  productDetailsCard.addEventListener("click", (e) => {
    if (e.target === productDetailsCard) productDetailsCard.classList.remove("show-main-card");
  });
}

function makeChartCircle(element) {
  if (!element) return;
  const isArabic = html.getAttribute("lang") === "ar";
  const ctx1Att = element.getAttribute("data-amount");
  const ctx2Att = element.getAttribute("data-paid");
  const doughnutConfig = {
    type: 'doughnut',
    data: {
      datasets: [{
        label: 'My First Dataset',
        data: [ctx1Att, ctx1Att - ctx2Att],
        hoverOffset: 4,
        backgroundColor: [
          'rgba(126, 255, 100, 1)',
          'rgba(255, 97, 97, 1)',
        ],
        borderWidth: 0,
        cutout: '80%',
      }]
    },
    options: {}
  };
  if (isArabic) {
    doughnutConfig.options.plugins = {
      legend: {
        labels: {
          font: {
            family: 'Cairo',
            size: 14
          },
        },
      },
    };
  };
  new Chart(element, doughnutConfig);
};

char.forEach(chart => {
  makeChartCircle(chart);
});
