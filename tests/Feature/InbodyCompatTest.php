<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Front\LineageInBody;
use App\Models\Coach\InbodyMeasurement;
use App\Services\InbodyService;

class InbodyCompatTest extends TestCase {
  use RefreshDatabase;

  private function makeClient(string $code, ?int $year = 2025): Client {
    $client = new Client();
    $client->code = $code;
    $client->fname = 'John';
    $client->lname = 'Doe';
    $client->email = strtolower($code) . '@x.com';
    $client->phone = '123';
    $client->category = 'gold';
    $client->password = bcrypt('x');
    $client->year_inbody = $year;
    $client->save();

    return $client;
  }

  private function legacyRow(string $code, string $name, array $months): LineageInBody {
    $row = new LineageInBody();
    $row->code = $code;
    $row->name = $name;
    foreach ($months as $month => $value) {
      $row->{$month} = $value;
    }
    $row->save();

    return $row;
  }

  public function test_legacy_lineage_rows_are_exposed_as_measurement_points(): void {
    $client = $this->makeClient('C100');
    $this->legacyRow('C100', 'weight', ['march' => '80.5', 'april' => '0', 'may' => null]);
    $this->legacyRow('C100', 'SMM', ['march' => '35.2']);

    $history = app(InbodyService::class)->historyForClient($client);

    $this->assertCount(1, $history);
    $this->assertEquals('2025-03-01', $history->first()->measured_at->format('Y-m-d'));
    $this->assertEquals(80.5, $history->first()->weight);
    $this->assertEquals(35.2, $history->first()->smm);
    $this->assertEquals('legacy', $history->first()->source);
  }

  public function test_zero_and_null_legacy_months_do_not_create_fake_points(): void {
    $client = $this->makeClient('C101');
    $this->legacyRow('C101', 'weight', ['january' => '0', 'february' => null, 'march' => '']);

    $this->assertCount(0, app(InbodyService::class)->historyForClient($client));
  }

  public function test_normalized_measurement_wins_over_legacy_for_same_month(): void {
    $client = $this->makeClient('C102');
    $this->legacyRow('C102', 'weight', ['march' => '80']);

    InbodyMeasurement::create([
      'code_client' => 'C102',
      'measured_at' => '2025-03-15 09:00:00',
      'weight' => 72,
      'source' => 'ocr',
    ]);

    $history = app(InbodyService::class)->historyForClient($client);

    $this->assertCount(1, $history);
    $this->assertEquals(72.0, $history->first()->weight);
    $this->assertEquals('ocr', $history->first()->source);
  }

  public function test_histories_are_sorted_oldest_to_newest_across_both_sources(): void {
    $client = $this->makeClient('C103');
    $this->legacyRow('C103', 'weight', ['january' => '85']);

    InbodyMeasurement::create([
      'code_client' => 'C103',
      'measured_at' => '2025-06-01 09:00:00',
      'weight' => 78,
    ]);

    $history = app(InbodyService::class)->historyForClient($client);

    $this->assertCount(2, $history);
    $this->assertEquals('2025-01-01', $history->first()->measured_at->format('Y-m-d'));
    $this->assertEquals('2025-06-01', $history->last()->measured_at->format('Y-m-d'));
  }

  public function test_partial_normalized_month_fills_missing_metrics_from_compatible_legacy(): void {
    $client = $this->makeClient('C104');
    $this->legacyRow('C104', 'weight', ['march' => '80']);
    $this->legacyRow('C104', 'SMM', ['march' => '32']);
    $this->legacyRow('C104', 'PBF', ['march' => '22']);

    InbodyMeasurement::create([
      'code_client' => 'C104',
      'measured_at' => '2025-03-15 09:00:00',
      'weight' => 79,
      'bmi' => 24.7,
      'source' => 'ocr',
    ]);

    $point = app(InbodyService::class)->historyForClient($client)->first();

    $this->assertEquals(79.0, $point->weight);
    $this->assertEquals(24.7, $point->bmi);
    $this->assertEquals(32.0, $point->smm);
    $this->assertEquals(22.0, $point->pbf);
    $this->assertEquals('ocr', $point->source);
  }

  public function test_zero_or_empty_normalized_values_do_not_overwrite_valid_legacy(): void {
    $client = $this->makeClient('C105');
    $this->legacyRow('C105', 'weight', ['march' => '80']);
    $this->legacyRow('C105', 'SMM', ['march' => '32']);

    InbodyMeasurement::create([
      'code_client' => 'C105',
      'measured_at' => '2025-03-15 09:00:00',
      'weight' => 0,
      'smm' => null,
      'source' => 'ocr',
    ]);

    $point = app(InbodyService::class)->historyForClient($client)->first();

    $this->assertEquals(80.0, $point->weight);
    $this->assertEquals(32.0, $point->smm);
  }

  public function test_legacy_only_month_is_preserved_when_no_normalized_measurement(): void {
    $client = $this->makeClient('C106');
    $this->legacyRow('C106', 'weight', ['march' => '80']);

    $history = app(InbodyService::class)->historyForClient($client);

    $this->assertCount(1, $history);
    $this->assertEquals('legacy', $history->first()->source);
    $this->assertNull($history->first()->image_path);
  }
}
