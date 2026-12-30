<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Back\Supplement;
use App\Models\Back\Imports;
use App\Models\Back\CustomerRequests;
use App\Models\Back\SettingCompany;

class WebFlowRegressionTest extends TestCase {
  use RefreshDatabase;

  private Employee $admin;

  protected function setUp(): void {
    parent::setUp();

    $this->admin = new Employee();
    $this->admin->code = 'ADM1';
    $this->admin->fname = 'Boss';
    $this->admin->lname = 'Man';
    $this->admin->job_role = 'admin';
    $this->admin->phone = '01000000002';
    $this->admin->email = 'boss@test.local';
    $this->admin->password = bcrypt('x');
    $this->admin->save();
  }

  private function makeSupplement(string $code, string $name, string $amount, string $img = 'x.png'): Supplement {
    $s = new Supplement();
    $s->code = $code;
    $s->name = $name;
    $s->description = 'desc';
    $s->img = $img;
    $s->amount = $amount;
    $s->save();
    return $s;
  }

  public function test_stores_page_survives_stale_login_cookie(): void {
    $this->withCookie('login_client', 'GHOST')
      ->get(route('stores'))
      ->assertOk();
  }

  private function makeSetting(): void {
    $setting = new SettingCompany();
    $setting->code = 'SET1';
    $setting->code_employee = 'ADM1';
    $setting->subscription_application_form = true;
    $setting->save();
  }

  private function makeSupplementStock(string $code, int $quantity): void {
    $import = new Imports();
    $import->code = 'IMP' . $code;
    $import->code_employee = $this->admin->code;
    $import->name = 'Stock ' . $code;
    $import->state = 'in';
    $import->type = 'supplement';
    $import->amount = '500';
    $import->quantity = $quantity;
    $import->code_supplements = $code;
    $import->save();
  }

  private function submitGuestBasket(): void {
    $this->makeSupplementStock('500010', 4);
    $this->makeSupplementStock('500011', 4);
    $this->from('/article')->post(route('addRequestCustomer'), [
      'code' => ['500010', '500011'],
      'type' => ['supplement', 'supplement'],
      'order_name' => ['Whey', 'Creatine'],
      'quantity' => ['1', '2'],
      'fname' => 'Guest',
      'lname' => 'User',
      'phone' => '01000000000',
      'email' => 'guest@test.local',
    ])->assertRedirect('/article');
  }

  public function test_guest_basket_items_share_a_single_code(): void {
    $this->makeSetting();
    $this->makeSupplement('500010', 'Whey', '500');
    $this->makeSupplement('500011', 'Creatine', '300');
    $this->makeSupplementStock('500010', 4);
    $this->makeSupplementStock('500011', 4);

    $response = $this->from('/article')->post(route('addRequestCustomer'), [
      'code' => ['500010', '500011'],
      'type' => ['supplement', 'supplement'],
      'order_name' => ['Whey', 'Creatine'],
      'quantity' => ['1', '2'],
      'fname' => 'Guest',
      'lname' => 'User',
      'phone' => '01000000000',
      'email' => 'guest@test.local',
    ]);

    $response->assertRedirect('/article');
    $response->assertCookie('code_request_client');

    $requests = CustomerRequests::all();
    $this->assertCount(2, $requests);
    $this->assertCount(1, $requests->pluck('code')->unique());
    $this->assertNotNull($requests->first()->code);
  }

  public function test_store_order_uses_database_product_and_sends_customer_contact(): void {
    $this->makeSetting();
    $this->makeSupplement('500010', 'Whey', '500');
    $this->makeSupplementStock('500010', 4);

    $this->from('/stores')->post(route('addRequestCustomer'), [
      'code' => ['500010'],
      'type' => ['supplement'],
      'order_name' => ['Forged product name'],
      'amount' => ['1'],
      'quantity' => ['2'],
      'fname' => 'Guest',
      'lname' => 'Buyer',
      'phone' => '01000000000',
    ])->assertRedirect('/stores');

    $request = CustomerRequests::firstOrFail();
    $this->assertSame('500010', $request->code_order);
    $this->assertSame('Whey', $request->supplement);
    $this->assertSame('500', (string) $request->amount);
    $this->assertSame(2, (int) $request->quantity);
    $this->assertSame('Guest', $request->fname);
    $this->assertSame('Buyer', $request->lname);
    $this->assertSame('01000000000', $request->phone);
  }

