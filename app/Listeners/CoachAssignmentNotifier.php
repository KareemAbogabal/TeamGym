<?php

namespace App\Listeners;

use Illuminate\Contracts\Queue\ShouldQueue;
use App\Events\CoachAssignmentStatusChanged;
use App\Services\NotificationService;

/**
 * Writes in-app notifications for coach assignment lifecycle transitions.
 */
class CoachAssignmentNotifier implements ShouldQueue {
  public function __construct(private NotificationService $notifications) {
  }

  public function handle(CoachAssignmentStatusChanged $event): void {
    $this->notifications->notifyAssignmentChanged($event->assignment, $event->event);
  }
}