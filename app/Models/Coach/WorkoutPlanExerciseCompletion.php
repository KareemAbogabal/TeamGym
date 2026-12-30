<?php

namespace App\Models\Coach;

use Illuminate\Database\Eloquent\Model;

class WorkoutPlanExerciseCompletion extends Model {
  protected $fillable = [
    'workout_plan_exercise_id',
    'performed_exercise_name',
    'completion_type',
    'completed_at',
  ];

  protected $casts = [
    'completed_at' => 'datetime',
  ];

  public function exercise() {
    return $this->belongsTo(WorkoutPlanExercise::class, 'workout_plan_exercise_id', 'id');
  }
}