  public function test_store_order_rejects_quantity_above_inventory(): void {
    $this->makeSetting();
    $this->makeSupplement('500010', 'Whey', '500');
    $this->makeSupplementStock('500010', 1);

    $this->from('/stores')->post(route('addRequestCustomer'), [
      'code' => ['500010'],
      'type' => ['supplement'],
      'order_name' => ['Whey'],
      'amount' => ['500'],
      'quantity' => ['2'],
      'fname' => 'Guest',
      'lname' => 'Buyer',
      'phone' => '01000000000',
    ])->assertRedirect('/stores')->assertSessionHasErrors('quantity');

    $this->assertSame(0, CustomerRequests::count());
    $this->assertSame(1, (int) Imports::firstOrFail()->quantity);
  }

  public function test_guest_can_delete_a_single_basket_item(): void {
    $this->makeSetting();
    $this->makeSupplement('500010', 'Whey', '500');
    $this->makeSupplement('500011', 'Creatine', '300');
    $this->submitGuestBasket();

    $rows = CustomerRequests::orderBy('id')->get();
    $this->assertCount(2, $rows);
    $basketCode = $rows->first()->code;

    $this->withCookie('code_request_client', $basketCode)
      ->from('/article')
      ->post(route('deleteCustomerRequests'), ['id' => $rows[0]->id])
      ->assertRedirect('/article');

    $this->assertEquals(1, CustomerRequests::count());
    $this->assertEquals($basketCode, CustomerRequests::first()->code);

    $second = $this->withCookie('code_request_client', $basketCode)
      ->from('/article')
      ->post(route('deleteCustomerRequests'), ['id' => CustomerRequests::first()->id])
      ->assertRedirect('/article');

    $this->assertEquals(0, CustomerRequests::count());
    $second->assertCookieExpired('code_request_client');
  }

  public function test_add_product_supplement_without_image_writes_nothing(): void {
    $this->actingAs($this->admin, 'employee')->from('/imports')
      ->post(route('addProduct'), [
        'name_product' => 'No Image Whey',
        'description' => 'desc',
        'price' => '500',
        'quantity' => '10',
        'type' => 'supplement',
      ])
      ->assertRedirect('/imports')
      ->assertSessionHasErrors('img');

    $this->assertEquals(0, Imports::count());
    $this->assertEquals(0, Supplement::count());
  }

  public function test_destroy_supplement_unknown_code_returns_error_not_500(): void {
    $this->actingAs($this->admin, 'employee')->from('/imports')
      ->post(route('destroySupplementsAndImports'), ['code' => 'NOPE'])
      ->assertRedirect('/imports')
      ->assertSessionHasErrors('error');
  }

  public function test_destroy_supplement_removes_supplement_and_import_rows(): void {
    $this->makeSupplement('500012', 'Whey', '500', '');

    $i = new Imports();
    $i->code = 'IMP1';
    $i->code_employee = 'ADM1';
    $i->name = 'Whey';
    $i->state = 'import';
    $i->type = 'supplement';
    $i->amount = '500';
    $i->quantity = 10;
    $i->code_supplements = '500012';
    $i->save();

    $this->actingAs($this->admin, 'employee')->from('/imports')
      ->post(route('destroySupplementsAndImports'), ['code' => '500012'])
      ->assertRedirect('/imports');

    $this->assertEquals(0, Supplement::count());
    $this->assertEquals(0, Imports::count());
  }
}
