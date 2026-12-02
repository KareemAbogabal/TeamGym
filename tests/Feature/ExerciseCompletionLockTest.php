<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Back\Activity;
use Carbon\Carbon;

class ExerciseCompletionLockTest extends TestCase {
  use RefreshDatabase;

  protected function setUp(): void {
    parent::setUp();
    $this->client = tap(new Client(), function ($c) {
      $c->code = 'CL1';
      $c->fname = 'Jane';
      $c->lname = 'Doe';
      $c->email = 'jane@test.local';
      $c->phone = '01000000001';
      $c->category = 'gold';
      $c->password = bcrypt('x');
      $c->save();
    });
    $this->employee = tap(new Employee(), function ($e) {
      $e->code = 'EMP1';
      $e->fname = 'Coach';
      $e->lname = 'One';
      $e->job_role = 'coach';
      $e->phone = '01000000002';
      $e->email = 'emp1@test.local';
      $e->password = bcrypt('x');
      $e->save();
    });
    Carbon::setTestNow(Carbon::create(2026, 9, 2, 10, 0, 0)); // Wednesday
  }

  protected function tearDown(): void {
    Carbon::setTestNow();
    parent::tearDown();
  }

  private function makeExercise(string $code, string $day, string $statement, int $visits = 0): Activity {
    $a = new Activity();
    $a->code = $code;
    $a->code_client = 'CL1';
    $a->code_employee = 'EMP1';
    $a->name = $code;
    $a->description = 'desc';
    $a->state = 'exercise';
    $a->day = $day;
    $a->month = '09';
    $a->times = 1;
    $a->visits = $visits;
    $a->statement = $statement;
    $a->code_attachments = $code . '-att';
    $a->save();
    return $a;
  }

  public function test_schedule_locks_todays_remaining_exercises_after_completion(): void {
    $day = Carbon::now('Africa/Cairo')->format('l');
    $this->makeExercise('W1', $day, 'false', 1);
    $this->makeExercise('W2', $day, 'true', 0);

    $response = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'));

    $response->assertOk();
    $content = $response->getContent();
    $this->assertStringContainsString('data-locked="1"', $content, 'remaining active card must be marked locked');
  }

  public function test_schedule_does_not_lock_when_no_exercise_completed_today(): void {
    $day = Carbon::now('Africa/Cairo')->format('l');
    $this->makeExercise('W2', $day, 'true', 0);

    $response = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'));

    $response->assertOk();
    $content = $response->getContent();
    $this->assertStringNotContainsString('data-locked="1"', $content, 'cards must remain unlocked when nothing completed today');
  }

  public function test_end_workout_day_closes_todays_exercises(): void {
    Carbon::setTestNow(Carbon::create(2026, 9, 4, 10, 0, 0)); // Friday
    $day = Carbon::now('Africa/Cairo')->format('l');
    $this->makeExercise('E1', $day, 'true', 0);
    $this->makeExercise('E2', $day, 'true', 0);

    $initial = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'));
    $initial->assertOk();
    $this->assertStringContainsString('btn-end-workout', $initial->getContent(), 'end workout button must be visible before closing');
    $this->forwardVisitCookies();

    $response = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->post(route('endWorkoutDay'));

    $response->assertOk();
    $json = $response->json();
    $this->assertTrue($json['closed']);
    $this->assertSame(2, $json['closed_exercises']);
    $this->assertDatabaseHas('activities', ['code' => 'E1', 'statement' => 'false', 'visits' => 1]);
    $this->assertDatabaseHas('activities', ['code' => 'E2', 'statement' => 'false', 'visits' => 1]);

    $page = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'));
    $content = $page->getContent();
    $this->assertStringNotContainsString('btn-end-workout', $content, 'end workout button must disappear once closed');
    $this->assertStringContainsString('class="exercise-card unactive"', $content, 'closed exercises must move to the other section');
  }

  public function test_friday_completed_workout_stays_closed_after_reload(): void {
    Carbon::setTestNow(Carbon::create(2026, 9, 4, 10, 0, 0)); // Friday
    $day = Carbon::now('Africa/Cairo')->format('l');
    $this->makeExercise('F1', $day, 'true', 0);
    $this->makeExercise('F2', $day, 'true', 0);

    $first = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'));
    $first->assertOk();
    $this->forwardVisitCookies();

    $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->post(route('insertExerciseDay'), ['code' => 'F1'])
      ->assertOk();
    $this->assertDatabaseHas('activities', ['code' => 'F1', 'statement' => 'false']);

    $reload = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'));
    $reload->assertOk();
    $this->assertDatabaseHas('activities', ['code' => 'F1', 'statement' => 'false']);
    $content = $reload->getContent();
    $this->assertStringContainsString('data-locked="1"', $content, 'remaining Friday exercises must stay locked after reload');
  }

  public function test_new_week_still_resets_completed_exercises(): void {
    Carbon::setTestNow(Carbon::create(2026, 9, 4, 10, 0, 0)); // Friday
    $day = Carbon::now('Africa/Cairo')->format('l');
    $this->makeExercise('N1', $day, 'true', 0);

    $first = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'));
    $first->assertOk();
    $this->forwardVisitCookies();

    $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->post(route('insertExerciseDay'), ['code' => 'N1'])
      ->assertOk();
    $this->assertDatabaseHas('activities', ['code' => 'N1', 'statement' => 'false']);

    Carbon::setTestNow(Carbon::create(2026, 9, 7, 9, 0, 0)); // next Monday
    $nextWeek = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'));
    $nextWeek->assertOk();
    $this->assertDatabaseHas('activities', ['code' => 'N1', 'statement' => 'true', 'visits' => 0]);
  }

  public function test_insert_pay_day_cannot_touch_another_clients_exercise(): void {
    $other = tap(new Client(), function ($c) {
      $c->code = 'CL2';
      $c->fname = 'Other';
      $c->lname = 'Client';
      $c->email = 'other@test.local';
      $c->phone = '01000000003';
      $c->category = 'gold';
      $c->password = bcrypt('x');
      $c->save();
    });
    $foreign = $this->makeExercise('FOREIGN', 'Saturday', 'true', 0);
    $foreign->code_client = 'CL2';
    $foreign->save();

    $response = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->post(route('insertExerciseDay'), ['code' => 'FOREIGN']);

    $this->assertTrue(in_array($response->getStatusCode(), [404, 500], true), 'foreign exercise must not be completed');
    $this->assertDatabaseHas('activities', ['code' => 'FOREIGN', 'statement' => 'true', 'visits' => 0]);
  }

  private function forwardVisitCookies(): void {
    $now = Carbon::now('Africa/Cairo');
    $this->withCookie('last_visit_week_CL1', $now->format('oW'));
    $this->withCookie('last_visit_date_CL1', $now->toDateString());
  }
}
