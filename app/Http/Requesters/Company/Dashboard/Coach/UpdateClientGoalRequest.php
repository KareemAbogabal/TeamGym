<?php

namespace App\Http\Requesters\Company\Dashboard\Coach;

use Illuminate\Foundation\Http\FormRequest;

class UpdateClientGoalRequest extends FormRequest {
  public function authorize(): bool {
    return true;
  }
  public function rules(): array {
    return [
      'current_value' => ['nullable', 'numeric'],
      'status' => ['nullable', 'string', 'in:active,completed,abandoned,pending'],
      'target_date' => ['nullable', 'date'],
    ];
  }
}