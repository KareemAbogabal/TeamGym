<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class ArticleTranslation extends Model {
  protected $fillable = [
    'article_id',
    'locale',
    'title',
    'description',
    'content',
    'structure',
  ];

  protected function casts(): array {
    return [
      'structure' => 'array',
    ];
  }

  public function article(): BelongsTo {
    return $this->belongsTo(Article::class);
  }
}
