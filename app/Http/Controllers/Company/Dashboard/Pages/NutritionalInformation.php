<?php

namespace App\Http\Controllers\Company\Dashboard\Pages;

use App\Http\Controllers\Controller;
use App\Models\Article;
use App\Services\ArticleContent;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Str;
use Illuminate\Validation\ValidationException;

class NutritionalInformation extends Controller {
  public const UPLOAD_DIR = 'uploads/articles';

  public function index() {
    $articles = Article::with('translations')
      ->orderBy('sort_order')
      ->orderBy('id')
      ->get();

    return view('Company.Dashboard.Pages.nutritionalInformation', compact('articles'));
  }

  public function store(Request $request): RedirectResponse {
    $data = $this->validateArticle($request, true);

    $article = Article::create([
      'slug' => $this->makeSlug($data['en']['title'] ?? ($data['ar']['title'] ?? null)),
      'image_path' => $this->storeImage($request),
      'sort_order' => (int) Article::max('sort_order') + 1,
    ]);
    $this->saveTranslations($article, $data);

    notifySuccess(__('messages.saved-successfully'));
    return back();
  }

  public function update(Request $request, Article $article): RedirectResponse {
    $data = $this->validateArticle($request, false);

    if ($request->hasFile('image')) {
      $this->deleteImage($article->image_path);
      $article->image_path = $this->storeImage($request);
      $article->save();
    }
    $this->saveTranslations($article, $data);

    notifySuccess(__('messages.updated-successfully'));
    return back();
  }

  public function destroy(Article $article): RedirectResponse {
    $this->deleteImage($article->image_path);
    $article->delete();

    notifySuccess(__('messages.deleted-successfully'));
    return back();
  }

  private function validateArticle(Request $request, bool $requireImage): array {
    $rules = [
      'image' => array_merge(
        [$requireImage ? 'required' : 'nullable'],
        ['image', 'mimes:jpg,jpeg,png,webp', 'max:5120']
      ),
    ];

    foreach (['en', 'ar'] as $locale) {
      $rules[$locale . '.title'] = ['nullable', 'string', 'max:255'];
      $rules[$locale . '.description'] = ['nullable', 'string', 'max:2000'];
      $rules[$locale . '.content'] = ['nullable', 'string'];
    }

    $validated = $request->validate($rules);

    $complete = collect(['en', 'ar'])->contains(function ($locale) use ($validated) {
      return !empty(trim($validated[$locale]['title'] ?? ''))
        && !empty(trim($validated[$locale]['description'] ?? ''))
        && ArticleContent::hasContent($validated[$locale]['content'] ?? '');
    });

    if (!$complete) {
      throw ValidationException::withMessages([
        'en.title' => __('messages.article_at_least_one_language'),
      ]);
    }

    return $validated;
  }

  private function saveTranslations(Article $article, array $data): void {
    foreach (['en', 'ar'] as $locale) {
      $content = ArticleContent::forSave($data[$locale]['content'] ?? null);
      $fields = [
        'title' => trim($data[$locale]['title'] ?? ''),
        'description' => trim($data[$locale]['description'] ?? ''),
        'content' => $content['content'],
        'structure' => $content['structure'],
      ];

      if ($fields['title'] === '' && $fields['description'] === '' && $fields['content'] === '') {
        continue;
      }

      $article->translations()->updateOrCreate(['locale' => $locale], $fields);
    }
  }

  private function makeSlug(?string $title): string {
    $base = Str::slug($title ?? '');
    if ($base === '') {
      $base = 'nutrition-article';
    }

    $slug = $base;
    $suffix = 2;
    while (Article::where('slug', $slug)->exists()) {
      $slug = $base . '-' . $suffix++;
    }

    return $slug;
  }

  private function storeImage(Request $request): string {
    $directory = public_path(self::UPLOAD_DIR);
    File::ensureDirectoryExists($directory);

    $file = $request->file('image');
    $name = Str::slug(pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME)) ?: 'article';
    $filename = $name . '-' . time() . '-' . Str::random(6) . '.' . $file->getClientOriginalExtension();
    $file->move($directory, $filename);

    return self::UPLOAD_DIR . '/' . $filename;
  }

  private function deleteImage(?string $path): void {
    if (!$path) {
      return;
    }

    $fullPath = public_path($path);
    if (File::exists($fullPath) && is_file($fullPath)) {
      File::delete($fullPath);
    }
  }
}
