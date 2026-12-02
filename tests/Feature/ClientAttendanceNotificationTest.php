<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Notification;
use App\Models\Coach\CoachProfile;
use App\Models\Coach\CoachAssignment;
use App\Models\Coach\AttendanceSession;
use App\Services\AttendanceService;
use App\Services\NotificationService;
use App\Enums\CoachRequestStatus;
use App\Enums\CoachRequestDirection;

class ClientAttendanceNotificationTest extends TestCase {
  use RefreshDatabase;

  private Client $client;
  private Client $unassignedClient;
  private Employee $coach;

  protected function setUp(): void {
    parent::setUp();

    $this->client = $this->makeClient('C001');
    $this->unassignedClient = $this->makeClient('C002');
    $this->coach = $this->makeEmployee('EMP1', 'coach');

    CoachProfile::create([
      'code_employee' => 'EMP1', 'specialization' => 'Strength', 'max_active_clients' => 5, 'is_active' => true,
    ]);

    CoachAssignment::create([
      'code_client' => 'C001', 'code_coach' => 'EMP1',
      'requested_by_type' => 'coach', 'requested_by_id' => $this->coach->getKey(),
      'direction' => CoachRequestDirection::CoachToClient->value,
      'status' => CoachRequestStatus::Active->value,
      'requested_at' => now(), 'started_at' => now(),
    ]);
  }

  public function test_check_in_notifies_active_coach(): void {
    $result = app(AttendanceService::class)->toggle($this->client);

    $this->assertEquals('entrance', $result['state']);

    $note = Notification::where('code_employee', 'EMP1')
      ->where('type', 'client_attendance')
      ->latest('id')
      ->first();
    $this->assertNotNull($note);
    $this->assertEquals('client_attendance', $note->type);
    $this->assertEquals(AttendanceSession::class, $note->reference_type);
    $this->assertEquals($result['session']->id, $note->reference_id);
    $this->assertStringContainsString('coach-workspace', $note->action_url);
    $this->assertNull($note->read_at);
  }

  public function test_check_out_notifies_active_coach(): void {
    $service = app(AttendanceService::class);
    $entrance = $service->toggle($this->client);
    $exit = $service->toggle($this->client);

    $this->assertEquals('exit', $exit['state']);

    $notes = Notification::where('code_employee', 'EMP1')
      ->where('type', 'client_attendance')
      ->orderBy('id')
      ->get();
    $this->assertCount(2, $notes);
    $this->assertNotEquals($notes[0]->name, $notes[1]->name, 'Entrance and exit notifications must differ.');
  }

  public function test_check_in_without_active_coach_notifies_nobody(): void {
    app(AttendanceService::class)->toggle($this->unassignedClient);

    $this->assertEquals(0, Notification::where('type', 'client_attendance')->count());
  }

  public function test_attendance_notification_is_deduplicated(): void {
    $session = new AttendanceSession();
    $session->code_client = 'C001';
    $session->enter($this->coach);

    $service = app(NotificationService::class);
    $service->notifyClientAttendance($this->client, $session, 'entrance');
    $service->notifyClientAttendance($this->client, $session, 'entrance');

    $this->assertEquals(1, Notification::where('type', 'client_attendance')->count());
  }

  private function makeClient(string $code): Client {
    $c = new Client();
    $c->code = $code;
    $c->fname = 'John';
    $c->lname = $code;
    $c->email = $code . '@x.com';
    $c->phone = '0100000000';
    $c->category = 'gold';
    $c->password = bcrypt('x');
    $c->save();
    return $c;
  }

  private function makeEmployee(string $code, string $role): Employee {
    $e = new Employee();
    $e->code = $code;
    $e->fname = 'Name';
    $e->lname = $code;
    $e->job_role = $role;
    $e->phone = '01000000000';
    $e->email = $code . '@x.com';
    $e->password = bcrypt('x');
    $e->save();
    return $e;
  }
}