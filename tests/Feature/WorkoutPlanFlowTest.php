<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Coach\CoachProfile;
use App\Models\Coach\CoachAssignment;
use App\Models\Coach\WorkoutPlan;
use App\Services\WorkoutPlanService;
use App\Enums\WorkoutPlanStatus;
use App\Enums\CoachRequestStatus;
use App\Enums\CoachRequestDirection;

class WorkoutPlanFlowTest extends TestCase {
  use RefreshDatabase;

  private Client $client;
  private Employee $coach;
  private Employee $otherCoach;
  private WorkoutPlanService $service;

  protected function setUp(): void {
    parent::setUp();

    $this->client = $this->makeClient('C001');
    $this->coach = $this->makeEmployee('EMP1', 'coach');
    $this->otherCoach = $this->makeEmployee('EMP2', 'coach');

    CoachProfile::create([
      'code_employee' => 'EMP1', 'specialization' => 'Strength', 'max_active_clients' => 5, 'is_active' => true,
    ]);
    CoachProfile::create([
      'code_employee' => 'EMP2', 'specialization' => 'Cardio', 'max_active_clients' => 5, 'is_active' => true,
    ]);

    CoachAssignment::create([
      'code_client' => 'C001', 'code_coach' => 'EMP1',
      'requested_by_type' => 'coach', 'requested_by_id' => $this->coach->getKey(),
      'direction' => CoachRequestDirection::CoachToClient->value,
      'status' => CoachRequestStatus::Active->value,
      'requested_at' => now(), 'started_at' => now(),
    ]);

    $this->service = app(WorkoutPlanService::class);
  }

  private function sampleDays(): array {
    return [
      ['day_name' => 'Push', 'coach_note' => 'Pump', 'exercises' => [
        ['exercise_name' => 'Bench Press', 'sets' => 4, 'repetitions' => 8, 'weight' => 60, 'rest_seconds' => 90],
        ['exercise_name' => 'Overhead Press', 'sets' => 3, 'repetitions' => 10],
      ]],
      ['day_name' => 'Pull', 'exercises' => [
        ['exercise_name' => 'Deadlift', 'sets' => 3, 'repetitions' => 5],
      ]],
    ];
  }

  public function test_create_persists_days_and_exercises(): void {
    $plan = $this->service->createForCoach($this->coach, $this->client, 'Upper/Lower', 'split', $this->sampleDays(), 'active');

    $this->assertEquals('EMP1', $plan->code_coach);
    $this->assertEquals('C001', $plan->code_client);
    $this->assertEquals(WorkoutPlanStatus::Active->value, $plan->status);
    $this->assertCount(2, $plan->days);
    $this->assertCount(2, $plan->days[0]->exercises);
    $this->assertCount(1, $plan->days[1]->exercises);
    $this->assertEquals('Bench Press', $plan->days[0]->exercises[0]->exercise_name);
    $this->assertEquals(4, $plan->days[0]->exercises[0]->sets);
    $this->assertEquals(0, $plan->days[0]->position);
    $this->assertEquals(1, $plan->days[1]->position);
  }

  public function test_create_rejects_invalid_status(): void {
    $this->expectException(\InvalidArgumentException::class);
    $this->service->createForCoach($this->coach, $this->client, 'Bad', null, [], 'deleted');
  }

  public function test_change_status_validates_transitions(): void {
    $plan = $this->service->createForCoach($this->coach, $this->client, 'P1', null, [], 'draft');

    $this->service->changeStatus($plan, 'paused');

    $this->assertEquals(WorkoutPlanStatus::Paused->value, $plan->status);
    $this->assertSame('paused', $plan->fresh()->status);

    $this->expectException(\InvalidArgumentException::class);
    $this->service->changeStatus($plan, 'unknown');
  }

  public function test_active_for_client_returns_only_active_plan(): void {
    $this->service->createForCoach($this->coach, $this->client, 'Old', null, [], 'archived');
    $active = $this->service->createForCoach($this->coach, $this->client, 'Current', null, [], 'active');

    $found = $this->service->activeForClient($this->client);

    $this->assertNotNull($found);
    $this->assertEquals($active->id, $found->id);
    $this->assertEquals('Current', $found->title);
  }

  public function test_active_for_client_returns_null_without_active_plan(): void {
    $this->service->createForCoach($this->coach, $this->client, 'Draft', null, [], 'draft');

    $this->assertNull($this->service->activeForClient($this->client));
  }

  public function test_list_for_client_filters_by_coach(): void {
    $this->service->createForCoach($this->coach, $this->client, 'Mine', null, [], 'active');
    $this->service->createForCoach($this->otherCoach, $this->client, 'Theirs', null, [], 'draft');

    $mine = $this->service->listForClient($this->client, 'EMP1');

    $this->assertCount(1, $mine);
    $this->assertEquals('Mine', $mine->first()->title);
  }

  public function test_coach_creates_workout_via_http_endpoint(): void {
    $this->actingAs($this->coach, 'employee')
      ->post(route('coachWorkspace.workout.store', ['code_client' => 'C001']), [
        'title' => 'Bulking Block',
        'description' => 'phase 1',
        'status' => 'active',
        'days' => $this->sampleDays(),
      ])
      ->assertRedirect(route('coachWorkspace.show', ['code_client' => 'C001']));

    $plan = WorkoutPlan::where('code_client', 'C001')->where('code_coach', 'EMP1')->first();
    $this->assertNotNull($plan);
    $this->assertEquals('Bulking Block', $plan->title);
    $this->assertCount(2, $plan->days);
    $this->assertCount(2, $plan->days[0]->exercises);
  }

  public function test_unassigned_coach_cannot_create_workout(): void {
    $this->actingAs($this->otherCoach, 'employee')
      ->post(route('coachWorkspace.workout.store', ['code_client' => 'C001']), [
        'title' => 'Hijack',
        'days' => [],
      ]);

    $this->assertEquals(0, WorkoutPlan::where('code_client', 'C001')->where('code_coach', 'EMP2')->count());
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