<?php

namespace App\Policies;

use App\Models\Coach\CoachAssignment;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Enums\CoachRequestStatus;
use App\Enums\CoachRequestDirection;
use Illuminate\Support\Facades\Gate;

/**
 * Model-scoped authorization for a single coach assignment.
 *
 * Actor is typed loosely (Client|Employee|null) so the same policy serves both
 * the Website client portal and the Company back office.
 */
class CoachAssignmentPolicy {
  /**
   * A pending request can be cancelled by its requester or by an admin.
   */
  public function cancel(Client|Employee|null $actor, CoachAssignment $assignment): bool {
    if ($assignment->status !== CoachRequestStatus::Pending->value) {
      return false;
    }
    if ($actor instanceof Client) {
      return $assignment->requested_by_type === 'client'
        && (string) $assignment->requested_by_id === (string) $actor->getKey();
    }
    if ($actor instanceof Employee) {
      return $this->isAdmin($actor);
    }
    return false;
  }

  /**
   * Only admins can approve or reject a pending request (back office).
   */
  public function manage(Client|Employee|null $actor, CoachAssignment $assignment): bool {
    return $actor instanceof Employee && $this->isAdmin($actor);
  }

  /**
   * A coach can accept/reject a client's incoming training request addressed to
   * them, while admins keep full control of every request.
   */
  public function respond(Client|Employee|null $actor, CoachAssignment $assignment): bool {
    if ($assignment->status !== CoachRequestStatus::Pending->value) {
      return false;
    }
    if (!$actor instanceof Employee) {
      return false;
    }
    if ($this->isAdmin($actor)) {
      return true;
    }
    if (!Gate::forUser($actor)->allows('coach')) {
      return false;
    }
    return $assignment->code_coach === $actor->code
      && $assignment->direction === CoachRequestDirection::ClientToCoach->value;
  }

  /**
   * An active assignment can be ended by its coach or by an admin.
   */
  public function end(Client|Employee|null $actor, CoachAssignment $assignment): bool {
    if ($assignment->status !== CoachRequestStatus::Active->value) {
      return false;
    }
    if (!$actor instanceof Employee) {
      return false;
    }
    if ($this->isAdmin($actor)) {
      return true;
    }
    return $assignment->code_coach === $actor->code && Gate::forUser($actor)->allows('coach');
  }

  protected function isAdmin(Employee $actor): bool {
    return Gate::forUser($actor)->allows('admin');
  }
}
