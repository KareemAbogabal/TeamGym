<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Cookie;
use Illuminate\Support\Facades\Log;
use App\Models\Front\Client;
use App\Models\Back\History;
use App\Models\Back\Payment;
use App\Models\Back\PaymentRegistry;

/**
 * Logout terminates the server-side session lifecycle:
 * guard cleared, session invalidated + regenerated, CSRF token rotated,
 * authentication cookies removed.
 */
class LogOut extends Controller {
  public function logOutEmployee(Request $request) {
    Auth::guard('employee')->logout();
    $request->session()->invalidate();
    $request->session()->regenerateToken();
    return redirect()->route('loginCompany');
  }

  public function logOutClient(Request $request) {
    $client = Auth::guard('client')->user();

    if ($client) {
      $this->logInstallmentSummary($client);
    }

    Auth::guard('client')->logout();
    Cookie::queue(Cookie::forget('login_client'));
    $request->session()->invalidate();
    $request->session()->regenerateToken();
    return redirect()->route('front');
  }

  /**
   * Records what the client has paid toward installment plans (requests that
   * were accepted and are being collected) and what each payment covers.
   */
  private function logInstallmentSummary(Client $client): void {
    $payments = Payment::where('code_client', $client->code)
      ->whereNotNull('code_request_payment')
      ->get();

    $lines = [];
    $totalPaid = 0;

    if ($payments->isNotEmpty()) {
      $codes = $payments->pluck('code')->all();
      $totalPaid = (int) PaymentRegistry::whereIn('code_payments', $codes)
        ->pluck('amount')
        ->sum(function ($value) {
          return (int) $value;
        });

      foreach ($payments as $payment) {
        $lines[] = sprintf(
          '%s [%s]: paid %s of %s',
          $payment->order_name,
          $payment->type,
          (float) $payment->paid,
          (float) $payment->amount
        );
      }
    }

    Log::channel('security')->info('client logout', [
      'client_code' => $client->code,
      'client_name' => "{$client->fname} {$client->lname}",
      'installment_total_paid' => $totalPaid,
      'installments' => $lines,
    ]);

    if ($lines !== []) {
      $history = new History();
      $history->recordHistory(
        "Client logout",
        $client->code,
        null,
        "logout",
        (string) $totalPaid,
        implode(' | ', $lines),
        "{$client->fname} {$client->lname}"
      );
    }
  }
}
