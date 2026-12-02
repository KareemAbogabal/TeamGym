<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Back\RequestsPayment;
use App\Models\Back\Payment;
use App\Models\Back\PaymentRegistry;
use App\Models\Back\Snacks;
use App\Models\Back\Imports;
use App\Models\Back\System;
use App\Models\Back\Supplement;
use App\Models\Back\Record;
use App\Models\Back\History;
use Carbon\Carbon;

class CheckoutSplitTest extends TestCase {
  use RefreshDatabase;

  private Client $client;
  private Employee $admin;

  protected function setUp(): void {
    parent::setUp();
    $this->admin = $this->makeEmployee('ADM1', 'admin');
    $this->client = $this->makeClient('CL1', 'Jane', 'Doe');
    $this->makeSystem('510001', 'gold', 150);
  }

  private function makeClient(string $code, string $fname, string $lname): Client {
    $c = new Client();
    $c->code = $code;
    $c->fname = $fname;
    $c->lname = $lname;
    $c->email = $code . '@test.local';
    $c->phone = '0100000000';
    $c->category = 'gold';
    $c->password = bcrypt('x');
    $c->save();
    return $c;
  }

  private function makeEmployee(string $code, string $role): Employee {
    $e = new Employee();
    $e->code = $code;
    $e->fname = 'Name';
    $e->lname = $code;
    $e->job_role = $role;
    $e->phone = '01000000000';
    $e->email = $code . '@test.local';
    $e->password = bcrypt('x');
    $e->save();
    return $e;
  }

  private function makeSystem(string $code, string $name, int $amount): void {
    $s = new System();
    $s->code = $code;
    $s->name = $name;
    $s->amount = (string) $amount;
    $s->defult = 'false';
    $s->code_features = 'FEAT' . $code;
    $s->duration = '30';
    $s->save();
  }

  private function makeSystemPayment(int $paid): void {
    $r = new RequestsPayment();
    $r->code = '600001';
    $r->code_client = 'CL1';
    $r->fname = 'Jane';
    $r->lname = 'Doe';
    $r->code_systems = '510001';
    $r->order_name = 'gold';
    $r->amount = '150';
    $r->state = 'acceptance';
    $r->payday = 'daily';
    $r->code_employee = 'ADM1';
    $r->save();

    $p = new Payment();
    $p->code = '700001';
    $p->code_client = 'CL1';
    $p->code_employee = 'ADM1';
    $p->code_systems = '510001';
    $p->code_request_payment = '600001';
    $p->order_name = 'gold';
    $p->type = 'system';
    $p->amount = 150;
    $p->paid = $paid;
    $p->payday = 'daily';
    $p->paymonth = strtolower(Carbon::now('Africa/Cairo')->format('F'));
    $p->save();
  }

  private function makeSnack(string $code, int $amount, string $importCode = 'IMP1'): void {
    $s = new Snacks();
    $s->code = $code;
    $s->name = 'Choco';
    $s->amount = (string) $amount;
    $s->save();

    $i = new Imports();
    $i->code = $importCode;
    $i->code_employee = 'ADM1';
    $i->name = 'Choco';
    $i->state = 'import';
    $i->type = 'snacks';
    $i->amount = (string) $amount;
    $i->quantity = 10;
    $i->code_snaks = $code;
    $i->save();
  }

  private function makeSupplement(string $code): void {
    $s = new Supplement();
    $s->code = $code;
    $s->name = 'Whey';
    $s->description = 'desc';
    $s->img = 'x.png';
    $s->amount = '300';
    $s->save();
  }

  private function makeInstallment(int $paid): void {
    $this->makeSupplement('530001');
    $r = new RequestsPayment();
    $r->code = '600002';
    $r->code_client = 'CL1';
    $r->fname = 'Jane';
    $r->lname = 'Doe';
    $r->code_supplements = '530001';
    $r->order_name = 'Whey';
    $r->amount = '300';
    $r->state = 'acceptance';
    $r->payday = 'Monday';
    $r->code_employee = 'ADM1';
    $r->save();

    $p = new Payment();
    $p->code = '700002';
    $p->code_client = 'CL1';
    $p->code_employee = 'ADM1';
    $p->code_supplements = '530001';
    $p->code_request_payment = '600002';
    $p->order_name = 'Whey';
    $p->type = 'supplement';
    $p->amount = 300;
    $p->paid = $paid;
    $p->payday = 'Monday';
    $p->paymonth = strtolower(Carbon::now('Africa/Cairo')->format('F'));
    $p->save();
  }

  private function checkout(array $overrides = []): \Illuminate\Testing\TestResponse {
    return $this->actingAs($this->admin, 'employee')->from('/records')
      ->post(route('recordExit'), array_merge([
        'code' => 'CL1',
        'fname' => 'Jane',
        'lname' => 'Doe',
        'amount' => '200',
      ], $overrides));
  }

  public function test_checkout_snack_cost_deducted_first_then_remainder_to_subscription(): void {
    $this->makeSystemPayment(0);
    $this->makeSnack('520001', 50);

    $this->checkout([
      'order_name' => 'system',
      'attachment_system' => 'system',
      'snack_code' => '520001',
      'amount' => '200',
    ])->assertRedirect('/records')->assertSessionHasNoErrors();

    $this->assertEquals(50, Payment::where('code_snacks', '520001')->first()->paid);
    $this->assertEquals(150, Payment::where('code', '700001')->first()->paid);
    $this->assertEquals(200, PaymentRegistry::sum('amount'));
    $this->assertEquals('exit', Record::latest('id')->first()->state);
  }

