<?php

namespace App\Services;

use App\Models\Article;
use Illuminate\Support\Facades\File;

class ArticleImporter {
  public const UPLOAD_DIR = 'uploads/articles';

  public const SLUGS = [
    'article1' => 'sports-experience',
    'article2' => 'progress-in-gym',
    'article3' => 'lose-weight',
    'article4' => 'build-muscle',
    'article5' => 'dietary-supplements',
    'article6' => 'healthy-eating-sleep',
  ];

  public function run(): void {
    $translations = [
      'en' => require resource_path('lang/en/article.php'),
      'ar' => require resource_path('lang/ar/article.php'),
    ];

    $destinationDir = public_path(self::UPLOAD_DIR);
    File::ensureDirectoryExists($destinationDir);

    foreach (self::SLUGS as $id => $slug) {
      $filename = $id . '.jpg';
      $source = public_path('images/article/' . $filename);
      $destination = $destinationDir . DIRECTORY_SEPARATOR . $filename;

      if (File::exists($source) && !File::exists($destination)) {
        File::move($source, $destination);
      }

      $article = Article::updateOrCreate(
        ['slug' => $slug],
        [
          'image_path' => self::UPLOAD_DIR . '/' . $filename,
          'sort_order' => (int) substr($id, strlen('article')),
        ]
      );

      foreach ($translations as $locale => $data) {
        $excerpt = $data['articles']['cards1'][$id]['excerpt']
          ?? $data['articles']['cards2'][$id]['excerpt']
          ?? '';

        $article->translations()->updateOrCreate(
          ['locale' => $locale],
          [
            'title' => $data[$id]['title'] ?? '',
            'description' => $excerpt,
            'content' => $data[$id]['content'] ?? '',
          ]
        );
      }
    }
  }
}
