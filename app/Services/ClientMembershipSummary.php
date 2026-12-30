<?php

namespace App\Services;

use Illuminate\Support\Collection;
use App\Models\Front\Client;
use App\Models\Back\Payment;
use App\Models\Coach\Membership;

/**
 * Read-only summary of a client's membership/subscription state.
 *
 * The `memberships` table is not part of the current purchase workflow, so it
 * is reported only when rows exist. The current subscription is derived from
 * system payments; historical start/end dates are not stored reliably and are
 * therefore left null instead of being fabricated.
 */
class ClientMembershipSummary {
  public function forClient(Client $client): array {
    $memberships = Membership::where('code_client', $client->code)
      ->orderByDesc('created_at')
      ->get();

    $systemPayments = Payment::where('code_client', $client->code)
      ->where('type', 'system')
      ->with('system')
      ->orderByDesc('created_at')
      ->get();

    $current = $systemPayments->first();

    return [
      'current_plan' => $client->category,
      'memberships' => $memberships->map(fn (Membership $m): array => [
        'id' => $m->id,
        'package_name' => $m->package_name,
        'status' => $m->status,
        'is_active' => $m->status === 'active' && ($m->ends_at === null || $m->ends_at->isFuture()),
        'starts_at' => $m->starts_at,
        'ends_at' => $m->ends_at,
        'amount' => $m->amount,
        'paid' => $m->paid,
      ])->values(),
      'system_subscription' => $current ? [
        'plan_name' => $current->system?->name ?? $current->order_name,
        'purchase_date' => $current->created_at,
        'start_date' => null,
        'expires_at' => null,
        'status' => $this->paymentStatus($current),
        'total' => $this->numeric($current->amount),
        'paid' => $this->numeric($current->paid),
        'remaining' => $this->numeric($current->amount) - $this->numeric($current->paid),
      ] : null,
      'limitations' => [
        'historical subscription start/end dates are not stored in the payment schema',
      ],
    ];
  }

  private function paymentStatus(Payment $payment): string {
    $amount = $this->numeric($payment->amount);
    $paid = $this->numeric($payment->paid);
    if ($amount <= 0) return 'unknown';
    if ($paid >= $amount) return 'paid';
    if ($paid > 0) return 'partial';
    return 'unpaid';
  }

  private function numeric(mixed $value): float {
    return is_numeric($value) ? (float) $value : 0.0;
  }
}
