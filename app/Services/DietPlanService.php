<?php

namespace App\Services;

use Illuminate\Support\Facades\DB;
use App\Models\Coach\DietPlan;
use App\Models\Coach\DietPlanMeal;
use App\Models\Coach\DietPlanItem;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Enums\DietPlanStatus;

/**
 * Authoring and lifecycle management for client diet plans.
 *
 * Each plan belongs to an explicit coach. Meals and items are stored as a
 * nested structure (plan -> meals -> items) in a single transaction.
 */
class DietPlanService {
  public function createForCoach(
    Employee $coach,
    Client $client,
    string $title,
    ?string $description = null,
    ?float $targetCalories = null,
    ?float $targetProtein = null,
    ?float $targetCarbs = null,
    ?float $targetFats = null,
    array $meals = [],  // [ ['meal_name'=>..., 'coach_note'=>..., 'items'=>[ ['food_name'=>..., ...] ]] ]
    string $status = 'active',
    int $version = 1,
  ): DietPlan {
    return DB::transaction(function () use ($coach, $client, $title, $description, $targetCalories, $targetProtein, $targetCarbs, $targetFats, $meals, $status, $version) {
      $plan = DietPlan::create([
        'code_client' => $client->code,
        'code_coach' => $coach->code,
        'title' => $title,
        'description' => $description,
        'target_calories' => $targetCalories,
        'target_protein' => $targetProtein,
        'target_carbs' => $targetCarbs,
        'target_fats' => $targetFats,
        'version' => $version,
        'status' => $this->validStatus($status),
        'created_by' => $coach->code,
      ]);

      $position = 0;
      foreach ($meals as $meal) {
        $mealModel = DietPlanMeal::create([
          'diet_plan_id' => $plan->id,
          'meal_name' => $meal['meal_name'] ?? 'Meal ' . ($position + 1),
          'coach_note' => $meal['coach_note'] ?? null,
          'position' => $position,
        ]);

        $itemPosition = 0;
        foreach ($meal['items'] ?? [] as $item) {
          DietPlanItem::create([
            'diet_plan_meal_id' => $mealModel->id,
            'food_name' => $item['food_name'] ?? 'Food',
            'quantity' => $item['quantity'] ?? null,
            'unit' => $item['unit'] ?? null,
            'calories' => $item['calories'] ?? null,
            'protein' => $item['protein'] ?? null,
            'carbs' => $item['carbs'] ?? null,
            'fats' => $item['fats'] ?? null,
            'coach_note' => $item['coach_note'] ?? null,
            'position' => $itemPosition,
          ]);
          $itemPosition++;
        }
        $position++;
      }

      return $plan->load('meals.items');
    });
  }

  public function changeStatus(DietPlan $plan, string $status): DietPlan {
    $plan->status = $this->validStatus($status);
    $plan->save();
    return $plan;
  }

  public function activeForClient(Client $client): ?DietPlan {
    return DietPlan::where('code_client', $client->code)
      ->where('status', DietPlanStatus::Active->value)
      ->latest('updated_at')
      ->with(['meals.items', 'coach'])
      ->first();
  }

  public function listForClient(Client $client, ?string $codeCoach = null) {
    $q = DietPlan::where('code_client', $client->code);
    if ($codeCoach) {
      $q->where('code_coach', $codeCoach);
    }
    return $q->with(['meals.items', 'coach'])
      ->latest('created_at')
      ->get();
  }

  protected function validStatus(string $status): string {
    $status = trim(strtolower($status));
    if (!in_array($status, DietPlanStatus::values(), true)) {
      throw new \InvalidArgumentException("Invalid diet plan status: {$status}.");
    }
    return $status;
  }
}