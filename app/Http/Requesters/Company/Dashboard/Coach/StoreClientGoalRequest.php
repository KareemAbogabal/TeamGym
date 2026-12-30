<?php

namespace App\Http\Requesters\Company\Dashboard\Coach;

use Illuminate\Foundation\Http\FormRequest;

class StoreClientGoalRequest extends FormRequest {
  public function authorize(): bool {
    return true;
  }
  public function rules(): array {
    return [
      'title' => ['required', 'string', 'max:255'],
      'description' => ['nullable', 'string', 'max:5000'],
      'target_value' => ['nullable', 'numeric'],
      'unit' => ['nullable', 'string', 'max:50'],
      'start_date' => ['nullable', 'date'],
      'target_date' => ['nullable', 'date', 'after_or_equal:start_date'],
      'status' => ['nullable', 'string', 'in:active,completed,abandoned,pending'],
    ];
  }
}