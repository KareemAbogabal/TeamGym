@extends('Company.Dashboard.homePageCompany')

@section('title', "Imports")

@section('class', "imports")

@section('content')
  @php
    $stockTotal = $supplements->count() + $snacks->count();
    $lowStock = 0;
    foreach ($supplements as $s) { if ((int) optional($s->imports)->quantity <= 2) $lowStock++; }
    foreach ($snacks as $s) { if ((int) optional(optional($s->imports)->first())->quantity <= 2) $lowStock++; }
    $importsCount = $imports ? $imports->count() : 0;
  @endphp
  <div class="imports-hero tg-hero" aria-labelledby="imports-hero-title">
    <div class="imports-hero__text">
      <span class="imports-hero__eyebrow">{{__('messages.imports')}}</span>
      <h1 id="imports-hero-title">{{__('messages.imports-control')}}</h1>
      <p>{{__('messages.imports-hero-desc')}}</p>
    </div>
    <div class="imports-hero__stats">
      <div class="imp-stat">
        <span class="imp-stat-value">{{ $stockTotal }}</span>
        <span class="imp-stat-label">{{__('messages.products')}}</span>
      </div>
      <div class="imp-stat">
        <span class="imp-stat-value">{{ $lowStock }}</span>
        <span class="imp-stat-label">{{__('messages.low-stock')}}</span>
      </div>
      <div class="imp-stat">
        <span class="imp-stat-value">{{ $importsCount }}</span>
        <span class="imp-stat-label">{{__('messages.imports')}}</span>
      </div>
    </div>
    <div class="imports-hero__actions">
      <button type="button" class="tg-btn tg-btn--primary tg-btn--lg" data-follow="add-product">
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
          <path d="M12 5v14M5 12h14"/>
        </svg>
        <span>{{__('messages.input-recording')}}</span>
      </button>
    </div>
  </div>
  <div class="imports-section-head">
    <h2>{{__('messages.products-in-stock')}}</h2>
    <span class="imports-count">{{ $stockTotal }}</span>
    <div class="stock-legend" aria-hidden="true">
      <span data-state="available">{{__('messages.available')}}</span>
      <span data-state="approach">{{__('messages.approach')}}</span>
      <span data-state="unavailable">{{__('messages.unavailable')}}</span>
    </div>
  </div>
  <div class="stock-grid">
      {{-- @if ($imports)
        @foreach ($imports as $item)
          <div class="quantity">
            <div class="content">
              <h1>{{$item->quantity}}</h1>
              <p>{{$item->name}}</p>
            </div>
            @if ((int)$item->quantity > 2)
              <span data-state="available">{{__('messages.available')}}</span>
            @elseif ((int)$item->quantity == 2)
              <span data-state="approach">{{__('messages.approach')}}</span>
            @else
              <span data-state="unavailable">{{__('messages.unavailable')}}</span>
            @endif
          </div>
        @endforeach
      @endif --}}
      @if ($supplements)
        @foreach ($supplements as $item)
          @php
            $qty = (int) optional($item->imports)->quantity;
            $stateKey = $qty <= 0 ? 'unavailable' : ($qty == 2 ? 'approach' : 'available');
          @endphp
          <article class="stock-card" data-state="{{ $stateKey }}" data-code="{{ $item->code }}" data-name="{{ $item->name }}" data-price="{{ $item->amount }}" data-description="{{ $item->description }}" data-quantity="{{ $qty }}">
            <div class="stock-card__media">
              <img src="{{asset("images/products/" . $item->img)}}" alt="{{ $item->name }}" loading="lazy">
              <span class="stock-card__chip" data-state="{{ $stateKey }}">{{__('messages.' . $stateKey)}}</span>
            </div>
            <div class="stock-card__body">
              <h3>{{ $item->name }}</h3>
              <p>{{__('messages.sales')}}: {{ $lineagesByPayment[$item->name] ?? 0 }}</p>
            </div>
            <div class="stock-card__footer">
              <div class="stock-card__qty" data-state="{{ $stateKey }}">
                <span class="stock-card__qty-value">{{ $qty }}</span>
                <span class="stock-card__qty-label">{{__('messages.in-stock')}}</span>
              </div>
              <div class="stock-card__actions">
                <button type="button" class="stock-card__edit" data-follow="add-product" aria-label="{{__('messages.edit')}}">
                  <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64" width="18" height="18" fill="none" aria-hidden="true">
                    <g stroke="var(--colorGold)" stroke-width="4" stroke-linecap="round" stroke-linejoin="round">
                      <path d="M14 50 L18 38 L40 16 L48 24 L26 46 Z" />
                      <path d="M36 20 L44 28" />
                    </g>
                  </svg>
                </button>
                <form action="{{route("destroySupplementsAndImports")}}" method="post">
                  @csrf
                  <input type="hidden" value="{{$item->code}}" name="code">
                  <button type="submit" class="stock-card__remove" aria-label="X in circle">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 64" width="18" height="18" aria-hidden="true">
                      <circle cx="32" cy="32" r="28" fill="none" />
                      <line x1="22" y1="22" x2="42" y2="42" stroke="#fff" stroke-width="5" stroke-linecap="round"/>
                      <line x1="42" y1="22" x2="22" y2="42" stroke="#fff" stroke-width="5" stroke-linecap="round"/>
                    </svg>
                  </button>
                </form>
              </div>
            </div>
          </article>
        @endforeach
      @endif
      @if ($snacks)
        @foreach ($snacks as $item)
          @php
            $snackImport = optional($item->imports)->first();
            $qty = (int) optional($snackImport)->quantity;
            $stateKey = $qty <= 0 ? 'unavailable' : ($qty == 2 ? 'approach' : 'available');
          @endphp
          <article class="stock-card" data-state="{{ $stateKey }}">
            <div class="stock-card__media">
              <img src="{{optional($snackImport)->img ? asset('images/products/' . $snackImport->img) : asset('images/header/Team-Gym.png')}}" alt="{{ $item->name }}" loading="lazy">
              <span class="stock-card__chip" data-state="{{ $stateKey }}">{{__('messages.' . $stateKey)}}</span>
            </div>
            <div class="stock-card__body">
              <h3>{{ $item->name }}</h3>
              <p>{{__('messages.sales')}}: {{ $lineagesByPayment[$item->name] ?? 0 }}</p>
            </div>
            <div class="stock-card__footer">
              <div class="stock-card__qty" data-state="{{ $stateKey }}">
                <span class="stock-card__qty-value">{{ $qty }}</span>
                <span class="stock-card__qty-label">{{__('messages.in-stock')}}</span>
              </div>
            </div>
          </article>
        @endforeach
      @endif
  </div>
  <x-components::main-card state="add-product" dataFollow="add-product">
    <div class="body-card">
      <div class="form">
    <form action="{{route("addProduct")}}" method="post" enctype="multipart/form-data">
      @csrf
      <input type="hidden" class="code-product" name="code_product" value="">
      <h1>{{__('messages.input-recording')}}</h1>
      <div class="nebula-input">
        <input type="text" name="name_product" class="input" />
        <label class="user-label">{{__('messages.product-name')}}</label>
      </div>
      <div class="nebula-input">
        <input type="text" name="description" class="input" />
        <label class="user-label">{{__('messages.description-product')}}</label>
      </div>
      <div class="nebula-input">
        <input type="text" name="price" class="input" />
        <label class="user-label">{{__('messages.price')}}</label>
      </div>
      <div class="nebula-input">
        <input type="text" name="quantity" class="input" />
        <label class="user-label">{{__('messages.quantity')}}</label>
      </div>
      <input type="hidden" class="type-product" value="supplement" name="type">
      <div class="main-input">
        <input type="file" id="img" name="img">
        <label for="img" class="label-upload">
          <svg aria-hidden="true" stroke="currentColor" stroke-width="2" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path stroke-width="2" stroke="#fffffff" d="M13.5 3H12H8C6.34315 3 5 4.34315 5 6V18C5 19.6569 6.34315 21 8 21H11M13.5 3L19 8.625M13.5 3V7.625C13.5 8.17728 13.9477 8.625 14.5 8.625H19M19 8.625V11.8125" stroke-linejoin="round" stroke-linecap="round"></path>
            <path stroke-linejoin="round" stroke-linecap="round" stroke-width="2" stroke="#fffffff" d="M17 15V18M17 21V18M17 18H14M17 18H20"></path>
          </svg>
          <span>{{__('messages.add-img')}}</span>
        </label>
        <div class="mydict">
          <label class="radio-choose">
            <input type="radio" name="radio">
            <span class="text" data-name="snacks">{{__('messages.snacks')}}</span>
          </label>
          <label class="radio-choose">
            <input type="radio" name="radio" checked="">
            <span class="text" data-name="supplement">{{__('messages.supplement')}}</span>
          </label>
        </div>
      </div>
      <div class="button-row-card">
        <div class="buttons">
          <x-components::close-button />
          <button type="submit" class="tg-btn tg-btn--primary">{{__('messages.record')}}</button>
        </div>
      </div>
    </form>
      </div>
    </div>
  </x-components::main-card>
  <div class="main-table">
    <div class="content-table">
      <h1>{{__('messages.imports')}} <span class="imports-count">{{ $importsCount }}</span></h1>
      <input type="text" class="search-input" placeholder="Search">
    </div>
    <x-components::table :header="[__('messages.name'), __('messages.id'), __('messages.product-name'), __('messages.state'), __('messages.quantity'), __('messages.amount'), __('messages.date')]">
      @if ($imports)
        @foreach ($imports as $item)
          <div class="row">
            <p class="search"><img src="{{optional($item->employee)->img ? asset('images/employee/' . optional($item->employee)->img) : asset('images/header/Team-Gym.png')}}" alt="No Img" loading="lazy">{{$item->employee->fname}} {{$item->employee->lname}}</p>
            <p>{{$item->code}}</p>
            <p>{{$item->name}}</p>
            <p data-state="{{$item->state}}">{{$item->state}}</p>
            <p>{{$item->quantity}}</p>
            <p>{{$item->amount}}</p>
            <p>{{$item->created_at}}</p>
          </div>
        @endforeach
      @endif
    </x-components::table>
  </div>
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  {{-- <script src="https://cdn.jsdelivr.net/npm/chart.js@4/dist/chart.umd.min.js"></script> --}}
  <script src="{{asset("js/Company/pages/imports.js")}}"></script>
@endsection
