<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Back\Employee;
use App\Models\Back\System;

class SignUpRecordTest extends TestCase {
  use RefreshDatabase;

  public function test_sign_up_record_creates_client_and_setting(): void {
    $employee = new Employee();
    $employee->code = 'ADM1';
    $employee->fname = 'Admin';
    $employee->lname = 'User';
    $employee->job_role = 'admin';
    $employee->phone = '01000000000';
    $employee->email = 'admin@test.local';
    $employee->password = bcrypt('password');
    $employee->save();

    $system = new System();
    $system->code = 'SYS1';
    $system->name = 'gold';
    $system->amount = '150';
    $system->defult = 'true';
    $system->code_features = 'FEAT1';
    $system->duration = '30';
    $system->save();

    $response = $this->actingAs($employee, 'employee')
      ->from('/records')
      ->post(route('signUpRecord'), [
        'fname' => 'New',
        'lname' => 'Client',
        'phone' => '01000000011',
        'email' => 'newclient@test.local',
        'password' => 'secret123',
      ]);

    $response->assertRedirect('/records');
    $this->assertDatabaseHas('clients', ['fname' => 'New', 'lname' => 'Client']);
  }
}
