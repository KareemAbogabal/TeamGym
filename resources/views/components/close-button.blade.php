@php($label = $label !== '' ? $label : __('messages.card-profile-button-close'))
<button
    type="button"
    class="close-profile tg-card-close{{ $extraClass ? ' ' . $extraClass : '' }}"
    @if ($follow) data-follow="{{ $follow }}" @endif
    aria-label="{{ $label }}"
    title="{{ $label }}"
>
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true" focusable="false">
        <path d="M6 6 L18 18 M18 6 L6 18" />
    </svg>
    <span class="tg-sr-only">{{ $label }}</span>
</button>
