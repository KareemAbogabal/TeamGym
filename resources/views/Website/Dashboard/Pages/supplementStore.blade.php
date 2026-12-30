@extends('Website.Dashboard.homePage')

@section('title', "Supplement Store")

@section('class', "supplements-store")

@section('content')
  <div class="charts">
    <div class="side">
      <h1>{{__('messages.payments')}}</h1>
      <p>available</p>
    </div>
    <div class="char">
      <canvas class="chart" data-amount="{{$amount}}" data-paid="{{$paid}}"></canvas>
      <p>{{$amount}} {{__('messages.EGP')}}</p>
    </div>
    <div class="side">
      <div class="color">
        <div>
          <span></span>
          <p>{{__('messages.paid')}}</p>
        </div>
        <p>{{$paid}} {{__('messages.EGP')}}</p>
      </div>
      <div class="color">
        <div>
          <span></span>
          <p>{{__('messages.residual')}}</p>
        </div>
        <p>{{$remaining}} {{__('messages.EGP')}}</p>
      </div>
    </div>
  </div>
  <div class="main-products">
    <div class="products">
      @if ($supplements->payment)
        @foreach ($supplements->payment as $itemSupplement)
          @php
            $registries = [];
            if ($registriePaymentSupplements) {
              foreach ($registriePaymentSupplements->payment as $payment) {
                foreach ($payment->registries as $item) {
                  if ($item->code_payments == $itemSupplement->code) {
                    $registries[] = [
                      'name' => $itemSupplement->supplement->name,
                      'paymonth' => $item->paymonth,
                      'amount' => $item->amount,
                      'date' => (string) $item->created_at,
                    ];
                  }
                }
              }
            }
          @endphp
          <div class="product"
            data-name="{{ $itemSupplement->supplement->name }}"
            data-img="{{ asset('images/products/' . $itemSupplement->supplement->img) }}"
            data-amount="{{ $itemSupplement->amount }}"
            data-paid="{{ $itemSupplement->paid }}"
            data-registries='@json($registries)'
          >
            <div class="main-row">
              <main>
                <div class="ribbon"><span>{{$itemSupplement->amount}} {{__('messages.EGP')}}</span></div>
                <img src="{{asset("images/products/" . $itemSupplement->supplement->img)}}" alt="No Img Product">
                <div class="content">
                  <h1>{{$itemSupplement->supplement->name}}</h1>
                  <button type="button" class="show-details-product tg-btn tg-btn--outline">
                    <span>{{__('messages.show-the-details')}}</span>
                  </button>
                </div>
              </main>
            </div>
          </div>
        @endforeach
      @endif
    </div>
  </div>
  <x-components::main-card state="product-details" extraClass="product-details-card">
    <div class="body-card">
      <x-components::close-button />
      <div class="product-details-head">
        <img class="product-details-img" src="{{ asset('images/header/Team-Gym.png') }}" alt="No Img Product">
        <div class="content">
          <h1 class="product-details-name"></h1>
          <p>product</p>
        </div>
      </div>
      <div class="product-details-charts">
        <div class="char">
          <canvas class="popup-product-chart" width="160" height="160"></canvas>
          <p class="popup-product-amount"></p>
        </div>
        <div class="side">
          <div class="color">
            <div>
              <span></span>
              <p>{{__('messages.paid')}}</p>
            </div>
            <p class="popup-product-paid"></p>
          </div>
          <div class="color">
            <div>
              <span></span>
              <p>{{__('messages.residual')}}</p>
            </div>
            <p class="popup-product-residual"></p>
          </div>
        </div>
      </div>
      <x-components::table :header="[__('messages.name-product'), __('messages.month-pay'), __('messages.amount'), __('messages.date')]" />
    </div>
  </x-components::main-card>
  <script>
    const EGP_LABEL = @json(__('messages.EGP'));
  </script>
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <script src="{{asset("js/Website/Dashboard/pages/supplementStore.js")}}"></script>
@endsection
