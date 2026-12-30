<?php

namespace Tests\Unit;

use App\Support\MobileDevice;
use PHPUnit\Framework\TestCase;

class MobileDeviceTest extends TestCase {
  public function test_it_recognizes_mobile_user_agents_without_using_viewport_width(): void {
    $this->assertTrue(MobileDevice::isMobile('Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) Mobile'));
    $this->assertTrue(MobileDevice::isMobile('Mozilla/5.0 (Linux; Android 14; Pixel 8) Mobile'));
    $this->assertFalse(MobileDevice::isMobile('Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/131.0 Safari/537.36'));
    $this->assertFalse(MobileDevice::isMobile(null));
  }
}
