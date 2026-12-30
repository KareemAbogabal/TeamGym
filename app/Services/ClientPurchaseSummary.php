<?php

namespace App\Services;

use Illuminate\Support\Collection;
use App\Models\Front\Client;
use App\Models\Back\Payment;

/**
 * Read-only summary of a client's product (supplement/snack) purchases.
 *
 * Authoritative source: `payments` rows of type supplement/snacks. A payment
 * row is created only after a request has been approved, so requests are never
 * counted as purchases. Inventory movement happens during approval and is not
 * repeated here.
 */
class ClientPurchaseSummary {
  public function forClient(Client $client): array {
    $payments = Payment::where('code_client', $client->code)
      ->whereIn('type', ['supplement', 'snacks'])
      ->with(['supplement', 'snack', 'requestsPayment'])
      ->orderByDesc('created_at')
      ->get();

    $purchases = $payments->map(function (Payment $payment): array {
      $product = $payment->supplement ?: $payment->snack;

      return [
        'payment_code' => $payment->code,
        'product_name' => $product?->name ?? $payment->order_name,
        'product_code' => $payment->code_supplements ?: $payment->code_snacks,
        'unit_price' => $this->numeric($payment->amount),
        'quantity' => 1,
        'total' => $this->numeric($payment->amount),
        'paid' => $this->numeric($payment->paid),
        'remaining' => $this->numeric($payment->amount) - $this->numeric($payment->paid),
        'payment_status' => $this->paymentStatus($payment),
        'approval_status' => $payment->requestsPayment?->state,
        'purchased_at' => $payment->created_at,
      ];
    })->values();

    return [
      'purchases' => $purchases,
      'totals' => [
        'count' => $purchases->count(),
        'total' => round($purchases->sum('total'), 2),
        'paid' => round($purchases->sum('paid'), 2),
        'remaining' => round($purchases->sum('remaining'), 2),
      ],
    ];
  }

  private function paymentStatus(Payment $payment): string {
    $amount = $this->numeric($payment->amount);
    $paid = $this->numeric($payment->paid);

    if ($amount <= 0) {
      return 'unknown';
    }
    if ($paid >= $amount) {
      return 'paid';
    }
    if ($paid > 0) {
      return 'partial';
    }
    return 'unpaid';
  }

  private function numeric(mixed $value): float {
    return is_numeric($value) ? (float) $value : 0.0;
  }
}
