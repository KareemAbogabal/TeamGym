<?php

namespace App\Services;

use Illuminate\Support\Facades\DB;
use App\Models\Coach\AttendanceSession;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Back\Record;
use App\Models\Back\History;
use App\Events\ClientAttendanceChanged;

/**
 * Unified attendance state machine.
 *
 * The single source of truth for checking a client in/out. All attendance
 * entry points (reception records page, QR terminal, EAN-13 barcode scanner,
 * code-based scan) must go through here so there is exactly ONE
 * entrance/exit business rule.
 *
 * Rules enforced:
 *  - No open session  -> open one (entrance).
 *  - Open session     -> close it (exit).
 *  - Prevents duplicate entrance / exit / multiple concurrently-open sessions
 *    via a per-client row lock inside a transaction.
 *
 * Legacy compatibility:
 *  - The `records` and `histories` tables remain the audit/history surface used
 *    by dashboards and client pages. Every state change performed here writes
 *    those rows inside the SAME transaction, so there is still one source of
 *    truth but old reports keep working.
 *  - Legacy rows are written with `$state_payment = false` on purpose. A
 *    check-out must never trigger payment settlement or inventory movement;
 *    those are explicit reception operations and stay in the controller.
 */
class AttendanceService {
  /**
   * Toggle a client's attendance session.
   *
   * @return array{state: string, session: AttendanceSession, at: string, entrance_at: string|null, changed: bool}
   */
  public function toggle(Client $client, Employee|string|null $by = null, array $meta = []): array {
    return DB::transaction(function () use ($client, $by, $meta) {
      $open = $this->lockOpenSessions($client);

      if ($open->isNotEmpty()) {
        return $this->closeSession($client, $open, $by, $meta);
      }

      return $this->openSession($client, $by, $meta);
    });
  }

  /**
   * Explicit check-in. Idempotent: if a session is already open it is kept
   * (duplicates are healed) and no duplicate legacy entrance row is written.
   *
   * @return array{state: string, session: AttendanceSession, at: string, entrance_at: string|null, changed: bool}
   */
  public function checkIn(Client $client, Employee|string|null $by = null, array $meta = []): array {
    return DB::transaction(function () use ($client, $by, $meta) {
      $open = $this->lockOpenSessions($client);

      if ($open->isNotEmpty()) {
        $session = $open->first();

        foreach ($open->slice(1) as $duplicate) {
          $duplicate->leave($by);
        }

        return [
          'state' => 'entrance',
          'session' => $session,
          'at' => $session->entrance_at ? $session->entrance_at->toIso8601String() : now()->toIso8601String(),
          'entrance_at' => $session->entrance_at ? $session->entrance_at->toIso8601String() : null,
          'changed' => false,
        ];
      }

      return $this->openSession($client, $by, $meta);
    });
  }

  /**
   * Explicit check-out. Closes the open session when present. If there is no
   * open session (legacy data created before attendance_sessions existed) the
   * legacy exit audit row is still written, but no session is invented.
   *
   * @return array{state: string, session: AttendanceSession|null, at: string, entrance_at: string|null, changed: bool}
   */
  public function checkOut(Client $client, Employee|string|null $by = null, array $meta = []): array {
    return DB::transaction(function () use ($client, $by, $meta) {
      $open = $this->lockOpenSessions($client);

      if ($open->isNotEmpty()) {
        return $this->closeSession($client, $open, $by, $meta);
      }

      $this->writeLegacy($client, 'exit', $by, $meta);

      return [
        'state' => 'exit',
        'session' => null,
        'at' => now()->toIso8601String(),
        'entrance_at' => null,
        'changed' => false,
      ];
    });
  }

  /**
   * Serialize concurrent transitions for this client by locking the parent
   * client row, then lock the open sessions. The client row always exists,
   * unlike the open session, so two simultaneous first check-ins cannot both
   * observe "no session" and create two open rows.
   */
  private function lockOpenSessions(Client $client) {
    Client::where('code', $client->code)->lockForUpdate()->first();

    return AttendanceSession::where('code_client', $client->code)
      ->where('status', 'open')
      ->orderByDesc('id')
      ->lockForUpdate()
      ->get();
  }

  private function openSession(Client $client, Employee|string|null $by, array $meta): array {
    $session = new AttendanceSession();
    $session->code_client = $client->code;
    $session->entrance_source = $meta['source'] ?? null;
    $session->entrance_device = $meta['device'] ?? null;
    $session->enter($by);

    $this->writeLegacy($client, 'entrance', $by, $meta);
    event(new ClientAttendanceChanged($client, $session, 'entrance'));

    return [
      'state' => 'entrance',
      'session' => $session,
      'at' => $session->entrance_at ? $session->entrance_at->toIso8601String() : now()->toIso8601String(),
      'entrance_at' => $session->entrance_at ? $session->entrance_at->toIso8601String() : null,
      'changed' => true,
    ];
  }

  private function closeSession(Client $client, $open, Employee|string|null $by, array $meta): array {
    $session = $open->first();

    // Heal any legacy duplicate open rows so the single-open-session
    // invariant holds even for data created before this guard existed.
    foreach ($open->slice(1) as $duplicate) {
      $duplicate->leave($by);
    }

    $session->exit_source = $meta['source'] ?? null;
    $session->exit_device = $meta['device'] ?? null;
    $session->leave($by);

    $this->writeLegacy($client, 'exit', $by, $meta);
    event(new ClientAttendanceChanged($client, $session, 'exit'));

    return [
      'state' => 'exit',
      'session' => $session,
      'at' => $session->exit_at ? $session->exit_at->toIso8601String() : now()->toIso8601String(),
      'entrance_at' => $session->entrance_at ? $session->entrance_at->toIso8601String() : null,
      'changed' => true,
    ];
  }

  /**
   * Write the legacy `records` / `histories` attendance audit rows for the
   * transition. Financial settlement is deliberately disabled.
   */
  private function writeLegacy(Client $client, string $state, Employee|string|null $by, array $meta): void {
    $employee = $this->resolveEmployee($by);

    // No employee means the legacy tables cannot satisfy their foreign key.
    // The attendance session remains the authoritative record in that case.
    if (!$employee) {
      return;
    }

    $name = trim("{$client->fname} {$client->lname}");
    $employeeName = trim("{$employee->fname} {$employee->lname}") ?: 'system';
    $phone = $employee->phone ?: 'system';
    $role = $employee->job_role ?: 'system';

    $amount = $state === 'entrance'
      ? (string) ($meta['amount'] ?? 'entrance')
      : (string) ($meta['amount'] ?? 'exit');
    $attachment = $meta['attachment'] ?? null;

    $record = new Record();
    $record->record(
      $client->code,
      $name,
      $state,
      $amount,
      $attachment,
      $employee->code,
      $employeeName,
      $phone,
      $role,
      false,
    );

    $history = new History();
    $history->recordHistory(
      $name,
      $client->code,
      $employee->code,
      $state,
      $state === 'entrance' ? null : $amount,
      $attachment,
      $employeeName,
    );
  }

  private function resolveEmployee(Employee|string|null $by): ?Employee {
    if ($by instanceof Employee) {
      return $by;
    }

    if (is_string($by) && $by !== '') {
      $found = Employee::where('code', $by)->first();
      if ($found) {
        return $found;
      }
    }

    return Employee::orderBy('id')->first();
  }
}
