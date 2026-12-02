@php
  $isNull = $value === null;
  $isUp = !$isNull && $value > 0;
@endphp
<span class="cw-delta {{ $good ? 'cw-delta--good' : 'cw-delta--warn' }}{{ $value === null ? ' cw-delta--empty' : '' }}">
  @if ($value === null)
    —
  @else
    <i class="fa-solid fa-caret-{{ $isUp ? 'up' : 'down' }}"></i>
    {{ $value > 0 ? '+' : '' }}{{ number_format((float) $value, 1) }}
  @endif
</span>