<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Back\Activity;
use App\Models\Back\ActivityElements;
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

  public function test_schedule_keeps_other_todays_exercises_available_after_one_is_completed(): void {
    $day = Carbon::now('Africa/Cairo')->format('l');
    $this->makeExercise('W1', $day, 'false', 1);
    $this->makeExercise('W2', $day, 'true', 0);

    $response = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'));

    $response->assertOk();
    $content = $response->getContent();
    $this->assertStringContainsString('data-code="W2"', $content);
    $this->assertStringContainsString('data-locked="0"', $content, 'remaining exercise must stay available');
    $this->assertStringContainsString('data-start-workout data-exercise-name="W2"', $content);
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

  public function test_schedule_shows_variations_nested_under_their_exercise(): void {
    $day = Carbon::now('Africa/Cairo')->format('l');
    $activity = $this->makeExercise('W-VARIATIONS', $day, 'true');
    ActivityElements::create([
      'code_activities' => $activity->code_attachments,
      'name' => 'Incline press',
      'ratio' => '3',
      'sets' => '12',
    ]);

    $response = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'));

    $response->assertOk()
      ->assertSeeInOrder([
        'data-code="W-VARIATIONS"',
        'class="exercise-card__variations"',
        'Incline press',
        __('messages.number-groups') . ': 3',
        __('messages.number-repetitions') . ': 12',
      ]);
    $this->assertSame(1, substr_count($response->getContent(), 'data-code="W-VARIATIONS"'));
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
    $this->assertStringContainsString('class="exercise-card unactive completed"', $content, 'closed exercises must move to the other section in gray');
  }

  public function test_ending_one_exercise_completes_only_that_todays_exercise(): void {
    $day = Carbon::now('Africa/Cairo')->format('l');
    $selected = $this->makeExercise('ONE', $day, 'true', 1);
    $selected->times = 3;
    $selected->save();
    $other = $this->makeExercise('TWO', $day, 'true', 0);

    $response = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->post(route('endExercise'), ['code' => 'ONE']);

    $response->assertOk()->assertJson(['ended' => true]);
    $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->post(route('endExercise'), ['code' => 'ONE'])
      ->assertOk()
      ->assertJson(['ended' => true]);
    $this->assertDatabaseHas('activities', [
      'code' => 'ONE',
      'visits' => 3,
      'statement' => 'false',
    ]);
    $this->assertDatabaseHas('activities', [
      'code' => $other->code,
      'visits' => 0,
      'statement' => 'true',
    ]);
    $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->post(route('startExerciseTimer'), [
        'code' => 'TWO',
        'duration_seconds' => '60',
      ])
      ->assertOk()
      ->assertJson(['started' => true]);

    $reload = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'));
    $reload->assertOk();
    $this->assertStringContainsString('class="exercise-card unactive completed"', $reload->getContent());
  }

  public function test_timer_completion_is_persisted_when_the_schedule_is_reopened(): void {
    $day = Carbon::now('Africa/Cairo')->format('l');
    $this->makeExercise('TIMER', $day, 'true', 0);

    $start = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->post(route('startExerciseTimer'), [
        'code' => 'TIMER',
        'duration_seconds' => '60',
      ]);

    $start->assertOk()->assertJson(['started' => true, 'duration_seconds' => 60]);
    $this->assertDatabaseHas('activities', [
      'code' => 'TIMER',
      'visits' => 0,
      'statement' => 'true',
    ]);

    Carbon::setTestNow(Carbon::now('Africa/Cairo')->addMinutes(2));
    $schedule = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'));

    $schedule->assertOk();
    $this->assertDatabaseHas('activities', [
      'code' => 'TIMER',
      'visits' => 1,
      'statement' => 'false',
      'workout_timer_ends_at' => null,
    ]);
    $this->assertStringContainsString('class="exercise-card unactive completed"', $schedule->getContent());
  }

  public function test_ending_another_clients_exercise_is_rejected(): void {
    tap(new Client(), function ($client) {
      $client->code = 'CL2';
      $client->fname = 'Other';
      $client->lname = 'Client';
      $client->email = 'other-end@test.local';
      $client->phone = '01000000003';
      $client->category = 'gold';
      $client->password = bcrypt('x');
      $client->save();
    });
    $foreign = $this->makeExercise('FOREIGN-END', Carbon::now('Africa/Cairo')->format('l'), 'true', 0);
    $foreign->code_client = 'CL2';
    $foreign->save();

    $response = $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->post(route('endExercise'), ['code' => 'FOREIGN-END']);

    $response->assertNotFound();
    $this->assertDatabaseHas('activities', [
      'code' => 'FOREIGN-END',
      'visits' => 0,
      'statement' => 'true',
    ]);
  }

  public function test_remaining_friday_exercises_stay_available_after_reload(): void {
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
    $this->assertStringContainsString('data-locked="0"', $content, 'remaining Friday exercises must remain available');
    $this->assertStringContainsString('data-start-workout data-exercise-name="F2"', $content);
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
