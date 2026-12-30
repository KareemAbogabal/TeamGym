<?php

namespace App\Http\Requesters\Company\Dashboard\Coach;

use Illuminate\Foundation\Http\FormRequest;

class UpdateCoachProfileRequest extends FormRequest {
  public function authorize(): bool {
    return true;
  }
  public function rules(): array {
    return [
      'code_coach' => ['required', 'string', 'exists:employees,code'],
      'specialization' => ['nullable', 'string', 'max:100'],
      'max_active_clients' => ['required', 'integer', 'min:1', 'max:1000'],
      'availability' => ['nullable', 'string', 'in:available,busy,on_leave'],
      'is_active' => ['nullable', 'in:on,1,true,false,0'],
    ];
  }
}
