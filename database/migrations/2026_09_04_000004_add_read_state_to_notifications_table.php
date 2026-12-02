<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
  public function up(): void {
    Schema::table('notifications', function (Blueprint $table) {
      $table->timestamp('read_at')->nullable()->after('residual');
      $table->string('action_url')->nullable()->after('read_at');
      $table->string('reference_type')->nullable()->after('action_url');
      $table->unsignedBigInteger('reference_id')->nullable()->after('reference_type');

      $table->index(['code_client', 'read_at']);
      $table->index(['code_employee', 'read_at']);
    });
  }

  public function down(): void {
    Schema::table('notifications', function (Blueprint $table) {
      $table->dropIndex(['code_client', 'read_at']);
      $table->dropIndex(['code_employee', 'read_at']);

      $table->dropColumn(['read_at', 'action_url', 'reference_type', 'reference_id']);
    });
  }
};