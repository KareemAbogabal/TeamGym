<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Back\System;
use App\Models\Back\Payment;
use App\Models\Back\RequestsPayment;
use App\Models\Back\CustomerRequests;

class CustomerRequestFlowTest extends TestCase {
  use RefreshDatabase;

  private Employee $reception;

  protected function setUp(): void {
    parent::setUp();
    $this->reception = new Employee();
    $this->reception->code = 'REC1';
    $this->reception->fname = 'Rec';
    $this->reception->lname = 'Eption';
    $this->reception->job_role = 'reception';
    $this->reception->phone = '01000000000';
    $this->reception->email = 'rec1@test.local';
    $this->reception->password = bcrypt('x');
    $this->reception->save();

    $sys = new System();
    $sys->code = 'SYS1';
    $sys->name = 'Gold';
    $sys->code_features = 'F1';
    $sys->defult = 'false';
    $sys->amount = '1000';
    $sys->duration = '1';
    $sys->save();
  }

  private function makeClient(string $code, string $fname, string $lname): Client {
    $c = new Client();
    $c->code = $code;
    $c->fname = $fname;
    $c->lname = $lname;
    $c->email = $code . '@test.local';
    $c->phone = '0100000000';
    $c->category = 'silver';
    $c->password = bcrypt('x');
    $c->save();
    return $c;
  }

  private function makeRequest(string $code, ?string $clientCode, string $fname, string $lname): CustomerRequests {
    $r = new CustomerRequests();
    $r->code = $code;
    $r->code_client = $clientCode;
    $r->code_order = 'SYS1';
    $r->fname = $fname;
    $r->lname = $lname;
    $r->phone = '0100000000';
    $r->type = 'system';
    $r->state = 'request';
    $r->system = 'Gold';
    $r->amount = 1000;
    $r->paid = 0;
    $r->save();
    return $r;
  }

  private function payload(array $overrides = []): array {
    return array_merge([
      'id_request' => 1,
      'code_order' => 'SYS1',
      'fname' => 'Jane',
      'lname' => 'Doe',
      'phone' => '0100000000',
      'order_name' => 'Gold',
      'action' => 'acceptance',
      'paid' => '0',
    ], $overrides);
  }

  public function test_subscription_request_can_be_sent_only_once(): void {
    $this->makeClient('CL1', 'Jane', 'Doe');
    $this->makeRequest('CR1', 'CL1', 'Jane', 'Doe');

    $this->actingAs($this->reception, 'employee')->from('/requests')
      ->post(route('customerRequests'), $this->payload())
      ->assertRedirect('/requests');
    $this->assertEquals('waiting', CustomerRequests::first()->state);

    $this->actingAs($this->reception, 'employee')->from('/requests')
      ->post(route('customerRequests'), $this->payload(['action' => 'send']));
    $this->assertEquals('acceptance', CustomerRequests::first()->state);
    $this->assertEquals(1, RequestsPayment::count());

    $this->actingAs($this->reception, 'employee')->from('/requests')
      ->post(route('customerRequests'), $this->payload(['action' => 'send']))
      ->assertSessionHasErrors('error');
    $this->assertEquals(1, RequestsPayment::count());
  }

  public function test_send_binds_payment_to_the_request_client_not_the_form_name(): void {
    $own = $this->makeClient('CL1', 'Jane', 'Doe');
    $this->makeClient('CL2', 'Other', 'Person');
    $this->makeRequest('CR1', 'CL1', 'Jane', 'Doe');

    $this->actingAs($this->reception, 'employee')->from('/requests')
      ->post(route('customerRequests'), $this->payload());

    $this->actingAs($this->reception, 'employee')->from('/requests')
      ->post(route('customerRequests'), $this->payload([
        'action' => 'send',
        'fname' => 'Other',
        'lname' => 'Person',
      ]));

    $requestPayment = RequestsPayment::first();
    $this->assertNotNull($requestPayment);
    $this->assertEquals('CL1', $requestPayment->code_client);
  }

  public function test_guest_subscription_creates_client_and_payment_once(): void {
    $this->makeRequest('CR2', null, 'Guest', 'User');

    $this->actingAs($this->reception, 'employee')->from('/requests')
      ->post(route('customerRequests'), $this->payload([
        'fname' => 'Guest',
        'lname' => 'User',
      ]));

    $this->actingAs($this->reception, 'employee')->from('/requests')
      ->post(route('customerRequests'), $this->payload([
        'action' => 'send',
        'fname' => 'Guest',
        'lname' => 'User',
      ]));

    $request = CustomerRequests::first();
    $this->assertEquals('acceptance', $request->state);
    $this->assertNotNull($request->code_client);
    $this->assertEquals(1, Client::count());
    $this->assertEquals(1, Payment::count());

    $this->actingAs($this->reception, 'employee')->from('/requests')
      ->post(route('customerRequests'), $this->payload([
        'action' => 'send',
        'fname' => 'Guest',
        'lname' => 'User',
      ]))
      ->assertSessionHasErrors('error');

    $this->assertEquals(1, Client::count());
    $this->assertEquals(1, Payment::count());
    $this->assertEquals(1, RequestsPayment::count());
  }
}
