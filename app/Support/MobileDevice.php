<?php

namespace App\Support;

final class MobileDevice {
  public static function isMobile(?string $userAgent): bool {
    return is_string($userAgent)
      && preg_match('/Android|webOS|iPhone|iPad|iPod|BlackBerry|IEMobile|Windows Phone|Opera Mini|Mobile/i', $userAgent) === 1;
  }
}
