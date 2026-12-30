<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration {
  public function up(): void {
    $driver = DB::connection()->getDriverName();
    Schema::create('client_qr_codes', function (Blueprint $table) use ($driver) {
      $table->id();
      $table->string('code_client');
      $table->string('token_hash', 64)->nullable();
      $table->string('barcode', 13)->nullable();
      $table->integer('token_version')->default(1);
      $table->string('purpose')->default('client_identity');
      $table->string('status')->default('active');
      $table->timestamp('expires_at')->nullable();
      $table->timestamp('last_scanned_at')->nullable();
      $table->unsignedBigInteger('scan_count')->default(0);
      $table->string('created_by')->nullable();
      $table->timestamp('revoked_at')->nullable();
      $table->timestamps();

      $table->foreign('code_client')->references('code')->on('clients')->onDelete('cascade');

      $table->index('code_client');
      $table->index('status');
      $table->index('purpose');
      $table->index('barcode');
      if ($driver !== 'sqlsrv') {
        $table->unique('token_hash');
        $table->unique('barcode');
      }
    });

    if ($driver === 'sqlsrv') {
      DB::statement('CREATE UNIQUE INDEX client_qr_codes_token_hash_unique ON client_qr_codes (token_hash) WHERE token_hash IS NOT NULL');
      DB::statement('CREATE UNIQUE INDEX client_qr_codes_barcode_unique ON client_qr_codes (barcode) WHERE barcode IS NOT NULL');
    }
  }

  public function down(): void {
    Schema::dropIfExists('client_qr_codes');
  }
};
