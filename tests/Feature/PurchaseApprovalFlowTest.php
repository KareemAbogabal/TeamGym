<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Back\Supplement;
use App\Models\Back\System;
use App\Models\Back\CustomerRequests;
use App\Models\Back\RequestsPayment;
use App\Models\Back\Payment;
use App\Models\Back\PaymentRegistry;
use App\Models\Back\Activity;
use App\Models\Coach\ClientQrCode;
use Carbon\Carbon;

class PurchaseApprovalFlowTest extends TestCase {
  use RefreshDatabase;

  private Client $client;
  private Employee $admin;
  private Employee $trainer;

  protected function setUp(): void {
    parent::setUp();
    Carbon::setTestNow(Carbon::create(2026, 9, 19, 12, 0, 0));

    $this->client = new Client();
    $this->client->code = 'CL1';
    $this->client->fname = 'Jane';
    $this->client->lname = 'Doe';
    $this->client->email = 'jane@test.local';
    $this->client->phone = '01000000001';
    $this->client->category = 'gold';
    $this->client->password = bcrypt('x');
    $this->client->save();

    $this->admin = new Employee();
    $this->admin->code = 'ADM1';
    $this->admin->fname = 'Boss';
    $this->admin->lname = 'Man';
    $this->admin->job_role = 'admin';
    $this->admin->phone = '01000000002';
    $this->admin->email = 'boss@test.local';
    $this->admin->password = bcrypt('x');
    $this->admin->save();

    $this->trainer = new Employee();
    $this->trainer->code = 'TR1';
    $this->trainer->fname = 'Tina';
    $this->trainer->lname = 'Trainer';
    $this->trainer->job_role = 'trainer';
    $this->trainer->phone = '01000000003';
    $this->trainer->email = 'tr1@test.local';
    $this->trainer->password = bcrypt('x');
    $this->trainer->save();
  }

  protected function tearDown(): void {
    Carbon::setTestNow();
    parent::tearDown();
  }

  private function makeSupplement(string $code, string $name, string $amount): Supplement {
    $s = new Supplement();
    $s->code = $code;
    $s->name = $name;
    $s->description = 'desc';
    $s->img = 'x.png';
    $s->amount = $amount;
    $s->save();
    return $s;
  }

  private function makeSystem(string $code, string $name, string $amount): System {
    $s = new System();
    $s->code = $code;
    $s->name = $name;
    $s->code_features = 'FT1';
    $s->defult = 'false';
    $s->amount = $amount;
    $s->duration = '1';
    $s->save();
    return $s;
  }

  private function makeCustomerRequest(string $type, string $codeOrder, int $amount): CustomerRequests {
    $r = new CustomerRequests();
    $r->code = 'REQ-' . $codeOrder;
    $r->code_client = $this->client->code;
    $r->code_order = $codeOrder;
    $r->fname = 'Jane';
    $r->lname = 'Doe';
    $r->phone = '01000000001';
    $r->type = $type;
    $r->state = 'request';
    $r->amount = $amount;
    $r->paid = 0;
    $r->save();
    return $r;
  }

  public function test_supplement_request_approval_creates_installment_payment(): void {
    $this->makeSupplement('500001', 'Whey', '500');
    $cr = $this->makeCustomerRequest('supplement', '500001', 500);

    $this->actingAs($this->admin, 'employee')->from('/requests')
      ->post(route('customerRequests'), [
        'id_request' => $cr->id,
        'code_order' => '500001',
        'fname' => 'Jane',
        'lname' => 'Doe',
        'phone' => '01000000001',
        'order_name' => 'Whey',
        'action' => 'acceptance',
      ])->assertRedirect('/requests');

    $this->assertEquals('waiting', $cr->fresh()->state);

    $this->actingAs($this->admin, 'employee')->from('/requests')
      ->post(route('customerRequests'), [
        'id_request' => $cr->id,
        'code_order' => '500001',
        'fname' => 'Jane',
        'lname' => 'Doe',
        'phone' => '01000000001',
        'order_name' => 'Whey',
        'action' => 'send',
      ])->assertRedirect('/requests');

    $requestPayment = RequestsPayment::where('code_client', 'CL1')->first();
    $this->assertNotNull($requestPayment);
    $this->assertEquals('acceptance', $requestPayment->state);
    $this->assertEquals('500001', $requestPayment->code_supplements);

    $payment = Payment::where('code_client', 'CL1')->first();
    $this->assertNotNull($payment);
    $this->assertEquals('supplement', $payment->type);
    $this->assertEquals('500001', $payment->code_supplements);
    $this->assertEquals(500, (int) $payment->amount);
    $this->assertEquals(0, (int) $payment->paid);
    $this->assertEquals($requestPayment->code, $payment->code_request_payment);

    $this->assertEquals('acceptance', $cr->fresh()->state);
    $this->assertEquals($payment->code, $cr->fresh()->code_payment);
  }

