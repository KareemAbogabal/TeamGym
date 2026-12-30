<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\Response;

use App\Support\Roles;

/**
 * Coaches are restricted to the pages designated for them.
 *
 * A coach (job_role normalized to `coach`) may only reach the coach
 * workspace routes plus the self-service endpoints every company view
 * relies on (logout, notifications). Any other company back-office page
 * redirects them back to their workspace.
 */
class RestrictCoachPages {
  private const COACH_ALLOWED_ROUTES = [
    'coachWorkspace',
    'coachWorkspace.analysis',
    'coachWorkspace.show',
    'coachWorkspace.requests',
    'coachWorkspace.request.respond',
    'coachWorkspace.inbody',
    'coachWorkspace.workout',
    'coachWorkspace.workout.edit',
    'coachWorkspace.workout.update',
    'coachWorkspace.workout.store',
    'coachWorkspace.diet.store',
    'coachWorkspace.workout.status',
    'coachWorkspace.workout-exercise.reopen',
    'coachWorkspace.diet.status',
    'coachWorkspace.note.store',
    'coachWorkspace.note.destroy',
    'coachWorkspace.goal.store',
    'coachWorkspace.goal.update',
    'coachWorkspace.goal.destroy',
    'coachManagement.requestClient',
    'dashboardCompany',
    'logOutEmployee',
    'notifications.company.read',
    'notifications.company.readAll',
    'notifications.company.unreadCount',
    'settingsCompany',
    'updateEmployeeProfile',
    'loginCompany',
  ];

  public function handle(Request $request, Closure $next): Response {
    $user = Auth::guard('employee')->user();

    if (!$user || !Roles::isCoach($user->job_role)) {
      return $next($request);
    }

    $route = $request->route();
    $name = $route ? $route->getName() : null;

    if (in_array($name, self::COACH_ALLOWED_ROUTES, true)) {
      return $next($request);
    }

    notifyError(__('messages.unauthorized'));
    return redirect()->route('coachWorkspace');
  }
}