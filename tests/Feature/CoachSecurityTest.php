<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Back\SettingCompany;
use App\Models\Back\SettingEmployee;
use App\Models\Back\Record;
use App\Models\Back\History;
use App\Models\Coach\CoachProfile;
use App\Models\Coach\CoachAssignment;
use App\Models\Coach\AttendanceSession;
use App\Models\Coach\InbodyMeasurement;
use App\Models\Coach\ClientGoal;
use App\Enums\CoachRequestStatus;
use App\Enums\CoachRequestDirection;

/**
 * Regression coverage for the coach impersonation fix and workspace authorization.
 */
class CoachSecurityTest extends TestCase {
  use RefreshDatabase;

  private Client $client;
  private Client $otherClient;
  private Employee $coach;
  private Employee $otherCoach;
  private Employee $admin;
  private Employee $reception;

  protected function setUp(): void {
    parent::setUp();

    $this->client = $this->makeClient('C001');
    $this->otherClient = $this->makeClient('C002');

    $this->coach = $this->makeEmployee('EMP1', 'coach');
    $this->otherCoach = $this->makeEmployee('EMP2', 'coach');
    $this->admin = $this->makeEmployee('ADM1', 'admin');
    $this->reception = $this->makeEmployee('REC1', 'reception');

    CoachProfile::create([
      'code_employee' => 'EMP1',
      'specialization' => 'Strength',
      'max_active_clients' => 5,
      'is_active' => true,
    ]);
    CoachProfile::create([
      'code_employee' => 'EMP2',
      'specialization' => 'Cardio',
      'max_active_clients' => 5,
      'is_active' => true,
    ]);

    $this->ensureEmployeeSettings(['EMP1', 'EMP2', 'ADM1', 'REC1']);
    $this->ensureCompanySettings();
  }

  public function test_request_client_uses_authenticated_coach_not_fabricated_coach(): void {
    $this->actingAs($this->coach, 'employee')
      ->post(route('coachManagement.requestClient'), [
        'code_client' => 'C001',
        'reason' => 'Improve form',
        'code_coach' => 'EMP2',
      ]);

    $assignment = CoachAssignment::where('code_client', 'C001')->first();
    $this->assertNotNull($assignment);
    $this->assertEquals('EMP1', $assignment->code_coach, 'The authenticated coach must be recorded, never the fabricated one.');
    $this->assertEquals(CoachRequestDirection::CoachToClient->value, $assignment->direction);
    $this->assertEquals(CoachRequestStatus::Pending->value, $assignment->status);
  }

  public function test_non_coach_employee_cannot_request_client(): void {
    $this->actingAs($this->reception, 'employee')
      ->post(route('coachManagement.requestClient'), [
        'code_client' => 'C001',
        'reason' => 'nope',
      ]);

    $this->assertEquals(0, CoachAssignment::where('code_client', 'C001')->count());
  }

  public function test_unauthenticated_request_client_is_redirected(): void {
    $this->post(route('coachManagement.requestClient'), ['code_client' => 'C001'])
      ->assertRedirect(route('loginCompany'));

    $this->assertEquals(0, CoachAssignment::where('code_client', 'C001')->count());
  }

  public function test_workspace_lists_only_own_active_clients(): void {
    $this->activeAssignment('EMP1', 'C001');
    $this->activeAssignment('EMP2', 'C002');

    $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace'))
      ->assertOk()
      ->assertViewHas('assignments', function ($assignments) {
        return $assignments->count() === 1
          && $assignments->first()->code_client === 'C001'
          && $assignments->first()->code_coach === 'EMP1';
      });
  }

  public function test_coach_cannot_open_unassigned_clients_workspace(): void {
    $this->activeAssignment('EMP2', 'C002');

    $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace.show', ['code_client' => 'C002']))
      ->assertRedirect(route('coachWorkspace'));
  }

  public function test_own_coach_can_open_assigned_clients_workspace(): void {
    $this->activeAssignment('EMP1', 'C001');

    $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace.show', ['code_client' => 'C001']))
      ->assertOk();
  }

