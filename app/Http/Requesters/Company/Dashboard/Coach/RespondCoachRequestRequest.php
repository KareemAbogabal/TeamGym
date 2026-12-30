<?php

namespace App\Http\Requesters\Company\Dashboard\Coach;

use Illuminate\Foundation\Http\FormRequest;

class RespondCoachRequestRequest extends FormRequest {
  public function authorize(): bool {
    return true;
  }
  public function rules(): array {
    return [
      'assignment_id' => ['required', 'integer', 'exists:coach_assignments,id'],
      'action' => ['required', 'string', 'in:accept,reject'],
      'note' => ['nullable', 'string', 'max:2000'],
    ];
  }
}