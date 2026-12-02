<?php

namespace App\Services;

use App\Models\Notification;
use App\Models\Front\Client;
use App\Models\Front\LineageInBody;
use App\Models\Back\Payment;
use App\Models\Back\Imports;
use App\Models\Back\Employee;
use App\Models\Coach\CoachAssignment;
use App\Models\Coach\AttendanceSession;
use App\Enums\CoachRequestStatus;
use Carbon\Carbon;

class NotificationService {
  public function cleanStaleNotifications(Client $client): void {
    $this->cleanInBodyNotifications($client);
    $this->cleanPaymentNotifications($client);
    $this->cleanExerciseNotifications($client);
  }

  public function cleanEmployeeNotifications(Employee $employee): void {
    $this->cleanProductNotifications($employee);
    $this->cleanIncomeNotifications($employee);
  }

  /**
   * Notify the client (and/or the coach) about a coach assignment lifecycle
   * transition. Structured metadata (reference + action_url) lets the UI
   * deep-link straight to the relevant page and mark rows read.
   */
  public function notifyAssignmentChanged(CoachAssignment $assignment, string $event): void {
    $coach = $assignment->coach;
    switch ($event) {
      case 'requested':
        if ($assignment->client) {
          $this->create([
            'code_client' => $assignment->code_client,
            'name' => __('messages.notify-coach-requested-title'),
            'type' => 'coach_assignment',
            'description' => __('messages.notify-coach-requested', ['name' => $coach ? trim($coach->fname . ' ' . $coach->lname) : '']),
            'icon' => $this->svg('coach'),
            'reference_type' => CoachAssignment::class,
            'reference_id' => $assignment->id,
            'action_url' => route('coach'),
          ]);
        }
        break;

      case 'requested_for_client':
        if ($coach) {
          $this->create([
            'code_employee' => $coach->code,
            'name' => __('messages.notify-client-requested-title'),
            'type' => 'coach_assignment',
            'description' => __('messages.notify-client-requested', ['name' => $assignment->client?->fname ?? '']),
            'icon' => $this->svg('coach'),
            'reference_type' => CoachAssignment::class,
            'reference_id' => $assignment->id,
            'action_url' => route('coachWorkspace.show', ['code_client' => $assignment->code_client]),
          ]);
        }
        break;

      case 'approved':
        if ($assignment->client) {
          $this->create([
            'code_client' => $assignment->code_client,
            'name' => __('messages.notify-assignment-approved-title'),
            'type' => 'coach_assignment',
            'description' => __('messages.notify-assignment-approved', ['name' => $coach ? trim($coach->fname . ' ' . $coach->lname) : '']),
            'icon' => $this->svg('coach'),
            'reference_type' => CoachAssignment::class,
            'reference_id' => $assignment->id,
            'action_url' => route('coach'),
          ]);
        }
        if ($coach) {
          $this->create([
            'code_employee' => $coach->code,
            'name' => __('messages.notify-assignment-approved-title'),
            'type' => 'coach_assignment',
            'description' => __('messages.notify-client-assigned', ['name' => $assignment->client?->fname ?? '']),
            'icon' => $this->svg('coach'),
            'reference_type' => CoachAssignment::class,
            'reference_id' => $assignment->id,
            'action_url' => route('coachWorkspace.show', ['code_client' => $assignment->code_client]),
          ]);
        }
        break;

      case 'rejected':
        if ($assignment->client) {
          $this->create([
            'code_client' => $assignment->code_client,
            'name' => __('messages.notify-assignment-rejected-title'),
            'type' => 'coach_assignment',
            'description' => __('messages.notify-assignment-rejected'),
            'icon' => $this->svg('coach'),
            'reference_type' => CoachAssignment::class,
            'reference_id' => $assignment->id,
            'action_url' => route('coach'),
          ]);
        }
        break;

      case 'cancelled':
        break;

      case 'ended':
        if ($coach) {
          $this->create([
            'code_employee' => $coach->code,
            'name' => __('messages.notify-assignment-ended-title'),
            'type' => 'coach_assignment',
            'description' => __('messages.notify-assignment-ended', ['name' => $assignment->client?->fname ?? '']),
            'icon' => $this->svg('coach'),
            'reference_type' => CoachAssignment::class,
            'reference_id' => $assignment->id,
            'action_url' => route('coachWorkspace'),
          ]);
        }
        break;
    }
  }

  /**
   * Notify the client's active coach about a check-in / check-out.
   */
  public function notifyClientAttendance(Client $client, AttendanceSession $session, string $kind): void {
    $assignment = CoachAssignment::where('code_client', $client->code)
      ->where('status', CoachRequestStatus::Active->value)
      ->latest('started_at')
      ->first();

    if (!$assignment) {
      return;
    }

    $isEntrance = $kind === 'entrance';
    $this->create([
      'code_employee' => $assignment->code_coach,
      'name' => $isEntrance
        ? __('messages.notify-client-check-in-title')
        : __('messages.notify-client-check-out-title'),
      'type' => 'client_attendance',
      'description' => $isEntrance
        ? __('messages.notify-client-check-in', ['name' => trim($client->fname . ' ' . $client->lname)])
        : __('messages.notify-client-check-out', ['name' => trim($client->fname . ' ' . $client->lname)]),
      'icon' => $this->svg($isEntrance ? 'login' : 'exit'),
      'reference_type' => AttendanceSession::class,
      'reference_id' => $session->id,
      'action_url' => route('coachWorkspace.show', ['code_client' => $client->code]),
    ]);
  }

