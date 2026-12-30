<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Coach\CoachProfile;
use App\Models\Coach\CoachAssignment;
use App\Models\Coach\DietPlan;
use App\Services\DietPlanService;
use App\Enums\DietPlanStatus;
use App\Enums\CoachRequestStatus;
use App\Enums\CoachRequestDirection;

class DietPlanFlowTest extends TestCase {
  use RefreshDatabase;

  private Client $client;
  private Employee $coach;
  private Employee $otherCoach;
  private DietPlanService $service;

  protected function setUp(): void {
    parent::setUp();

    $this->client = $this->makeClient('C001');
    $this->coach = $this->makeEmployee('EMP1', 'coach');
    $this->otherCoach = $this->makeEmployee('EMP2', 'coach');

    CoachProfile::create([
      'code_employee' => 'EMP1', 'specialization' => 'Nutrition', 'max_active_clients' => 5, 'is_active' => true,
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

    $this->service = app(DietPlanService::class);
  }

  private function sampleMeals(): array {
    return [
      ['meal_name' => 'Breakfast', 'coach_note' => 'Before training', 'items' => [
        ['food_name' => 'Oats', 'quantity' => 80, 'unit' => 'g', 'calories' => 300, 'protein' => 10, 'carbs' => 54, 'fats' => 6],
        ['food_name' => 'Whey', 'quantity' => 1, 'unit' => 'scoop', 'calories' => 120, 'protein' => 24],
      ]],
      ['meal_name' => 'Dinner', 'items' => [
        ['food_name' => 'Chicken', 'quantity' => 200, 'unit' => 'g', 'calories' => 320, 'protein' => 40],
      ]],
    ];
  }

  public function test_create_persists_meals_and_items(): void {
    $plan = $this->service->createForCoach(
      $this->coach, $this->client, 'Cut', 'deficit', 2200, 180, 220, 60, $this->sampleMeals(), 'active'
    );

    $this->assertEquals('EMP1', $plan->code_coach);
    $this->assertEquals('C001', $plan->code_client);
    $this->assertEquals(DietPlanStatus::Active->value, $plan->status);
    $this->assertEquals(2200, $plan->target_calories);
    $this->assertEquals(180, $plan->target_protein);
    $this->assertCount(2, $plan->meals);
    $this->assertCount(2, $plan->meals[0]->items);
    $this->assertCount(1, $plan->meals[1]->items);
    $this->assertEquals('Oats', $plan->meals[0]->items[0]->food_name);
    $this->assertEquals(0, $plan->meals[0]->position);
  }

  public function test_create_rejects_invalid_status(): void {
    $this->expectException(\InvalidArgumentException::class);
    $this->service->createForCoach($this->coach, $this->client, 'Bad', null, null, null, null, null, [], 'deleted');
  }

  public function test_change_status_validates_transitions(): void {
    $plan = $this->service->createForCoach($this->coach, $this->client, 'P1', null, null, null, null, null, [], 'draft');

    $this->service->changeStatus($plan, 'archived');

    $this->assertEquals(DietPlanStatus::Archived->value, $plan->status);
    $this->assertSame('archived', $plan->fresh()->status);

    $this->expectException(\InvalidArgumentException::class);
    $this->service->changeStatus($plan, 'unknown');
  }

  public function test_active_for_client_returns_only_active_plan(): void {
    $this->service->createForCoach($this->coach, $this->client, 'Old', null, null, null, null, null, [], 'paused');
    $active = $this->service->createForCoach($this->coach, $this->client, 'Current', null, null, null, null, null, [], 'active');

    $found = $this->service->activeForClient($this->client);

    $this->assertNotNull($found);
    $this->assertEquals($active->id, $found->id);
    $this->assertEquals('Current', $found->title);
  }

  public function test_active_for_client_returns_null_without_active_plan(): void {
    $this->service->createForCoach($this->coach, $this->client, 'Draft', null, null, null, null, null, [], 'draft');

    $this->assertNull($this->service->activeForClient($this->client));
  }

  public function test_list_for_client_filters_by_coach(): void {
    $this->service->createForCoach($this->coach, $this->client, 'Mine', null, null, null, null, null, [], 'active');
    $this->service->createForCoach($this->otherCoach, $this->client, 'Theirs', null, null, null, null, null, [], 'draft');

    $mine = $this->service->listForClient($this->client, 'EMP1');

    $this->assertCount(1, $mine);
    $this->assertEquals('Mine', $mine->first()->title);
  }

  public function test_coach_creates_diet_via_http_endpoint(): void {
    $this->actingAs($this->coach, 'employee')
      ->post(route('coachWorkspace.diet.store', ['code_client' => 'C001']), [
        'title' => 'Fat Loss',
        'description' => 'phase 1',
        'target_calories' => 2000,
        'target_protein' => 160,
        'status' => 'active',
        'meals' => $this->sampleMeals(),
      ])
      ->assertRedirect(route('coachWorkspace.show', ['code_client' => 'C001']));

    $plan = DietPlan::where('code_client', 'C001')->where('code_coach', 'EMP1')->first();
    $this->assertNotNull($plan);
    $this->assertEquals('Fat Loss', $plan->title);
    $this->assertEquals(2000, $plan->target_calories);
    $this->assertCount(2, $plan->meals);
    $this->assertCount(2, $plan->meals[0]->items);
  }

  public function test_unassigned_coach_cannot_create_diet(): void {
    $this->actingAs($this->otherCoach, 'employee')
      ->post(route('coachWorkspace.diet.store', ['code_client' => 'C001']), [
        'title' => 'Hijack',
        'meals' => [],
      ]);

    $this->assertEquals(0, DietPlan::where('code_client', 'C001')->where('code_coach', 'EMP2')->count());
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