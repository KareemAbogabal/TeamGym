<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\Facades\Auth;
use App\Models\Notification;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Services\NotificationService;

/**
 * Read-state management for the in-app notification bell (used by both the
 * Website client portal and the Company back office).
 *
 * Ownership is enforced via the `notification.owner` Gate before mutating.
 */
class NotificationController extends Controller {
  public function __construct(private NotificationService $notifications) {
  }

  /**
   * Mark a single notification as read.
   */
  public function markAsRead(Request $request) {
    $request->validate(['notification_id' => ['required', 'integer']]);

    $notification = Notification::find($request->input('notification_id'));
    $user = Auth::guard('client')->user() ?? Auth::guard('employee')->user();

    if (!$notification || !$user || !Gate::forUser($user)->allows('notification.owner', $notification)) {
      return response()->json(['ok' => false, 'message' => __('messages.unauthorized')], 403);
    }

    $this->notifications->markAsRead($notification);

    return response()->json(['ok' => true]);
  }

  /**
   * Mark all notifications read for the authenticated recipient.
   */
  public function markAllRead(Request $request) {
    $count = 0;
    if ($client = Auth::guard('client')->user()) {
      $count = $this->notifications->markAllReadForClient($client);
    } elseif ($employee = Auth::guard('employee')->user()) {
      $count = $this->notifications->markAllReadForEmployee($employee);
    } else {
      return response()->json(['ok' => false, 'message' => __('messages.unauthorized')], 403);
    }

    return response()->json(['ok' => true, 'count' => $count]);
  }

  /**
   * Unread count for the notification bell badge.
   */
  public function unreadCount(Request $request) {
    $count = 0;
    if ($client = Auth::guard('client')->user()) {
      $count = Notification::where('code_client', $client->code)->whereNull('read_at')->count();
    } elseif ($employee = Auth::guard('employee')->user()) {
      $count = Notification::where('code_employee', $employee->code)->whereNull('read_at')->count();
    }

    return response()->json(['ok' => true, 'count' => $count]);
  }
}