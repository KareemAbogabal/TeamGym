@extends('Website.Dashboard.homePage')

@section('title', 'My QR Code')

@section('class', 'client-qr')

@section('content')
<main>
  <section class="qr-card">
    <div class="qr-head">
      <h3>{{ __('messages.my-qr') }}</h3>
      <p>{{ __('messages.my-qr-desc') }}</p>
    </div>

    <div class="qr-box" id="qrBox" role="img" aria-label="{{ __('messages.my-qr') }}">
      @if ($raw)
        <div id="qrPlaceholder" class="qr-placeholder">
          <span class="qr-spinner" aria-hidden="true"></span>
          <p>{{ __('messages.qr-generating') }}</p>
        </div>
      @else
        <div class="qr-placeholder">
          <p>{{ __('messages.qr-unavailable') }}</p>
        </div>
      @endif
    </div>

    @if ($raw)
      <script src="{{ asset('js/vendor/qrcode.min.js') }}"></script>
      <script>
        (function () {
          var raw = @json($raw);
          function fail() {
            var placeholder = document.getElementById("qrPlaceholder");
            if (placeholder) {
              placeholder.innerHTML = '<p>{{ __('messages.qr-unavailable') }}</p>';
            }
          }
          if (!window.QRCode) { fail(); return; }
          try {
            var qr = new QRCode(document.getElementById("qrBox"), {
              width: 220,
              height: 220,
              correctLevel: QRCode.CorrectLevel.M
            });
            qr.makeCode(raw);
            document.getElementById("qrPlaceholder")?.remove();
          } catch (e) {
            fail();
          }
        })();
      </script>
    @endif

    <p class="qr-hint">{{ __('messages.qr-keep-private') }}</p>

    <div class="qr-footer">
      <p class="qr-status">
        <span class="qr-status-dot" aria-hidden="true"></span>
        {{ $active ? __('messages.qr-status', ['status' => $active->status]) : __('messages.qr-unavailable') }}
      </p>

      <form method="post" action="{{ route('myQr.rotate') }}">
        @csrf
        <button type="submit" class="tg-btn tg-btn--primary">{{ __('messages.rotate-qr') }}</button>
      </form>
    </div>
  </section>
</main>
@endsection
