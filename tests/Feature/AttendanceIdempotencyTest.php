<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Coach\AttendanceSession;
use App\Services\AttendanceService;

class AttendanceIdempotencyTest extends TestCase {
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

  public function test_check_in_is_idempotent(): void {
    $service = app(AttendanceService::class);

    $first = $service->checkIn($this->client, $this->employee);
    $second = $service->checkIn($this->client, $this->employee);

    $this->assertEquals('entrance', $first['state']);
    $this->assertEquals('entrance', $second['state']);
    $this->assertFalse($second['changed']);
    $this->assertEquals(1, AttendanceSession::where('code_client', 'CL1')->count());
    $this->assertEquals(1, AttendanceSession::where('code_client', 'CL1')->where('status', 'open')->count());
  }

  public function test_check_out_is_idempotent(): void {
    $service = app(AttendanceService::class);
    $service->checkIn($this->client, $this->employee);

    $first = $service->checkOut($this->client, $this->employee);
    $second = $service->checkOut($this->client, $this->employee);

    $this->assertEquals('exit', $first['state']);
    $this->assertEquals('exit', $second['state']);
    $this->assertFalse($second['changed']);
    $this->assertEquals(0, AttendanceSession::where('code_client', 'CL1')->where('status', 'open')->count());
  }

  public function test_repeated_scans_do_not_reverse_state(): void {
    $service = app(AttendanceService::class);

    $service->toggle($this->client, $this->employee); // entrance
    $service->toggle($this->client, $this->employee); // exit
    $service->toggle($this->client, $this->employee); // entrance

    $this->assertEquals(1, AttendanceSession::where('code_client', 'CL1')->where('status', 'open')->count());
  }
}
