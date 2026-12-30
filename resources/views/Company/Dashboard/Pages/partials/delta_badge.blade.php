@php
  $isNull = $value === null;
  $isUp = !$isNull && $value > 0;
@endphp
<span class="cw-delta {{ $good ? 'cw-delta--good' : 'cw-delta--warn' }}{{ $value === null ? ' cw-delta--empty' : '' }}">
  @if ($value === null)
    —
  @else
    <i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.' . ($isUp ? 'solid-caret-up' : 'solid-caret-down')) }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#' . ($isUp ? 'solid-caret-up' : 'solid-caret-down')) }}"></use></svg></i>
    {{ $value > 0 ? '+' : '' }}{{ number_format((float) $value, 1) }}
  @endif
</span>