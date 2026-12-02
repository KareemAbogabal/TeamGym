<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Payment;
use App\Models\Back\RequestsPayment;
use App\Models\Back\Supplement;
use App\Models\Back\Imports;
use App\Models\Coach\Membership;
use App\Services\ClientPurchaseSummary;
use App\Services\ClientPaymentSummary;
use App\Services\ClientMembershipSummary;

class ClientDataSummaryTest extends TestCase {
  use RefreshDatabase;

  private Client $client;

  protected function setUp(): void {
    parent::setUp();

    $employee = new \App\Models\Back\Employee();
    $employee->code = 'ADM1';
    $employee->fname = 'Admin';
    $employee->lname = 'User';
    $employee->job_role = 'admin';
    $employee->phone = '01000000000';
    $employee->email = 'admin@test.local';
    $employee->password = bcrypt('password');
    $employee->save();

    $this->client = new Client();
    $this->client->code = 'CL1';
    $this->client->fname = 'Jane';
    $this->client->lname = 'Doe';
    $this->client->email = 'cl1@test.local';
    $this->client->phone = '0100000000';
    $this->client->category = 'gold';
    $this->client->password = bcrypt('x');
    $this->client->save();
  }

  public function test_purchase_summary_uses_payments_not_requests(): void {
    $rp = new RequestsPayment();
    $rp->code = 'RP1';
    $rp->code_client = 'CL1';
    $rp->fname = 'Jane';
    $rp->lname = 'Doe';
    $rp->order_name = 'Whey';
    $rp->amount = '300';
    $rp->state = 'request';
    $rp->payday = 'daily';
    $rp->code_employee = 'ADM1';
    $rp->save();

    $supplement = new Supplement();
    $supplement->code = 'SUP1';
    $supplement->name = 'Whey';
    $supplement->description = 'desc';
    $supplement->img = 'x.png';
    $supplement->amount = '300';
    $supplement->save();

    $payment = new Payment();
    $payment->code = 'PAY1';
    $payment->code_client = 'CL1';
    $payment->code_employee = 'ADM1';
    $payment->code_supplements = 'SUP1';
    $payment->code_request_payment = 'RP1';
    $payment->order_name = 'Whey';
    $payment->type = 'supplement';
    $payment->amount = 300;
    $payment->paid = 100;
    $payment->payday = 'daily';
    $payment->paymonth = 'january';
    $payment->save();

    $summary = app(ClientPurchaseSummary::class)->forClient($this->client);

    $this->assertCount(1, $summary['purchases']);
    $this->assertEquals('Whey', $summary['purchases'][0]['product_name']);
    $this->assertEquals(300.0, $summary['totals']['total']);
    $this->assertEquals(100.0, $summary['totals']['paid']);
    $this->assertEquals(200.0, $summary['totals']['remaining']);
  }

  public function test_payment_summary_does_not_count_unpaid_as_collected(): void {
    $payment = new Payment();
    $payment->code = 'PAY2';
    $payment->code_client = 'CL1';
    $payment->code_employee = 'ADM1';
    $payment->order_name = 'gold';
    $payment->type = 'system';
    $payment->amount = 150;
    $payment->paid = 0;
    $payment->payday = 'daily';
    $payment->paymonth = 'january';
    $payment->save();

    $summary = app(ClientPaymentSummary::class)->forClient($this->client);

    $this->assertEquals(150.0, $summary['totals']['total']);
    $this->assertEquals(0.0, $summary['totals']['paid']);
    $this->assertEquals(150.0, $summary['totals']['remaining']);
    $this->assertEquals(1, $summary['totals']['pending_count']);
  }

  public function test_membership_summary_does_not_fabricate_expiry_or_start(): void {
    $membership = new Membership();
    $membership->code_client = 'CL1';
    $membership->package_name = 'gold';
    $membership->status = 'active';
    $membership->starts_at = null;
    $membership->ends_at = null;
    $membership->amount = 150;
    $membership->paid = 150;
    $membership->save();

    $summary = app(ClientMembershipSummary::class)->forClient($this->client);

    $this->assertTrue($summary['memberships'][0]['is_active']);
    $this->assertNull($summary['system_subscription']);
    $this->assertNull($summary['memberships'][0]['starts_at']);
    $this->assertNull($summary['memberships'][0]['ends_at']);
  }

  public function test_expired_membership_is_not_active(): void {
    $membership = new Membership();
    $membership->code_client = 'CL1';
    $membership->package_name = 'gold';
    $membership->status = 'active';
    $membership->starts_at = now()->subMonth();
    $membership->ends_at = now()->subDay();
    $membership->amount = 150;
    $membership->paid = 150;
    $membership->save();

    $summary = app(ClientMembershipSummary::class)->forClient($this->client);

    $this->assertFalse($summary['memberships'][0]['is_active']);
  }
}
