document.addEventListener('DOMContentLoaded', function () {
  const cartKey = 'teamGymStoreCart';
  const products = new Map();
  document.querySelectorAll('[data-product]').forEach((card) => {
    products.set(card.dataset.code, {
      code: card.dataset.code,
      title: card.dataset.title,
      amount: Number(card.dataset.amount) || 0,
      stock: Number(card.dataset.stock) || 0,
      image: card.dataset.image
    });
  });

  const cartElement = document.querySelector('#store-cart');
  const cartItemsElement = document.querySelector('[data-cart-items]');
  const checkoutOpenButton = document.querySelector('[data-checkout-open]');
  const checkoutCard = document.querySelector('.main-card[data-follow="show-card"]');
  const form = checkoutCard.querySelector('form');
  const nav = document.querySelector('header nav');
  const navMain = nav.querySelector('main');
  const navMenu = nav.querySelector('.bar');
  const navMenuInput = navMenu.querySelector('input');
  const sections = document.querySelectorAll('.btn-sec');
  const catalog = document.querySelector('.store-catalog');
  let storedCart = [];
  try {
    storedCart = JSON.parse(localStorage.getItem(cartKey) || '[]');
  } catch (err) {
    storedCart = [];
  }
  if (!Array.isArray(storedCart)) storedCart = [];

  let cart = storedCart
    .filter((item) => products.has(String(item.code)))
    .map((item) => {
      const product = products.get(String(item.code));
      return {
        ...product,
        quantity: Math.min(product.stock, Math.max(1, Number(item.quantity) || 1))
      };
    })
    .filter((item) => item.stock > 0);

  function saveCart() {
    localStorage.setItem(cartKey, JSON.stringify(cart));
  }

  function getProductQuantity(card) {
    return Number(card.querySelector('[data-quantity-value]').textContent);
  }

  function setProductQuantity(card, quantity) {
    const stock = Number(card.dataset.stock);
    card.querySelector('[data-quantity-value]').textContent = String(
      Math.max(1, Math.min(stock, quantity))
    );
  }

  function createQuantityIcon(pathData) {
    const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
    svg.setAttribute('viewBox', '0 0 24 24');
    svg.setAttribute('fill', 'none');
    svg.setAttribute('stroke', 'currentColor');
    svg.setAttribute('stroke-width', '2.6');
    svg.setAttribute('stroke-linecap', 'round');
    svg.setAttribute('stroke-linejoin', 'round');
    svg.setAttribute('aria-hidden', 'true');
    svg.setAttribute('focusable', 'false');

    const path = document.createElementNS('http://www.w3.org/2000/svg', 'path');
    path.setAttribute('d', pathData);
    svg.append(path);

    return svg;
  }

  const cartItemEntries = new Map();

  function createCartRow(item) {
    const row = document.createElement('div');
    row.className = 'store-cart-item is-entering';
    row.setAttribute('data-cart-row', String(item.code));

    const image = document.createElement('img');
    image.src = item.image;
    image.alt = item.title;
    image.loading = 'lazy';

    const details = document.createElement('div');
    const title = document.createElement('h3');
    title.textContent = item.title;
    const price = document.createElement('p');
    price.textContent = `${item.amount.toLocaleString()} EGP each`;
    const controls = document.createElement('div');
    controls.className = 'store-cart-item__controls';

    const decrease = document.createElement('button');
    decrease.type = 'button';
    decrease.append(createQuantityIcon('M5 12h14'));
    decrease.addEventListener('click', () => changeCartQuantity(item.code, -1));

    const quantity = document.createElement('span');
    quantity.textContent = String(item.quantity);

    const increase = document.createElement('button');
    increase.type = 'button';
    increase.append(createQuantityIcon('M12 5v14M5 12h14'));
    increase.addEventListener('click', () => changeCartQuantity(item.code, 1));

    controls.append(decrease, quantity, increase);
    details.append(title, price, controls);

    const remove = document.createElement('button');
    remove.type = 'button';
    remove.className = 'store-cart-item__remove';
    remove.textContent = '×';
    remove.setAttribute('aria-label', `Remove ${item.title}`);
    remove.addEventListener('click', () => {
      cart = cart.filter((entry) => String(entry.code) !== String(item.code));
      updateCart();
    });

    row.append(image, details, remove);
    window.setTimeout(() => row.classList.remove('is-entering'), 800);

    return { row, quantity, decrease, increase, title, price };
  }

  function renderCart() {
    const activeCodes = new Set(cart.map((item) => String(item.code)));
    cartItemEntries.forEach((entry, code) => {
      if (!activeCodes.has(code)) {
        entry.row.remove();
        cartItemEntries.delete(code);
      }
    });

    let empty = cartItemsElement.querySelector('.store-cart__empty');
    if (cart.length === 0) {
      if (!empty) {
        empty = document.createElement('p');
        empty.className = 'store-cart__empty';
        empty.textContent = 'Your cart is waiting for something great.';
      }
      if (cartItemsElement.firstChild !== empty || cartItemsElement.children.length !== 1) {
        cartItemsElement.replaceChildren(empty);
      }
    } else if (empty) {
      empty.remove();
    }

    cart.forEach((item, index) => {
      const code = String(item.code);
      let entry = cartItemEntries.get(code);
      if (!entry) {
        entry = createCartRow(item);
        cartItemEntries.set(code, entry);
      }

      const { row, quantity, decrease, increase, title, price } = entry;
      row.style.setProperty('--cart-item-index', String(index));
      title.textContent = item.title;
      price.textContent = `${item.amount.toLocaleString()} EGP each`;
      quantity.textContent = String(item.quantity);
      decrease.disabled = item.quantity <= 1;
      increase.disabled = item.quantity >= item.stock;
      decrease.setAttribute('aria-label', `Decrease ${item.title} quantity`);
      increase.setAttribute('aria-label', `Increase ${item.title} quantity`);
    });

    const desiredRows = cart.map((item) => cartItemEntries.get(String(item.code)).row);
    let nextSibling = null;
    for (let i = desiredRows.length - 1; i >= 0; i--) {
      const row = desiredRows[i];
      if (row.parentNode !== cartItemsElement || row.nextSibling !== nextSibling) {
        cartItemsElement.insertBefore(row, nextSibling);
      }
      nextSibling = row;
    }

    const count = cart.reduce((total, item) => total + item.quantity, 0);
    document.querySelectorAll('[data-cart-count]').forEach((element) => {
      element.textContent = String(count);
    });

    const subtotal = cart.reduce((total, item) => total + item.amount * item.quantity, 0);
    document.querySelector('[data-cart-total]').textContent = `${subtotal.toLocaleString()} EGP`;
    document.querySelector('[data-cart-checkout]').disabled = cart.length === 0;
  }

  function updateCart() {
    saveCart();
    renderCart();
  }

  function changeCartQuantity(code, change) {
    const item = cart.find((entry) => entry.code === code);
    if (!item) return;
    item.quantity = Math.max(1, Math.min(item.stock, item.quantity + change));
    updateCart();
  }

  function setMobileMenu(open) {
    navMenuInput.checked = open;
    navMain.classList.toggle('show-main', open);
  }

  function setCartOpen(open) {
    cartElement.classList.toggle('show-shopping-carts', open);
    document.body.classList.toggle('store-cart-open', open);
    cartElement.setAttribute('aria-hidden', open ? 'false' : 'true');
    cartElement.inert = !open;
  }

  function openCart() {
    if (window.innerWidth <= 1115) {
      setMobileMenu(false);
    }
    setCartOpen(true);
  }

  function closeCart() {
    setCartOpen(false);
  }

  function startCheckout(orderItems) {
    if (orderItems.length === 0) return;
    closeCart();
    form.querySelectorAll('[data-checkout-extra]').forEach((input) => input.remove());

    const first = orderItems[0];
    form.querySelector('.type').value = 'supplement';
    form.querySelector('.code_order').value = first.code;
    form.querySelector('.order_name').value = first.title;
    form.querySelector('.amount').value = first.amount;
    form.querySelector('.quantity').value = first.quantity;

    orderItems.slice(1).forEach((item) => {
      [
        ['type[]', 'supplement'],
        ['code[]', item.code],
        ['order_name[]', item.title],
        ['amount[]', item.amount],
        ['quantity[]', item.quantity]
      ].forEach(([name, value]) => {
        const input = document.createElement('input');
        input.type = 'hidden';
        input.name = name;
        input.value = String(value);
        input.setAttribute('data-checkout-extra', '');
        form.appendChild(input);
      });
    });

    checkoutOpenButton.click();
  }

  document.querySelectorAll('[data-product]').forEach((card) => {
    const quantity = card.querySelector('[data-quantity-value]');
    card.querySelector('[data-quantity-minus]').addEventListener('click', () => {
      setProductQuantity(card, getProductQuantity(card) - 1);
    });
    card.querySelector('[data-quantity-plus]').addEventListener('click', () => {
      setProductQuantity(card, getProductQuantity(card) + 1);
    });
    card.querySelector('[data-add-to-cart]').addEventListener('click', () => {
      const product = products.get(card.dataset.code);
      const requested = getProductQuantity(card);
      const item = cart.find((entry) => entry.code === product.code);
      if (item && item.quantity + requested > product.stock) {
        quantity.textContent = String(Math.max(1, product.stock - item.quantity));
        return;
      }
      if (item) {
        item.quantity += requested;
      } else {
        cart.push({ ...product, quantity: requested });
      }
      updateCart();
      setProductQuantity(card, 1);
    });
    card.querySelector('[data-buy-now]').addEventListener('click', () => {
      const product = products.get(card.dataset.code);
      startCheckout([{ ...product, quantity: getProductQuantity(card) }]);
    });
  });

  document.querySelector('[data-cart-open]').addEventListener('click', openCart);
  document.querySelector('[data-cart-close]').addEventListener('click', closeCart);
  document.querySelector('[data-cart-checkout]').addEventListener('click', () => startCheckout(cart));
  document.querySelector('[data-cart-clear]').addEventListener('click', () => {
    cart = [];
    updateCart();
  });
  navMenuInput.addEventListener('change', () => {
    setMobileMenu(navMenuInput.checked);
  });
  navMain.querySelectorAll('a').forEach((link) => {
    link.addEventListener('click', () => {
      setMobileMenu(false);
    });
  });
  const navProfileButton = navMain.querySelector('.btn-profile');
  if (navProfileButton) {
    navProfileButton.addEventListener('click', () => {
      setMobileMenu(false);
    });
  }
  document.addEventListener('click', (event) => {
    const target = event.target instanceof Node ? event.target : null;
    const path = typeof event.composedPath === 'function' ? event.composedPath() : [];
    const insideCart = Boolean(target && cartElement.contains(target)) || path.includes(cartElement);
    const clickedCartOpen = target instanceof Element
      ? Boolean(target.closest('[data-cart-open]'))
      : path.some((node) => node instanceof Element && node.matches('[data-cart-open]'));

    if (
      cartElement.classList.contains('show-shopping-carts')
      && !insideCart
      && !clickedCartOpen
    ) {
      closeCart();
    }

    if (
      navMain.classList.contains('show-main')
      && !(target && nav.contains(target))
      && !path.includes(nav)
    ) {
      setMobileMenu(false);
    }
  });
  document.addEventListener('keydown', (event) => {
    if (event.key !== 'Escape') return;
    if (cartElement.classList.contains('show-shopping-carts')) closeCart();
    if (navMain.classList.contains('show-main')) setMobileMenu(false);
  });
  saveCart();
  renderCart();
  setCartOpen(cartElement.classList.contains('show-shopping-carts'));
  function updateNavigation() {
    nav.classList.toggle('blur-nav', window.scrollY > 0);
    const catalogTop = catalog.getBoundingClientRect().top + window.scrollY;
    const onCatalog = window.scrollY >= catalogTop - 300;
    sections[0].classList.toggle('active', !onCatalog);
    sections[1].classList.toggle('active', onCatalog);
  }
  window.addEventListener('scroll', updateNavigation, { passive: true });
  updateNavigation();
});