  public function test_admin_can_open_any_coach_workspace(): void {
    $this->activeAssignment('EMP2', 'C002');

    $this->actingAs($this->admin, 'employee')
      ->get(route('coachWorkspace.show', ['code_client' => 'C001']))
      ->assertOk();
  }

  public function test_coach_is_redirected_from_company_pages_to_workspace(): void {
    $this->actingAs($this->coach, 'employee')
      ->get('/records')
      ->assertRedirect(route('coachWorkspace'));

    $this->actingAs($this->coach, 'employee')
      ->get('/users')
      ->assertRedirect(route('coachWorkspace'));
  }

  public function test_coach_can_open_dashboard_company(): void {
    $this->actingAs($this->coach, 'employee')
      ->get(route('dashboardCompany'))
      ->assertOk();
  }

  public function test_coach_dashboard_is_client_scoped(): void {
    $this->activeAssignment('EMP1', 'C001');
    $this->activeAssignment('EMP2', 'C002');

    AttendanceSession::create(['code_client' => 'C001', 'entrance_at' => now()]);
    AttendanceSession::create(['code_client' => 'C002', 'entrance_at' => now()]);
    ClientGoal::create(['code_client' => 'C001', 'code_coach' => 'EMP1', 'title' => 'Done', 'target_value' => 10, 'current_value' => 10, 'unit' => 'kg', 'start_date' => now(), 'target_date' => now()->addMonth(), 'status' => 'achieved']);

    $this->todayEntrance('C001');
    $this->todayEntrance('C002');
    $this->todayLogin('C001', 'EMP1');
    $this->todayLogin('C002', 'EMP2');

    $response = $this->actingAs($this->coach, 'employee')
      ->get(route('dashboardCompany'))
      ->assertOk()
      ->assertViewHas('isCoachDashboard', true)
      ->assertViewHas('systems', fn ($s) => $s['total'] === 1)
      ->assertViewHas('supplements', fn ($s) => $s['total'] === 1)
      ->assertViewHas('imports', fn ($s) => $s['total'] === 1 && (int) $s['lineage'] === 100)
      ->assertViewHas('recordsCount', fn ($c) => $c === 1)
      ->assertViewHas('historyCount', fn ($c) => $c === 1);

    $records = $response->viewData('records');
    $this->assertCount(1, $records);
    $this->assertSame('C001', $records->first()->code_client);
  }

  public function test_coach_dashboard_is_not_client_scoped_for_admin(): void {
    $this->activeAssignment('EMP1', 'C001');
    $this->activeAssignment('EMP2', 'C002');
    $this->todayEntrance('C001');
    $this->todayEntrance('C002');

    $this->actingAs($this->admin, 'employee')
      ->get(route('dashboardCompany'))
      ->assertOk()
      ->assertViewHas('isCoachDashboard', false)
      ->assertViewHas('recordsCount', fn ($c) => $c === 2);
  }

  public function test_coach_can_open_analysis_page_with_client_progress(): void {
    $this->activeAssignment('EMP1', 'C001');
    AttendanceSession::create(['code_client' => 'C001', 'entrance_at' => now()]);
    InbodyMeasurement::create(['code_client' => 'C001', 'measured_at' => now()->subMonths(2), 'weight' => 80, 'pbf' => 20, 'smm' => 32, 'fat_mass' => 16]);
    InbodyMeasurement::create(['code_client' => 'C001', 'measured_at' => now(), 'weight' => 78, 'pbf' => 18.5, 'smm' => 33, 'fat_mass' => 14.4]);
    ClientGoal::create(['code_client' => 'C001', 'code_coach' => 'EMP1', 'title' => 'Reach target', 'target_value' => 75, 'current_value' => 78, 'unit' => 'kg', 'start_date' => now(), 'target_date' => now()->addMonth(), 'status' => 'active']);
    ClientGoal::create(['code_client' => 'C001', 'code_coach' => 'EMP1', 'title' => 'Done', 'target_value' => 10, 'current_value' => 10, 'unit' => 'kg', 'start_date' => now(), 'target_date' => now()->addMonth(), 'status' => 'achieved']);

    $response = $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace.analysis'))
      ->assertOk()
      ->assertViewHas('rows', function ($rows) {
        $row = $rows->first();
        return $rows->count() === 1
          && $row['client']->code === 'C001'
          && $row['delta']['weight'] === -2.0
          && $row['delta']['smm'] === 1.0
          && $row['sessionsLastMonth'] === 1
          && $row['goalsCount'] === 2
          && $row['achievedCount'] === 1;
      });

    $trend = $response->viewData('trend');
    $this->assertCount(2, $trend['labels']);
    $this->assertCount(1, $trend['datasets']);
    $this->assertSame([80.0, 78.0], $trend['datasets'][0]['data']);
  }

