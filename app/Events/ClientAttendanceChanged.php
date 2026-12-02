<?php

namespace App\Events;

use Illuminate\Broadcasting\InteractsWithSockets;
use Illuminate\Broadcasting\Channel;
use Illuminate\Foundation\Events\Dispatchable;
use Illuminate\Queue\SerializesModels;
use App\Models\Front\Client;
use App\Models\Coach\AttendanceSession;

/**
 * Fired when a client checks in/out via the attendance terminal.
 *
 * The client's active coach (if any) is notified so they can react in their
 * coach workspace in near-real-time.
 */
class ClientAttendanceChanged {
  use Dispatchable, InteractsWithSockets, SerializesModels;

  public Client $client;
  public AttendanceSession $session;
  public string $kind; // entrance | exit

  public function __construct(Client $client, AttendanceSession $session, string $kind) {
    $this->client = $client;
    $this->session = $session;
    $this->kind = $kind;
  }

  public function broadcastOn() {
    return new Channel('attendance');
  }
}