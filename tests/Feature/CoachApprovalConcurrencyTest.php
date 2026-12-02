<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Coach\CoachProfile;
use App\Services\CoachService;
use App\Enums\CoachRequestStatus;

class CoachApprovalConcurrencyTest extends TestCase {
  use RefreshDatabase;

  private Client $client;
  private Client $client2;
  private Employee $coach;
  private Employee $admin;
  private CoachService $service;

  protected function setUp(): void {
    parent::setUp();

    $this->client = $this->makeClient('C001');
    $this->client2 = $this->makeClient('C002');
    $this->coach = $this->makeEmployee('EMP1', 'coach');
    $this->admin = $this->makeEmployee('ADM1', 'admin');

    CoachProfile::create([
      'code_employee' => 'EMP1', 'specialization' => 'Strength', 'max_active_clients' => 1, 'is_active' => true,
    ]);

    $this->service = app(CoachService::class);
  }

  public function test_second_approval_of_same_request_fails(): void {
    $a = $this->service->clientRequestsCoach($this->client, 'EMP1');
    $this->service->approve($a, 'ADM1');

    $this->expectException(\RuntimeException::class);
    $this->service->approve($a->fresh(), 'ADM1');
  }

  public function test_approval_mutates_passed_instance_in_place(): void {
    $a = $this->service->clientRequestsCoach($this->client, 'EMP1');

    $result = $this->service->approve($a, 'ADM1');

    $this->assertSame($a, $result, 'approve() must return the same assignment instance.');
    $this->assertEquals(CoachRequestStatus::Active->value, $a->status);

    $this->service->end($a);
    $this->assertEquals(CoachRequestStatus::Ended->value, $a->status);
  }

  public function test_capacity_is_exhausted_when_second_client_approved(): void {
    $a = $this->service->clientRequestsCoach($this->client, 'EMP1');
    $this->service->approve($a, 'ADM1');

    $b = $this->service->clientRequestsCoach($this->client2, 'EMP1');

    $this->expectException(\RuntimeException::class);
    try {
      $this->service->approve($b, 'ADM1');
    } finally {
      $this->assertEquals(CoachRequestStatus::Pending->value, $b->fresh()->status);
      $this->assertEquals(CoachRequestStatus::Active->value, $a->fresh()->status);
    }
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