<?php

use Illuminate\Support\Facades\Broadcast;
use Illuminate\Support\Facades\Auth;

/*
|--------------------------------------------------------------------------
| Broadcast Channels
|--------------------------------------------------------------------------
|
| Private channels must verify the *authenticated* user matches the channel's
| userId BEFORE granting a subscription. Refusing to check lets any employee
| eavesdrop on another employee's private request stream.
|
*/

Broadcast::channel('requests.{userId}', function ($user, $userId) {
  // $user is resolved via the default guard (employee). Re-check the session
  // so a stale cookie / client session can never subscribe.
  if (!Auth::guard('employee')->check()) {
    return false;
  }
  return $user instanceof \App\Models\Back\Employee
    && (int) $user->getKey() === (int) $userId;
});