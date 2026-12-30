@php
  $acceptBtn = $acceptButton();
  $rejectBtn = $rejectButton();
  $formMethod = strtolower($method);
  $image = $img !== '' ? $img : asset('images/header/Team-Gym.png');
@endphp
{{--
  Info Card — reusable display + approval card.
  Renders a close button, data-driven fields and Accept / Reject buttons.

  Each field is wrapped in its own `.main-input`; fields are emitted two at a
  time inside a `<div class="row">` so pairs sit side-by-side (same layout as
  the users/customers cards).

  Fields:  :fields="[
             ['label' => 'First', 'name' => 'fname', 'class' => 'fname'],
             ['label' => 'Last',  'name' => 'lname', 'class' => 'lname'],
             ['label' => 'Role',  'type' => 'select', 'name' => 'role',
              'options' => ['employee' => 'Employee', 'admin' => 'Admin']],
           ]"
  Hidden:  :hidden="['code' => 'RP1']"
           :hidden="[['name' => 'code', 'class' => 'code', 'value' => 'RP1']]"
--}}
<x-components::main-card state="{{ $state }}" data-follow="{{ $dataFollow }}">
  <div class="body-card">
    @if ($showImage)
      <div class="img {{ $imgClass }}">
        <img src="{{ $image }}" alt="{{ $title !== '' ? $title : 'No Img' }}" loading="lazy">
        <div class="content">
          <h1 class="full-name-card">{{ $title }}</h1>
          <p>{{ $subtitle }}</p>
        </div>
        @if ($verified)
          <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 256 256" width="20" height="20">
            <defs>
              <path id="tooth" d="M 0,-110 C 5,-106 10,-98 14,-84 L 6,-62 C 3,-56 0,-54 0,-54 C 0,-54 -3,-56 -6,-62 L -14,-84 C -10,-98 -5,-106 0,-110 Z" />
              <linearGradient id="yellow-white-yellow-45" x1="0%" y1="0%" x2="100%" y2="100%">
                <stop offset="0%" stop-color="#f6d93b"/>
                <stop offset="50%" stop-color="#ffffff"/>
                <stop offset="100%" stop-color="#f6d93b"/>
              </linearGradient>
            </defs>
            <g transform="translate(128 128)">
              <g fill="url(#yellow-white-yellow-45)" stroke-linejoin="round" transform="scale(1.02)">
                @for ($i = 0; $i < 36; $i++)
                  <use href="#tooth" transform="rotate({{ $i * 10 }})"/>
                @endfor
                <circle r="92" fill="url(#yellow-white-yellow-45)" stroke-width="1.4"/>
              </g>
              <path d="M -34 0 L -4 40 L 56 -20" fill="none" transform="translate(-15, -6)" stroke="#000" stroke-width="16" stroke-linecap="round" stroke-linejoin="round"/>
            </g>
          </svg>
        @endif
      </div>
    @endif

    <form action="{{ $action }}" method="{{ in_array($formMethod, ['get', 'post']) ? $formMethod : 'post' }}"@if ($formClass) class="{{ $formClass }}"@endif>
      @csrf
      @if (!in_array($formMethod, ['get', 'post']))
        @method($formMethod)
      @endif

      @foreach ($hidden as $hiddenKey => $hiddenValue)
        @php
          if (is_array($hiddenValue)) {
            $hiddenName = $hiddenValue['name'] ?? (is_string($hiddenKey) ? $hiddenKey : '');
            $hiddenClass = $hiddenValue['class'] ?? '';
            $hiddenVal = $hiddenValue['value'] ?? '';
          } else {
            $hiddenName = $hiddenKey;
            $hiddenClass = '';
            $hiddenVal = $hiddenValue;
          }
        @endphp
        <input type="hidden" @if ($hiddenClass) class="{{ $hiddenClass }}" @endif name="{{ $hiddenName }}" value="{{ $hiddenVal }}">
      @endforeach

      @foreach (array_chunk($fields, 2) as $row)
        <div class="row">
          @foreach ($row as $field)
            @php
              $wrapperClass = $field['wrapperClass'] ?? '';
              $fieldLabel = $field['label'] ?? '';
              $fieldFor = $field['for'] ?? ($field['id'] ?? '');
              $fieldType = $field['type'] ?? 'text';
            @endphp
            <div class="main-input{{ $wrapperClass ? ' ' . $wrapperClass : '' }}">
              @if ($fieldLabel !== '')
                <label @if ($fieldFor) for="{{ $fieldFor }}" @endif>{{ $fieldLabel }}</label>
              @endif
              @if ($fieldType === 'select')
                <select @if (!empty($field['id'])) id="{{ $field['id'] }}" @endif @if (!empty($field['class'])) class="{{ $field['class'] }}" @endif name="{{ $field['name'] ?? '' }}" @if (!empty($field['disabled'])) disabled @endif>
                  @foreach (($field['options'] ?? []) as $optValue => $optLabel)
                    <option value="{{ $optValue }}" @if ((string) $optValue === (string) ($field['value'] ?? '')) selected @endif>{{ $optLabel }}</option>
                  @endforeach
                </select>
              @else
                <input
                  type="{{ $fieldType }}"
                  @if (!empty($field['id'])) id="{{ $field['id'] }}" @endif
                  @if (!empty($field['class'])) class="{{ $field['class'] }}" @endif
                  name="{{ $field['name'] ?? '' }}"
                  value="{{ $field['value'] ?? '' }}"
                  @if (!empty($field['placeholder'])) placeholder="{{ $field['placeholder'] }}" @endif
                  @if (!empty($field['readonly'])) readonly @endif
                  @if (!empty($field['disabled'])) disabled @endif
                >
              @endif
            </div>
          @endforeach
        </div>
      @endforeach

      {{ $slot }}

      <div class="button-row-card">
        <div class="buttons">
          <x-components::close-button follow="{{ $dataFollow }}" label="{{ $closeLabel }}" />
          @if ($showReject)
            <button type="submit" name="{{ $rejectBtn['name'] }}" value="{{ $rejectBtn['value'] }}" class="{{ $rejectBtn['class'] }}">{{ $rejectBtn['label'] }}</button>
          @endif
          @if ($showAccept)
            <button type="submit" name="{{ $acceptBtn['name'] }}" value="{{ $acceptBtn['value'] }}" class="{{ $acceptBtn['class'] }}">{{ $acceptBtn['label'] }}</button>
          @endif
        </div>
      </div>
    </form>
  </div>
</x-components::main-card>
