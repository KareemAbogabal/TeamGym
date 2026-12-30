<?php

namespace App\Services;

use Illuminate\Support\Facades\DB;
use App\Models\Coach\CoachAssignment;
use App\Models\Coach\CoachProfile;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Enums\CoachRequestStatus;
use App\Enums\CoachRequestDirection;
use App\Events\CoachAssignmentStatusChanged;

/**
 * Orchestrates the coach request / assignment lifecycle.
 *
 * Invariants enforced here (in the application layer, cross-DB safe):
 *  - A client can have at most ONE pending request per direction at a time.
 *  - A client can have at most ONE active assignment at a time.
 *  - A coach cannot exceed their active client capacity.
 *  - Approving/ending an assignment is atomic (wrapped in a transaction).
 */
class CoachService {
  public function __construct(private WorkoutMediaLibrary $workoutMedia) {
  }

  /**
   * A client requests to be coached by a given coach.
   */
  public function clientRequestsCoach(Client $client, string $codeCoach, ?string $reason = null): CoachAssignment {
    $coach = $this->findCoach($codeCoach);

    return DB::transaction(function () use ($client, $coach, $reason) {
      $this->assertNoPending($client->code, CoachRequestDirection::ClientToCoach);
      $request = CoachAssignment::create([
        'code_client' => $client->code,
        'code_coach' => $coach->code,
        'requested_by_type' => 'client',
        'requested_by_id' => $client->getKey(),
        'direction' => CoachRequestDirection::ClientToCoach->value,
        'status' => CoachRequestStatus::Pending->value,
        'reason' => $reason,
        'requested_at' => now(),
      ]);
      event(new CoachAssignmentStatusChanged($request, 'requested_for_client'));

      return $request;
    });
  }

  /**
   * A coach requests to take on a specific client.
   */
  public function coachRequestsClient(Employee $coach, string $codeClient, ?string $reason = null): CoachAssignment {
    $client = $this->findClient($codeClient);
    $this->assertCoachRole($coach);

    return DB::transaction(function () use ($coach, $client, $reason) {
      $this->assertNoPending($client->code, CoachRequestDirection::CoachToClient);
      $this->lockCoachProfile($coach->code);

      $request = CoachAssignment::create([
        'code_client' => $client->code,
        'code_coach' => $coach->code,
        'requested_by_type' => 'coach',
        'requested_by_id' => $coach->getKey(),
        'direction' => CoachRequestDirection::CoachToClient->value,
        'status' => CoachRequestStatus::Pending->value,
        'reason' => $reason,
        'requested_at' => now(),
      ]);
      event(new CoachAssignmentStatusChanged($request, 'requested'));

      return $request;
    });
  }

  /**
   * Admin approves a pending request, ending any previous active assignment.
   *
   * Concurrency-safe: the assignment row AND the coach profile row are locked
   * with SELECT ... FOR UPDATE so two concurrent approvals for the same coach
   * cannot double-book the coach's capacity.
   */
  public function approve(CoachAssignment $assignment, string $approvedBy): CoachAssignment {
    return DB::transaction(function () use ($assignment, $approvedBy) {
      // Serialize concurrent approvals of the same request.
      $locked = CoachAssignment::whereKey($assignment->getKey())->lockForUpdate()->first();
      if (!$locked) {
        throw new \RuntimeException('Coach request not found.');
      }
      $this->assertPending($locked);

      // Lock the coach's profile row so approvals for this coach serialize.
      $this->lockCoachProfile($locked->code_coach);

      $this->endActiveAssignment($locked->code_client);

      $locked->status = CoachRequestStatus::Active->value;
      $locked->approved_at = now();
      $locked->approved_by = $approvedBy;
      $locked->started_at = now();
      $locked->save();
      $this->workoutMedia->ensureDirectories($locked->code_coach, $locked->code_client);

      // Keep the caller's instance in sync (in-place) so downstream reads of the
      // same object reflect the mutation.
      $assignment->status = $locked->status;
      $assignment->approved_at = $locked->approved_at;
      $assignment->approved_by = $locked->approved_by;
      $assignment->started_at = $locked->started_at;

      event(new CoachAssignmentStatusChanged($locked, 'approved'));

      return $assignment;
    });
  }

  /**
   * Admin (or requester role) rejects a pending request.
   */
  public function reject(CoachAssignment $assignment, string $rejectedBy, ?string $reason = null): CoachAssignment {
    $this->assertPending($assignment);

    $assignment->status = CoachRequestStatus::Rejected->value;
    $assignment->rejected_at = now();
    $assignment->rejected_by = $rejectedBy;
    $assignment->rejection_reason = $reason;
    $assignment->save();
    event(new CoachAssignmentStatusChanged($assignment, 'rejected'));

    return $assignment;
  }

