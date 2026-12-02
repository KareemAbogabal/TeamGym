<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Back\Supplement;
use App\Models\Back\System;

class Notification extends Model {
  protected $fillable = [
    'code', 'code_client', 'code_employee', 'code_supplements', 'code_systems',
    'icon', 'name', 'type', 'description', 'amount', 'residual',
    'read_at', 'action_url', 'reference_type', 'reference_id',
  ];
  protected $casts = [
    'read_at' => 'datetime',
  ];

  public function client() {
    return $this->belongsTo(Client::class, 'code_client', 'code');
  }
  public function employee() {
    return $this->belongsTo(Employee::class, 'code_employee', 'code');
  }
  public function supplement() {
    return $this->belongsTo(Supplement::class, 'code_supplements', 'code');
  }
  public function system() {
    return $this->belongsTo(System::class, 'code_systems', 'code');
  }
  public function reference() {
    return $this->morphTo('reference', 'reference_type', 'reference_id');
  }

  public function isRead(): bool {
    return $this->read_at !== null;
  }
  public function markAsRead(): void {
    if (!$this->isRead()) {
      $this->read_at = now();
      $this->save();
    }
  }
  public function scopeUnread($q) {
    return $q->whereNull('read_at');
  }
  public function scopeRead($q) {
    return $q->whereNotNull('read_at');
  }
}
