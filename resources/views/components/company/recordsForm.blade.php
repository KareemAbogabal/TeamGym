<main class="main-form" data-follow="{{ $dataFollowButton }}">
  <img src="{{asset("images/content/records.jpeg")}}" alt="No Img Logo" loading="lazy">
  <div class="forms">
    <form action="{{route("record")}}" method="post" class="record-form">
      @csrf
      <h1>{{__('messages.attendance-record')}}</h1>
      <input name="fname" type="hidden" />
      <input name="lname" type="hidden" />
      <div class="main-input">
        <div class="nebula-input">
          <input type="text" name="full-name" id="fullname" autocomplete="off" class="input" />
          <label class="user-label">{{__('messages.form-full-name')}}</label>
        </div>
      </div>
      <div class="state-check-client">
      </div>
      <button type="submit" class="tg-btn tg-btn--primary">{{__('messages.record')}}</button>
    </form>
    <form action="{{route("signUpRecord")}}" method="post" class="hidden">
      @csrf
      <h1>{{__('messages.customer-registration')}}</h1>
      <div class="main-input">
        <div class="row-input">
          <div class="nebula-input">
            <input type="text" name="fname" class="input" />
            <label class="user-label">{{__('messages.form-fname')}}</label>
          </div>
          <div class="nebula-input">
            <input type="text" name="lname" class="input" />
            <label class="user-label">{{__('messages.form-lname')}}</label>
          </div>
        </div>
        <div class="nebula-input">
          <input type="text" name="phone" autocomplete="off" class="input" />
          <label class="user-label">{{__('messages.form-phone')}}</label>
        </div>
        <div class="nebula-input">
          <input type="text" name="email" autocomplete="off" class="input" />
          <label class="user-label">{{__('messages.form-email')}}</label>
        </div>
        <div class="nebula-input">
          <input type="text" name="password" autocomplete="off" class="input" />
          <label class="user-label">{{__('messages.form-password')}}</label>
        </div>
        <label class="container">
          <input type="checkbox" id="remember-1" />
          <svg viewBox="0 0 64 64" height="1em" width="1em">
            <path d="M 0 16 V 56 A 8 8 90 0 0 8 64 H 56 A 8 8 90 0 0 64 56 V 8 A 8 8 90 0 0 56 0 H 8 A 8 8 90 0 0 0 8 V 16 L 32 48 L 64 16 V 8 A 8 8 90 0 0 56 0 H 8 A 8 8 90 0 0 0 8 V 56 A 8 8 90 0 0 8 64 H 56 A 8 8 90 0 0 64 56 V 16" pathLength="575.0541381835938" class="path"></path>
          </svg>
          <label for="remember-1">{{__('messages.form-remember-me')}}</label>
        </label>
        <button type="submit" class="tg-btn tg-btn--primary">{{__('messages.form-send')}}</button>
      </div>
    </form>
  </div>
  <x-components::main-card state="popup-form">
    <div class="body-card">
      <x-components::close-button />
      <form action="#" method="post" class="attachment-form popup-form" id="popupForm">
        @csrf
        <h1 class="popup-title" data-title-request="{{__('messages.register-request')}}" data-title-installment="{{__('messages.installment-registration')}}">{{__('messages.popup-form-title')}}</h1>
        <input type="hidden" name="order_name" value="system" autocomplete="off" class="attachment-name" />
        <input type="hidden" name="attachment" autocomplete="off" class="attachment-input" />
        <div class="main-input">
          <div class="row-input">
            <div class="nebula-input">
              <input type="text" id="popup-fname" name="fname" autocomplete="off" class="input" placeholder="{{__('messages.form-fname')}}" aria-label="{{__('messages.form-fname')}}" />
            </div>
            <div class="nebula-input">
              <input type="text" id="popup-lname" name="lname" autocomplete="off" class="input" placeholder="{{__('messages.form-lname')}}" aria-label="{{__('messages.form-lname')}}" />
            </div>
          </div>
        </div>
        <div class="main-input request-type-section">
          <label for="popup-request-type">{{__('messages.request-type')}}</label>
          <select id="popup-request-type" class="tg-select request-type-select" required>
            <option value="">{{__('messages.choose-request-type')}}</option>
            <option value="system">{{__('messages.training-program')}}</option>
            <option value="supplement">{{__('messages.product')}}</option>
          </select>
        </div>
        <div class="main-input">
          <label for="popup-amount">{{__('messages.form-amount')}}</label>
          <div class="nebula-input request-amount-wrap hidden-main-input-subscription">
            <input type="text" id="popup-amount" name="amount" autocomplete="off" class="input" />
          </div>
        </div>
        <div class="radio-input request-product-wrap">
          <label class="request-product-label" for="request-product">{{__('messages.choose-product')}}</label>
          <select id="request-product" name="product" class="tg-select request-product-select">
            <option value="">{{__('messages.choose-product')}}</option>
            @foreach ($supplements as $item)
              <option value="{{ $item->code }}" data-name="{{ $item->name }}" data-price="{{ abs($item->amount) }}">{{ $item->name }}@if (!empty($item->amount)) — {{ abs($item->amount) }}@endif</option>
            @endforeach
          </select>
          @if (count($supplements) === 0)
            <p class="request-product-empty">{{__('messages.no-products-in-stock')}}</p>
          @endif
        </div>
        <div class="main-input main-input-subscription hidden-main-input-subscription">
          <span class="request-type-label">{{__('messages.training-program')}}</span>
          <div class="mydict">
            @if ($systems)
              @foreach ($systems as $item)
                <label class="radio-system-attachment">
                  <input type="radio" value="{{$item->code}}" name="radio-system" data-name="{{ $item->name }}" data-price="{{ abs($item->amount) }}">
                  <span class="text" data-name="system">{{$item->name}}</span>
                </label>
              @endforeach
            @endif
          </div>
        </div>
        <div class="main-input subscribed-products-section hidden">
          <div class="subscribed-products-head">
            <span class="subscribed-products-label">{{__('messages.subscribed-products')}}</span>
            <input type="text" class="subscribed-products-search" placeholder="{{__('messages.search')}}" aria-label="{{__('messages.search')}}" />
          </div>
          <div class="radio-input subscribed-products-wrap show-radio-input">
            <p class="subscribed-products-empty">{{__('messages.search-client-first')}}</p>
          </div>
        </div>
        <label class="container">
          <input type="checkbox" id="remember-popup" name="remember" />
          <svg viewBox="0 0 64 64" height="1em" width="1em">
            <path d="M 0 16 V 56 A 8 8 90 0 0 8 64 H 56 A 8 8 90 0 0 64 56 V 8 A 8 8 90 0 0 56 0 H 8 A 8 8 90 0 0 0 8 V 16 L 32 48 L 64 16 V 8 A 8 8 90 0 0 56 0 H 8 A 8 8 90 0 0 0 8 V 56 A 8 8 90 0 0 8 64 H 56 A 8 8 90 0 0 64 56 V 16" pathLength="575.0541381835938" class="path"></path>
          </svg>
          <label for="remember-popup">{{__('messages.form-remember-me')}}</label>
        </label>
        <div class="button-row-card">
          <div class="buttons">
            <button type="submit" class="tg-btn tg-btn--primary">{{__('messages.form-send')}}</button>
          </div>
        </div>
      </form>
      <form action="{{route('popupFormSubmit')}}" method="post" class="hidden popup-confirm-form">
        @csrf
        <h1>{{__('messages.popup-confirm-title')}}</h1>
        <input type="hidden" name="fname" class="confirm-fname" />
        <input type="hidden" name="lname" class="confirm-lname" />
        <input type="hidden" name="order_name" class="confirm-order-name" />
        <input type="hidden" name="attachment" class="confirm-attachment" />
        <input type="hidden" name="amount" class="confirm-amount" />
        <input type="hidden" name="remember" class="confirm-remember" />
        <label class="container">
          <input type="checkbox" id="log-client-in" name="log_client_in" value="1" />
          <svg viewBox="0 0 64 64" height="1em" width="1em">
            <path d="M 0 16 V 56 A 8 8 90 0 0 8 64 H 56 A 8 8 90 0 0 64 56 V 8 A 8 8 90 0 0 56 0 H 8 A 8 8 90 0 0 0 8 V 16 L 32 48 L 64 16 V 8 A 8 8 90 0 0 56 0 H 8 A 8 8 90 0 0 0 8 V 56 A 8 8 90 0 0 8 64 H 56 A 8 8 90 0 0 64 56 V 16" pathLength="575.0541381835938" class="path"></path>
          </svg>
          <label for="log-client-in">{{__('messages.log-person-in-question')}}</label>
        </label>
        <div class="button-row-card">
          <div class="buttons">
            <button type="submit" class="tg-btn tg-btn--primary">{{__('messages.form-send')}}</button>
          </div>
        </div>
      </form>
    </div>
  </x-components::main-card>
</main>
