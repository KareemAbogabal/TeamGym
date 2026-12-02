@extends('Company.Dashboard.homePageCompany')

@section('title', __('messages.training-requests'))

@section('class', 'coach-workspace-requests')

@section('content')
<main class="cw-page">
  @php $logo = asset('images/header/Team-Gym.png'); @endphp

  <div class="cw-hero">
    <div class="cw-hero__row">
      <div>
        <a href="{{ route('coachWorkspace') }}" class="cw-back">
          <i class="fa-solid fa-arrow-left"></i> {{ __('messages.coach-workspace') }}
        </a>
        <span class="cw-eyebrow" style="display:block;margin-top:12px;">
          <i class="fa-solid fa-envelope-open-text"></i> {{ __('messages.coach-area') }}
        </span>
        <h1 class="cw-title">{{ __('messages.training-requests') }}</h1>
        <p class="cw-subtitle">{{ __('messages.training-requests-desc') }}</p>
      </div>
      <div class="cw-hero__actions">
        <span class="cw-chip cw-chip--pending">
          <i class="fa-solid fa-hourglass-half"></i> {{ $requests->count() }} {{ __('messages.pending') }}
        </span>
      </div>
    </div>
  </div>

  <section class="cw-section">
    <div class="cw-section__head">
      <h2 class="cw-section__title"><i class="fa-solid fa-inbox"></i> {{ __('messages.training-requests') }}</h2>
    </div>

    @if ($requests->isEmpty())
      <div class="cw-empty">
        <i class="fa-solid fa-inbox"></i>
        <p>{{ __('messages.no-training-requests') }}</p>
      </div>
    @else
      <div class="cw-request-list">
        @foreach ($requests as $r)
          <div class="cw-request-card">
            <div class="cw-avatar">
              <div class="cw-avatar__inner">
                <img src="{{ $r->client && $r->client->img ? asset('images/subscribers/' . $r->client->img) : $logo }}"
                     alt="{{ $r->client?->fname }}"
                     onerror="this.onerror=null;this.src='{{ $logo }}'"
                     loading="lazy">
              </div>
            </div>
            <div class="cw-request-card__body">
              <h3 class="cw-request-card__name">
                {{ $r->client ? $r->client->fname . ' ' . $r->client->lname : '—' }}
              </h3>
              <p class="cw-request-card__note">
                <i class="fa-regular fa-clock"></i>
                {{ $r->requested_at?->format('d M Y H:i') }}
                @if ($r->reason)
                  &middot; {{ $r->reason }}
                @endif
              </p>
            </div>
            <form method="post" action="{{ route('coachWorkspace.request.respond') }}">
              @csrf
              <input type="hidden" name="assignment_id" value="{{ $r->id }}" />
              <div class="cw-request-actions">
                <button type="submit" name="action" value="reject" class="btn tg-btn tg-btn--danger">
                  <i class="fa-solid fa-xmark"></i> {{ __('messages.reject-request') }}
                </button>
                <button type="submit" name="action" value="accept" class="btn tg-btn tg-btn--success">
                  <i class="fa-solid fa-check"></i> {{ __('messages.accept-request') }}
                </button>
              </div>
            </form>
          </div>
        @endforeach
      </div>
    @endif
  </section>
</main>
@endsection
