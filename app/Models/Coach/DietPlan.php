<?php

namespace App\Models\Coach;

use Illuminate\Database\Eloquent\Model;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Enums\DietPlanStatus;

class DietPlan extends Model {
  protected $fillable = [
    'code_client', 'code_coach', 'title', 'description',
    'target_calories', 'target_protein', 'target_carbs', 'target_fats',
    'version', 'status', 'created_by',
  ];
  protected $casts = [
    'version' => 'integer',
    'target_calories' => 'float',
    'target_protein' => 'float',
    'target_carbs' => 'float',
    'target_fats' => 'float',
  ];

  public function client() {
    return $this->belongsTo(Client::class, 'code_client', 'code');
  }
  public function coach() {
    return $this->belongsTo(Employee::class, 'code_coach', 'code');
  }
  public function meals() {
    return $this->hasMany(DietPlanMeal::class, 'diet_plan_id', 'id')->orderBy('position');
  }
  public function scopeActive($q) {
    return $q->where('status', DietPlanStatus::Active->value);
  }
  public function scopeStatus($q, $status) {
    return $q->where('status', $status);
  }
}