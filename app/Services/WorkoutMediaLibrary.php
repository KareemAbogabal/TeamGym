<?php

namespace App\Services;

use App\Models\Back\Employee;
use App\Models\Coach\WorkoutPlanExercise;
use App\Models\Front\Client;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\File;
use Illuminate\Validation\ValidationException;

class WorkoutMediaLibrary {
  private const ROOT = 'uploads/workout-library';

  private const EXTENSIONS = [
    'images' => ['png', 'jpg', 'jpeg', 'webp'],
    'videos' => ['mp4', 'webm', 'mov', 'avi', 'ogg'],
  ];

  public function ensureDirectories(string $codeCoach, string $codeClient): array {
    $base = self::ROOT . '/' . $this->directorySegment($codeCoach) . '/' . $this->directorySegment($codeClient);
    $directories = [
      'root' => $base,
      'images' => $base . '/images',
      'videos' => $base . '/videos',
    ];

    foreach ($directories as $relativePath) {
      $absolutePath = public_path($relativePath);
      if (
        !File::isDirectory($absolutePath)
        && !File::makeDirectory($absolutePath, 0755, true, true)
        && !File::isDirectory($absolutePath)
      ) {
        throw new \RuntimeException("Unable to create workout media directory: {$relativePath}");
      }
    }

    return $directories;
  }

  public function filesFor(Employee $coach, Client $client): array {
    $directories = $this->ensureDirectories($coach->code, $client->code);
    $this->importExistingPlanMedia($coach, $client, $directories);
    $files = ['images' => [], 'videos' => []];

    foreach (self::EXTENSIONS as $type => $extensions) {
      foreach (File::files(public_path($directories[$type])) as $file) {
        $filename = $file->getFilename();
        if (
          $file->isLink()
          || !in_array(strtolower($file->getExtension()), $extensions, true)
        ) {
          continue;
        }

        $files[$type][] = [
          'filename' => $filename,
          'path' => $directories[$type] . '/' . $filename,
        ];
      }

      usort($files[$type], fn (array $left, array $right) => strcmp($right['filename'], $left['filename']));
    }

    return $files;
  }

  private function importExistingPlanMedia(Employee $coach, Client $client, array $directories): void {
    $exercises = WorkoutPlanExercise::whereHas('day.plan', function ($query) use ($coach, $client) {
      $query->where('code_coach', $coach->code)
        ->where('code_client', $client->code);
    })->get(['id', 'image_path', 'video_path']);

    foreach ($exercises as $exercise) {
      foreach (['images' => 'image_path', 'videos' => 'video_path'] as $type => $field) {
        $relativePath = $exercise->{$field};
        if (!$relativePath || strpos($relativePath, $directories['root'] . '/') === 0) {
          continue;
        }

        $extension = strtolower(pathinfo($relativePath, PATHINFO_EXTENSION));
        if (!in_array($extension, self::EXTENSIONS[$type], true)) {
          continue;
        }

        $sourcePath = public_path($relativePath);
        if (!File::isFile($sourcePath) || is_link($sourcePath)) {
          continue;
        }

        $publicRoot = realpath(public_path());
        $realSourcePath = realpath($sourcePath);
        if (
          !$publicRoot
          || !$realSourcePath
          || stripos($realSourcePath, rtrim($publicRoot, DIRECTORY_SEPARATOR) . DIRECTORY_SEPARATOR) !== 0
        ) {
          continue;
        }

        $filename = 'legacy-' . substr(hash('sha256', $relativePath), 0, 20) . '.' . $extension;
        $targetPath = public_path($directories[$type] . '/' . $filename);
        if (!File::exists($targetPath) && !File::copy($sourcePath, $targetPath)) {
          throw new \RuntimeException("Unable to import workout media: {$relativePath}");
        }
      }
    }
  }

  public function storeUpload(UploadedFile $file, string $codeCoach, string $codeClient, string $type): string {
    $this->assertType($type);
    if (!$file->isValid()) {
      throw new \RuntimeException('The uploaded workout media is invalid.');
    }

    $extension = strtolower($file->getClientOriginalExtension());
    if (!in_array($extension, self::EXTENSIONS[$type], true)) {
      throw ValidationException::withMessages([
        'days' => __('messages.invalid-workout-media'),
      ]);
    }

    $directory = $this->ensureDirectories($codeCoach, $codeClient)[$type];
    $originalName = pathinfo($file->getClientOriginalName(), PATHINFO_FILENAME);
    $safeName = trim((string) preg_replace('/[^A-Za-z0-9_-]+/', '-', $originalName), '-');
    $filename = ($safeName !== '' ? substr($safeName, 0, 80) : 'media')
      . '_' . bin2hex(random_bytes(8)) . '.' . $extension;
    $file->move(public_path($directory), $filename);

    return $directory . '/' . $filename;
  }

  public function resolveSelection(?string $filename, string $codeCoach, string $codeClient, string $type): ?string {
    if ($filename === null || $filename === '') {
      return null;
    }
    $this->assertType($type);

    if ($filename !== basename($filename) || $filename === '.' || $filename === '..') {
      throw ValidationException::withMessages([
        'days' => __('messages.invalid-workout-media'),
      ]);
    }

    $extension = strtolower(pathinfo($filename, PATHINFO_EXTENSION));
    if (!in_array($extension, self::EXTENSIONS[$type], true)) {
      throw ValidationException::withMessages([
        'days' => __('messages.invalid-workout-media'),
      ]);
    }

    $directory = $this->ensureDirectories($codeCoach, $codeClient)[$type];
    $path = $directory . '/' . $filename;
    if (!File::isFile(public_path($path)) || is_link(public_path($path))) {
      throw ValidationException::withMessages([
        'days' => __('messages.invalid-workout-media'),
      ]);
    }

    return $path;
  }

  private function assertType(string $type): void {
    if (!array_key_exists($type, self::EXTENSIONS)) {
      throw new \InvalidArgumentException("Unsupported workout media type: {$type}.");
    }
  }

  private function directorySegment(string $code): string {
    $safeCode = trim((string) preg_replace('/[^A-Za-z0-9_-]/', '_', $code), '_-');
    return ($safeCode !== '' ? $safeCode : 'item') . '-' . substr(hash('sha256', $code), 0, 12);
  }
}