  public function test_checkout_subscription_without_amount_pays_full_system_price(): void {
    $this->makeSystemPayment(0);

    $this->checkout(['order_name' => 'system', 'attachment_system' => 'system', 'amount' => ''])
      ->assertRedirect('/records')
      ->assertSessionHasNoErrors();

    $this->assertEquals(150, Payment::where('code', '700001')->first()->paid);
    $this->assertEquals(150, PaymentRegistry::sum('amount'));
  }

  public function test_checkout_product_alone_receives_full_amount(): void {
    $this->makeInstallment(0);
    $this->makeSystemPayment(0);

    $this->checkout([
      'order_name' => 'supplement',
      'attachment' => '700002',
      'attachment_supplement' => 'supplement',
      'attachment_supplement_code' => '700002',
      'amount' => '350',
    ])->assertRedirect('/records')->assertSessionHasNoErrors();

    $this->assertEquals(350, Payment::where('code', '700002')->first()->paid);
    $this->assertEquals(0, Payment::where('code', '700001')->first()->paid);
    $this->assertEquals(350, PaymentRegistry::sum('amount'));
  }

  public function test_checkout_snacks_alone_receives_full_amount(): void {
    $this->makeSystemPayment(0);
    $this->makeSnack('520003', 30);

    $this->checkout([
      'order_name' => 'snacks',
      'snack_code' => '520003',
      'amount' => '130',
    ])->assertRedirect('/records')->assertSessionHasNoErrors();

    $this->assertEquals(130, Payment::where('code_snacks', '520003')->first()->paid);
    $this->assertEquals(0, Payment::where('code', '700001')->first()->paid);
    $this->assertEquals(130, PaymentRegistry::sum('amount'));
  }

  public function test_checkout_snack_then_remainder_split_equally_between_subscription_and_product(): void {
    $this->makeInstallment(0);
    $this->makeSystemPayment(0);
    $this->makeSnack('520001', 30);

    $this->checkout([
      'order_name' => 'system',
      'attachment_system' => 'system',
      'snack_code' => '520001',
      'attachment' => '700002',
      'attachment_supplement' => 'supplement',
      'attachment_supplement_code' => '700002',
      'amount' => '230',
    ])->assertRedirect('/records')->assertSessionHasNoErrors();

    $this->assertEquals(30, Payment::where('code_snacks', '520001')->first()->paid);
    $this->assertEquals(100, Payment::where('code', '700001')->first()->paid);
    $this->assertEquals(100, Payment::where('code', '700002')->first()->paid);
    $this->assertEquals(230, PaymentRegistry::sum('amount'));
  }

  public function test_checkout_every_snack_sale_deducts_inventory_and_registers_payment(): void {
    $this->makeSystemPayment(0);
    $this->makeSnack('520004', 30);

    $this->checkout(['order_name' => 'snacks', 'snack_code' => '520004', 'amount' => '30'])
      ->assertRedirect('/records')->assertSessionHasNoErrors();
    $this->checkout(['order_name' => 'snacks', 'snack_code' => '520004', 'amount' => '30'])
      ->assertRedirect('/records')->assertSessionHasNoErrors();

    $this->assertEquals(8, Imports::where('code_snaks', '520004')->first()->quantity);
    $this->assertEquals(2, Payment::where('code_snacks', '520004')->count());
    $this->assertEquals(60, PaymentRegistry::sum('amount'));
  }

  public function test_checkout_unknown_client_returns_error(): void {
    $response = $this->actingAs($this->admin, 'employee')->from('/records')
      ->post(route('recordExit'), [
        'code' => 'NOPE',
        'fname' => 'Jane',
        'lname' => 'Doe',
        'order_name' => 'snacks',
        'amount' => '50',
      ]);

    $response->assertRedirect('/records');
    $response->assertSessionHasErrors('error');
    $this->assertEquals(0, Payment::count());
  }

  public function test_checkout_keeps_previous_exit_record_and_amount(): void {
    $this->makeSystemPayment(0);

    $this->checkout(['order_name' => 'system', 'attachment_system' => 'system', 'amount' => '200'])
      ->assertRedirect('/records')->assertSessionHasNoErrors();
    $this->checkout(['order_name' => 'system', 'attachment_system' => 'system', 'amount' => '300'])
      ->assertRedirect('/records')->assertSessionHasNoErrors();

    $exits = Record::where('code_client', 'CL1')->where('state', 'exit')->orderBy('created_at')->get();
    $this->assertCount(2, $exits);
    $this->assertEquals(['200', '300'], $exits->pluck('amount')->all());

    $historyExits = History::where('code_client', 'CL1')->where('state', 'exit')->orderBy('created_at')->get();
    $this->assertCount(2, $historyExits);
    $this->assertEquals(['200', '300'], $historyExits->pluck('amount')->all());

    $this->assertEquals(500, Payment::where('code', '700001')->first()->paid);
  }
}