let btnSec = document.querySelectorAll(".btn-sec");
let section2 = document.querySelector(".section-2");
let section3 = document.querySelector(".section-3");
let section4 = document.querySelector(".section-4");
let mainCardsShow = document.querySelector('.main-card[data-state="show"]');
let showCard = document.querySelectorAll(".show");
let closeCard = document.querySelector(".close-card");
let btnsScrollProfileCard = document.querySelectorAll('.link-for-achievements a');
let averages = document.querySelectorAll('.average');
let mainBlur = document.querySelector('.main-blur');

if (window.innerWidth <= 1115) {
  const menu = document.querySelector('#check');
  const main = document.querySelector('header nav main');
  const li = document.querySelectorAll('header nav li a');
  if (menu && main) {
    menu.onchange = () => {
      main.classList.toggle("show-main");
    };
    li.forEach(button => {
      button.onclick = () => {
        menu.click();
      };
    });
  }
}

averages.forEach(item => {
    let animating = false;
    item.onclick = () => {
      if (animating) return;
      if (!item.classList.contains('show-img')) {
        item.classList.remove('hidden-img');
        void item.offsetWidth;
        item.classList.add('show-img');
        animating = true;
        const onEnd = (ev) => {
          if (ev.animationName === 'showImg') {
            animating = false;
            item.removeEventListener('animationend', onEnd);
          };
        };
        setTimeout(() => {
          mainBlur.classList.add('show-main-blur');
        }, 5000);
        item.addEventListener('animationend', onEnd);
      } else {
        item.classList.remove('show-img');
        void item.offsetWidth;
        item.classList.add('hidden-img');
        animating = true;
        const onEnd2 = (ev) => {
          if (ev.animationName === 'showImg') {
            animating = false;
            item.removeEventListener('animationend', onEnd2);
          };
        };
        item.addEventListener('animationend', onEnd2);
        mainBlur.classList.remove('show-main-blur');
        setTimeout(() => {
          item.classList.remove('hidden-img');
        }, 6000);
      };
    };
  });

  function contentCard(e) {
    const row = e.target.closest(`.card`);
    if (!row) return;
    let codeOrder = row.getAttribute("data-code");
    let typeOrder = row.getAttribute("data-type");
    let orderName = row.getAttribute("data-name");
    let orderAmount = row.getAttribute("data-amount");

    if (!mainCardsShow) return;
    let typeCard = mainCardsShow.querySelector(".type");
    let codeOrderCard = mainCardsShow.querySelector(".code_order");
    let orderNameCard = mainCardsShow.querySelector(".order_name");
    let amountCard = mainCardsShow.querySelector(".amount");
    let quantityCard = mainCardsShow.querySelector(".quantity");

    typeCard.value = typeOrder;
    codeOrderCard.value = codeOrder;
    orderNameCard.value = orderName;
    amountCard.value = orderAmount;
    if (quantityCard && row.getAttribute("data-quantity")) {
      quantityCard.value = 1;
    };
  };

  showCard.forEach((button, index) => {
    button.addEventListener("click", (e) => {
      contentCard(e);
    });
  });

  const navBar = document.querySelector('header nav');
  if (navBar && btnSec.length >= 4 && section2 && section3 && section4) {
    document.addEventListener("DOMContentLoaded", function () {
      window.onscroll = () => {
        if (window.scrollY === 0) {
          navBar.classList.remove("blur-nav");
          btnSec[0].classList.add("active");
          btnSec[1].classList.remove("active");
        } else {
          navBar.classList.add("blur-nav");
        }
        if (window.scrollY >= section2.offsetTop - 100) {
          btnSec[0].classList.remove("active");
          btnSec[1].classList.add("active");
          btnSec[2].classList.remove("active");
          btnSec[3].classList.remove("active");
        }
        if (window.scrollY >= section3.offsetTop - 100) {
          btnSec[0].classList.remove("active");
          btnSec[1].classList.remove("active");
          btnSec[2].classList.add("active");
          btnSec[3].classList.remove("active");
        }
        if (window.scrollY >= section4.offsetTop - 100) {
          btnSec[0].classList.remove("active");
          btnSec[1].classList.remove("active");
          btnSec[2].classList.remove("active");
          btnSec[3].classList.add("active");
        }
      };
    });
  }

  function scrollYCards(link) {
    link.addEventListener('click', function(e) {
      e.preventDefault();
      let targetId = this.getAttribute('href');
      let targetElement = document.querySelector(targetId);
      if (targetElement) {
        targetElement.scrollIntoView({
          behavior: 'smooth',
          block: 'nearest',
          inline: 'start'
        });
      };
    });
  };

  btnsScrollProfileCard.forEach(link => {
    scrollYCards(link);
  });

function initSectionOneBackgroundTitle() {
  const bgTitle = document.querySelector('.section-1 > h1');
  if (!bgTitle) return;

  const fitBackgroundTitle = () => {
    const parent = bgTitle.parentElement;
    const targetWidth = ((parent && parent.clientWidth) || window.innerWidth) - 4;
    if (targetWidth <= 0) return;

    bgTitle.style.fontSize = '100px';
    const textRange = document.createRange();
    textRange.selectNodeContents(bgTitle);
    const measuredWidth = textRange.getBoundingClientRect().width;
    if (measuredWidth > 0) {
      bgTitle.style.fontSize = `${(100 * targetWidth) / measuredWidth}px`;
    }
  };

  fitBackgroundTitle();
  window.addEventListener('resize', fitBackgroundTitle);
  window.addEventListener('load', fitBackgroundTitle);
  if (document.fonts && document.fonts.ready) {
    document.fonts.ready.then(fitBackgroundTitle).catch(() => {});
  }
}

initSectionOneBackgroundTitle();