  public function test_analysis_lists_only_own_active_clients(): void {
    $this->activeAssignment('EMP1', 'C001');
    $this->activeAssignment('EMP2', 'C002');

    $response = $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace.analysis'))
      ->assertOk();

    $rows = $response->viewData('rows');
    $this->assertCount(1, $rows);
    $this->assertSame('C001', $rows->first()['client']->code);
  }

  public function test_analysis_is_empty_without_active_clients(): void {
    $response = $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace.analysis'))
      ->assertOk()
      ->assertViewHas('rows', fn ($rows) => $rows->isEmpty());
  }

  public function test_non_coach_employee_redirected_from_analysis(): void {
    $this->actingAs($this->reception, 'employee')
      ->get(route('coachWorkspace.analysis'))
      ->assertRedirect(route('coachWorkspace'));
  }

  public function test_coach_is_blocked_from_coach_management_list_but_can_request_client(): void {
    $this->actingAs($this->coach, 'employee')
      ->get(route('coachManagement'))
      ->assertRedirect(route('coachWorkspace'));

    $this->actingAs($this->coach, 'employee')
      ->post(route('coachManagement.requestClient'), [
        'code_client' => 'C001',
        'reason' => 'Improve form',
      ])
      ->assertStatus(302);

    $assignment = CoachAssignment::where('code_client', 'C001')->first();
    $this->assertNotNull($assignment);
    $this->assertEquals('EMP1', $assignment->code_coach);
  }

  public function test_admin_is_not_redirected_from_company_pages(): void {
    $this->actingAs($this->admin, 'employee')
      ->get('/records')
      ->assertStatus(200);
  }

  public function test_coach_can_still_reach_own_workspace_and_logout(): void {
    $this->activeAssignment('EMP1', 'C001');

    $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace'))
      ->assertOk();

    $this->actingAs($this->coach, 'employee')
      ->post(route('logOutEmployee'))
      ->assertRedirect();
  }

  public function test_coach_lands_on_workspace_after_login(): void {
    $this->actingAs($this->coach, 'employee')
      ->get(route('loginCompany'))
      ->assertRedirect(route('dashboardCompany'));

    $this->actingAs($this->admin, 'employee')
      ->get(route('loginCompany'))
      ->assertRedirect(route('dashboardCompany'));
  }

  public function test_coach_sees_only_own_incoming_training_requests(): void {
    $this->pendingRequest('EMP1', 'C001');
    $this->pendingRequest('EMP2', 'C002');

    $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace.requests'))
      ->assertOk()
      ->assertViewHas('requests', function ($requests) {
        return $requests->count() === 1
          && $requests->first()->code_client === 'C001'
          && $requests->first()->code_coach === 'EMP1';
      });
  }

  public function test_coach_can_accept_client_training_request(): void {
    $request = $this->pendingRequest('EMP1', 'C001');

    $this->actingAs($this->coach, 'employee')
      ->post(route('coachWorkspace.request.respond'), [
        'assignment_id' => $request->id,
        'action' => 'accept',
      ])
      ->assertRedirect(route('coachWorkspace.requests'));

    $request->refresh();
    $this->assertEquals(CoachRequestStatus::Active->value, $request->status);
    $this->assertEquals('EMP1', $request->approved_by);
    $this->assertNotNull($request->started_at);
  }

