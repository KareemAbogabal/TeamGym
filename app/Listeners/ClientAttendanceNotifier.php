<?php

namespace App\Listeners;

use Illuminate\Contracts\Queue\ShouldQueue;
use App\Events\ClientAttendanceChanged;
use App\Services\NotificationService;

/**
 * Notifies the client's active coach when the client checks in/out.
 */
class ClientAttendanceNotifier implements ShouldQueue {
  public function __construct(private NotificationService $notifications) {
  }

  public function handle(ClientAttendanceChanged $event): void {
    $this->notifications->notifyClientAttendance($event->client, $event->session, $event->kind);
  }
}