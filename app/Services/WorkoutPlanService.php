<?php

namespace App\Services;

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\File;
use Illuminate\Http\UploadedFile;
use App\Models\Coach\WorkoutPlan;
use App\Models\Coach\WorkoutPlanDay;
use App\Models\Coach\WorkoutPlanExercise;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Enums\WorkoutPlanStatus;

/**
 * Authoring and lifecycle management for client workout plans.
 *
 * All plan authoring is tied to an explicit coach (code_coach) so history and
 * ownership stay unambiguous. Status transitions are centralized.
 */
class WorkoutPlanService {
  public function createForCoach(
    Employee $coach,
    Client $client,
    string $title,
    ?string $description = null,
    array $days = [],   // [ ['day_name'=>..., 'coach_note'=>..., 'exercises'=>[ ['exercise_name'=>..., 'sets'=>.., 'image'=>UploadedFile|null, 'video'=>UploadedFile|null, ...] ]] ]
    string $status = 'active',
    int $version = 1,
  ): WorkoutPlan {
    return DB::transaction(function () use ($coach, $client, $title, $description, $days, $status, $version) {
      $plan = WorkoutPlan::create([
        'code_client' => $client->code,
        'code_coach' => $coach->code,
        'title' => $title,
        'description' => $description,
        'version' => $version,
        'status' => $this->validStatus($status),
        'created_by' => $coach->code,
      ]);

      $position = 0;
      foreach ($days as $day) {
        $day['position'] = $position;
        $day['workout_plan_id'] = $plan->id;
        $dayModel = WorkoutPlanDay::create([
          'workout_plan_id' => $plan->id,
          'day_name' => $day['day_name'] ?? 'Day ' . ($position + 1),
          'coach_note' => $day['coach_note'] ?? null,
          'position' => $position,
        ]);

        $exercisePosition = 0;
        foreach ($day['exercises'] ?? [] as $exercise) {
          $exerciseModel = WorkoutPlanExercise::create([
            'workout_plan_day_id' => $dayModel->id,
            'exercise_name' => $exercise['exercise_name'] ?? 'Exercise',
            'sets' => $exercise['sets'] ?? null,
            'repetitions' => $exercise['repetitions'] ?? null,
            'weight' => $exercise['weight'] ?? null,
            'rest_seconds' => $exercise['rest_seconds'] ?? null,
            'duration_minutes' => $exercise['duration_minutes'] ?? null,
            'coach_note' => $exercise['coach_note'] ?? null,
            'position' => $exercisePosition,
          ]);

          if (!empty($exercise['image'])) {
            $exerciseModel->image_path = $this->storeExerciseMedia(
              $exercise['image'], $plan->id, $dayModel->id, $exerciseModel->id, 'images',
            );
          }
          if (!empty($exercise['video'])) {
            $exerciseModel->video_path = $this->storeExerciseMedia(
              $exercise['video'], $plan->id, $dayModel->id, $exerciseModel->id, 'video',
            );
          }
          $exerciseModel->save();
          $exercisePosition++;
        }
        $position++;
      }

      return $plan->load('days.exercises');
    });
  }

  /**
   * Persist a coach exercise file under public/uploads/workout-exercises.
   * Returns the web-accessible relative path or null when nothing was stored.
   */
  protected function storeExerciseMedia(UploadedFile $file, int $planId, int $dayId, int $exerciseId, string $type): ?string {
    if (!$file->isValid()) {
      return null;
    }
    $ext = strtolower($file->getClientOriginalExtension());
    if (in_array($ext, ['php', 'phtml', 'phar'], true)) {
      throw new \RuntimeException('Invalid file type.');
    }
    $dir = public_path("uploads/workout-exercises/{$planId}/{$dayId}/{$exerciseId}/{$type}");
    if (!File::exists($dir)) {
      File::makeDirectory($dir, 0755, true, true);
    }
    $name = time() . '_' . bin2hex(random_bytes(6)) . '.' . ($ext ?: 'bin');
    $file->move($dir, $name);
    return "uploads/workout-exercises/{$planId}/{$dayId}/{$exerciseId}/{$type}/{$name}";
  }

  public function changeStatus(WorkoutPlan $plan, string $status): WorkoutPlan {
    $plan->status = $this->validStatus($status);
    $plan->save();
    return $plan;
  }

  public function activeForClient(Client $client): ?WorkoutPlan {
    return WorkoutPlan::where('code_client', $client->code)
      ->where('status', WorkoutPlanStatus::Active->value)
      ->latest('updated_at')
      ->with(['days.exercises', 'coach'])
      ->first();
  }

  public function listForClient(Client $client, ?string $codeCoach = null) {
    $q = WorkoutPlan::where('code_client', $client->code);
    if ($codeCoach) {
      $q->where('code_coach', $codeCoach);
    }
    return $q->with(['days.exercises', 'coach'])
      ->latest('created_at')
      ->get();
  }

  protected function validStatus(string $status): string {
    $status = trim(strtolower($status));
    if (!in_array($status, WorkoutPlanStatus::values(), true)) {
      throw new \InvalidArgumentException("Invalid workout plan status: {$status}.");
    }
    return $status;
  }
}