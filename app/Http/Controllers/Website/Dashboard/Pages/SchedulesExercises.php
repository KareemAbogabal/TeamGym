<?php

namespace App\Http\Controllers\Website\Dashboard\Pages;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Cookie;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use App\Models\Back\Activity;
use App\Models\Front\Client;
use App\Models\Notification;
use App\Models\Coach\WorkoutPlanExercise;
use App\Models\Coach\WorkoutPlanExerciseCompletion;
use App\Models\Coach\WorkoutPlanDay;
use App\Enums\WorkoutPlanStatus;
use Carbon\Carbon;

class SchedulesExercises extends Controller {
  private const WEEKDAYS = [
    'monday' => 1,
    'tuesday' => 2,
    'wednesday' => 3,
    'thursday' => 4,
    'friday' => 5,
    'saturday' => 6,
    'sunday' => 7,
  ];

  public function index(Request $request) {
    $now = Carbon::now('Africa/Cairo');
    $nowUtc = $now->copy()->setTimezone('UTC');
    WorkoutPlanExercise::unlockExpiredAt($now);
    $day = $now->format('l');
    $clientCode = Auth::guard('client')->user()?->code;
    $expiredPlanDayTimers = WorkoutPlanDay::whereNotNull('workout_timer_ends_at')
      ->where('workout_timer_ends_at', '<=', $nowUtc)
      ->whereHas('plan', fn ($query) => $query->where('code_client', $clientCode))
      ->get();
    foreach ($expiredPlanDayTimers as $expiredPlanDay) {
      $this->completeExpiredWorkoutPlanDayTimer($expiredPlanDay, $clientCode, $now);
    }

    $cookieKeyWeek = "last_visit_week_{$clientCode}";
    $cookieKeyDate = "last_visit_date_{$clientCode}";
    $startOfWeek = $now->copy()->startOfWeek(); // Monday 00:00
    $fridayThisWeek = $startOfWeek->copy()->addDays(4)->startOfDay(); // Friday 00:00
    $currentWeek = $now->format('oW');
    $lastVisitWeek = Cookie::get($cookieKeyWeek);
    $lastVisitDate = Cookie::get($cookieKeyDate);
    $doReset = false;
    if (!$doReset && $lastVisitWeek !== null && $lastVisitWeek !== $currentWeek) {
      $doReset = true;
    };
    if (!$doReset && is_null($lastVisitWeek) && $now->greaterThanOrEqualTo($fridayThisWeek)) {
      $doReset = true;
    };
    if (!$doReset && $lastVisitWeek === $currentWeek && $lastVisitDate) {
      try {
        $lastVisit = Carbon::parse($lastVisitDate, 'Africa/Cairo');
        if ($lastVisit->lessThan($fridayThisWeek) && $now->greaterThanOrEqualTo($fridayThisWeek)) {
          $doReset = true;
        };
      } catch (\Exception $e) {};
    };
    if ($doReset) {
      $toReset = Activity::where('code_client', $clientCode)->where('state', 'exercise')->get();
      foreach ($toReset as $activity) {
        $activity->statement = "true";
        $activity->visits = 0;
        $activity->workout_timer_started_at = null;
        $activity->workout_timer_ends_at = null;
        $activity->workout_timer_duration_seconds = null;
        $activity->save();
      };
      Cookie::queue($cookieKeyWeek, $currentWeek, 60 * 24 * 8);
    };
    Activity::where('code_client', $clientCode)
      ->where('state', 'exercise')
      ->where('day', $day)
      ->where('statement', 'true')
      ->whereNotNull('workout_timer_ends_at')
      ->where('workout_timer_ends_at', '<=', $nowUtc)
      ->update([
        'visits' => DB::raw('times'),
        'statement' => 'false',
        'workout_timer_started_at' => null,
        'workout_timer_ends_at' => null,
        'workout_timer_duration_seconds' => null,
        'updated_at' => $nowUtc,
      ]);
    Cookie::queue($cookieKeyDate, $now->toDateString(), 60 * 24 * 30);
    Cookie::queue($cookieKeyWeek, $currentWeek, 60 * 24 * 8);
    $activities = Activity::where("code_client", $clientCode)->where("state", "exercise")->with('elements.attachments')->get();
    $exercise = Activity::where("code_client", $clientCode)->where("day", $day)->where("statement", "true")->with('elements.attachments')->get();
    $foods = Activity::where("code_client", $clientCode)->where("state", "foods")->get();
    $completedToday = Activity::where('code_client', $clientCode)
      ->where('state', 'exercise')
      ->where('day', $day)
      ->where('statement', 'false')
      ->exists();
    $plannedExercises = WorkoutPlanExercise::whereHas('day.plan', function ($query) use ($clientCode) {
      $query->where('code_client', $clientCode)
        ->where('status', WorkoutPlanStatus::Active->value);
    })
      ->with(['day.plan.coach', 'latestCompletion'])
      ->orderBy('workout_plan_day_id')
      ->orderBy('position')
      ->get()
      ->filter(function (WorkoutPlanExercise $exercise) use ($now, $day) {
        $firstScheduledDate = $this->firstScheduledDate($exercise);
        if (!$firstScheduledDate || $now->copy()->startOfDay()->lessThan($firstScheduledDate)) {
          return false;
        }

        return !$exercise->is_locked
          || strtolower(trim((string) $exercise->day->day_name)) === strtolower($day);
      })
      ->values();
    $plannedExerciseGroups = $plannedExercises->groupBy(
      fn (WorkoutPlanExercise $plannedExercise) =>
        $plannedExercise->day->workout_plan_id . ':' . $plannedExercise->day->id,
    );
    $start = $now->format('H:i');
    $end = $now->copy()->addHour()->format('H:i');
    $client = Client::where("code", $clientCode)->first();
    return view("Website.Dashboard.Pages.schedule", compact(
      "client", "activities", "start", "end", "day", "exercise", "foods",
      "completedToday", "plannedExercises", "plannedExerciseGroups",
    ));
  }
  public function getExercises(Request $request) {
    $activities = Activity::where("code_client", Cookie::get('login_client'))->where("code", $request->input("code"))->where("state", "exercise")->with('elements.attachments')->get();
    $exercise = [];
    foreach ($activities as $activity) {
      foreach ($activity->elements as $element) {
        if ($element->code_activities == $activity->code_attachments) {
          $exercise[] = $element;
        };
      };
    };
    return json_encode($exercise);
  }
  public function insertExerciseDay(Request $request) {
    try {
      $activitie = Activity::where('code', $request->input('code'))->where('code_client', Cookie::get('login_client'))->firstOrFail();
      $day = Carbon::now()->format('l');
      $userCode = Cookie::get('login_client');
      $activitie->day = $day;
      $activitie->visits += 1;
      if ($activitie->visits == $activitie->times) {
        $activitie->statement = 'false';
      };
      $activitie->save();
      return response()->json($activitie);
    } catch (\Throwable $e) {
      Log::error('insertExerciseDay failed', [
        'error' => $e->getMessage(),
        'code' => $request->input('code'),
        'ip' => $request->ip(),
      ]);
      return response()->json(['error' => 'Internal Server Error'], 500);
    };
  }

