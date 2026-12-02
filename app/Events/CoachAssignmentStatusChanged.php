<?php

namespace App\Events;

use Illuminate\Broadcasting\InteractsWithSockets;
use Illuminate\Broadcasting\PrivateChannel;
use Illuminate\Foundation\Events\Dispatchable;
use Illuminate\Queue\SerializesModels;
use App\Models\Coach\CoachAssignment;

/**
 * Fired whenever a coach assignment/request changes lifecycle state.
 *
 * Applications: create/update in-app notifications for the affected client
 * and/or coach with structured metadata so the front-end can deep-link.
 */
class CoachAssignmentStatusChanged {
  use Dispatchable, InteractsWithSockets, SerializesModels;

  public CoachAssignment $assignment;
  public string $event;

  public function __construct(CoachAssignment $assignment, string $event) {
    $this->assignment = $assignment;
    $this->event = $event;
  }

  public function broadcastOn() {
    return new PrivateChannel('coach.requests');
  }
}