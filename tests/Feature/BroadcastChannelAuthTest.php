<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Back\Employee;

class BroadcastChannelAuthTest extends TestCase {
  use RefreshDatabase;

  private Employee $coach;
  private Employee $admin;

  protected function setUp(): void {
    parent::setUp();

    config([
      'broadcasting.connections.pusher.key' => 'test-key',
      'broadcasting.connections.pusher.secret' => 'test-secret',
      'broadcasting.connections.pusher.app_id' => 'test-app-id',
    ] + config('broadcasting.connections.pusher'));

    $this->coach = $this->makeEmployee('EMP1', 'coach');
    $this->admin = $this->makeEmployee('ADM1', 'admin');
  }

  public function test_employee_can_subscribe_to_own_private_channel(): void {
    $this->actingAs($this->coach, 'employee')
      ->postJson('/broadcasting/auth', [
        'socket_id' => '1234.5678',
        'channel_name' => 'private-requests.' . $this->coach->getKey(),
      ])
      ->assertOk();
  }

  public function test_employee_cannot_subscribe_to_another_employees_private_channel(): void {
    $this->actingAs($this->coach, 'employee')
      ->postJson('/broadcasting/auth', [
        'socket_id' => '1234.5678',
        'channel_name' => 'private-requests.' . $this->admin->getKey(),
      ])
      ->assertStatus(403);
  }

  public function test_client_session_cannot_subscribe_to_employee_channel(): void {
    $client = new \App\Models\Front\Client();
    $client->code = 'C001';
    $client->fname = 'John';
    $client->lname = 'Doe';
    $client->email = 'c001@x.com';
    $client->phone = '010';
    $client->category = 'gold';
    $client->password = bcrypt('x');
    $client->save();

    $this->actingAs($client, 'client')
      ->postJson('/broadcasting/auth', [
        'socket_id' => '1234.5678',
        'channel_name' => 'private-requests.' . $this->admin->getKey(),
      ])
      ->assertStatus(403);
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