<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Article extends Model {
  protected $fillable = [
    'slug',
    'image_path',
    'sort_order',
  ];

  public function translations(): HasMany {
    return $this->hasMany(ArticleTranslation::class);
  }

  public function translation(?string $locale = null): ?ArticleTranslation {
    $locale = $locale ?: app()->getLocale();
    return $this->translations->firstWhere('locale', $locale);
  }

  public function localized(?string $locale = null): ?ArticleTranslation {
    $locale = $locale ?: app()->getLocale();
    return $this->translation($locale)
      ?? $this->translation(config('app.fallback_locale'))
      ?? $this->translations->first();
  }
}