  public function test_coach_can_reject_client_training_request(): void {
    $request = $this->pendingRequest('EMP1', 'C001');

    $this->actingAs($this->coach, 'employee')
      ->post(route('coachWorkspace.request.respond'), [
        'assignment_id' => $request->id,
        'action' => 'reject',
        'note' => 'No capacity',
      ])
      ->assertRedirect(route('coachWorkspace.requests'));

    $request->refresh();
    $this->assertEquals(CoachRequestStatus::Rejected->value, $request->status);
    $this->assertEquals('No capacity', $request->rejection_reason);
  }

  public function test_coach_cannot_respond_to_another_coach_request(): void {
    $request = $this->pendingRequest('EMP2', 'C002');

    $this->actingAs($this->coach, 'employee')
      ->post(route('coachWorkspace.request.respond'), [
        'assignment_id' => $request->id,
        'action' => 'accept',
      ]);

    $request->refresh();
    $this->assertEquals(CoachRequestStatus::Pending->value, $request->status);
  }

  public function test_non_coach_employee_cannot_respond_to_training_request(): void {
    $request = $this->pendingRequest('EMP1', 'C001');

    $this->actingAs($this->reception, 'employee')
      ->post(route('coachWorkspace.request.respond'), [
        'assignment_id' => $request->id,
        'action' => 'accept',
      ]);

    $request->refresh();
    $this->assertEquals(CoachRequestStatus::Pending->value, $request->status);
  }

  public function test_admin_can_still_respond_via_coach_management(): void {
    $request = $this->pendingRequest('EMP1', 'C001');

    $this->actingAs($this->admin, 'employee')
      ->post(route('coachManagement.manage'), [
        'assignment_id' => $request->id,
        'action' => 'approve',
      ]);

    $request->refresh();
    $this->assertEquals(CoachRequestStatus::Active->value, $request->status);
  }

  public function test_coach_can_open_inbody_page_for_own_client(): void {
    $this->activeAssignment('EMP1', 'C001');

    $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace.inbody', ['code_client' => 'C001']))
      ->assertOk()
      ->assertViewHas('client', fn ($client) => $client->code === 'C001');
  }

  public function test_coach_cannot_open_inbody_page_for_unassigned_client(): void {
    $this->activeAssignment('EMP2', 'C002');

    $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace.inbody', ['code_client' => 'C002']))
      ->assertRedirect(route('coachWorkspace'));
  }

  public function test_coach_can_open_workout_editor_for_own_client(): void {
    $this->activeAssignment('EMP1', 'C001');

    $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace.workout', ['code_client' => 'C001']))
      ->assertOk()
      ->assertViewIs('Company.Dashboard.Pages.coach_workspace_workout')
      ->assertViewHas('client', fn ($client) => $client->code === 'C001');
  }

  public function test_coach_cannot_open_workout_editor_for_unassigned_client(): void {
    $this->activeAssignment('EMP2', 'C002');

    $this->actingAs($this->coach, 'employee')
      ->get(route('coachWorkspace.workout', ['code_client' => 'C002']))
      ->assertRedirect(route('coachWorkspace'));
  }

  public function test_admin_can_update_employee_job_role(): void {
    $this->actingAs($this->admin, 'employee')
      ->post(route('updateEmployee'), [
        'code-employee' => 'EMP2',
        'fname-employee' => 'Name',
        'lname-employee' => 'EMP2',
        'email-employee' => 'emp2@x.com',
        'phone-employee' => '01000000000',
        'job_role-employee' => 'Reception',
      ])
      ->assertRedirect();

    $this->assertSame('reception', Employee::where('code', 'EMP2')->value('job_role'));
  }

  public function test_update_employee_rejects_invalid_job_role(): void {
    $this->actingAs($this->admin, 'employee')
      ->post(route('updateEmployee'), [
        'code-employee' => 'EMP2',
        'fname-employee' => 'Name',
        'lname-employee' => 'EMP2',
        'email-employee' => 'emp2@x.com',
        'phone-employee' => '01000000000',
        'job_role-employee' => 'superhero',
      ])
      ->assertSessionHasErrors('job_role-employee');

    $this->assertSame('coach', Employee::where('code', 'EMP2')->value('job_role'));
  }

