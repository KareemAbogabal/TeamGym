<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
  public function up(): void {
    Schema::create('diet_plan_items', function (Blueprint $table) {
      $table->id();
      $table->unsignedBigInteger('diet_plan_meal_id');
      $table->string('food_name');
      $table->decimal('quantity', 12, 2)->nullable();
      $table->string('unit')->nullable();
      $table->decimal('calories', 12, 2)->nullable();
      $table->decimal('protein', 12, 2)->nullable();
      $table->decimal('carbs', 12, 2)->nullable();
      $table->decimal('fats', 12, 2)->nullable();
      $table->text('coach_note')->nullable();
      $table->integer('position')->default(0);
      $table->timestamps();

      $table->foreign('diet_plan_meal_id')->references('id')->on('diet_plan_meals')->onDelete('cascade');

      $table->index('diet_plan_meal_id');
    });
  }

  public function down(): void {
    Schema::dropIfExists('diet_plan_items');
  }
};