<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Coach\CoachProfile;
use App\Models\Coach\CoachAssignment;
use App\Models\Coach\CoachNote;
use App\Models\Coach\ClientGoal;
use App\Models\Coach\WorkoutPlan;
use App\Services\WorkoutPlanService;
use App\Services\DietPlanService;
use App\Enums\WorkoutPlanStatus;
use App\Enums\CoachRequestStatus;
use App\Enums\CoachRequestDirection;

class CoachWorkspaceTest extends TestCase {
  use RefreshDatabase;

  private Client $client;
  private Employee $coach;
  private Employee $otherCoach;
  private Employee $reception;
  private WorkoutPlanService $workoutService;

  protected function setUp(): void {
    parent::setUp();

    $this->client = $this->makeClient('C001');
    $this->coach = $this->makeEmployee('EMP1', 'coach');
    $this->otherCoach = $this->makeEmployee('EMP2', 'coach');
    $this->reception = $this->makeEmployee('REC1', 'reception');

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

    $this->workoutService = app(WorkoutPlanService::class);
  }

  public function test_coach_can_add_private_note(): void {
    $this->actingAs($this->coach, 'employee')
      ->post(route('coachWorkspace.note.store', ['code_client' => 'C001']), [
        'note' => 'Needs to fix squat depth',
        'visibility' => 'private',
      ])
      ->assertRedirect(route('coachWorkspace.show', ['code_client' => 'C001']));

    $note = CoachNote::where('code_client', 'C001')->where('code_coach', 'EMP1')->first();
    $this->assertNotNull($note);
    $this->assertEquals('Needs to fix squat depth', $note->note);
    $this->assertEquals('private', $note->visibility);
  }

  public function test_coach_cannot_delete_another_coachs_note(): void {
    $note = CoachNote::create([
      'code_client' => 'C001', 'code_coach' => 'EMP2',
      'note' => 'Only EMP2 owns this', 'visibility' => 'private',
    ]);

    $this->actingAs($this->coach, 'employee')
      ->post(route('coachWorkspace.note.destroy', ['code_client' => 'C001', 'note' => $note->id]));

    $this->assertDatabaseHas('coach_notes', ['id' => $note->id]);
  }

  public function test_coach_goal_lifecycle(): void {
    $this->actingAs($this->coach, 'employee')
      ->post(route('coachWorkspace.goal.store', ['code_client' => 'C001']), [
        'title' => 'Deadlift 180kg',
        'description' => 'raw',
        'target_value' => 180,
        'unit' => 'kg',
        'start_date' => '2026-09-01',
        'target_date' => '2026-12-01',
      ])
      ->assertRedirect(route('coachWorkspace.show', ['code_client' => 'C001']));

    $goal = ClientGoal::where('code_client', 'C001')->where('code_coach', 'EMP1')->first();
    $this->assertNotNull($goal);
    $this->assertEquals(180, $goal->target_value);
    $this->assertEquals('kg', $goal->unit);
    $this->assertEquals('active', $goal->status);

    $this->actingAs($this->coach, 'employee')
      ->post(route('coachWorkspace.goal.update', ['code_client' => 'C001', 'goal' => $goal->id]), [
        'current_value' => 150,
        'status' => 'completed',
      ])
      ->assertRedirect(route('coachWorkspace.show', ['code_client' => 'C001']));

    $this->assertEquals(150, $goal->fresh()->current_value);
    $this->assertEquals('completed', $goal->fresh()->status);

    $this->actingAs($this->coach, 'employee')
      ->post(route('coachWorkspace.goal.destroy', ['code_client' => 'C001', 'goal' => $goal->id]))
      ->assertRedirect(route('coachWorkspace.show', ['code_client' => 'C001']));

    $this->assertDatabaseMissing('client_goals', ['id' => $goal->id]);
  }

  public function test_update_goal_requires_owner_coach(): void {
    $goal = ClientGoal::create([
      'code_client' => 'C001', 'code_coach' => 'EMP2',
      'title' => 'Emp2 goal', 'target_value' => 100, 'status' => 'active',
    ]);

    $this->actingAs($this->coach, 'employee')
      ->post(route('coachWorkspace.goal.update', ['code_client' => 'C001', 'goal' => $goal->id]), [
        'current_value' => 999,
      ]);

    $this->assertNotSame(999.0, $goal->fresh()->current_value);
    $this->assertNull($goal->fresh()->current_value);
  }

  public function test_cannot_change_status_of_plan_owned_by_other_coach(): void {
    $plan = $this->workoutService->createForCoach($this->otherCoach, $this->client, 'Their Plan', null, [], 'draft');

    $this->actingAs($this->coach, 'employee')
      ->post(route('coachWorkspace.workout.status', ['code_client' => 'C001', 'plan' => $plan->id]), [
        'status' => 'active',
      ]);

    $this->assertEquals(WorkoutPlanStatus::Draft->value, $plan->fresh()->status);
  }

  public function test_non_coach_employee_is_blocked_from_workspace(): void {
    $this->actingAs($this->reception, 'employee')
      ->get(route('coachWorkspace'))
      ->assertRedirect(route('dashboardCompany'));

    $this->actingAs($this->reception, 'employee')
      ->get(route('coachWorkspace.show', ['code_client' => 'C001']))
      ->assertRedirect(route('coachWorkspace'));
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

  public function test_coach_workspace_search_filters_assigned_clients(): void {
    $secondClient = $this->makeClient('C002');
    $secondClient->fname = 'Zoe';
    $secondClient->save();

    CoachAssignment::create([
      'code_client' => 'C002', 'code_coach' => $this->coach->code,
      'requested_by_type' => 'coach', 'requested_by_id' => $this->coach->getKey(),
      'direction' => CoachRequestDirection::CoachToClient->value,
      'status' => CoachRequestStatus::Active->value,
      'requested_at' => now(), 'started_at' => now(),
    ]);

    $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace', ['q' => 'Zoe']))
      ->assertOk()
      ->assertViewHas('assignments', function ($assignments) {
        return $assignments->total() === 1
          && $assignments->first()->code_client === 'C002';
      });
  }
}