<?php

namespace App\Console\Commands;

use App\Services\ArticleImporter;
use Illuminate\Console\Command;

class ImportArticles extends Command {
  protected $signature = 'articles:import';

  protected $description = 'Import existing article pages into the database and move their images to the uploads folder';

  public function handle(ArticleImporter $importer): int {
    $importer->run();
    $this->info('Articles imported successfully.');

    return self::SUCCESS;
  }
}