  public function startExerciseTimer(Request $request) {
    $validated = $request->validate([
      'code' => ['required', 'string', 'max:255'],
      'duration_seconds' => ['required', 'integer', 'min:1', 'max:359999'],
    ]);

    $clientCode = Auth::guard('client')->user()?->code;
    if (!$clientCode) {
      abort(403);
    }

    $now = Carbon::now('Africa/Cairo');
    $nowUtc = $now->copy()->setTimezone('UTC');
    $day = $now->format('l');
    $durationSeconds = (int) $validated['duration_seconds'];

    $activity = DB::transaction(function () use ($validated, $clientCode, $day, $now, $nowUtc, $durationSeconds) {
      $activity = Activity::where('code', $validated['code'])
        ->where('code_client', $clientCode)
        ->where('state', 'exercise')
        ->where('day', $day)
        ->where('statement', 'true')
        ->lockForUpdate()
        ->firstOrFail();

      if ($activity->workout_timer_ends_at && $activity->workout_timer_ends_at->greaterThan($now->copy()->setTimezone('UTC'))) {
        abort(409);
      }

      $activity->workout_timer_started_at = $nowUtc;
      $activity->workout_timer_ends_at = $nowUtc->copy()->addSeconds($durationSeconds);
      $activity->workout_timer_duration_seconds = $durationSeconds;
      $activity->save();

      return $activity;
    });

    return response()->json([
      'started' => true,
      'started_at' => $activity->workout_timer_started_at->toIso8601String(),
      'ends_at' => $activity->workout_timer_ends_at->toIso8601String(),
      'duration_seconds' => $activity->workout_timer_duration_seconds,
    ]);
  }

