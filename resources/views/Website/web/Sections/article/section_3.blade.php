<section class="section-3 main-systems">
    <h1>{{__('messages.nav-exercises')}}</h1>
    <div class="systems">
      @if ($systems)
        @foreach ($systems as $item)
          <div class="card {{$item->name}}">
            <div class="ribbon right"><span> <p class="price">{{$item->amount}}</p> EGP</span></div>
            <div class="ribbon left"><span><p class="discount">{{$item->duration}}</p> month</span></div>
            <h1>{{ \Illuminate\Support\Facades\Lang::has("messages.sc-4-card-h1-{$item->name}") ? __("messages.sc-4-card-h1-{$item->name}") : $item->name }}</h1>
            <div class="features">
              @foreach ($item->features->unique('name') as $f)
                <div class="item">
                  <svg width="30" height="30" viewBox="0 0 25 25" fill="none">
                    <path opacity="0.5" d="M4 12.9L7.14286 16.5L15 7.5" stroke="var(--colorAverage)" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
                    <path d="M20.0002 7.5625L11.4286 16.5625L11.0002 16" stroke="var(--colorAverage)" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"/>
                  </svg>
                  <p>{{$f->name}}</p>
                </div>
              @endforeach
            </div>
            <div class="amount">
              <h1>{{$item->amount}} EGP</h1>
              <p>{{$item->duration}} month</p>
            </div>
            <a href="{{route("packages")}}" >{{__('messages.sc-4-card-button')}}</a>
          </div>
        @endforeach
      @endif
    </div>
  </section>