  /**
   * The requester cancels their own pending request.
   */
  public function cancel(CoachAssignment $assignment, ?string $issuedBy = null): CoachAssignment {
    $this->assertPending($assignment);

    $assignment->status = CoachRequestStatus::Cancelled->value;
    $assignment->cancelled_at = now();
    $assignment->save();
    event(new CoachAssignmentStatusChanged($assignment, 'cancelled'));

    return $assignment;
  }

  /**
   * Ends an active assignment (coach stops training the client).
   */
  public function end(CoachAssignment $assignment): CoachAssignment {
    return DB::transaction(function () use ($assignment) {
      $this->assertActive($assignment);

      $assignment->status = CoachRequestStatus::Ended->value;
      $assignment->ended_at = now();
      $assignment->save();
      event(new CoachAssignmentStatusChanged($assignment, 'ended'));

      return $assignment;
    });
  }

  public function pendingForClient(string $codeClient): ?CoachAssignment {
    return CoachAssignment::where('code_client', $codeClient)
      ->where('status', CoachRequestStatus::Pending->value)
      ->latest('requested_at')
      ->first();
  }

  public function activeForClient(string $codeClient): ?CoachAssignment {
    return CoachAssignment::where('code_client', $codeClient)
      ->where('status', CoachRequestStatus::Active->value)
      ->latest('started_at')
      ->first();
  }

  protected function findCoach(string $codeCoach): Employee {
    $coach = Employee::where('code', $codeCoach)->first();
    if (!$coach) {
      throw new \InvalidArgumentException('Coach not found.');
    }
    return $coach;
  }

  protected function findClient(string $codeClient): Client {
    $client = Client::where('code', $codeClient)->first();
    if (!$client) {
      throw new \InvalidArgumentException('Client not found.');
    }
    return $client;
  }

  protected function assertNoPending(string $codeClient, CoachRequestDirection $direction): void {
    $exists = CoachAssignment::where('code_client', $codeClient)
      ->where('direction', $direction->value)
      ->where('status', CoachRequestStatus::Pending->value)
      ->exists();
    if ($exists) {
      throw new \RuntimeException('A pending request already exists for this client.');
    }
  }

  protected function assertNoActive(string $codeClient): void {
    $exists = CoachAssignment::where('code_client', $codeClient)
      ->where('status', CoachRequestStatus::Active->value)
      ->exists();
    if ($exists) {
      throw new \RuntimeException('This client already has an active coach.');
    }
  }

  protected function assertCoachRole(Employee $coach): void {
    if (!$coach->isCoach()) {
      throw new \RuntimeException('Only coaches can request clients.');
    }
  }

  /**
   * Lock the coach profile row (FOR UPDATE) and verify availability + capacity.
   * The profile row lock serializes capacity bookkeeping across concurrent
   * approvals for the same coach.
   */
  protected function lockCoachProfile(string $codeCoach): CoachProfile {
    $profile = CoachProfile::where('code_employee', $codeCoach)->lockForUpdate()->first();
    if (!$profile) {
      // Every coach gets a default profile on first use so capacity bookkeeping
      // stays uniform even for coaches registered before profiles existed.
      CoachProfile::create([
        'code_employee' => $codeCoach,
        'specialization' => null,
        'max_active_clients' => CoachProfile::DEFAULT_MAX_ACTIVE_CLIENTS,
        'is_active' => true,
        'availability' => 'available',
      ]);
      $profile = CoachProfile::where('code_employee', $codeCoach)->lockForUpdate()->first();
    }
    if (!$profile || !$profile->is_active) {
      throw new \RuntimeException('This coach is not available for new clients.');
    }
    if (!$this->profileHasCapacity($profile)) {
      throw new \RuntimeException('This coach has reached their maximum active client capacity.');
    }
    return $profile;
  }

  protected function profileHasCapacity(CoachProfile $profile): bool {
    return $profile->activeClientCount() < $profile->max_active_clients;
  }

  protected function endActiveAssignment(string $codeClient): void {
    CoachAssignment::where('code_client', $codeClient)
      ->where('status', CoachRequestStatus::Active->value)
      ->update([
        'status' => CoachRequestStatus::Ended->value,
        'ended_at' => now(),
      ]);
  }

  protected function assertPending(CoachAssignment $assignment): void {
    if ($assignment->status !== CoachRequestStatus::Pending->value) {
      throw new \RuntimeException('This request is not pending.');
    }
  }

  protected function assertActive(CoachAssignment $assignment): void {
    if ($assignment->status !== CoachRequestStatus::Active->value) {
      throw new \RuntimeException('This assignment is not active.');
    }
  }
}