  public function cancelExerciseTimer(Request $request) {
    $validated = $request->validate([
      'code' => ['required', 'string', 'max:255'],
    ]);

    $clientCode = Auth::guard('client')->user()?->code;
    if (!$clientCode) {
      abort(403);
    }

    $day = Carbon::now('Africa/Cairo')->format('l');
    $activity = Activity::where('code', $validated['code'])
      ->where('code_client', $clientCode)
      ->where('state', 'exercise')
      ->where('day', $day)
      ->where('statement', 'true')
      ->first();

    if (!$activity) {
      return response()->json(['cancelled' => true]);
    }

    $activity->workout_timer_started_at = null;
    $activity->workout_timer_ends_at = null;
    $activity->workout_timer_duration_seconds = null;
    $activity->save();

    return response()->json(['cancelled' => true]);
  }

  public function startWorkoutPlanDayTimer(Request $request, WorkoutPlanDay $day) {
    $validated = $request->validate([
      'duration_seconds' => ['required', 'integer', 'min:1', 'max:359999'],
    ]);

    $clientCode = Auth::guard('client')->user()?->code;
    $now = Carbon::now('Africa/Cairo');
    $nowUtc = $now->copy()->setTimezone('UTC');
    if (!$clientCode || !$this->canClientStartWorkoutPlanDay($day, $clientCode, $now)) {
      abort(404);
    }

    $durationSeconds = (int) $validated['duration_seconds'];
    $day = DB::transaction(function () use ($day, $clientCode, $now, $nowUtc, $durationSeconds) {
      $lockedDay = WorkoutPlanDay::with(['plan', 'exercises'])
        ->whereKey($day->id)
        ->lockForUpdate()
        ->firstOrFail();

      if (!$this->canClientStartWorkoutPlanDay($lockedDay, $clientCode, $now)) {
        abort(404);
      }
      if ($lockedDay->workout_timer_ends_at?->greaterThan($nowUtc)) {
        abort(409);
      }

      $lockedDay->workout_timer_started_at = $nowUtc;
      $lockedDay->workout_timer_ends_at = $nowUtc->copy()->addSeconds($durationSeconds);
      $lockedDay->workout_timer_duration_seconds = $durationSeconds;
      $lockedDay->save();

      return $lockedDay;
    });

    return response()->json([
      'started' => true,
      'started_at' => $day->workout_timer_started_at->toIso8601String(),
      'ends_at' => $day->workout_timer_ends_at->toIso8601String(),
      'duration_seconds' => $day->workout_timer_duration_seconds,
    ]);
  }

  public function cancelWorkoutPlanDayTimer(WorkoutPlanDay $day) {
    $clientCode = Auth::guard('client')->user()?->code;
    if (!$clientCode) {
      abort(403);
    }

    $day = WorkoutPlanDay::whereKey($day->id)
      ->whereHas('plan', fn ($query) => $query->where('code_client', $clientCode))
      ->firstOrFail();
    $day->workout_timer_started_at = null;
    $day->workout_timer_ends_at = null;
    $day->workout_timer_duration_seconds = null;
    $day->save();

    return response()->json(['cancelled' => true]);
  }

