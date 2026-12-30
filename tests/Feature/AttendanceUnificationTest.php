<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Coach\AttendanceSession;
use App\Models\Back\Record;

class AttendanceUnificationTest extends TestCase {
  use RefreshDatabase;

  private Client $client;
  private Employee $employee;

  protected function setUp(): void {
    parent::setUp();

    $this->employee = new Employee();
    $this->employee->code = 'EMP1';
    $this->employee->fname = 'Staff';
    $this->employee->lname = 'One';
    $this->employee->job_role = 'admin';
    $this->employee->phone = '01000000000';
    $this->employee->email = 'staff@test.local';
    $this->employee->password = bcrypt('password');
    $this->employee->save();

    $this->client = new Client();
    $this->client->code = 'CL1';
    $this->client->fname = 'Jane';
    $this->client->lname = 'Doe';
    $this->client->email = 'cl1@test.local';
    $this->client->phone = '0100000000';
    $this->client->category = 'gold';
    $this->client->password = bcrypt('x');
    $this->client->save();
  }

  public function test_reception_record_creates_session_and_legacy_row(): void {
    $this->actingAs($this->employee, 'employee')->from('/records')
      ->post(route('record'), [
        'code_client' => 'CL1',
        'fname' => 'Jane',
        'lname' => 'Doe',
      ])->assertRedirect('/records');

    $this->assertEquals(1, AttendanceSession::where('code_client', 'CL1')->where('status', 'open')->count());
    $this->assertDatabaseHas('records', ['code_client' => 'CL1', 'state' => 'entrance']);
  }

  public function test_reception_record_exit_closes_session_and_writes_legacy_exit(): void {
    $this->actingAs($this->employee, 'employee')
      ->post(route('record'), [
        'code_client' => 'CL1',
        'fname' => 'Jane',
        'lname' => 'Doe',
      ]);

    $this->actingAs($this->employee, 'employee')->from('/records')
      ->post(route('recordExit'), [
        'code' => 'CL1',
        'fname' => 'Jane',
        'lname' => 'Doe',
        'amount' => '',
      ])->assertRedirect('/records');

    $this->assertEquals(0, AttendanceSession::where('code_client', 'CL1')->where('status', 'open')->count());
    $this->assertDatabaseHas('records', ['code_client' => 'CL1', 'state' => 'exit']);
  }

  public function test_record_exit_does_not_settle_payment(): void {
    $this->actingAs($this->employee, 'employee')->from('/records')
      ->post(route('record'), [
        'code_client' => 'CL1',
        'fname' => 'Jane',
        'lname' => 'Doe',
      ]);

    $this->actingAs($this->employee, 'employee')->from('/records')
      ->post(route('recordExit'), [
        'code' => 'CL1',
        'fname' => 'Jane',
        'lname' => 'Doe',
        'amount' => '',
      ])->assertRedirect('/records');

    $this->assertDatabaseCount('payment_registries', 0);
  }

  public function test_duplicate_check_in_does_not_create_duplicate_open_session(): void {
    app(\App\Services\AttendanceService::class)->toggle($this->client, $this->employee);
    app(\App\Services\AttendanceService::class)->checkIn($this->client, $this->employee);

    $this->assertEquals(1, AttendanceSession::where('code_client', 'CL1')->count());
    $this->assertEquals(1, AttendanceSession::where('code_client', 'CL1')->where('status', 'open')->count());
  }
}
