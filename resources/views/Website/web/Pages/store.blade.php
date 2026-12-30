<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta http-equiv="X-UA-Compatible" content="ie=edge">
  <meta name="google" content="notranslate">
  <meta name="csrf-token" content="{{ csrf_token() }}">
  <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
  <link rel="icon" href="{{asset("images/header/Team-Gym.png")}}">
  <link rel="stylesheet" href="{{asset("css/Website/web/public.css")}}">
  <link rel="stylesheet" href="{{asset("css/Website/web/components/header.css")}}">
  <link rel="stylesheet" href="{{asset("css/Website/web/components/footer.css")}}">
  <link rel="stylesheet" href="{{ asset('css/Website/web/pages/store-premium.css') }}?v={{ filemtime(public_path('css/Website/web/pages/store-premium.css')) }}">
  <link rel="stylesheet" href="{{asset("css/notification.css")}}">
  <title>Team Gym | Store</title>
</head>
<body class="store-page-shell">
  <div class="main-blur"></div>
  @if ($client)
    <x-web::profile name="{{$client->fname}} {{$client->lname}}" state="{{$client->category}}" documentation="{{$client->documentation}}" img="{{$client->img}}" :lineages="$lineages" :muscles="$muscle" :fats="$fat" :water="$water" :client="$client"/>
  @endif
  <x-components::notifications />
  <header>
    @include('Website.web.Tires.navStore')
  </header>
  <div class="store-page">
    <section class="section-1 store-hero" id="section-1" aria-labelledby="store-hero-title">
      <main>
        <div class="content">
          <h1 id="store-hero-title">Push Past Your Limits</h1>
          <img src="{{ asset('images/content/store.png') }}" alt="Team Gym sports nutrition collection">
        </div>
        <a class="store-hero__cta" href="#section-2">Explore the collection</a>
      </main>
    </section>

    <section class="store-catalog" id="section-2" aria-labelledby="store-catalog-title">
      <div class="store-catalog__heading">
        <div>
          <p class="store-eyebrow">THE TEAM GYM EDIT</p>
          <h2 id="store-catalog-title">Shop the collection</h2>
        </div>
        <p>Quality essentials. Selected for your training.</p>
      </div>

      @if ($supplements->isNotEmpty())
        <div class="store-products">
          @foreach ($supplements as $item)
            <div class="store-product"
              data-product
              data-code="{{ $item->code }}"
              data-title="{{ $item->name }}"
              data-amount="{{ $item->amount }}"
              data-discount="{{ $item->discount }}"
              data-stock="{{ (int) $item->imports->quantity }}"
              data-image="{{ asset('images/products/' . $item->img) }}">
              <div class="store-product__image-wrap">
                <span class="store-product__stock">{{ $item->imports->quantity }} in stock</span>
                <img class="store-product__image" src="{{ asset('images/products/' . $item->img) }}" alt="{{ $item->name }}" loading="lazy">
              </div>
              <div class="store-product__body">
                <p class="store-product__category">TRAINING ESSENTIAL</p>
                <h3>{{ $item->name }}</h3>
                <p class="store-product__description">{{ $item->description }}</p>
                <div class="store-product__price">
                  <div class="store-product__price-bar">
                    <span>Price</span>
                    <strong>{{ number_format((float) $item->amount, 0) }} EGP</strong>
                  </div>
                  @if ($item->discount)
                    <div class="store-product__discount-bar">
                      <span>Discount</span>
                      <del>{{ number_format((float) $item->discount, 0) }} EGP</del>
                    </div>
                  @endif
                </div>
                <div class="store-product__actions">
                  <div class="store-quantity" aria-label="Quantity">
                    <button type="button" data-quantity-minus aria-label="Decrease quantity">
                      <svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M5 12h14" /></svg>
                    </button>
                    <span data-quantity-value>1</span>
                    <button type="button" data-quantity-plus aria-label="Increase quantity">
                      <svg viewBox="0 0 24 24" aria-hidden="true" focusable="false"><path d="M12 5v14M5 12h14" /></svg>
                    </button>
                  </div>
                  <button type="button" class="store-button store-button--cart" data-add-to-cart>Add to cart</button>
                </div>
                <button type="button" class="store-product__buy-now" data-buy-now>Order this product now</button>
              </div>
            </div>
          @endforeach
        </div>
      @else
        <div class="store-empty">
          <h3>The collection is being restocked</h3>
          <p>Please check back soon for available products.</p>
        </div>
      @endif
    </section>
  </div>

  <article class="store-cart" id="store-cart" aria-label="Shopping cart">
    <div class="store-cart__header">
      <div>
        <p class="store-eyebrow">YOUR SELECTION</p>
        <h2>Your cart <span data-cart-count>0</span></h2>
      </div>
      <button type="button" class="store-icon-button" data-cart-close aria-label="Close cart">×</button>
    </div>
    <div class="store-cart__items product-choose" data-cart-items></div>
    <div class="store-cart__footer">
      <div class="store-cart__total"><span>Subtotal</span><strong data-cart-total>0 EGP</strong></div>
      <div class="buttons">
        <button type="button" class="remove" data-cart-clear>Remove All</button>
        <button type="button" class="buy" data-cart-checkout>Request products</button>
      </div>
    </div>
  </article>

  <button type="button" data-follow="show-card" data-checkout-open hidden></button>
  <x-components::main-card state="show" dataFollow="show-card">
    <div class="body-card">
      <div class="img img-card">
        <img src="{{optional($client)->img ? asset('images/subscribers/' . optional($client)->img) : asset('images/header/Team-Gym.png')}}" class="img-card" alt="No Img" loading="lazy">
        <div class="content">
          <h1>{{optional($client)->fname ?? 'Team'}} {{optional($client)->lname ?? 'Gym'}}</h1>
          <p>{{optional($client)->category ?? 'Gym'}}</p>
        </div>
      </div>
      <form action="{{route("addRequestCustomer")}}" method="post">
        @csrf
        <input type="hidden" class="type" name="type[]">
        <input type="hidden" class="code_order" name="code[]">
        <input type="hidden" class="order_name" name="order_name[]">
        <input type="hidden" class="amount" name="amount[]">
        <input type="hidden" class="quantity" name="quantity[]">
        <div class="main-input">
          <label for="full-name-card">{{__('messages.form-full-name')}}</label>
          <div class="row-input">
            <input type="text" id="full-name-card" class="fname-card" name="fname">
            <input type="text" class="lname-card" name="lname">
          </div>
        </div>
        <div class="main-input">
          <label for="phone">{{__('messages.form-phone')}}</label>
          <input type="text" id="phone-card" class="phone-card" name="phone">
        </div>
        <div class="button-row-card">
          <div class="buttons">
            <x-components::close-button follow="show-card" extraClass="close-card" />
            <button type="submit" class="view-profile">{{__('messages.form-send')}}</button>
          </div>
        </div>
      </form>
    </div>
  </x-components::main-card>

  @include('Website.web.Sections.footer')
  <script src="{{ asset('js/Website/web/pages/store-premium.js') }}?v={{ filemtime(public_path('js/Website/web/pages/store-premium.js')) }}"></script>
  <script src="{{asset("js/Website/web/public.js")}}"></script>
  <script>
    let lableCanava = "{{__('messages.card-profile-lable')}}";
    let cardProfileMonths = [
      "{{ __('messages.card-profile-Jan') }}",
      "{{ __('messages.card-profile-Feb') }}",
      "{{ __('messages.card-profile-Mar') }}",
      "{{ __('messages.card-profile-Apr') }}",
      "{{ __('messages.card-profile-May') }}",
      "{{ __('messages.card-profile-Jun') }}",
      "{{ __('messages.card-profile-Jul') }}",
      "{{ __('messages.card-profile-Aug') }}",
      "{{ __('messages.card-profile-Sep') }}",
      "{{ __('messages.card-profile-Oct') }}",
      "{{ __('messages.card-profile-Nov') }}",
      "{{ __('messages.card-profile-Dec') }}",
    ];
  </script>
  <script src="{{asset("js/Website/Dashboard/pages/profileCard.js")}}?v={{ filemtime(public_path('js/Website/Dashboard/pages/profileCard.js')) }}"></script>
  <script src="{{asset("js/notification.js")}}"></script>
</body>
</html>