  public function test_users_page_renders_job_role_selects(): void {
    $response = $this->actingAs($this->admin, 'employee')->get(route('users'));

    $response->assertOk();
    $response->assertSee('<select id="job-role"', false);
    $response->assertSee('<select id="employee-job-edit"', false);
    $response->assertSee('name="job_role"', false);
    $response->assertSee('name="job_role-employee"', false);
  }

  public function test_users_page_renders_display_card_as_profile_tiles(): void {
    $response = $this->actingAs($this->admin, 'employee')->get(route('users'));

    $response->assertOk();
    $response->assertSee('user-data-card', false);
    $response->assertSee('class="info-value code-value"', false);
    $response->assertSee('class="info-value role-value"', false);
    $response->assertSee('class="info-value email-value"', false);
    $response->assertSee('class="info-value phone-value"', false);
    $this->assertSame(
      1,
      substr_count($response->getContent(), 'action="' . route('updateEmployee') . '"'),
      'The update form should live only in the edit card, not the display card.'
    );
  }

  private function makeClient(string $code): Client {
    $c = new Client();
    $c->code = $code;
    $c->fname = 'John';
    $c->lname = $code;
    $c->email = $code . '@x.com';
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
    $e->email = $code . '@x.com';
    $e->password = bcrypt('x');
    $e->save();
    return $e;
  }

  private function ensureEmployeeSettings(array $codes): void {
    foreach ($codes as $code) {
      $setting = new SettingEmployee();
      $setting->code = 'SE-' . $code;
      $setting->code_employee = $code;
      $setting->class_reminders = true;
      $setting->login_alerts = false;
      $setting->save();
    }
  }

  private function ensureCompanySettings(): void {
    $setting = SettingCompany::firstOrNew();
    $setting->id = 1;
    $setting->code = 'SC-COMPANY';
    $setting->code_employee = 'ADM1';
    $setting->add_employees = false;
    $setting->save();
  }

  private function activeAssignment(string $codeCoach, string $codeClient): CoachAssignment {
    return CoachAssignment::create([
      'code_client' => $codeClient,
      'code_coach' => $codeCoach,
      'requested_by_type' => 'coach',
      'requested_by_id' => Employee::where('code', $codeCoach)->value('id'),
      'direction' => CoachRequestDirection::CoachToClient->value,
      'status' => CoachRequestStatus::Active->value,
      'requested_at' => now(),
      'started_at' => now(),
    ]);
  }

  private function pendingRequest(string $codeCoach, string $codeClient): CoachAssignment {
    return CoachAssignment::create([
      'code_client' => $codeClient,
      'code_coach' => $codeCoach,
      'requested_by_type' => 'client',
      'requested_by_id' => Client::where('code', $codeClient)->value('id'),
      'direction' => CoachRequestDirection::ClientToCoach->value,
      'status' => CoachRequestStatus::Pending->value,
      'requested_at' => now(),
    ]);
  }

  private function todayEntrance(string $codeClient): void {
    $r = new Record();
    $r->code_client = $codeClient;
    $r->name_client = 'John ' . $codeClient;
    $r->state = 'entrance';
    $r->amount = 0;
    $r->code_employee = 'EMP1';
    $r->name_employee = 'Name EMP1';
    $r->phone_employee = '01000000000';
    $r->job_role_employee = 'coach';
    $r->created_at = now();
    $r->save();
  }

  private function todayLogin(string $codeClient, string $codeEmployee): void {
    $h = new History();
    $h->code = 'H' . $codeClient . rand(1, 9999);
    $h->name = 'John ' . $codeClient;
    $h->code_client = $codeClient;
    $h->code_employee = $codeEmployee;
    $h->state = 'login';
    $h->created_at = now();
    $h->save();
  }
}