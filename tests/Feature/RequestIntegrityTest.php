<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Back\RequestsPayment;
use App\Models\Back\Payment;
use App\Models\Back\Supplement;
use App\Models\Back\System;
use App\Models\Back\Imports;
use App\Models\Back\PaymentRegistry;
use Carbon\Carbon;

class RequestIntegrityTest extends TestCase {
  use RefreshDatabase;

  private Client $client;
  private Client $other;
  private Employee $admin;

  protected function setUp(): void {
    parent::setUp();
    $this->client = $this->makeClient('CL1', 'Jane', 'Doe');
    $this->other = $this->makeClient('CL2', 'Sam', 'Smith');
    $this->admin = $this->makeEmployee('ADM1', 'admin');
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

  private function makeRequestPayment(string $code, string $state, string $clientCode = 'CL1'): RequestsPayment {
    $r = new RequestsPayment();
    $r->code = $code;
    $r->code_client = $clientCode;
    $r->fname = 'Jane';
    $r->lname = 'Doe';
    $r->order_name = 'Whey';
    $r->amount = '500';
    $r->state = $state;
    $r->payday = 'Monday';
    $r->save();
    return $r;
  }

  private function makeSupplementWithStock(string $code, string $importCode, int $quantity): void {
    $s = new Supplement();
    $s->code = $code;
    $s->name = 'Whey';
    $s->description = 'desc';
    $s->img = 'x.png';
    $s->amount = '500';
    $s->save();

    $i = new Imports();
    $i->code = $importCode;
    $i->code_employee = 'ADM1';
    $i->name = 'Whey';
    $i->state = 'import';
    $i->type = 'supplement';
    $i->amount = '100';
    $i->quantity = $quantity;
    $i->code_supplements = $code;
    $i->save();
  }

  public function test_already_processed_request_cannot_be_accepted_again(): void {
    $this->makeRequestPayment('RP1', 'acceptance');

    $response = $this->actingAs($this->admin, 'employee')
      ->from('/requests')
      ->post(route('addPayments'), [
        'fname' => 'Jane',
        'lname' => 'Doe',
        'code_client' => 'CL1',
        'order_name' => 'Whey',
        'amount' => '500',
        'payday' => 'Monday',
        'action' => 'acceptance',
        'code_request_payment' => 'RP1',
      ]);

    $response->assertRedirect('/requests');
    $response->assertSessionHasErrors('error');
    $this->assertEquals(0, Payment::count());
  }

  public function test_requests_page_table_has_no_inline_accept_reject_buttons(): void {
    $this->makeRequestPayment('RP3', 'request');

    $response = $this->actingAs($this->admin, 'employee')->get(route('requests'));

    $response->assertOk();
    $response->assertDontSee('row-request-actions', false);
  }

  public function test_requests_edit_card_renders_info_card_with_close_reject_approve(): void {
    $this->makeRequestPayment('RP5', 'request');

    $response = $this->actingAs($this->admin, 'employee')->get(route('requests'));

    $response->assertOk();
    $response->assertSee('data-state="edit"', false);
    $response->assertSee('data-follow="edit-card"', false);
    $response->assertSee('class="code_request_payment"', false);
    $response->assertSee('close-profile', false);
    $response->assertSee('name="action" value="reject"', false);
    $response->assertSee('name="action" value="acceptance"', false);
    $response->assertSee('Approve', false);
  }

  public function test_add_payment_uses_locked_request_client_not_form_value(): void {
    $this->makeSupplementWithStock('SUP1', 'IMP1', 5);
    $this->makeRequestPayment('RP2', 'request');

    $this->actingAs($this->admin, 'employee')
      ->from('/requests')
      ->post(route('addPayments'), [
        'fname' => 'Jane',
        'lname' => 'Doe',
        'code_client' => 'CL2',
        'code_supplements' => 'SUP1',
        'order_name' => 'Whey',
        'amount' => '500',
        'payday' => 'Monday',
        'action' => 'acceptance',
        'code_request_payment' => 'RP2',
      ]);

    $payment = Payment::latest('id')->first();
    $this->assertNotNull($payment);
    $this->assertEquals('CL1', $payment->code_client);
    $this->assertEquals('acceptance', RequestsPayment::where('code', 'RP2')->first()->state);
  }

  public function test_stock_never_goes_negative_and_missing_product_is_safe(): void {
    $this->makeSupplementWithStock('SUP2', 'IMP2', 1);

    Imports::updateQuantit('SUP2', null, 5);
    $this->assertEquals(0, Imports::where('code', 'IMP2')->first()->quantity);

    Imports::updateQuantit('NOPE', null);
    $this->assertTrue(true);
  }

  private function makeNumericSupplement(string $code): void {
    $s = new Supplement();
    $s->code = $code;
    $s->name = 'Whey';
    $s->description = 'desc';
    $s->img = 'x.png';
    $s->amount = '1000';
    $s->save();
  }

  private function makeInstallmentPayment(string $code, string $supplementCode, string $requestPaymentCode, int $paid): Payment {
    $p = new Payment();
    $p->code = $code;
    $p->code_client = 'CL1';
    $p->code_employee = 'ADM1';
    $p->code_supplements = $supplementCode;
    $p->code_request_payment = $requestPaymentCode;
    $p->order_name = 'Whey';
    $p->type = 'supplement';
    $p->paymonth = strtolower(Carbon::now('Africa/Cairo')->format('F'));
    $p->payday = 'Monday';
    $p->amount = 1000;
    $p->paid = $paid;
    $p->save();
    return $p;
  }

  private function makeAcceptedRequestPayment(string $code, string $supplementCode, string $state): void {
    $r = new RequestsPayment();
    $r->code = $code;
    $r->code_client = 'CL1';
    $r->fname = 'Jane';
    $r->lname = 'Doe';
    $r->code_supplements = $supplementCode;
    $r->order_name = 'Whey';
    $r->amount = '1000';
    $r->state = $state;
    $r->payday = 'Monday';
    $r->code_employee = 'ADM1';
    $r->save();
  }

  public function test_installment_registration_without_accepted_request_is_rejected(): void {
    $this->makeNumericSupplement('900001');
    $this->makeAcceptedRequestPayment('600001', '900001', 'request');
    $this->makeInstallmentPayment('700001', '900001', '600001', 0);

    $this->actingAs($this->admin, 'employee')->from('/records')
      ->post(route('registrationRequestsPayment'), [
        'fname' => 'Jane',
        'lname' => 'Doe',
        'attachment' => '900001',
        'amount' => '200',
      ])
      ->assertSessionHasErrors('RequestsPayment');

    $this->assertEquals(0, Payment::where('code', '700001')->first()->paid);
    $this->assertEquals(0, PaymentRegistry::count());
  }

  public function test_installment_registration_records_payment_when_accepted(): void {
    $this->makeNumericSupplement('900002');
    $this->makeAcceptedRequestPayment('600002', '900002', 'acceptance');
    $this->makeInstallmentPayment('700002', '900002', '600002', 0);

    $this->actingAs($this->admin, 'employee')->from('/records')
      ->post(route('registrationRequestsPayment'), [
        'fname' => 'Jane',
        'lname' => 'Doe',
        'attachment' => '900002',
        'amount' => '200',
      ]);

    $this->assertEquals(200, Payment::where('code', '700002')->first()->paid);
    $this->assertEquals(1, PaymentRegistry::count());
  }

  public function test_installment_registration_with_unknown_client_returns_error(): void {
    $this->actingAs($this->admin, 'employee')->from('/records')
      ->post(route('registrationRequestsPayment'), [
        'fname' => 'Ghost',
        'lname' => 'User',
        'attachment' => '900003',
        'amount' => '200',
      ])
      ->assertSessionHasErrors('error');

    $this->assertEquals(0, PaymentRegistry::count());
  }

  public function test_add_requests_with_unknown_client_returns_error(): void {
    $this->actingAs($this->admin, 'employee')
      ->from('/requests')
      ->post(route('addRequests'), [
        'fname' => 'Ghost',
        'lname' => 'User',
        'order_name' => 'Whey',
        'attachment' => 'SUP1',
        'amount' => '500',
      ])
      ->assertRedirect('/requests')
      ->assertSessionHasErrors('error');

    $this->assertEquals(0, RequestsPayment::count());
  }

  public function test_add_requests_product_stores_supplement_code_and_name(): void {
    $this->makeSupplementWithStock('SUP9', 'IMP9', 3);

    $this->actingAs($this->admin, 'employee')->from('/records')
      ->post(route('addRequests'), [
        'fname' => 'Jane',
        'lname' => 'Doe',
        'order_name' => 'Whey',
        'attachment' => 'SUP9',
        'amount' => '500',
      ])
      ->assertRedirect('/records')
      ->assertSessionHasNoErrors();

    $request = RequestsPayment::latest('id')->first();
    $this->assertNotNull($request);
    $this->assertEquals('CL1', $request->code_client);
    $this->assertEquals('SUP9', $request->code_supplements);
    $this->assertEquals('Whey', $request->order_name);
    $this->assertEquals('request', $request->state);
  }

  public function test_add_requests_training_program_stores_system_code(): void {
    $system = new System();
    $system->code = 'SYS9';
    $system->name = 'Gold Plan';
    $system->amount = '800';
    $system->defult = 'false';
    $system->code_features = 'FEAT9';
    $system->duration = '30';
    $system->save();

    $this->actingAs($this->admin, 'employee')->from('/records')
      ->post(route('addRequests'), [
        'fname' => 'Jane',
        'lname' => 'Doe',
        'order_name' => 'Gold Plan',
        'attachment' => 'SYS9',
        'amount' => '800',
      ])
      ->assertRedirect('/records')
      ->assertSessionHasNoErrors();

    $request = RequestsPayment::latest('id')->first();
    $this->assertNotNull($request);
    $this->assertEquals('SYS9', $request->code_systems);
    $this->assertEquals('Gold Plan', $request->order_name);
  }
}
