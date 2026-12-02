<?php

namespace App\Enums;

/**
 * Centralized states for a diet plan lifecycle.
 *
 * @method static self draft()
 * @method static self active()
 * @method static self paused()
 * @method static self archived()
 */
enum DietPlanStatus: string {
  case Draft = 'draft';
  case Active = 'active';
  case Paused = 'paused';
  case Archived = 'archived';

  public static function values(): array {
    return array_map(fn($c) => $c->value, self::cases());
  }
}