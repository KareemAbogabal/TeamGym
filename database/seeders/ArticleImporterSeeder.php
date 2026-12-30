<?php

namespace Database\Seeders;

use App\Services\ArticleImporter;
use Illuminate\Database\Seeder;

class ArticleImporterSeeder extends Seeder {
  public function run(): void {
    app(ArticleImporter::class)->run();
  }
}