  /**
   * Mark a single notification read (owner-checked by the caller).
   */
  public function markAsRead(Notification $notification): void {
    $notification->markAsRead();
  }

  /**
   * Mark all notifications read for a given recipient column.
   */
  public function markAllReadForClient(Client $client): int {
    return Notification::where('code_client', $client->code)
      ->whereNull('read_at')
      ->update(['read_at' => now()]);
  }

  public function markAllReadForEmployee(Employee $employee): int {
    return Notification::where('code_employee', $employee->code)
      ->whereNull('read_at')
      ->update(['read_at' => now()]);
  }

  /**
   * Deduplicated create. Keeps the existing duplicates-suppression behavior of
   * the app: identical (recipient, type, name, description, reference) rows are
   * not inserted twice.
   */
  protected function create(array $data): void {
    $query = Notification::where('type', $data['type'])
      ->where('name', $data['name'])
      ->where('description', $data['description'])
      ->where('reference_type', $data['reference_type'] ?? null)
      ->where('reference_id', $data['reference_id'] ?? null);

    if (!empty($data['code_client'])) {
      $query->where('code_client', $data['code_client']);
    } else {
      $query->whereNull('code_client');
    }
    if (!empty($data['code_employee'])) {
      $query->where('code_employee', $data['code_employee']);
    } else {
      $query->whereNull('code_employee');
    }

    if ($query->exists()) {
      return;
    }

    $notification = new Notification();
    $notification->code = rand(100000, time());
    $notification->code_client = $data['code_client'] ?? null;
    $notification->code_employee = $data['code_employee'] ?? null;
    $notification->name = $data['name'];
    $notification->type = $data['type'];
    $notification->description = $data['description'];
    $notification->icon = $data['icon'] ?? '';
    $notification->action_url = $data['action_url'] ?? null;
    $notification->reference_type = $data['reference_type'] ?? null;
    $notification->reference_id = $data['reference_id'] ?? null;
    $notification->save();
  }

  protected function svg(string $name): string {
    $icons = [
      'coach' => '<svg width="56" height="56" viewBox="0 0 64 64" fill="none"><circle cx="32" cy="22" r="14" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2"/><path d="M12 58 Q12 42 32 42 Q52 42 52 58" fill="var(--colorSVG2)" stroke="var(--colorSVG1)" stroke-width="2" stroke-linejoin="round"/></svg>',
      'login' => '<svg width="36" height="40" viewBox="0 5 48 30" fill="none" preserveAspectRatio="xMidYMid meet"><path d="M8 4 H26 M8 4 V34 H26" stroke="var(--colorSVG1)" stroke-width="2" fill="none" stroke-linejoin="round"/><path d="M42 20 H22 M30 14 L22 20 L30 26" stroke="var(--colorSVG2)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" fill="none"/></svg>',
      'exit' => '<svg width="36" height="40" viewBox="0 5 48 30" fill="none" preserveAspectRatio="xMidYMid meet"><path d="M42 4 H24 M42 4 V34 H24" stroke="var(--colorSVG1)" stroke-width="2" fill="none" stroke-linejoin="round"/><path d="M6 20 H26 M18 14 L26 20 L18 26" stroke="var(--colorSVG2)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" fill="none"/></svg>',
    ];
    return $icons[$name] ?? '';
  }

  private function cleanInBodyNotifications(Client $client): void {
    $month = strtolower(Carbon::now('Africa/Cairo')->format('F'));
    $hasCurrentMonthData = LineageInBody::where('code', $client->code)
      ->whereNotNull($month)
      ->exists();
    if ($hasCurrentMonthData) {
      Notification::where('code_client', $client->code)
        ->where('type', 'InBody')
        ->delete();
    }
  }

  private function cleanPaymentNotifications(Client $client): void {
    $paidPayments = Payment::where('code_client', $client->code)
      ->whereColumn('amount', '=', 'paid')
      ->get();
    foreach ($paidPayments as $payment) {
      $query = Notification::where('code_client', $client->code)
        ->where('type', $payment->type)
        ->where('amount', $payment->amount);
      if ($payment->code_supplements) {
        $query->where('code_supplements', $payment->code_supplements);
      }
      if ($payment->code_systems) {
        $query->where('code_systems', $payment->code_systems);
      }
      $query->delete();
    }
  }

  private function cleanExerciseNotifications(Client $client): void {
    $today = Carbon::now('Africa/Cairo')->format('l');
    $todayLower = strtolower(trim($today));
    $hasWorkoutToday = $client->activities()->whereRaw('LOWER(TRIM(day)) = ?', [$todayLower])->exists();
    if (!$hasWorkoutToday) {
      Notification::where('code_client', $client->code)
        ->where('type', 'exercise')
        ->delete();
    }
  }

  private function cleanProductNotifications(Employee $employee): void {
    $lowStockCodes = Imports::where('quantity', '<', 2)->pluck('code_supplements')->filter()->toArray();
    Notification::where('code_employee', $employee->code)
      ->where('type', 'product')
      ->whereNotIn('code_supplements', $lowStockCodes)
      ->delete();
  }

  private function cleanIncomeNotifications(Employee $employee): void {
    Notification::where('code_employee', $employee->code)
      ->where('type', 'income')
      ->where('created_at', '<', Carbon::now()->startOfDay())
      ->delete();
  }
}