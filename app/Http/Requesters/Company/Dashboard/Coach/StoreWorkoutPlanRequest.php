<?php

namespace App\Http\Requesters\Company\Dashboard\Coach;

use Illuminate\Foundation\Http\FormRequest;
use App\Enums\WorkoutPlanStatus;

class StoreWorkoutPlanRequest extends FormRequest {
  public function authorize(): bool {
    return true;
  }
  public function rules(): array {
    return [
      'title' => ['required', 'string', 'max:255'],
      'description' => ['nullable', 'string', 'max:5000'],
      'status' => ['nullable', 'string', 'in:' . implode(',', WorkoutPlanStatus::values())],
      'days' => ['nullable', 'array'],
      'days.*.id' => ['nullable', 'integer'],
      'days.*.day_name' => ['required_with:days.*.exercises', 'string', 'in:Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday'],
      'days.*.coach_note' => ['nullable', 'string', 'max:2000'],
      'days.*.exercises' => ['nullable', 'array'],
      'days.*.exercises.*.id' => ['nullable', 'integer'],
      'days.*.exercises.*.exercise_name' => ['required_with:days.*.exercises', 'string', 'max:255'],
      'days.*.exercises.*.sets' => ['nullable', 'integer', 'min:0', 'max:100'],
      'days.*.exercises.*.repetitions' => ['nullable', 'integer', 'min:0', 'max:1000'],
      'days.*.exercises.*.weight' => ['nullable', 'numeric', 'min:0'],
      'days.*.exercises.*.rest_seconds' => ['nullable', 'integer', 'min:0', 'max:3600'],
      'days.*.exercises.*.duration_minutes' => ['nullable', 'integer', 'min:0', 'max:600'],
      'days.*.exercises.*.coach_note' => ['nullable', 'string', 'max:2000'],
      'days.*.exercises.*.image' => ['nullable', 'file', 'image', 'mimes:png,jpg,jpeg,webp', 'max:5120'],
      'days.*.exercises.*.video' => ['nullable', 'file', 'mimes:mp4,webm,mov,avi,ogg', 'max:20480'],
      'days.*.exercises.*.image_library' => ['nullable', 'string', 'max:255'],
      'days.*.exercises.*.video_library' => ['nullable', 'string', 'max:255'],
      'days.*.exercises.*.remove_image' => ['nullable', 'boolean'],
      'days.*.exercises.*.remove_video' => ['nullable', 'boolean'],
    ];
  }
}