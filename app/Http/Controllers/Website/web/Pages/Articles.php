<?php

namespace App\Http\Controllers\Website\web\Pages;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Cookie;
use App\Models\Front\Client;
use App\Models\Front\LineageInBody;
use App\Models\Article;
use App\Traits\GetLineage;

class Articles extends Controller {
  use GetLineage;

  public function mainArticles(Request $request) {
    $client = Client::where("code", Cookie::get('login_client'))->first();
    $lineages = $this->getlineages();
    $muscle = $this->getArray(LineageInBody::class, "SMM");
    $fat = $this->getArray(LineageInBody::class, "fat_mass");
    $water = $this->getArray(LineageInBody::class, "water");

    $locale = app()->getLocale();
    $published = now()->subDays(7)->toIso8601String();
    $baseUrl = route('mainArticles');

    $articles = Article::with('translations')
      ->orderBy('sort_order')
      ->orderBy('id')
      ->get()
      ->map(function (Article $model) use ($locale, $published, $baseUrl) {
        $translation = $model->localized($locale);
        return [
          'id' => 'article' . $model->id,
          'slug' => $model->slug,
          'title' => $translation?->title ?? '',
          'excerpt' => $translation?->description ?? '',
          'content' => $translation?->content ?? '',
          'image' => asset($model->image_path),
          'url' => $baseUrl . '#article-' . $model->slug,
          'datePublished' => $model->created_at?->toIso8601String() ?? $published,
        ];
      })->values();
    $seoItems = $articles->mapWithKeys(function ($article) use ($locale) {
      return [$article['slug'] => [
        'title' => 'Team Gym | ' . $article['title'],
        'description' => $article['excerpt'],
        'url' => $article['url'],
        'image' => $article['image'],
        'datePublished' => $article['datePublished'],
        'inLanguage' => $locale,
      ]];
    });

    return view('Website.web.Pages.Articles.mainArticles', compact("client", "lineages", "muscle", "fat", "water", "articles", "seoItems"));
  }
}
