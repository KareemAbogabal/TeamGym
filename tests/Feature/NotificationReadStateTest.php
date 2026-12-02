<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Notification;
use App\Models\Coach\CoachProfile;
use App\Models\Coach\CoachAssignment;
use App\Services\NotificationService;
use App\Services\CoachService;

class NotificationReadStateTest extends TestCase {
  use RefreshDatabase;

  private Client $client;
  private Client $otherClient;
  private Employee $coach;
  private Employee $admin;

  protected function setUp(): void {
    parent::setUp();

    $this->client = $this->makeClient('C001');
    $this->otherClient = $this->makeClient('C002');
    $this->coach = $this->makeEmployee('EMP1', 'coach');
    $this->admin = $this->makeEmployee('ADM1', 'admin');

    CoachProfile::create([
      'code_employee' => 'EMP1', 'specialization' => 'Strength', 'max_active_clients' => 5, 'is_active' => true,
    ]);
  }

  public function test_default_notification_is_unread(): void {
    $n = $this->makeNotification(client: $this->client);

    $this->assertNull($n->read_at);
    $this->assertFalse($n->fresh()->isRead());
  }

  public function test_mark_as_read_sets_read_at_and_is_read(): void {
    $n = $this->makeNotification(client: $this->client);

    app(NotificationService::class)->markAsRead($n->fresh());

    $this->assertNotNull($n->fresh()->read_at);
    $this->assertTrue($n->fresh()->isRead());
  }

  public function test_client_can_mark_own_notification_read_via_http(): void {
    $n = $this->makeNotification(client: $this->client);

    $this->actingAs($this->client, 'client')
      ->postJson(route('notifications.read'), ['notification_id' => $n->id])
      ->assertOk()
      ->assertJson(['ok' => true]);

    $this->assertNotNull($n->fresh()->read_at);
  }

  public function test_client_cannot_mark_another_clients_notification_read(): void {
    $n = $this->makeNotification(client: $this->otherClient);

    $this->actingAs($this->client, 'client')
      ->postJson(route('notifications.read'), ['notification_id' => $n->id])
      ->assertStatus(403)
      ->assertJson(['ok' => false]);

    $this->assertNull($n->fresh()->read_at);
  }

  public function test_employee_can_mark_own_notification_read_via_http(): void {
    $n = $this->makeNotification(employee: $this->coach);

    $this->actingAs($this->coach, 'employee')
      ->postJson(route('notifications.company.read'), ['notification_id' => $n->id])
      ->assertOk();

    $this->assertNotNull($n->fresh()->read_at);
  }

  public function test_mark_all_read_for_client_and_employee(): void {
    for ($i = 0; $i < 3; $i++) {
      $this->makeNotification(client: $this->client);
    }
    for ($i = 0; $i < 2; $i++) {
      $this->makeNotification(employee: $this->coach);
    }

    $service = app(NotificationService::class);
    $this->assertEquals(3, $service->markAllReadForClient($this->client));
    $this->assertEquals(2, $service->markAllReadForEmployee($this->coach));

    $this->assertEquals(0, Notification::where('code_client', 'C001')->whereNull('read_at')->count());
    $this->assertEquals(0, Notification::where('code_employee', 'EMP1')->whereNull('read_at')->count());
  }

  public function test_unread_count_endpoint_for_client(): void {
    $this->makeNotification(client: $this->client);
    $this->makeNotification(client: $this->client);
    $read = $this->makeNotification(client: $this->client);
    app(NotificationService::class)->markAsRead($read);

    $this->actingAs($this->client, 'client')
      ->getJson(route('notifications.unreadCount'))
      ->assertOk()
      ->assertJson(['ok' => true, 'count' => 2]);
  }

  public function test_unread_count_endpoint_for_employee(): void {
    $this->makeNotification(employee: $this->coach);

    $this->actingAs($this->coach, 'employee')
      ->getJson(route('notifications.company.unreadCount'))
      ->assertOk()
      ->assertJson(['ok' => true, 'count' => 1]);
  }

  public function test_approval_creates_client_and_coach_notifications_with_metadata(): void {
    $service = app(CoachService::class);
    $assignment = $service->clientRequestsCoach($this->client, 'EMP1');
    $service->approve($assignment, 'ADM1');

    $clientNote = Notification::where('code_client', 'C001')
      ->where('type', 'coach_assignment')
      ->latest('id')
      ->first();
    $this->assertNotNull($clientNote);
    $this->assertEquals(CoachAssignment::class, $clientNote->reference_type);
    $this->assertEquals($assignment->id, $clientNote->reference_id);
    $this->assertNotNull($clientNote->action_url);
    $this->assertNull($clientNote->read_at);

    $coachNote = Notification::where('code_employee', 'EMP1')
      ->where('type', 'coach_assignment')
      ->latest('id')
      ->first();
    $this->assertNotNull($coachNote);
    $this->assertEquals(CoachAssignment::class, $coachNote->reference_type);
    $this->assertEquals($assignment->id, $coachNote->reference_id);
  }

  private function makeNotification(?Client $client = null, ?Employee $employee = null): Notification {
    $n = new Notification();
    $n->code = rand(100000, 999999);
    $n->code_client = $client?->code;
    $n->code_employee = $employee?->code;
    $n->name = 'Test notification';
    $n->type = 'test';
    $n->description = 'Test description';
    $n->icon = '';
    $n->save();
    return $n;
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