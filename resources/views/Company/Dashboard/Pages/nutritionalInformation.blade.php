@extends('Company.Dashboard.homePageCompany')

@section('title', __('messages.nutritional_information'))

@section('class', 'nutritional-information')

@section('content')
  @php
    $openAdd = $errors->any() && old('_form') === 'add';
    $openEdit = $errors->any() && old('_form') === 'edit';
    $editArticleId = $openEdit ? old('_article_id') : null;
    $editArticle = $editArticleId ? $articles->firstWhere('id', (int) $editArticleId) : null;
    $defaultImage = asset('images/header/Team-Gym.png');
    $editImage = $editArticle && $editArticle->image_path ? asset($editArticle->image_path) : $defaultImage;
    $locales = [
      'en' => ['dir' => 'ltr', 'label' => 'article_language_english', 'code' => 'EN', 'class' => 'en'],
      'ar' => ['dir' => 'rtl', 'label' => 'article_language_arabic', 'code' => 'AR', 'class' => 'ar'],
    ];
    $addTrees = [];
    $editTrees = [];
    foreach (array_keys($locales) as $locale) {
      $addRaw = $openAdd ? old($locale . '.content') : '';
      $addTrees[$locale] = \App\Services\ArticleContent::toJson(
        \App\Services\ArticleContent::fromSubmitted($addRaw)
      );

      $editRaw = $openEdit ? old($locale . '.content') : null;
      $editTree = $editRaw !== null
        ? \App\Services\ArticleContent::fromSubmitted($editRaw)
        : \App\Services\ArticleContent::fromTranslation($editArticle?->translation($locale));
      $editTrees[$locale] = \App\Services\ArticleContent::toJson($editTree);
    }
  @endphp

  <div class="ni-hero tg-hero" aria-labelledby="ni-hero-title">
    <div class="ni-hero__text">
      <span class="ni-hero__eyebrow">{{ __('messages.nutritional_information_eyebrow') }}</span>
      <h1 id="ni-hero-title">{{ __('messages.nutritional_information') }}</h1>
      <p>{{ __('messages.nutritional_information_desc') }}</p>
    </div>
    <div class="ni-hero__aside">
      <div class="ni-hero__stats">
        <div class="ni-stat">
          <span class="ni-stat__value">{{ $articles->count() }}</span>
          <span class="ni-stat__label">{{ __('messages.nutritional_information_articles') }}</span>
        </div>
        <div class="ni-stat">
          <span class="ni-stat__value ni-stat__value--langs">EN / AR</span>
          <span class="ni-stat__label">{{ __('messages.language') }}</span>
        </div>
      </div>
      <div class="ni-hero__actions">
        <a href="{{ route('mainArticles') }}" target="_blank" rel="noopener" class="tg-btn tg-btn--outline">
          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <path d="M14 4h6v6"/>
            <path d="M20 4 10 14"/>
            <path d="M20 14v5a1 1 0 0 1-1 1H5a1 1 0 0 1-1-1V5a1 1 0 0 1 1-1h5"/>
          </svg>
          <span>{{ __('messages.article_view_page') }}</span>
        </a>
        <button type="button" class="tg-btn tg-btn--primary tg-btn--lg ni-add-trigger" data-follow="add-article">
          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <path d="M12 5v14M5 12h14"/>
          </svg>
          <span>{{ __('messages.nutritional_information_add') }}</span>
        </button>
      </div>
    </div>
  </div>

  @if ($errors->any() && !$openAdd && !$openEdit)
    <div class="ni-errors" role="alert">
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
        <circle cx="12" cy="12" r="9"/>
        <path d="M12 8v5"/>
        <path d="M12 16h.01"/>
      </svg>
      <div class="ni-errors__body">
        @foreach ($errors->all() as $error)
          <p>{{ $error }}</p>
        @endforeach
      </div>
    </div>
  @endif

  <x-components::main-card state="add-article" dataFollow="add-article" extraClass="ni-modal{{ $openAdd ? ' show-main-card' : '' }}">
    <x-components::close-button follow="add-article" />
    <div class="body-card">
      <div class="ni-modal-head">
        <span class="ni-modal-head__icon">
          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <path d="M12 5v14M5 12h14"/>
          </svg>
        </span>
        <div class="ni-modal-head__text">
          <h2 id="ni-add-title">{{ __('messages.nutritional_information_add') }}</h2>
          <p>{{ __('messages.nutritional_information_desc') }}</p>
        </div>
      </div>

      @if ($openAdd)
        <div class="ni-errors ni-errors--modal" role="alert">
          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <circle cx="12" cy="12" r="9"/>
            <path d="M12 8v5"/>
            <path d="M12 16h.01"/>
          </svg>
          <div class="ni-errors__body">
            @foreach ($errors->all() as $error)
              <p>{{ $error }}</p>
            @endforeach
          </div>
        </div>
      @endif

      <form class="ni-form" data-ni-mode="add" action="{{ route('nutritionalInformation.store') }}" method="post" enctype="multipart/form-data">
        @csrf
        <input type="hidden" name="_form" value="add">
        <div class="ni-form-grid">
          <div class="ni-image-field">
            <span class="ni-field-label">{{ __('messages.article_image') }}</span>
            <label class="ni-image-drop" for="ni-add-image">
              <span class="ni-image-preview-wrap">
                <img id="ni-add-image-preview" class="ni-image-preview" src="{{ $defaultImage }}" data-default-src="{{ $defaultImage }}" alt="{{ __('messages.article_image') }}">
                <span class="ni-image-drop__overlay">
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M4 8h3l1.5-2h7L17 8h3a1 1 0 0 1 1 1v9a1 1 0 0 1-1 1H4a1 1 0 0 1-1-1V9a1 1 0 0 1 1-1Z"/>
                    <circle cx="12" cy="13.5" r="3.2"/>
                  </svg>
                  <span>{{ __('messages.article_change_image') }}</span>
                </span>
              </span>
              <input type="file" id="ni-add-image" name="image" accept="image/jpeg,image/png,image/webp" class="ni-file-input">
            </label>
            <p class="ni-image-hint">{{ __('messages.article_image_hint') }}</p>
          </div>

          <div class="ni-translations">
            @foreach ($locales as $locale => $meta)
              <div class="ni-lang-block ni-lang-block--{{ $meta['class'] }}" lang="{{ $locale }}" dir="{{ $meta['dir'] }}" role="group" aria-labelledby="ni-add-lang-{{ $locale }}">
                <div class="ni-lang-block__head" id="ni-add-lang-{{ $locale }}">
                  <span class="ni-lang-code ni-lang-code--{{ $meta['class'] }}">{{ $meta['code'] }}</span>
                  <span>{{ __('messages.' . $meta['label']) }}</span>
                </div>
                <div class="tg-field">
                  <label for="ni-add-title-{{ $locale }}">{{ __('messages.article_title') }}</label>
                  <input type="text" id="ni-add-title-{{ $locale }}" name="{{ $locale }}[title]" class="tg-input" value="{{ $openAdd ? old($locale . '.title') : '' }}" dir="{{ $meta['dir'] }}" maxlength="255" placeholder="{{ __('messages.article_title') }}">
                </div>
                <div class="tg-field">
                  <label for="ni-add-description-{{ $locale }}">{{ __('messages.article_description') }}</label>
                  <textarea id="ni-add-description-{{ $locale }}" name="{{ $locale }}[description]" class="tg-textarea" rows="3" dir="{{ $meta['dir'] }}" placeholder="{{ __('messages.article_description') }}">{{ $openAdd ? old($locale . '.description') : '' }}</textarea>
                </div>
                <div class="tg-field ni-builder-field">
                  <span class="ni-builder-label" id="ni-add-content-{{ $locale }}">{{ __('messages.article_content') }}</span>
                  <div class="ni-builder" data-ni-builder data-locale="{{ $locale }}" dir="{{ $meta['dir'] }}" data-initial="{{ $addTrees[$locale] }}" aria-labelledby="ni-add-content-{{ $locale }}">
                    <input type="hidden" name="{{ $locale }}[content]" class="ni-builder__value" value="{{ $addTrees[$locale] }}">
                    <div class="ni-builder__list" data-ni-list></div>
                    <p class="ni-builder__empty" data-ni-empty>{{ __('messages.article_builder_empty') }}</p>
                    <button type="button" class="ni-builder__add" data-ni-add-root>
                      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <path d="M12 5v14M5 12h14"/>
                      </svg>
                      <span>{{ __('messages.article_add_main_title') }}</span>
                    </button>
                  </div>
                </div>
              </div>
            @endforeach
          </div>
        </div>
        <div class="ni-form-actions">
          <button type="button" class="tg-btn tg-btn--ghost ni-cancel-trigger" data-follow="add-article">{{ __('messages.cancel') }}</button>
          <button type="submit" class="tg-btn tg-btn--primary">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
              <path d="M5 12l5 5L20 7"/>
            </svg>
            <span>{{ __('messages.article_save') }}</span>
          </button>
        </div>
      </form>
    </div>
  </x-components::main-card>

  <x-components::main-card state="edit-article" dataFollow="edit-article" extraClass="ni-modal{{ $openEdit ? ' show-main-card' : '' }}">
    <x-components::close-button follow="edit-article" />
    <div class="body-card">
      <div class="ni-modal-head">
        <span class="ni-modal-head__icon">
          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <path d="M12 20h9"/>
            <path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z"/>
          </svg>
        </span>
        <div class="ni-modal-head__text">
          <h2 id="ni-edit-title">{{ __('messages.nutritional_information_edit') }}</h2>
          <p>{{ __('messages.nutritional_information_desc') }}</p>
        </div>
      </div>

      @if ($openEdit)
        <div class="ni-errors ni-errors--modal" role="alert">
          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <circle cx="12" cy="12" r="9"/>
            <path d="M12 8v5"/>
            <path d="M12 16h.01"/>
          </svg>
          <div class="ni-errors__body">
            @foreach ($errors->all() as $error)
              <p>{{ $error }}</p>
            @endforeach
          </div>
        </div>
      @endif

      <form class="ni-form" data-ni-mode="edit" action="{{ route('nutritionalInformation.update', $editArticleId ?: 0) }}" method="post" enctype="multipart/form-data">
        @csrf
        <input type="hidden" name="_form" value="edit">
        <input type="hidden" name="_article_id" value="{{ $editArticleId }}">
        <div class="ni-form-grid">
          <div class="ni-image-field">
            <span class="ni-field-label">{{ __('messages.article_image') }}</span>
            <label class="ni-image-drop" for="ni-edit-image">
              <span class="ni-image-preview-wrap">
                <img id="ni-edit-image-preview" class="ni-image-preview" src="{{ $editImage }}" data-default-src="{{ $editImage }}" alt="{{ __('messages.article_image') }}">
                <span class="ni-image-drop__overlay">
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M4 8h3l1.5-2h7L17 8h3a1 1 0 0 1 1 1v9a1 1 0 0 1-1 1H4a1 1 0 0 1-1-1V9a1 1 0 0 1 1-1Z"/>
                    <circle cx="12" cy="13.5" r="3.2"/>
                  </svg>
                  <span>{{ __('messages.article_change_image') }}</span>
                </span>
              </span>
              <input type="file" id="ni-edit-image" name="image" accept="image/jpeg,image/png,image/webp" class="ni-file-input">
            </label>
            <p class="ni-image-hint">{{ __('messages.article_image_hint') }}</p>
          </div>

          <div class="ni-translations">
            @foreach ($locales as $locale => $meta)
              <div class="ni-lang-block ni-lang-block--{{ $meta['class'] }}" lang="{{ $locale }}" dir="{{ $meta['dir'] }}" role="group" aria-labelledby="ni-edit-lang-{{ $locale }}">
                <div class="ni-lang-block__head" id="ni-edit-lang-{{ $locale }}">
                  <span class="ni-lang-code ni-lang-code--{{ $meta['class'] }}">{{ $meta['code'] }}</span>
                  <span>{{ __('messages.' . $meta['label']) }}</span>
                </div>
                <div class="tg-field">
                  <label for="ni-edit-title-{{ $locale }}">{{ __('messages.article_title') }}</label>
                  <input type="text" id="ni-edit-title-{{ $locale }}" name="{{ $locale }}[title]" class="tg-input" value="{{ $openEdit ? old($locale . '.title') : '' }}" dir="{{ $meta['dir'] }}" maxlength="255" placeholder="{{ __('messages.article_title') }}">
                </div>
                <div class="tg-field">
                  <label for="ni-edit-description-{{ $locale }}">{{ __('messages.article_description') }}</label>
                  <textarea id="ni-edit-description-{{ $locale }}" name="{{ $locale }}[description]" class="tg-textarea" rows="3" dir="{{ $meta['dir'] }}" placeholder="{{ __('messages.article_description') }}">{{ $openEdit ? old($locale . '.description') : '' }}</textarea>
                </div>
                <div class="tg-field ni-builder-field">
                  <span class="ni-builder-label" id="ni-edit-content-{{ $locale }}">{{ __('messages.article_content') }}</span>
                  <div class="ni-builder" data-ni-builder data-locale="{{ $locale }}" dir="{{ $meta['dir'] }}" data-initial="{{ $editTrees[$locale] }}" aria-labelledby="ni-edit-content-{{ $locale }}">
                    <input type="hidden" name="{{ $locale }}[content]" class="ni-builder__value" value="{{ $editTrees[$locale] }}">
                    <div class="ni-builder__list" data-ni-list></div>
                    <p class="ni-builder__empty" data-ni-empty>{{ __('messages.article_builder_empty') }}</p>
                    <button type="button" class="ni-builder__add" data-ni-add-root>
                      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <path d="M12 5v14M5 12h14"/>
                      </svg>
                      <span>{{ __('messages.article_add_main_title') }}</span>
                    </button>
                  </div>
                </div>
              </div>
            @endforeach
          </div>
        </div>
        <div class="ni-form-actions">
          <button type="button" class="tg-btn tg-btn--ghost ni-cancel-trigger" data-follow="edit-article">{{ __('messages.cancel') }}</button>
          <button type="submit" class="tg-btn tg-btn--primary">
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
              <path d="M5 12l5 5L20 7"/>
            </svg>
            <span>{{ __('messages.article_update') }}</span>
          </button>
        </div>
      </form>
    </div>
  </x-components::main-card>

  <section class="ni-list-section" aria-labelledby="ni-list-title">
    <div class="ni-list-head">
      <div class="ni-list-title">
        <h2 id="ni-list-title">{{ __('messages.nutritional_information_articles') }}</h2>
        <span class="ni-count" id="ni-count">{{ $articles->count() }}</span>
      </div>
      @if ($articles->isNotEmpty())
        <label class="ni-search" for="ni-search">
          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <circle cx="11" cy="11" r="7"/>
            <path d="M20 20l-3.2-3.2"/>
          </svg>
          <span class="tg-sr-only">{{ __('messages.search') }}</span>
          <input type="search" id="ni-search" placeholder="{{ __('messages.article_search_placeholder') }}" autocomplete="off">
        </label>
      @endif
    </div>

    @if ($articles->isEmpty())
      <div class="ni-empty">
        <span class="ni-empty__icon">
          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <path d="M2 4h7a3 3 0 0 1 3 3v13a2 2 0 0 0-2-2H2Z"/>
            <path d="M22 4h-7a3 3 0 0 0-3 3v13a2 2 0 0 1 2-2h8Z"/>
          </svg>
        </span>
        <h3>{{ __('messages.article_no_content') }}</h3>
        <p>{{ __('messages.nutritional_information_desc') }}</p>
        <button type="button" class="tg-btn tg-btn--primary ni-add-trigger" data-follow="add-article">
          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
            <path d="M12 5v14M5 12h14"/>
          </svg>
          <span>{{ __('messages.nutritional_information_add') }}</span>
        </button>
      </div>
    @else
      <div class="ni-grid" id="ni-grid">
        @foreach ($articles as $article)
          @php
            $en = $article->translation('en');
            $ar = $article->translation('ar');
            $display = $article->localized();
            $imageUrl = $article->image_path ? asset($article->image_path) : $defaultImage;
            $articleData = [
              'id' => $article->id,
              'image' => $imageUrl,
              'en' => $en ? ['title' => $en->title, 'description' => $en->description, 'content' => \App\Services\ArticleContent::fromTranslation($en)] : null,
              'ar' => $ar ? ['title' => $ar->title, 'description' => $ar->description, 'content' => \App\Services\ArticleContent::fromTranslation($ar)] : null,
            ];
            $searchIndex = \Illuminate\Support\Str::lower(implode(' ', array_filter([
              $article->slug,
              $en?->title,
              $en?->description,
              $ar?->title,
              $ar?->description,
              $display?->title,
              $display?->description,
            ])));
          @endphp
          <article class="ni-card" data-article="{{ json_encode($articleData) }}" data-ni-search="{{ $searchIndex }}">
            <div class="ni-card__media">
              <img src="{{ $imageUrl }}" alt="{{ $display?->title ?: $article->slug }}" loading="lazy">
              <div class="ni-card__media-top">
                <span class="ni-slug">#{{ $article->slug }}</span>
                <span class="ni-card__langs" aria-label="{{ __('messages.language') }}">
                  @if ($en)
                    <span class="ni-lang-pill ni-lang-pill--en" title="{{ __('messages.article_language_english') }}">EN</span>
                  @endif
                  @if ($ar)
                    <span class="ni-lang-pill ni-lang-pill--ar" title="{{ __('messages.article_language_arabic') }}">AR</span>
                  @endif
                </span>
              </div>
            </div>
            <div class="ni-card__body">
              <h3 dir="auto">{{ $display?->title ?: $article->slug }}</h3>
              @if ($display?->description)
                <p dir="auto">{{ $display->description }}</p>
              @endif
            </div>
            <div class="ni-card__actions">
              <button type="button" class="tg-btn tg-btn--outline tg-btn--sm ni-edit" data-follow="edit-article" data-id="{{ $article->id }}">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                  <path d="M12 20h9"/>
                  <path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z"/>
                </svg>
                <span>{{ __('messages.article_edit') }}</span>
              </button>
              <form action="{{ route('nutritionalInformation.destroy', $article) }}" method="post" class="ni-delete-form">
                @csrf
                <button type="submit" class="tg-btn tg-btn--danger tg-btn--sm">
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                    <path d="M3 6h18"/>
                    <path d="M8 6V4h8v2"/>
                    <path d="M19 6l-1 14H6L5 6"/>
                    <path d="M10 11v6M14 11v6"/>
                  </svg>
                  <span>{{ __('messages.article_delete') }}</span>
                </button>
              </form>
            </div>
          </article>
        @endforeach
      </div>
      <div class="ni-no-results" id="ni-no-results" hidden>
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
          <circle cx="11" cy="11" r="7"/>
          <path d="M20 20l-3.2-3.2"/>
        </svg>
        <p>{{ __('messages.article_no_results') }}</p>
      </div>
    @endif
  </section>

  <script>
    window.niTranslations = {
      deleteConfirm: @json(__('messages.article_delete_confirm')),
      updateUrlTemplate: @json(route('nutritionalInformation.update', '__ID__')),
      defaultImage: @json($defaultImage),
      mainTitle: @json(__('messages.article_main_title')),
      subheading: @json(__('messages.article_subheading')),
      addSubheading: @json(__('messages.article_add_subheading')),
      descriptionPlaceholder: @json(__('messages.article_description_placeholder')),
      removeSection: @json(__('messages.article_remove_section'))
    };
  </script>
  <script src="{{ asset('js/Company/pages/nutritionalInformation.js') }}"></script>
@endsection