  public function test_supplement_request_send_before_acceptance_is_rejected(): void {
    $this->makeSupplement('500009', 'Whey', '500');
    $cr = $this->makeCustomerRequest('supplement', '500009', 500);

    $this->actingAs($this->admin, 'employee')->from('/requests')
      ->post(route('customerRequests'), [
        'id_request' => $cr->id,
        'code_order' => '500009',
        'fname' => 'Jane',
        'lname' => 'Doe',
        'phone' => '01000000001',
        'order_name' => 'Whey',
        'action' => 'send',
      ])->assertSessionHasErrors('error');

    $this->assertEquals(0, RequestsPayment::count());
    $this->assertEquals(0, Payment::count());
    $this->assertEquals('request', $cr->fresh()->state);
  }

  public function test_system_request_for_existing_client_creates_request_payment_without_invoice(): void {
    $this->makeSystem('500002', 'Gold', '1000');
    $cr = $this->makeCustomerRequest('system', '500002', 1000);

    $this->actingAs($this->admin, 'employee')->from('/requests')
      ->post(route('customerRequests'), [
        'id_request' => $cr->id,
        'code_order' => '500002',
        'fname' => 'Jane',
        'lname' => 'Doe',
        'phone' => '01000000001',
        'order_name' => 'Gold',
        'action' => 'acceptance',
        'code_trainer' => 'TR1',
      ]);

    $this->actingAs($this->admin, 'employee')->from('/requests')
      ->post(route('customerRequests'), [
        'id_request' => $cr->id,
        'code_order' => '500002',
        'fname' => 'Jane',
        'lname' => 'Doe',
        'phone' => '01000000001',
        'order_name' => 'Gold',
        'action' => 'send',
      ]);

    $requestPayment = RequestsPayment::where('code_client', 'CL1')->first();
    $this->assertNotNull($requestPayment);
    $this->assertEquals('request', $requestPayment->state);
    $this->assertEquals('500002', $requestPayment->code_systems);
    $this->assertEquals(0, Payment::where('code_client', 'CL1')->count());
    $this->assertEquals('acceptance', $cr->fresh()->state);
  }

  public function test_add_requests_creates_pending_request_payment(): void {
    $this->makeSupplement('500003', 'Whey', '500');

    $this->actingAs($this->admin, 'employee')->from('/records')
      ->post(route('addRequests'), [
        'fname' => 'Jane',
        'lname' => 'Doe',
        'order_name' => 'Whey',
        'attachment' => '500003',
        'amount' => '500',
      ])->assertRedirect('/records');

    $requestPayment = RequestsPayment::where('code_client', 'CL1')->first();
    $this->assertNotNull($requestPayment);
    $this->assertEquals('request', $requestPayment->state);
    $this->assertEquals('500003', $requestPayment->code_supplements);
    $this->assertEquals(0, Payment::count());
  }

