<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
  public function up(): void {
    Schema::create('articles', function (Blueprint $table) {
      $table->id();
      $table->string('slug')->unique();
      $table->string('image_path');
      $table->unsignedInteger('sort_order')->default(0);
      $table->timestamps();
    });

    Schema::create('article_translations', function (Blueprint $table) {
      $table->id();
      $table->foreignId('article_id')->constrained('articles')->cascadeOnDelete();
      $table->string('locale', 10);
      $table->string('title');
      $table->text('description');
      $table->text('content');
      $table->longText('structure')->nullable();
      $table->timestamps();

      $table->unique(['article_id', 'locale']);
    });
  }

  public function down(): void {
    Schema::dropIfExists('article_translations');
    Schema::dropIfExists('articles');
  }
};
