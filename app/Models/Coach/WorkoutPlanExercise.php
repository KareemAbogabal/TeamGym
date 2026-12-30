<?php

namespace App\Models\Coach;

use Illuminate\Database\Eloquent\Model;
use Carbon\Carbon;

class WorkoutPlanExercise extends Model {
  protected $fillable = [
    'workout_plan_day_id', 'exercise_name', 'sets', 'repetitions', 'weight',
    'rest_seconds', 'duration_minutes', 'coach_note', 'image_path', 'video_path', 'position',
  ];
  protected $casts = [
    'sets' => 'integer',
    'repetitions' => 'integer',
    'weight' => 'float',
    'rest_seconds' => 'integer',
    'duration_minutes' => 'integer',
    'position' => 'integer',
    'is_locked' => 'boolean',
    'locked_until' => 'datetime',
  ];

  public function isLockedAt(?Carbon $now = null): bool {
    if (!$this->is_locked) {
      return false;
    }

    return !$this->locked_until || $this->locked_until->greaterThan($now ?? Carbon::now('Africa/Cairo'));
  }

  public static function unlockExpiredAt(Carbon $now): int {
    $nowUtc = $now->copy()->setTimezone('UTC');
    return static::where('is_locked', true)
      ->whereNotNull('locked_until')
      ->where('locked_until', '<=', $nowUtc)
      ->update([
        'is_locked' => false,
        'locked_until' => null,
        'updated_at' => $nowUtc,
      ]);
  }

  public function day() {
    return $this->belongsTo(WorkoutPlanDay::class, 'workout_plan_day_id', 'id');
  }

  public function completions() {
    return $this->hasMany(WorkoutPlanExerciseCompletion::class, 'workout_plan_exercise_id', 'id')
      ->latest('completed_at');
  }

  public function latestCompletion() {
    return $this->hasOne(WorkoutPlanExerciseCompletion::class, 'workout_plan_exercise_id', 'id')
      ->latestOfMany('completed_at');
  }

}
