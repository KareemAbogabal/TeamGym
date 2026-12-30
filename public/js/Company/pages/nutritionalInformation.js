(function () {
  const t = window.niTranslations || {};
  const addForm = document.querySelector('.ni-form[data-ni-mode="add"]');
  const editForm = document.querySelector('.ni-form[data-ni-mode="edit"]');
  const cards = Array.from(document.querySelectorAll('.ni-card[data-article]'));
  const searchInput = document.getElementById('ni-search');
  const noResults = document.getElementById('ni-no-results');
  const countBadge = document.getElementById('ni-count');
  const totalCount = cards.length;
  const MAX_DEPTH = 5;

  const ICON_PLUS = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 5v14M5 12h14"/></svg>';
  const ICON_REMOVE = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M6 6l12 12M18 6 6 18"/></svg>';

  function createBuilder(el) {
    const list = el.querySelector('[data-ni-list]');
    const hiddenInput = el.querySelector('.ni-builder__value');
    const emptyNote = el.querySelector('[data-ni-empty]');
    const dir = el.getAttribute('dir') || '';
    let initial = [];

    try {
      initial = JSON.parse(el.getAttribute('data-initial') || '[]');
    } catch (error) {
      initial = [];
    }
    if (!Array.isArray(initial)) initial = [];

    function createNode(data, depth) {
      const node = (data && typeof data === 'object') ? data : {};
      const wrap = document.createElement('div');
      wrap.className = 'ni-node ni-node--depth-' + Math.min(depth, MAX_DEPTH);
      wrap.setAttribute('data-ni-node', '');
      wrap.setAttribute('data-depth', String(depth));

      const top = document.createElement('div');
      top.className = 'ni-node__top';

      const tag = document.createElement('span');
      tag.className = 'ni-node__tag';
      tag.textContent = depth === 0 ? (t.mainTitle || 'Main Title') : (t.subheading || 'Subheading');
      top.appendChild(tag);

      const tools = document.createElement('div');
      tools.className = 'ni-node__tools';

      const removeBtn = document.createElement('button');
      removeBtn.type = 'button';
      removeBtn.className = 'ni-node__tool ni-node__remove';
      removeBtn.setAttribute('data-ni-remove', '');
      removeBtn.setAttribute('aria-label', t.removeSection || 'Remove section');
      removeBtn.title = t.removeSection || 'Remove section';
      removeBtn.innerHTML = ICON_REMOVE;
      tools.appendChild(removeBtn);

      top.appendChild(tools);
      wrap.appendChild(top);

      const heading = document.createElement('input');
      heading.type = 'text';
      heading.className = 'tg-input ni-node__heading';
      heading.maxLength = 255;
      heading.value = typeof node.heading === 'string' ? node.heading : '';
      heading.placeholder = depth === 0 ? (t.mainTitle || 'Main Title') : (t.subheading || 'Subheading');
      heading.setAttribute('aria-label', heading.placeholder);
      if (dir) heading.dir = dir;
      wrap.appendChild(heading);

      const desc = document.createElement('textarea');
      desc.className = 'tg-textarea ni-node__desc';
      desc.rows = 3;
      desc.value = typeof node.description === 'string' ? node.description : '';
      desc.placeholder = t.descriptionPlaceholder || 'Description';
      desc.setAttribute('aria-label', desc.placeholder);
      if (dir) desc.dir = dir;
      wrap.appendChild(desc);

      const children = document.createElement('div');
      children.className = 'ni-node__children';
      children.setAttribute('data-ni-children', '');
      if (Array.isArray(node.children)) {
        node.children.forEach((child) => {
          if (child && typeof child === 'object') {
            children.appendChild(createNode(child, depth + 1));
          }
        });
      }
      wrap.appendChild(children);

      if (depth < MAX_DEPTH) {
        const addChild = document.createElement('button');
        addChild.type = 'button';
        addChild.className = 'ni-node__add';
        addChild.setAttribute('data-ni-add-child', '');
        addChild.innerHTML = ICON_PLUS + '<span></span>';
        const label = addChild.querySelector('span');
        if (label) label.textContent = t.addSubheading || 'Add Subheading';
        wrap.appendChild(addChild);
      }

      return wrap;
    }

    function readNode(wrap) {
      const heading = wrap.querySelector('.ni-node__heading');
      const desc = wrap.querySelector('.ni-node__desc');
      const childrenWrap = wrap.querySelector('[data-ni-children]');
      return {
        heading: heading ? heading.value : '',
        description: desc ? desc.value : '',
        children: childrenWrap ? readChildren(childrenWrap) : [],
      };
    }

    function readChildren(container) {
      return Array.from(container.children)
        .filter((child) => child.hasAttribute('data-ni-node'))
        .map((child) => readNode(child));
    }

    function cleanNode(node) {
      const children = node.children.map(cleanNode).filter(Boolean);
      const heading = node.heading.trim();
      const description = node.description.trim();
      if (heading === '' && description === '' && children.length === 0) {
        return null;
      }
      return { heading: heading, description: description, children: children };
    }

    function serialize() {
      const tree = readChildren(list).map(cleanNode).filter(Boolean);
      return JSON.stringify(tree);
    }

    function sync() {
      if (hiddenInput) hiddenInput.value = serialize();
      if (emptyNote) emptyNote.hidden = list.children.length > 0;
    }

    function setValue(nodes) {
      list.textContent = '';
      const data = Array.isArray(nodes) ? nodes : [];
      data.forEach((node) => {
        if (node && typeof node === 'object') {
          list.appendChild(createNode(node, 0));
        }
      });
      sync();
    }

    function addNode(container, depth) {
      const nodeEl = createNode({}, depth);
      container.appendChild(nodeEl);
      sync();
      const heading = nodeEl.querySelector('.ni-node__heading');
      if (heading) {
        if (typeof heading.scrollIntoView === 'function') {
          heading.scrollIntoView({ block: 'nearest' });
        }
        heading.focus();
      }
    }

    el.addEventListener('click', (event) => {
      const target = event.target instanceof Element ? event.target : null;
      if (!target) return;

      const addRoot = target.closest('[data-ni-add-root]');
      if (addRoot && el.contains(addRoot)) {
        addNode(list, 0);
        return;
      }

      const addChild = target.closest('[data-ni-add-child]');
      if (addChild && el.contains(addChild)) {
        const owner = addChild.closest('[data-ni-node]');
        const children = owner ? owner.querySelector('[data-ni-children]') : null;
        const depth = owner ? parseInt(owner.getAttribute('data-depth') || '0', 10) : 0;
        if (children && depth < MAX_DEPTH) addNode(children, depth + 1);
        return;
      }

      const remove = target.closest('[data-ni-remove]');
      if (remove && el.contains(remove)) {
        const owner = remove.closest('[data-ni-node]');
        if (owner) {
          owner.remove();
          sync();
        }
      }
    });

    el.addEventListener('input', (event) => {
      if (event.target instanceof Element && el.contains(event.target)) {
        sync();
      }
    });

    setValue(initial);

    return {
      setValue: setValue,
      reset: function () { setValue(initial); },
    };
  }

  function initBuilders(form) {
    const map = {};
    if (!form) return map;
    form.querySelectorAll('[data-ni-builder]').forEach((el) => {
      const key = el.getAttribute('data-locale') || 'en';
      map[key] = createBuilder(el);
    });
    return map;
  }

  const addBuilders = initBuilders(addForm);
  const editBuilders = initBuilders(editForm);

  function createPreview(form) {
    if (!form) return null;
    const input = form.querySelector('input[type="file"]');
    const image = form.querySelector('.ni-image-preview');
    const defaultSrc = (image && image.getAttribute('data-default-src')) || t.defaultImage || '';
    let objectUrl = null;

    function revoke() {
      if (objectUrl) {
        URL.revokeObjectURL(objectUrl);
        objectUrl = null;
      }
    }

    function setSrc(src) {
      revoke();
      if (image) image.src = src || defaultSrc;
    }

    function reset() {
      revoke();
      if (input) input.value = '';
      if (image) image.src = defaultSrc;
    }

    if (input) {
      input.addEventListener('change', () => {
        const file = input.files && input.files[0];
        if (!file || (file.type && !file.type.startsWith('image/'))) {
          reset();
          return;
        }
        revoke();
        objectUrl = URL.createObjectURL(file);
        if (image) image.src = objectUrl;
      });
    }

    return { setSrc: setSrc, reset: reset };
  }

  const addPreview = createPreview(addForm);
  const editPreview = createPreview(editForm);

  function parseArticle(card) {
    try {
      return JSON.parse(card.getAttribute('data-article') || 'null');
    } catch (error) {
      return null;
    }
  }

  function setField(form, locale, field, value) {
    const input = form.querySelector('[name="' + locale + '[' + field + ']"]');
    if (input) input.value = value || '';
  }

  function fillEditForm(data) {
    if (!editForm || !data) return;
    editForm.action = (t.updateUrlTemplate || '').replace('__ID__', data.id);

    const idInput = editForm.querySelector('[name="_article_id"]');
    if (idInput) idInput.value = data.id;

    ['en', 'ar'].forEach((locale) => {
      const row = data[locale] || {};
      setField(editForm, locale, 'title', row.title);
      setField(editForm, locale, 'description', row.description);
      if (editBuilders[locale]) editBuilders[locale].setValue(row.content);
    });

    if (editPreview) {
      editPreview.reset();
      editPreview.setSrc(data.image);
    }
  }

  document.querySelectorAll('.ni-edit').forEach((button) => {
    button.addEventListener('click', () => {
      const card = button.closest('[data-article]');
      if (card) fillEditForm(parseArticle(card));
    });
  });

  function resetForm(form, preview, mode) {
    if (!form) return;
    form.reset();
    if (mode === 'edit') {
      const idInput = form.querySelector('[name="_article_id"]');
      if (idInput) idInput.value = '';
    }
    const builders = mode === 'add' ? addBuilders : editBuilders;
    Object.keys(builders).forEach((locale) => builders[locale].reset());
    if (preview) preview.reset();
  }

  document.querySelectorAll('.ni-modal .close-profile, .ni-cancel-trigger').forEach((button) => {
    button.addEventListener('click', () => {
      const card = button.closest('.main-card');
      const form = card ? card.querySelector('.ni-form') : null;
      if (!form) return;
      if (form.dataset.niMode === 'add') {
        resetForm(addForm, addPreview, 'add');
      } else if (form.dataset.niMode === 'edit') {
        resetForm(editForm, editPreview, 'edit');
      }
    });
  });

  document.querySelectorAll('.ni-delete-form').forEach((form) => {
    form.addEventListener('submit', (event) => {
      if (!window.confirm(t.deleteConfirm || 'Delete this article?')) {
        event.preventDefault();
      }
    });
  });

  if (searchInput) {
    const applyFilter = () => {
      const query = searchInput.value.trim().toLowerCase();
      let visible = 0;

      cards.forEach((card) => {
        const haystack = card.getAttribute('data-ni-search') || '';
        const matches = !query || haystack.indexOf(query) !== -1;
        card.hidden = !matches;
        if (matches) visible += 1;
      });

      if (countBadge) {
        countBadge.textContent = query ? visible + ' / ' + totalCount : String(totalCount);
      }
      if (noResults) {
        noResults.hidden = !(query && visible === 0);
      }
    };

    searchInput.addEventListener('input', applyFilter);
  }

  if (editForm) {
    const initialId = editForm.querySelector('[name="_article_id"]');
    if (initialId && initialId.value) {
      const source = cards.find((card) => {
        const data = parseArticle(card);
        return data && String(data.id) === String(initialId.value);
      });
      const data = source ? parseArticle(source) : null;
      if (data && editPreview) editPreview.setSrc(data.image);
    }
  }
})();