  public function test_paid_installment_registration_updates_paid_and_registry(): void {
    $this->makeSupplement('500004', 'Whey', '500');
    $cr = $this->makeCustomerRequest('supplement', '500004', 500);

    $this->actingAs($this->admin, 'employee')->from('/requests')
      ->post(route('customerRequests'), [
        'id_request' => $cr->id,
        'code_order' => '500004',
        'fname' => 'Jane',
        'lname' => 'Doe',
        'phone' => '01000000001',
        'order_name' => 'Whey',
        'action' => 'acceptance',
      ]);

    $this->actingAs($this->admin, 'employee')->from('/requests')
      ->post(route('customerRequests'), [
        'id_request' => $cr->id,
        'code_order' => '500004',
        'fname' => 'Jane',
        'lname' => 'Doe',
        'phone' => '01000000001',
        'order_name' => 'Whey',
        'action' => 'send',
        'paid' => '200',
      ]);

    $payment = Payment::where('code_client', 'CL1')->first();
    $this->assertNotNull($payment);
    $this->assertEquals(200, (int) $payment->paid);
    $this->assertEquals(1, PaymentRegistry::where('code_payments', $payment->code)->count());
    $this->assertEquals('acceptance', $cr->fresh()->state);
    $this->assertEquals(200, (int) $cr->fresh()->paid);
  }

  private function makeExercise(string $code, int $times, int $visits = 0): Activity {
    $a = new Activity();
    $a->code = $code;
    $a->code_client = 'CL1';
    $a->code_employee = 'ADM1';
    $a->name = 'Workout ' . $code;
    $a->description = 'desc';
    $a->state = 'exercise';
    $a->day = Carbon::now('Africa/Cairo')->format('l');
    $a->month = Carbon::now('Africa/Cairo')->format('m');
    $a->times = $times;
    $a->visits = $visits;
    $a->statement = 'true';
    $a->code_attachments = $code . '-att';
    $a->save();
    return $a;
  }

  public function test_insert_pay_day_increments_visits_and_completes_only_at_limit(): void {
    $this->makeExercise('W1', 3, 0);

    $post = fn () => $this->withCookie('login_client', 'CL1')
      ->actingAs($this->client, 'client')
      ->post(route('insertExerciseDay'), ['code' => 'W1']);

    $post()->assertOk();
    $this->assertDatabaseHas('activities', ['code' => 'W1', 'visits' => 1, 'statement' => 'true']);

    $post()->assertOk();
    $this->assertDatabaseHas('activities', ['code' => 'W1', 'visits' => 2, 'statement' => 'true']);

    $post()->assertOk();
    $this->assertDatabaseHas('activities', ['code' => 'W1', 'visits' => 3, 'statement' => 'false']);
  }

  private function activeIdentityCode(): ClientQrCode {
    return ClientQrCode::where('code_client', 'CL1')
      ->where('purpose', 'client_identity')
      ->where('status', 'active')
      ->firstOrFail();
  }

  public function test_my_qr_page_reissues_stale_code_and_rotate_replaces_it(): void {
    $this->assertEquals(1, ClientQrCode::where('code_client', 'CL1')->where('purpose', 'client_identity')->where('status', 'active')->count());
    $createdOnSignup = $this->activeIdentityCode()->id;

    $this->actingAs($this->client, 'client')
      ->get(route('myQr'))
      ->assertOk();

    $this->assertEquals(1, ClientQrCode::where('code_client', 'CL1')->where('purpose', 'client_identity')->where('status', 'active')->count());
    $this->assertEquals(1, ClientQrCode::where('code_client', 'CL1')->where('purpose', 'client_identity')->where('status', 'revoked')->count());
    $afterPage = $this->activeIdentityCode()->id;
    $this->assertNotEquals($createdOnSignup, $afterPage);

    $this->actingAs($this->client, 'client')
      ->post(route('myQr.rotate'))
      ->assertRedirect();

    $this->assertEquals(1, ClientQrCode::where('code_client', 'CL1')->where('purpose', 'client_identity')->where('status', 'active')->count());
    $this->assertEquals(2, ClientQrCode::where('code_client', 'CL1')->where('purpose', 'client_identity')->where('status', 'revoked')->count());
    $this->assertNotEquals($afterPage, $this->activeIdentityCode()->id);
  }
}
