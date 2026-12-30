<?php

namespace App\Models\Coach;

use Illuminate\Database\Eloquent\Model;

class DietPlanMeal extends Model {
  protected $fillable = ['diet_plan_id', 'meal_name', 'coach_note', 'position'];

  public function plan() {
    return $this->belongsTo(DietPlan::class, 'diet_plan_id', 'id');
  }
  public function items() {
    return $this->hasMany(DietPlanItem::class, 'diet_plan_meal_id', 'id')->orderBy('position');
  }
}