{{--
  Add User / Employee — reusable modal component.
  The role field is normalized server-side (Roles::normalize), so typing
  "Coach" (or any canonical role) registers the person with that role.
--}}
<x-components::main-card state="{{ $state }}" data-follow="{{ $dataFollow }}">
  <div class="body-card">
    <div class="img">
      <img src="{{ asset('images/header/Team-Gym.png') }}" class="img-card" alt="No Img" loading="lazy">
      <div class="content">
        <h1 class="full-name-card"></h1>
        <p>{{ __('messages.employee') }}</p>
      </div>
      <label for="upload-img" class="upload-img">
        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 64 48" width="40" height="19"
          role="img" aria-label="simple camera face">
          <rect x="6" y="8" width="52" height="32" rx="6" ry="6" fill="none"
            stroke="#fff" stroke-width="2" stroke-linejoin="round" />
          <rect x="10" y="4" width="10" height="6" rx="1.2" fill="#fff" />
          <circle cx="50" cy="6" r="3" fill="#fff" />
          <circle cx="32" cy="24" r="9" fill="none" stroke="#fff"
            stroke-width="2" />
          <circle cx="32" cy="24" r="4" fill="#fff" />
          <circle cx="36" cy="20" r="1.2" fill="#fff" opacity="0.9" />
        </svg>
      </label>
    </div>
    <form action="{{ route('addEmployee') }}" method="post" enctype="multipart/form-data">
      @csrf
      <input type="file" id="upload-img" name="img">
      <div class="main-input">
        <label for="full-name">{{ __('messages.form-full-name') }}</label>
        <div class="row-input">
          <input type="text" id="full-name" class="fname" name="fname"
            placeholder="{{ __('messages.form-fname') }}">
          <input type="text" class="lname" name="lname"
            placeholder="{{ __('messages.form-lname') }}">
        </div>
      </div>
      <div class="main-input">
        <label for="job-role">{{ __('messages.form-job-role') }}</label>
        <select id="job-role" class="job-role" name="job_role">
          <option value="employee">{{ __('messages.employee') }}</option>
          <option value="coach">{{ __('messages.coach') }}</option>
          <option value="admin">{{ __('messages.admin') }}</option>
          <option value="reception">{{ __('messages.reception') }}</option>
        </select>
      </div>
      <div class="main-input">
        <label for="communication">{{ __('messages.form-communication') }}</label>
        <div class="row-input">
          <input type="text" id="communication" class="email" name="email"
            placeholder="{{ __('messages.form-email') }}">
          <input type="text" class="phone" name="phone"
            placeholder="{{ __('messages.form-phone') }}">
        </div>
      </div>
      <div class="main-input">
        <label for="password">{{ __('messages.form-password') }}</label>
        <input type="text" id="password" class="password" name="password"
          placeholder="{{ __('messages.form-password') }}">
      </div>
      <div class="main-switch">
        <div>
          <div class="item-title">{{ __('messages.form-documentation') }}</div>
          <div class="item-sub">{{ __('messages.form-documentation-d') }}</div>
        </div>
        <label class="switch">
          <input type="checkbox" name="documentation" checked />
          <span class="slider"></span>
        </label>
      </div>
      <div class="button-row-card">
        <div class="buttons">
          <x-components::close-button follow="{{ $dataFollow }}" />
                    <button type="submit" class="view-profile tg-btn tg-btn--primary"><i class="tg-icon" aria-hidden="true"><svg viewBox="{{ config('fontawesome-icons.solid-paper-plane') }}" focusable="false" aria-hidden="true"><use href="{{ asset('images/fontawesome-icons.svg#solid-paper-plane') }}"></use></svg></i> {{ __('messages.form-send') }}</button>
        </div>
      </div>
    </form>
  </div>
</x-components::main-card>