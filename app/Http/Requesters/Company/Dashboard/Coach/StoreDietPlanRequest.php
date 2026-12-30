<?php

namespace App\Http\Requesters\Company\Dashboard\Coach;

use Illuminate\Foundation\Http\FormRequest;
use App\Enums\DietPlanStatus;

class StoreDietPlanRequest extends FormRequest {
  public function authorize(): bool {
    return true;
  }
  public function rules(): array {
    return [
      'title' => ['required', 'string', 'max:255'],
      'description' => ['nullable', 'string', 'max:5000'],
      'target_calories' => ['nullable', 'numeric', 'min:0'],
      'target_protein' => ['nullable', 'numeric', 'min:0'],
      'target_carbs' => ['nullable', 'numeric', 'min:0'],
      'target_fats' => ['nullable', 'numeric', 'min:0'],
      'status' => ['nullable', 'string', 'in:' . implode(',', DietPlanStatus::values())],
      'meals' => ['nullable', 'array'],
      'meals.*.meal_name' => ['nullable', 'string', 'max:255'],
      'meals.*.coach_note' => ['nullable', 'string', 'max:2000'],
      'meals.*.items' => ['nullable', 'array'],
      'meals.*.items.*.food_name' => ['required_with:meals.*.items', 'string', 'max:255'],
      'meals.*.items.*.quantity' => ['nullable', 'numeric', 'min:0'],
      'meals.*.items.*.unit' => ['nullable', 'string', 'max:50'],
      'meals.*.items.*.calories' => ['nullable', 'numeric', 'min:0'],
      'meals.*.items.*.protein' => ['nullable', 'numeric', 'min:0'],
      'meals.*.items.*.carbs' => ['nullable', 'numeric', 'min:0'],
      'meals.*.items.*.fats' => ['nullable', 'numeric', 'min:0'],
      'meals.*.items.*.coach_note' => ['nullable', 'string', 'max:2000'],
    ];
  }
}