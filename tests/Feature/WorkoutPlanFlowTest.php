<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\File;
use Illuminate\Http\UploadedFile;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Coach\CoachProfile;
use App\Models\Coach\CoachAssignment;
use App\Models\Coach\WorkoutPlan;
use App\Models\Coach\WorkoutPlanExerciseCompletion;
use App\Services\WorkoutPlanService;
use App\Services\WorkoutMediaLibrary;
use App\Services\CoachService;
use App\Enums\WorkoutPlanStatus;
use App\Enums\CoachRequestStatus;
use App\Enums\CoachRequestDirection;
use App\Models\Notification;
use Carbon\Carbon;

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
      ['day_name' => 'Wednesday', 'coach_note' => 'Pump', 'exercises' => [
        ['exercise_name' => 'Bench Press', 'sets' => 4, 'repetitions' => 8, 'weight' => 60, 'rest_seconds' => 90],
        ['exercise_name' => 'Overhead Press', 'sets' => 3, 'repetitions' => 10],
      ]],
      ['day_name' => 'Friday', 'exercises' => [
        ['exercise_name' => 'Deadlift', 'sets' => 3, 'repetitions' => 5],
      ]],
    ];
  }

  protected function tearDown(): void {
    Carbon::setTestNow();
    parent::tearDown();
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

  public function test_coach_must_assign_workout_days_to_weekdays(): void {
    $this->actingAs($this->coach, 'employee')
      ->from('/coach-workspace/C001/workout')
      ->post(route('coachWorkspace.workout.store', ['code_client' => 'C001']), [
        'title' => 'Invalid Day',
        'days' => [
          ['day_name' => 'Push', 'exercises' => [
            ['exercise_name' => 'Bench Press'],
          ]],
        ],
      ])
      ->assertSessionHasErrors('days.0.day_name');

    $this->assertDatabaseMissing('workout_plans', ['title' => 'Invalid Day']);
  }

  public function test_approval_creates_client_coach_media_library_and_existing_media_can_be_reused(): void {
    $library = app(WorkoutMediaLibrary::class);
    $directories = $library->ensureDirectories($this->coach->code, $this->client->code);
    File::deleteDirectory(public_path($directories['root']));
    $legacyDirectory = public_path('uploads/workout-exercises/library-import-' . bin2hex(random_bytes(4)));

    try {
      $request = CoachAssignment::create([
        'code_client' => $this->client->code,
        'code_coach' => $this->coach->code,
        'requested_by_type' => 'client',
        'requested_by_id' => $this->client->getKey(),
        'direction' => CoachRequestDirection::ClientToCoach->value,
        'status' => CoachRequestStatus::Pending->value,
        'requested_at' => now(),
      ]);

      app(CoachService::class)->approve($request, $this->coach->code);
      $this->assertTrue(File::isDirectory(public_path($directories['images'])));
      $this->assertTrue(File::isDirectory(public_path($directories['videos'])));

      $plan = $this->service->createForCoach($this->coach, $this->client, 'Library source', null, [
        ['day_name' => 'Wednesday', 'exercises' => [
          ['exercise_name' => 'Squat', 'image' => UploadedFile::fake()->create('squat.jpg', 10, 'image/jpeg')],
        ]],
      ]);
      $sourceExercise = $plan->days->first()->exercises->first();
      $this->assertStringStartsWith($directories['images'] . '/', $sourceExercise->image_path);
      $this->assertTrue(File::isFile(public_path($sourceExercise->image_path)));

      File::makeDirectory($legacyDirectory, 0755, true, true);
      $legacyPath = str_replace(public_path() . DIRECTORY_SEPARATOR, '', $legacyDirectory)
        . DIRECTORY_SEPARATOR . 'legacy.jpg';
      $legacyPath = str_replace(DIRECTORY_SEPARATOR, '/', $legacyPath);
      File::put(public_path($legacyPath), 'legacy image bytes');
      $legacyPlan = $this->service->createForCoach($this->coach, $this->client, 'Legacy source', null, [
        ['day_name' => 'Monday', 'exercises' => [['exercise_name' => 'Lunge']]],
      ]);
      $legacyExercise = $legacyPlan->days->first()->exercises->first();
      $legacyExercise->image_path = $legacyPath;
      $legacyExercise->save();

      $libraryImages = $library->filesFor($this->coach, $this->client)['images'];
      $savedImage = collect($libraryImages)->firstWhere('path', $sourceExercise->image_path);
      $importedImage = collect($libraryImages)->first(
        fn (array $file) => str_starts_with($file['filename'], 'legacy-'),
      );
      $this->assertNotNull($savedImage);
      $this->assertNotNull($importedImage);
      $this->assertTrue(File::isFile(public_path($importedImage['path'])));

      $reusedPlan = $this->service->createForCoach($this->coach, $this->client, 'Library reuse', null, [
        ['day_name' => 'Friday', 'exercises' => [
          ['exercise_name' => 'Goblet Squat', 'image_library' => $savedImage['filename']],
        ]],
      ]);

      $this->assertSame(
        $sourceExercise->image_path,
        $reusedPlan->days->first()->exercises->first()->image_path,
      );

      $legacyReusePlan = $this->service->createForCoach($this->coach, $this->client, 'Legacy media reuse', null, [
        ['day_name' => 'Tuesday', 'exercises' => [
          ['exercise_name' => 'Step up', 'image_library' => $importedImage['filename']],
        ]],
      ]);
      $legacyReusePath = $legacyReusePlan->days->first()->exercises->first()->image_path;
      $this->assertSame($importedImage['path'], $legacyReusePath);
      $this->assertCount(2, $library->filesFor($this->coach, $this->client)['images']);
    } finally {
      File::deleteDirectory(public_path($directories['root']));
      File::deleteDirectory($legacyDirectory);
    }
  }

  public function test_coach_can_edit_a_workout_as_a_new_version_without_losing_completion_history(): void {
    $library = app(WorkoutMediaLibrary::class);
    $directories = $library->ensureDirectories($this->coach->code, $this->client->code);
    File::deleteDirectory(public_path($directories['root']));

    try {
      $plan = $this->service->createForCoach($this->coach, $this->client, 'Original plan', null, [
        ['day_name' => 'Wednesday', 'exercises' => [
          ['exercise_name' => 'Bench Press', 'sets' => 4, 'repetitions' => 8],
        ]],
      ]);
      $day = $plan->days->first();
      $exercise = $day->exercises->first();
      WorkoutPlanExerciseCompletion::create([
        'workout_plan_exercise_id' => $exercise->id,
        'performed_exercise_name' => 'Bench Press',
        'completion_type' => 'assigned',
        'completed_at' => now(),
      ]);

      $this->actingAs($this->coach, 'employee')
        ->get(route('coachWorkspace.workout.edit', ['code_client' => 'C001', 'plan' => $plan->id]))
        ->assertOk()
        ->assertSee('Bench Press');

      $this->actingAs($this->coach, 'employee')
        ->put(route('coachWorkspace.workout.update', ['code_client' => 'C001', 'plan' => $plan->id]), [
          'title' => 'Revised plan',
          'description' => 'Updated details',
          'status' => 'active',
          'days' => [[
            'id' => $day->id,
            'day_name' => 'Wednesday',
            'exercises' => [[
              'id' => $exercise->id,
              'exercise_name' => 'Incline Press',
              'sets' => 3,
              'repetitions' => 10,
            ]],
          ]],
        ])
        ->assertRedirect(route('coachWorkspace.show', ['code_client' => 'C001']));

      $revision = WorkoutPlan::where('code_client', 'C001')
        ->where('code_coach', 'EMP1')
        ->where('version', 2)
        ->firstOrFail();

      $this->assertSame('archived', $plan->fresh()->status);
      $this->assertSame('Revised plan', $revision->title);
      $this->assertSame('Incline Press', $revision->days->first()->exercises->first()->exercise_name);
      $this->assertDatabaseHas('workout_plan_exercise_completions', [
        'workout_plan_exercise_id' => $exercise->id,
        'performed_exercise_name' => 'Bench Press',
      ]);

    } finally {
      File::deleteDirectory(public_path($directories['root']));
    }
  }

  public function test_pending_plan_exercise_stays_available_until_completed_and_can_only_be_reopened_by_its_coach(): void {
    Carbon::setTestNow(Carbon::create(2026, 9, 2, 10, 0, 0));
    $plan = $this->service->createForCoach($this->coach, $this->client, 'Weekly Plan', null, [
      ['day_name' => 'Wednesday', 'exercises' => [
        ['exercise_name' => 'Bench Press', 'sets' => 4, 'repetitions' => 8],
      ]],
    ]);
    $exercise = $plan->days->first()->exercises->first();

    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'))
      ->assertOk()
      ->assertSee('Bench Press')
      ->assertSee(__('messages.complete-exercise'));

    Carbon::setTestNow(Carbon::create(2026, 9, 3, 10, 0, 0));
    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'))
      ->assertOk()
      ->assertSee('Bench Press')
      ->assertSee(__('messages.complete-exercise'));

    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->post(route('schedule.workout-exercise.complete', ['exercise' => $exercise->id]), [
        'completion_type' => 'assigned',
      ])
      ->assertRedirect(route('schedule'));

    $this->assertTrue($exercise->fresh()->is_locked);
    $this->assertDatabaseHas('workout_plan_exercise_completions', [
      'workout_plan_exercise_id' => $exercise->id,
      'performed_exercise_name' => 'Bench Press',
      'completion_type' => 'assigned',
    ]);

    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'))
      ->assertDontSee('Bench Press');

    Carbon::setTestNow(Carbon::create(2026, 9, 9, 10, 0, 0));
    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'))
      ->assertOk()
      ->assertSee('Bench Press')
      ->assertSee(__('messages.exercise-completed'))
      ->assertDontSee(__('messages.complete-exercise'));

    $this->assertSame('EMP1', $plan->fresh()->code_coach);
    $this->assertTrue(\Illuminate\Support\Facades\Gate::forUser($this->coach)->allows('coach.managePlan', $plan->fresh()));
    $this->actingAs($this->coach, 'employee')
      ->post(route('coachWorkspace.workout-exercise.reopen', [
        'code_client' => 'C001',
        'exercise' => $exercise->id,
      ]))
      ->assertRedirect(route('coachWorkspace.show', ['code_client' => 'C001']));

    $this->assertFalse($exercise->fresh()->is_locked);
    $this->assertSame(1, WorkoutPlanExerciseCompletion::where('workout_plan_exercise_id', $exercise->id)->count());

    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'))
      ->assertSee(__('messages.complete-exercise'));
  }

  public function test_schedule_groups_plan_exercises_under_the_plan_title_without_combining_completion(): void {
    Carbon::setTestNow(Carbon::create(2026, 9, 2, 10, 0, 0));
    $plan = $this->service->createForCoach($this->coach, $this->client, 'Upper Body Plan', null, [
      ['day_name' => 'Wednesday', 'exercises' => [
        ['exercise_name' => 'Bench Press', 'sets' => 4, 'repetitions' => 8],
        ['exercise_name' => 'Incline Press', 'sets' => 3, 'repetitions' => 10],
      ]],
    ]);

    $response = $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'));

    $response->assertOk()->assertSeeInOrder([
      'class="plan-exercise-group__header"',
      'Upper Body Plan',
      'class="plan-exercise-card',
      'Bench Press',
      'class="plan-exercise-card',
      'Incline Press',
    ]);
    $response->assertSee('id="workout-timer-hours"', false)
      ->assertSee('id="workout-timer-minutes"', false)
      ->assertSee('id="workout-timer-seconds"', false)
    ->assertSee('value="00"', false)
      ->assertSee('value="45"', false)
      ->assertSee('id="workout-timer-arc"', false)
      ->assertDontSee('id="workout-timer-start"', false)
      ->assertSee('<section class="workout-timer-panel" id="workout-timer-panel" aria-live="polite">', false)
      ->assertSee('id="exerciseDetailPanel" role="dialog" aria-modal="true"', false)
      ->assertSee('exercise-detail-close', false)
      ->assertSee('data-open-exercise-media', false)
      ->assertDontSee('id="workout-media-modal"', false)
      ->assertDontSee('data-plan-exercise-branches', false)
      ->assertSee('data-start-workout', false);
    $this->assertSame(1, substr_count($response->getContent(), 'class="plan-exercise-group"'));
    $this->assertSame(2, substr_count($response->getContent(), 'name="completion_type" value="assigned"'));
  }

  public function test_ending_a_plan_group_completes_every_pending_exercise_in_that_day(): void {
    Carbon::setTestNow(Carbon::create(2026, 9, 2, 10, 0, 0));
    $plan = $this->service->createForCoach($this->coach, $this->client, 'Group End Plan', null, [
      ['day_name' => 'Wednesday', 'exercises' => [
        ['exercise_name' => 'Bench Press'],
        ['exercise_name' => 'Overhead Press'],
      ]],
    ]);
    $day = $plan->days->first();
    $exercises = $day->exercises;

    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->post(route('schedule.workout-plan-day.complete', ['day' => $day->id]))
      ->assertOk()
      ->assertJson(['completed' => true, 'completed_count' => 2]);

    foreach ($exercises as $exercise) {
      $this->assertTrue($exercise->fresh()->is_locked);
      $this->assertDatabaseHas('workout_plan_exercise_completions', [
        'workout_plan_exercise_id' => $exercise->id,
        'performed_exercise_name' => $exercise->exercise_name,
        'completion_type' => 'assigned',
      ]);
    }
    $this->assertDatabaseHas('workout_plan_days', [
      'id' => $day->id,
      'workout_timer_ends_at' => null,
    ]);
  }

  public function test_expired_plan_group_timer_completes_the_group_when_schedule_is_reopened(): void {
    Carbon::setTestNow(Carbon::create(2026, 9, 2, 10, 0, 0));
    $plan = $this->service->createForCoach($this->coach, $this->client, 'Timed Group Plan', null, [
      ['day_name' => 'Wednesday', 'exercises' => [
        ['exercise_name' => 'Squat'],
        ['exercise_name' => 'Lunge'],
      ]],
    ]);
    $day = $plan->days->first();

    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->post(route('schedule.workout-plan-day.timer.start', ['day' => $day->id]), [
        'duration_seconds' => '60',
      ])
      ->assertOk()
      ->assertJson(['started' => true, 'duration_seconds' => 60]);

    Carbon::setTestNow(Carbon::create(2026, 9, 2, 10, 2, 0));
    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'))
      ->assertOk();

    $this->assertSame(2, WorkoutPlanExerciseCompletion::whereIn(
      'workout_plan_exercise_id',
      $day->exercises->pluck('id'),
    )->count());
    $this->assertDatabaseHas('workout_plan_days', [
      'id' => $day->id,
      'workout_timer_ends_at' => null,
    ]);
  }

  public function test_substitute_completion_records_the_exercise_actually_performed(): void {
    Carbon::setTestNow(Carbon::create(2026, 9, 2, 10, 0, 0));
    $plan = $this->service->createForCoach($this->coach, $this->client, 'Weekly Plan', null, [
      ['day_name' => 'Wednesday', 'exercises' => [
        ['exercise_name' => 'Bench Press'],
      ]],
    ]);
    $exercise = $plan->days->first()->exercises->first();

    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->post(route('schedule.workout-exercise.complete', ['exercise' => $exercise->id]), [
        'completion_type' => 'substituted',
        'performed_exercise_name' => 'Incline Dumbbell Press',
      ])
      ->assertRedirect(route('schedule'));

    $this->assertTrue($exercise->fresh()->is_locked);
    $this->assertDatabaseHas('workout_plan_exercise_completions', [
      'workout_plan_exercise_id' => $exercise->id,
      'performed_exercise_name' => 'Incline Dumbbell Press',
      'completion_type' => 'substituted',
    ]);

    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'))
      ->assertSee('Incline Dumbbell Press')
      ->assertSee(__('messages.exercise-completed'))
      ->assertDontSee(__('messages.complete-exercise'));

    $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace.show', ['code_client' => 'C001']))
      ->assertOk()
      ->assertSee('Incline Dumbbell Press')
      ->assertSee(__('messages.allow-exercise-again'));
  }

  public function test_completed_plan_exercise_unlocks_automatically_after_seven_days(): void {
    Carbon::setTestNow(Carbon::create(2026, 9, 2, 10, 0, 0));
    $plan = $this->service->createForCoach($this->coach, $this->client, 'Weekly Plan', null, [
      ['day_name' => 'Wednesday', 'exercises' => [
        ['exercise_name' => 'Bench Press'],
      ]],
    ]);
    $exercise = $plan->days->first()->exercises->first();

    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->post(route('schedule.workout-exercise.complete', ['exercise' => $exercise->id]), [
        'completion_type' => 'assigned',
      ])
      ->assertRedirect(route('schedule'));
    $this->assertTrue($exercise->fresh()->is_locked);

    Carbon::setTestNow(Carbon::create(2026, 9, 9, 9, 59, 0));
    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'))
      ->assertSee(__('messages.exercise-completed'))
      ->assertDontSee(__('messages.complete-exercise'));
    $this->assertTrue($exercise->fresh()->is_locked);

    Carbon::setTestNow(Carbon::create(2026, 9, 9, 10, 0, 0));
    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'))
      ->assertSee(__('messages.complete-exercise'));

    $this->assertFalse($exercise->fresh()->is_locked);
    $this->assertNull($exercise->fresh()->locked_until);
    $this->assertDatabaseHas('notifications', [
      'code_client' => 'C001',
      'type' => 'workout_plan_reminder',
      'reference_id' => $exercise->id,
    ]);

    $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace.show', ['code_client' => 'C001']))
      ->assertOk()
      ->assertSee(__('messages.last-completion'))
      ->assertDontSee(__('messages.allow-exercise-again'));
  }

  public function test_plan_exercise_reminder_repeats_weekly_and_pending_exercise_remains_available(): void {
    Carbon::setTestNow(Carbon::create(2026, 9, 2, 10, 0, 0));
    $plan = $this->service->createForCoach($this->coach, $this->client, 'Weekly Plan', null, [
      ['day_name' => 'Wednesday', 'exercises' => [
        ['exercise_name' => 'Bench Press'],
      ]],
    ]);
    $exercise = $plan->days->first()->exercises->first();

    Artisan::call('teamgym:create-workout-plan-reminders');
    $reminder = Notification::where('code_client', 'C001')
      ->where('type', 'workout_plan_reminder')
      ->where('reference_id', $exercise->id)
      ->firstOrFail();
    $reminder->markAsRead();

    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'))
      ->assertOk()
      ->assertSee('Bench Press');

    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'))
      ->assertOk();

    $this->assertSame(1, Notification::where('code_client', 'C001')
      ->where('type', 'workout_plan_reminder')
      ->where('reference_id', $exercise->id)
      ->count());

    Carbon::setTestNow(Carbon::create(2026, 9, 9, 10, 0, 0));
    Artisan::call('teamgym:create-workout-plan-reminders');
    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'))
      ->assertOk()
      ->assertSee('Bench Press');

    $this->assertSame(1, Notification::where('code_client', 'C001')
      ->where('type', 'workout_plan_reminder')
      ->where('reference_id', $exercise->id)
      ->count());
    $this->assertSame(1, Notification::where('code_client', 'C001')
      ->where('type', 'workout_plan_reminder')
      ->where('reference_id', $exercise->id)
      ->whereDate('created_at', '2026-09-09')
      ->count());
    $this->assertNull($reminder->fresh()->read_at);

    Carbon::setTestNow(Carbon::create(2026, 9, 10, 10, 0, 0));
    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->get(route('schedule'))
      ->assertOk()
      ->assertSee('Bench Press');
    $this->assertNotNull($reminder->fresh());
    $this->assertSame('2026-09-09', $reminder->fresh()->created_at->toDateString());
  }

  public function test_plan_exercise_cannot_be_completed_by_another_client_or_before_its_first_scheduled_day(): void {
    Carbon::setTestNow(Carbon::create(2026, 9, 3, 10, 0, 0));
    $plan = $this->service->createForCoach($this->coach, $this->client, 'Weekly Plan', null, [
      ['day_name' => 'Wednesday', 'exercises' => [
        ['exercise_name' => 'Bench Press'],
      ]],
    ]);
    $exercise = $plan->days->first()->exercises->first();
    $otherClient = $this->makeClient('C002');

    $this->withCookie('login_client', 'C001')
      ->actingAs($otherClient, 'client')
      ->post(route('schedule.workout-exercise.complete', ['exercise' => $exercise->id]), [
        'completion_type' => 'assigned',
      ])
      ->assertNotFound();

    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->post(route('schedule.workout-exercise.complete', ['exercise' => $exercise->id]), [
        'completion_type' => 'assigned',
      ])
      ->assertNotFound();

    $this->assertFalse($exercise->fresh()->is_locked);
    $this->assertDatabaseCount('workout_plan_exercise_completions', 0);
  }

  public function test_only_the_plan_coach_can_reopen_a_completed_exercise(): void {
    Carbon::setTestNow(Carbon::create(2026, 9, 2, 10, 0, 0));
    $plan = $this->service->createForCoach($this->coach, $this->client, 'Weekly Plan', null, [
      ['day_name' => 'Wednesday', 'exercises' => [
        ['exercise_name' => 'Bench Press'],
      ]],
    ]);
    $exercise = $plan->days->first()->exercises->first();

    $this->withCookie('login_client', 'C001')
      ->actingAs($this->client, 'client')
      ->post(route('schedule.workout-exercise.complete', ['exercise' => $exercise->id]), [
        'completion_type' => 'assigned',
      ])
      ->assertRedirect(route('schedule'));

    $this->actingAs($this->otherCoach, 'employee')
      ->post(route('coachWorkspace.workout-exercise.reopen', [
        'code_client' => 'C001',
        'exercise' => $exercise->id,
      ]));

    $this->assertTrue($exercise->fresh()->is_locked);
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