  public function completeWorkoutPlanDay(WorkoutPlanDay $day) {
    $clientCode = Auth::guard('client')->user()?->code;
    $now = Carbon::now('Africa/Cairo');
    if (!$clientCode || !$this->canClientAccessWorkoutPlanDay($day, $clientCode, $now)) {
      abort(404);
    }

    $completedCount = DB::transaction(function () use ($day, $clientCode, $now) {
      $lockedDay = WorkoutPlanDay::with(['plan', 'exercises'])
        ->whereKey($day->id)
        ->lockForUpdate()
        ->firstOrFail();
      if (!$this->canClientAccessWorkoutPlanDay($lockedDay, $clientCode, $now)) {
        abort(404);
      }

      $completedCount = $this->completeWorkoutPlanDayExercises($lockedDay, $clientCode, $now);
      $lockedDay->workout_timer_started_at = null;
      $lockedDay->workout_timer_ends_at = null;
      $lockedDay->workout_timer_duration_seconds = null;
      $lockedDay->save();

      return $completedCount;
    });

    return response()->json(['completed' => true, 'completed_count' => $completedCount]);
  }

  public function completeWorkoutPlanExercise(Request $request, WorkoutPlanExercise $exercise) {
    $validated = $request->validate([
      'completion_type' => ['required', 'in:assigned,substituted'],
      'performed_exercise_name' => ['required_if:completion_type,substituted', 'nullable', 'string', 'max:255'],
    ]);

    $clientCode = Auth::guard('client')->user()?->code;
    $exercise->loadMissing('day.plan');
    $plan = $exercise->day?->plan;
    $today = Carbon::now('Africa/Cairo')->startOfDay();
    $firstScheduledDate = $this->firstScheduledDate($exercise);

    if (
      !$clientCode
      || !$plan
      || (string) $plan->code_client !== (string) $clientCode
      || $plan->status !== WorkoutPlanStatus::Active->value
      || !$firstScheduledDate
      || $today->lessThan($firstScheduledDate)
    ) {
      abort(404);
    }

    DB::transaction(function () use ($exercise, $clientCode, $validated) {
      $lockedExercise = WorkoutPlanExercise::whereKey($exercise->id)->lockForUpdate()->firstOrFail();
      $completedAt = Carbon::now('Africa/Cairo');
      if ($lockedExercise->isLockedAt($completedAt)) {
        abort(409);
      }

      $completionType = $validated['completion_type'];
      $performedName = $completionType === 'substituted'
        ? trim($validated['performed_exercise_name'])
        : $lockedExercise->exercise_name;

      WorkoutPlanExerciseCompletion::create([
        'workout_plan_exercise_id' => $lockedExercise->id,
        'performed_exercise_name' => $performedName,
        'completion_type' => $completionType,
        'completed_at' => $completedAt->copy()->setTimezone('UTC'),
      ]);

      $lockedExercise->is_locked = true;
      $lockedExercise->locked_until = $completedAt->copy()->addWeek()->setTimezone('UTC');
      $lockedExercise->save();

      Notification::where('code_client', $clientCode)
        ->where('type', 'workout_plan_reminder')
        ->where('reference_type', WorkoutPlanExercise::class)
        ->where('reference_id', $lockedExercise->id)
        ->delete();
    });

    return redirect()->route('schedule')->with('success', __('messages.workout-exercise-completed'));
  }

  private function firstScheduledDate(WorkoutPlanExercise $exercise): ?Carbon {
    $dayName = strtolower(trim((string) $exercise->day?->day_name));
    $scheduledWeekday = self::WEEKDAYS[$dayName] ?? null;
    $assignedAt = $exercise->day?->created_at;
    if (!$scheduledWeekday || !$assignedAt) {
      return null;
    }

    $assignedDate = Carbon::parse($assignedAt)->setTimezone('Africa/Cairo')->startOfDay();
    $daysUntilScheduled = ($scheduledWeekday - $assignedDate->dayOfWeekIso + 7) % 7;

    return $assignedDate->addDays($daysUntilScheduled);
  }

  private function canClientStartWorkoutPlanDay(WorkoutPlanDay $day, string $clientCode, Carbon $now): bool {
    return $this->canClientAccessWorkoutPlanDay($day, $clientCode, $now)
      && $day->exercises->contains(fn (WorkoutPlanExercise $exercise) => !$exercise->isLockedAt($now));
  }

