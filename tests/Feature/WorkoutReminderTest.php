<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Back\Activity;
use App\Models\Front\SettingClient;
use App\Models\Notification;
use App\Traits\Notifications;
use Carbon\Carbon;

class WorkoutReminderTest extends TestCase {
  use RefreshDatabase;

  private Client $client;
  private Employee $employee;

  protected function setUp(): void {
    parent::setUp();
    Carbon::setTestNow(Carbon::create(2026, 9, 2, 10, 0, 0));

    $this->client = new Client();
    $this->client->code = 'CL1';
    $this->client->fname = 'Jane';
    $this->client->lname = 'Doe';
    $this->client->email = 'jane@test.local';
    $this->client->phone = '0100000000';
    $this->client->category = 'gold';
    $this->client->password = bcrypt('x');
    $this->client->save();

    $this->employee = new Employee();
    $this->employee->code = 'EMP1';
    $this->employee->fname = 'Coach';
    $this->employee->lname = 'One';
    $this->employee->job_role = 'coach';
    $this->employee->phone = '01000000000';
    $this->employee->email = 'emp1@test.local';
    $this->employee->password = bcrypt('x');
    $this->employee->save();

    $setting = new SettingClient();
    $setting->code = 'SET1';
    $setting->code_client = 'CL1';
    $setting->class_reminders = true;
    $setting->save();
  }

  protected function tearDown(): void {
    Carbon::setTestNow();
    parent::tearDown();
  }

  private function makeActivity(string $code, string $state, string $day): Activity {
    $a = new Activity();
    $a->code = $code;
    $a->code_client = 'CL1';
    $a->code_employee = 'EMP1';
    $a->name = $code;
    $a->description = 'desc';
    $a->state = $state;
    $a->day = $day;
    $a->month = '09';
    $a->times = 1;
    $a->visits = 0;
    $a->statement = 'true';
    $a->code_attachments = $code . '-att';
    $a->save();
    return $a;
  }

  private function runReminders(): void {
    $this->actingAs($this->client, 'client');
    $service = new class {
      use Notifications;
    };
    $service->notificationSystem('client');
  }

  public function test_non_exercise_activity_does_not_trigger_workout_reminder(): void {
    $today = Carbon::now()->format('l');
    $this->makeActivity('FOOD1', 'foods', $today);

    $this->runReminders();

    $this->assertEquals(0, Notification::where('code_client', 'CL1')->where('type', 'exercise')->count());
  }

  public function test_exercise_today_triggers_workout_reminder_once(): void {
    $today = Carbon::now()->format('l');
    $this->makeActivity('EX1', 'exercise', $today);

    $this->runReminders();
    $this->runReminders();

    $this->assertEquals(1, Notification::where('code_client', 'CL1')->where('type', 'exercise')->count());
  }

  public function test_exercise_on_another_day_does_not_trigger_reminder(): void {
    $this->makeActivity('EX2', 'exercise', 'Monday');

    $this->runReminders();

    $this->assertEquals(0, Notification::where('code_client', 'CL1')->where('type', 'exercise')->count());
  }
}
