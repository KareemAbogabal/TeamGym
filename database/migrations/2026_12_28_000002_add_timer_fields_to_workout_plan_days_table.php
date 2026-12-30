<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
  public function up(): void {
    Schema::table('workout_plan_days', function (Blueprint $table) {
      $table->timestamp('workout_timer_started_at')->nullable();
      $table->timestamp('workout_timer_ends_at')->nullable();
      $table->unsignedInteger('workout_timer_duration_seconds')->nullable();
    });
  }

  public function down(): void {
    Schema::table('workout_plan_days', function (Blueprint $table) {
      $table->dropColumn([
        'workout_timer_started_at',
        'workout_timer_ends_at',
        'workout_timer_duration_seconds',
      ]);
    });
  }
};
