<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Back\Employee;
use App\Models\Back\SettingCompany;

/**
 * Regression: company dashboard pages crash with
 * "Attempt to read property ... on null" when the setting_companies
 * row is missing. SettingCompany::current() must degrade gracefully.
 */
final class SettingCompanyFallbackTest extends TestCase {
  use RefreshDatabase;

  private function makeAdmin(): Employee {
    $admin = new Employee();
    $admin->code = 'ADM1';
    $admin->fname = 'Admin';
    $admin->lname = 'One';
    $admin->job_role = 'admin';
    $admin->phone = '01000000000';
    $admin->email = 'admin@x.com';
    $admin->password = bcrypt('x');
    $admin->save();
    return $admin;
  }

  public function test_current_returns_empty_model_when_row_missing(): void {
    $this->assertDatabaseCount('setting_companies', 0);
    $setting = SettingCompany::current();
    $this->assertInstanceOf(SettingCompany::class, $setting);
    $this->assertFalse($setting->exists);
  }

  public function test_company_pages_render_without_setting_row(): void {
    $this->assertDatabaseCount('setting_companies', 0);
    $this->actingAs($this->makeAdmin(), 'employee');

    $this->get(route('dashboardCompany'))->assertOk();
    $this->get(route('records'))->assertOk();
    $this->get(route('users'))->assertOk();
    $this->get(route('history'))->assertOk();
  }

  public function test_records_request_type_dropdown_lists_both_options(): void {
    $this->assertDatabaseCount('setting_companies', 0);
    $this->actingAs($this->makeAdmin(), 'employee');

    $response = $this->get(route('records'));
    $response->assertOk();
    $response->assertSee('request-type-select', false);
    $response->assertSee('value="system"', false);
    $response->assertSee('value="supplement"', false);
    $response->assertSee('Training program', false);
    $response->assertSee('Product', false);
  }
}
