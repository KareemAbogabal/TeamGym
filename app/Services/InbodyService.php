<?php

namespace App\Services;

use Carbon\Carbon;
use Illuminate\Support\Collection;
use App\Models\Front\Client;
use App\Models\Front\LineageInBody;
use App\Models\Coach\InbodyMeasurement;

class InbodyService {
  private const METRICS = [
    'weight', 'bmi', 'pbf', 'smm', 'kcal', 'water', 'fat_mass', 'protein',
    'left_arm_lean', 'right_arm_lean', 'left_leg_lean', 'right_leg_lean',
    'left_arm_fat', 'right_arm_fat', 'left_leg_fat', 'right_leg_fat',
  ];

  private const MONTHS = [
    'january' => 1, 'february' => 2, 'march' => 3, 'april' => 4,
    'may' => 5, 'june' => 6, 'july' => 7, 'august' => 8,
    'september' => 9, 'october' => 10, 'november' => 11, 'december' => 12,
  ];

  public function historyForClient(Client $client): Collection {
    return $this->historiesForClients(collect([$client]))[$client->code];
  }

  public function latestForClient(Client $client): ?object {
    return $this->historyForClient($client)->sortByDesc('measured_at')->first();
  }

  public function recentForClient(Client $client, int $limit): Collection {
    return $this->historyForClient($client)
      ->sortByDesc('measured_at')
      ->take($limit)
      ->values();
  }

  /**
   * @param  Collection<int, Client>  $clients
   * @return array<string, Collection>
   */
  public function historiesForClients(Collection $clients): array {
    $codes = $clients->pluck('code')->filter()->values()->all();

    $measurements = InbodyMeasurement::whereIn('code_client', $codes)
      ->orderBy('measured_at')
      ->get()
      ->groupBy('code_client');

    $legacy = LineageInBody::whereIn('code', $codes)
      ->get()
      ->groupBy('code');

    $result = [];
    foreach ($clients as $client) {
      $result[$client->code] = $this->merge(
        $client,
        $measurements->get($client->code, collect()),
        $legacy->get($client->code, collect()),
      );
    }

    return $result;
  }

  private function merge(Client $client, Collection $measurements, Collection $legacy): Collection {
    $legacyPoints = $this->fromLegacy($client, $legacy);

    $normalizedMonths = $measurements
      ->filter(fn (InbodyMeasurement $row) => $row->measured_at !== null)
      ->map(fn (InbodyMeasurement $row) => $row->measured_at->format('Y-m'))
      ->flip();

    $points = $measurements->map(function (InbodyMeasurement $row) use ($legacyPoints) {
      $point = $this->fromMeasurement($row);

      if ($row->measured_at !== null) {
        $monthKey = $row->measured_at->format('Y-m');
        if (isset($legacyPoints[$monthKey])) {
          $legacyPoint = $legacyPoints[$monthKey];
          foreach (self::METRICS as $metric) {
            if (!$this->hasValue($point->{$metric}) && $this->hasValue($legacyPoint->{$metric})) {
              $point->{$metric} = $legacyPoint->{$metric};
            }
          }
          if ($point->image_path === null && $legacyPoint->image_path !== null) {
            $point->image_path = $legacyPoint->image_path;
          }
        }
      }

      return $point;
    });

    foreach ($legacyPoints as $monthKey => $point) {
      if (!$normalizedMonths->has($monthKey)) {
        $points->push($point);
      }
    }

    return $points
      ->sortBy(fn (object $point) => $point->measured_at?->timestamp ?? 0)
      ->values();
  }

  private function hasValue(mixed $value): bool {
    return $value !== null
      && $value !== ''
      && is_numeric($value)
      && (float) $value != 0.0;
  }

  private function fromMeasurement(InbodyMeasurement $row): object {
    $point = [
      'measured_at' => $row->measured_at,
      'source' => $row->source,
      'image_path' => $row->image_path,
    ];

    foreach (self::METRICS as $metric) {
      $point[$metric] = $row->{$metric};
    }

    return (object) $point;
  }

  private function fromLegacy(Client $client, Collection $rows): array {
    $year = (int) ($client->year_inbody ?: now()->format('Y'));
    $byMonth = [];

    foreach ($rows as $row) {
      $metric = $this->normalizeMetricName($row->name);
      if ($metric === null) {
        continue;
      }

      foreach (self::MONTHS as $column => $month) {
        $value = $row->{$column};
        if ($value === null || $value === '' || !is_numeric($value) || (float) $value == 0.0) {
          continue;
        }
        $byMonth[$month][$metric] = (float) $value;
      }
    }

    $points = [];
    foreach ($byMonth as $month => $values) {
      $measuredAt = Carbon::create($year, $month, 1)->startOfMonth();
      $point = [
        'measured_at' => $measuredAt,
        'source' => 'legacy',
        'image_path' => null,
      ];
      foreach (self::METRICS as $metric) {
        $point[$metric] = $values[$metric] ?? null;
      }
      $points[$measuredAt->format('Y-m')] = (object) $point;
    }

    return $points;
  }

  private function normalizeMetricName(?string $name): ?string {
    if ($name === null) {
      return null;
    }

    $name = strtolower(trim($name));

    return in_array($name, self::METRICS, true) ? $name : null;
  }
}
