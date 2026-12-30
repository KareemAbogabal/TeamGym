<?php

namespace App\Http\Requesters\Company\Dashboard\Coach;

use Illuminate\Foundation\Http\FormRequest;

class StoreCoachNoteRequest extends FormRequest {
  public function authorize(): bool {
    return true;
  }
  public function rules(): array {
    return [
      'note' => ['required', 'string', 'max:5000'],
      'visibility' => ['nullable', 'string', 'in:private,public'],
    ];
  }
}