<?php

namespace App\Services;

use App\Models\Front\Client;
use App\Models\Back\Payment;

/**
 * Read-only summary of a client's payment balances.
 *
 * Authoritative source: `payments` rows (amount vs paid). Pending/unpaid
 * amounts are never counted as collected.
 */
class ClientPaymentSummary {
  public function forClient(Client $client): array {
    $payments = Payment::where('code_client', $client->code)
      ->with(['supplement', 'snack', 'system'])
      ->orderByDesc('created_at')
      ->get();

    $byType = [];
    foreach ($payments as $payment) {
      $type = $payment->type ?: 'other';
      $byType[$type] = $byType[$type] ?? ['type' => $type, 'count' => 0, 'total' => 0.0, 'paid' => 0.0, 'remaining' => 0.0];
      $amount = $this->numeric($payment->amount);
      $paid = $this->numeric($payment->paid);
      $byType[$type]['count']++;
      $byType[$type]['total'] += $amount;
      $byType[$type]['paid'] += $paid;
      $byType[$type]['remaining'] += $amount - $paid;
    }

    return [
      'payments' => $payments,
      'by_type' => array_values($byType),
      'totals' => [
        'count' => $payments->count(),
        'total' => round($payments->sum(fn (Payment $p) => $this->numeric($p->amount)), 2),
        'paid' => round($payments->sum(fn (Payment $p) => $this->numeric($p->paid)), 2),
        'remaining' => round($payments->sum(fn (Payment $p) => $this->numeric($p->amount) - $this->numeric($p->paid)), 2),
        'pending_count' => $payments->filter(fn (Payment $p) => $this->numeric($p->paid) < $this->numeric($p->amount))->count(),
      ],
    ];
  }

  private function numeric(mixed $value): float {
    return is_numeric($value) ? (float) $value : 0.0;
  }
}
