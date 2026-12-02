<?php

namespace App\Models\Coach;

use Illuminate\Database\Eloquent\Model;

class DietPlanItem extends Model {
  protected $fillable = [
    'diet_plan_meal_id', 'food_name', 'quantity', 'unit', 'calories',
    'protein', 'carbs', 'fats', 'coach_note', 'position',
  ];
  protected $casts = [
    'quantity' => 'float',
    'calories' => 'float',
    'protein' => 'float',
    'carbs' => 'float',
    'fats' => 'float',
  ];

  public function meal() {
    return $this->belongsTo(DietPlanMeal::class, 'diet_plan_meal_id', 'id');
  }
}