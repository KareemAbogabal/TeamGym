<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Back\History;
use App\Models\Back\Payment;
use App\Models\Back\PaymentRegistry;
use App\Models\Back\RequestsPayment;
use App\Models\Back\Supplement;

class LogoutAuditTest extends TestCase {
  use RefreshDatabase;

  private function makeClient(string $code): Client {
    $c = new Client();
    $c->code = $code;
    $c->fname = 'Jane';
    $c->lname = 'Doe';
    $c->email = $code . '@test.local';
    $c->phone = '0100000000';
    $c->category = 'gold';
    $c->password = bcrypt('x');
    $c->save();
    return $c;
  }

  private function makeEmployee(string $code): Employee {
    $e = new Employee();
    $e->code = $code;
    $e->fname = 'Coach';
    $e->lname = 'One';
    $e->job_role = 'employee';
    $e->phone = '01000000000';
    $e->email = $code . '@test.local';
    $e->password = bcrypt('x');
    $e->save();
    return $e;
  }

  public function test_logout_records_installment_summary_in_history(): void {
    $client = $this->makeClient('CL1');
    $this->makeEmployee('EMP1');

    $supplement = new Supplement();
    $supplement->code = '900001';
    $supplement->name = 'Whey';
    $supplement->description = 'd';
    $supplement->img = 'x.png';
    $supplement->amount = '1000';
    $supplement->save();

    $request = new RequestsPayment();
    $request->code = '600001';
    $request->code_client = 'CL1';
    $request->fname = 'Jane';
    $request->lname = 'Doe';
    $request->order_name = 'Whey';
    $request->amount = '1000';
    $request->state = 'acceptance';
    $request->payday = 'Monday';
    $request->code_employee = 'EMP1';
    $request->code_supplements = '900001';
    $request->save();

    $payment = new Payment();
    $payment->code = '700001';
    $payment->code_client = 'CL1';
    $payment->code_employee = 'EMP1';
    $payment->code_supplements = '900001';
    $payment->code_request_payment = '600001';
    $payment->order_name = 'Whey';
    $payment->type = 'supplement';
    $payment->paymonth = 'september';
    $payment->payday = 'Monday';
    $payment->amount = 1000;
    $payment->paid = 200;
    $payment->save();

    $registry = new PaymentRegistry();
    $registry->code = '800001';
    $registry->order_name = 'Whey';
    $registry->type = 'supplement';
    $registry->amount = '200';
    $registry->paymonth = 'september';
    $registry->code_payments = '700001';
    $registry->code_employee = 'EMP1';
    $registry->save();

    $this->actingAs($client, 'client')
      ->post(route('logOutClient'))
      ->assertRedirect(route('front'));

    $history = History::where('state', 'logout')->first();
    $this->assertNotNull($history);
    $this->assertEquals('CL1', $history->code_client);
    $this->assertEquals('200', $history->amount);
    $this->assertStringContainsString('Whey', $history->attachment);
    $this->assertStringContainsString('paid 200', $history->attachment);
  }

  public function test_logout_without_installments_writes_no_history_row(): void {
    $client = $this->makeClient('CL2');

    $this->actingAs($client, 'client')
      ->post(route('logOutClient'))
      ->assertRedirect(route('front'));

    $this->assertEquals(0, History::where('state', 'logout')->count());
  }
}
