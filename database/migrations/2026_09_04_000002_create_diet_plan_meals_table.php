<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
  public function up(): void {
    Schema::create('diet_plan_meals', function (Blueprint $table) {
      $table->id();
      $table->unsignedBigInteger('diet_plan_id');
      $table->string('meal_name');
      $table->text('coach_note')->nullable();
      $table->integer('position')->default(0);
      $table->timestamps();

      $table->foreign('diet_plan_id')->references('id')->on('diet_plans')->onDelete('cascade');

      $table->index('diet_plan_id');
    });
  }

  public function down(): void {
    Schema::dropIfExists('diet_plan_meals');
  }
};