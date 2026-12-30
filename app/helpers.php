<?php

if (!function_exists('notify')) {
  /**
   * Flash a toast notification of the given type.
   *
   * @param  string  $type    info | success | warning | error
   * @param  string  $message
   * @return void
   */
  function notify(string $type, string $message): void {
    session()->flash('notification', [
      'type' => $type,
      'message' => $message,
    ]);
  }
}

if (!function_exists('notifyInfo')) {
  function notifyInfo(string $message): void {
    notify('info', $message);
  }
}

if (!function_exists('notifySuccess')) {
  function notifySuccess(string $message): void {
    notify('success', $message);
  }
}

if (!function_exists('notifyError')) {
  function notifyError(string $message): void {
    notify('error', $message);
  }
}

if (!function_exists('notifyWarning')) {
  function notifyWarning(string $message): void {
    notify('warning', $message);
  }
}

if (!function_exists('safeImage')) {
  /**
   * Resolve a public image path, falling back to the gym logo when the file
   * is missing, empty, unreadable or too small to be a real photo.
   *
   * @param  string|null  $file      File name stored in the database
   * @param  string       $folder    Public folder, e.g. "images/employee"
   * @param  string       $fallback  Fallback public path
   * @param  int          $minSize   Minimum width/height in pixels
   * @return string                  Absolute URL ready for the src attribute
   */
  function safeImage(?string $file, string $folder, string $fallback = 'images/header/Team-Gym.png', int $minSize = 16): string {
    if ($file) {
      $path = public_path(trim($folder, '/') . '/' . $file);
      if (is_file($path) && filesize($path) > 0) {
        $size = @getimagesize($path);
        if ($size && ($size[0] ?? 0) >= $minSize && ($size[1] ?? 0) >= $minSize) {
          return asset(trim($folder, '/') . '/' . $file);
        }
      }
    }
    return asset($fallback);
  }
}
