<?php

namespace App\Models\Back;

use Illuminate\Database\Eloquent\Model;
use App\Models\Back\Employee;

class SettingCompany extends Model {
  public static function current(): self {
    return static::find(1) ?? new static();
  }
  public function employee() {
    return $this->belongsTo(Employee::class, 'code_employee', 'code');
  }
}
