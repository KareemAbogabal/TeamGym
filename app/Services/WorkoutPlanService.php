<?php

namespace App\Services;

use Illuminate\Support\Facades\DB;
use Illuminate\Http\UploadedFile;
use App\Models\Coach\WorkoutPlan;
use App\Models\Coach\WorkoutPlanDay;
use App\Models\Coach\WorkoutPlanExercise;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Enums\WorkoutPlanStatus;
use Carbon\Carbon;

/**
 * Authoring and lifecycle management for client workout plans.
 *
 * All plan authoring is tied to an explicit coach (code_coach) so history and
 * ownership stay unambiguous. Status transitions are centralized.
 */
class WorkoutPlanService {
  public function __construct(private WorkoutMediaLibrary $mediaLibrary) {
  }

  public function createForCoach(
    Employee $coach,
    Client $client,
    string $title,
    ?string $description = null,
    array $days = [],   // [ ['day_name'=>..., 'coach_note'=>..., 'exercises'=>[ ['exercise_name'=>..., 'sets'=>.., 'image'=>UploadedFile|null, 'video'=>UploadedFile|null, ...] ]] ]
    string $status = 'active',
    int $version = 1,
  ): WorkoutPlan {
    return $this->persistPlan($coach, $client, $title, $description, $days, $status, $version, false);
  }

  public function reviseForCoach(
    Employee $coach,
    Client $client,
    WorkoutPlan $plan,
    string $title,
    ?string $description = null,
    array $days = [],
    string $status = 'active',
  ): WorkoutPlan {
    if (
      (string) $plan->code_client !== (string) $client->code
      || (string) $plan->code_coach !== (string) $coach->code
    ) {
      throw new \InvalidArgumentException('The workout plan does not belong to this coach and client.');
    }

    $plan->loadMissing('days.exercises');
    $existingDays = $plan->days->keyBy('id');

    foreach ($days as $dayIndex => $day) {
      $existingDay = !empty($day['id']) ? $existingDays->get((int) $day['id']) : null;
      if (!empty($day['id']) && (!$existingDay || (int) $existingDay->workout_plan_id !== (int) $plan->id)) {
        throw new \InvalidArgumentException('The workout day is not part of this plan.');
      }

      $existingExercises = $existingDay?->exercises->keyBy('id') ?? collect();
      foreach ($day['exercises'] ?? [] as $exerciseIndex => $exercise) {
        $existingExercise = !empty($exercise['id']) ? $existingExercises->get((int) $exercise['id']) : null;
        if (!empty($exercise['id']) && !$existingExercise) {
          throw new \InvalidArgumentException('The workout exercise is not part of this plan day.');
        }

        foreach (['image', 'video'] as $mediaType) {
          $libraryField = $mediaType . '_library';
          $removeField = 'remove_' . $mediaType;
          $hasReplacement = !empty($exercise[$mediaType])
            || !empty($exercise[$libraryField])
            || !empty($exercise[$removeField]);

          if (!$hasReplacement) {
            $days[$dayIndex]['exercises'][$exerciseIndex]['_resolved_' . $mediaType . '_path'] =
              $existingExercise?->{$mediaType . '_path'};
          }
        }

      }
    }

    return DB::transaction(function () use ($coach, $client, $plan, $title, $description, $days, $status) {
      $revision = $this->persistPlan(
        $coach,
        $client,
        $title,
        $description,
        $days,
        $status,
        (int) $plan->version + 1,
        true,
      );

      $plan->status = WorkoutPlanStatus::Archived->value;
      $plan->save();

      return $revision;
    });
  }

  private function persistPlan(
    Employee $coach,
    Client $client,
    string $title,
    ?string $description,
    array $days,
    string $status,
    int $version,
    bool $allowResolvedMediaPaths,
  ): WorkoutPlan {
    return DB::transaction(function () use (
      $coach, $client, $title, $description, $days, $status, $version, $allowResolvedMediaPaths
    ) {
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
          $imagePath = $this->exerciseMediaPath(
            $coach,
            $client,
            $exercise,
            'image',
            'images',
            $allowResolvedMediaPaths,
          );
          $videoPath = $this->exerciseMediaPath(
            $coach,
            $client,
            $exercise,
            'video',
            'videos',
            $allowResolvedMediaPaths,
          );
          WorkoutPlanExercise::create([
            'workout_plan_day_id' => $dayModel->id,
            'exercise_name' => $exercise['exercise_name'] ?? 'Exercise',
            'sets' => $exercise['sets'] ?? null,
            'repetitions' => $exercise['repetitions'] ?? null,
            'weight' => $exercise['weight'] ?? null,
            'rest_seconds' => $exercise['rest_seconds'] ?? null,
            'duration_minutes' => $exercise['duration_minutes'] ?? null,
            'coach_note' => $exercise['coach_note'] ?? null,
            'position' => $exercisePosition,
            'image_path' => $imagePath,
            'video_path' => $videoPath,
          ]);
          $exercisePosition++;
        }
        $position++;
      }

      return $plan->load('days.exercises');
    });
  }

  private function exerciseMediaPath(
    Employee $coach,
    Client $client,
    array $exercise,
    string $field,
    string $type,
    bool $allowResolvedMediaPaths,
  ): ?string {
    if (!empty($exercise[$field])) {
      return $this->mediaLibrary->storeUpload(
        $exercise[$field],
        $coach->code,
        $client->code,
        $type,
      );
    }

    $selected = $this->mediaLibrary->resolveSelection(
      $exercise[$field . '_library'] ?? null,
      $coach->code,
      $client->code,
      $type,
    );
    if ($selected !== null) {
      return $selected;
    }

    $removeField = 'remove_' . $field;
    if (!empty($exercise[$removeField])) {
      return null;
    }

    return $allowResolvedMediaPaths
      ? ($exercise['_resolved_' . $field . '_path'] ?? null)
      : null;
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
    WorkoutPlanExercise::unlockExpiredAt(Carbon::now('Africa/Cairo'));
    $q = WorkoutPlan::where('code_client', $client->code);
    if ($codeCoach) {
      $q->where('code_coach', $codeCoach);
    }
    return $q->with(['days.exercises.latestCompletion', 'coach'])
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