  private function canClientAccessWorkoutPlanDay(WorkoutPlanDay $day, string $clientCode, Carbon $now): bool {
    $day->loadMissing(['plan', 'exercises']);
    $plan = $day->plan;
    $firstExercise = $day->exercises->first();
    $firstScheduledDate = $firstExercise ? $this->firstScheduledDate($firstExercise) : null;

    return $plan
      && (string) $plan->code_client === $clientCode
      && $plan->status === WorkoutPlanStatus::Active->value
      && $firstScheduledDate
      && !$now->copy()->startOfDay()->lessThan($firstScheduledDate);
  }

  private function completeExpiredWorkoutPlanDayTimer(WorkoutPlanDay $day, string $clientCode, Carbon $now): void {
    DB::transaction(function () use ($day, $clientCode, $now) {
      $lockedDay = WorkoutPlanDay::with(['plan', 'exercises'])
        ->whereKey($day->id)
        ->lockForUpdate()
        ->first();
      if (
        !$lockedDay
        || (string) $lockedDay->plan?->code_client !== $clientCode
        || !$lockedDay->workout_timer_ends_at
        || $lockedDay->workout_timer_ends_at->greaterThan($now->copy()->setTimezone('UTC'))
      ) {
        return;
      }

      $this->completeWorkoutPlanDayExercises($lockedDay, $clientCode, $now);
      $lockedDay->workout_timer_started_at = null;
      $lockedDay->workout_timer_ends_at = null;
      $lockedDay->workout_timer_duration_seconds = null;
      $lockedDay->save();
    });
  }

  private function completeWorkoutPlanDayExercises(WorkoutPlanDay $day, string $clientCode, Carbon $completedAt): int {
    $exercises = WorkoutPlanExercise::where('workout_plan_day_id', $day->id)
      ->lockForUpdate()
      ->get();
    $completedCount = 0;

    foreach ($exercises as $exercise) {
      if ($exercise->isLockedAt($completedAt)) {
        continue;
      }

      WorkoutPlanExerciseCompletion::create([
        'workout_plan_exercise_id' => $exercise->id,
        'performed_exercise_name' => $exercise->exercise_name,
        'completion_type' => 'assigned',
        'completed_at' => $completedAt->copy()->setTimezone('UTC'),
      ]);

      $exercise->is_locked = true;
      $exercise->locked_until = $completedAt->copy()->addWeek()->setTimezone('UTC');
      $exercise->save();

      Notification::where('code_client', $clientCode)
        ->where('type', 'workout_plan_reminder')
        ->where('reference_type', WorkoutPlanExercise::class)
        ->where('reference_id', $exercise->id)
        ->delete();

      $completedCount++;
    }

    return $completedCount;
  }
  public function endWorkoutDay(Request $request) {
    try {
      $userCode = Cookie::get('login_client');
      $day = Carbon::now('Africa/Cairo')->format('l');
      $closed = Activity::where('code_client', $userCode)
        ->where('state', 'exercise')
        ->where('day', $day)
        ->where('statement', 'true')
        ->get();
      foreach ($closed as $activity) {
        $activity->visits = $activity->times;
        $activity->statement = 'false';
        $activity->workout_timer_started_at = null;
        $activity->workout_timer_ends_at = null;
        $activity->workout_timer_duration_seconds = null;
        $activity->save();
      };
      return response()->json(['closed' => true, 'closed_exercises' => $closed->count()]);
    } catch (\Throwable $e) {
      Log::error('endWorkoutDay failed', [
        'error' => $e->getMessage(),
        'ip' => $request->ip(),
      ]);
      return response()->json(['error' => 'Internal Server Error'], 500);
    };
  }

  public function endExercise(Request $request) {
    $validated = $request->validate([
      'code' => ['required', 'string', 'max:255'],
    ]);

    $clientCode = Auth::guard('client')->user()?->code;
    if (!$clientCode) {
      abort(403);
    }

    $day = Carbon::now('Africa/Cairo')->format('l');
    $activity = Activity::where('code', $validated['code'])
      ->where('code_client', $clientCode)
      ->where('state', 'exercise')
      ->where('day', $day)
      ->firstOrFail();

    $activity->visits = $activity->times;
    $activity->statement = 'false';
    $activity->save();

    return response()->json(['ended' => true]);
  }
}
