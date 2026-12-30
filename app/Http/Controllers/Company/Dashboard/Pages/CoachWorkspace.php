<?php

namespace App\Http\Controllers\Company\Dashboard\Pages;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;
use App\Models\Back\Employee;
use App\Models\Front\Client;
use App\Models\Coach\CoachAssignment;
use App\Models\Coach\CoachProfile;
use App\Models\Coach\CoachNote;
use App\Models\Coach\ClientGoal;
use App\Models\Coach\WorkoutPlan;
use App\Models\Coach\WorkoutPlanExercise;
use App\Models\Coach\DietPlan;
use App\Models\Coach\AttendanceSession;
use App\Models\Coach\InbodyMeasurement;
use App\Services\WorkoutPlanService;
use App\Services\DietPlanService;
use App\Services\CoachService;
use App\Services\InbodyService;
use App\Enums\CoachRequestStatus;
use App\Enums\CoachRequestDirection;
use App\Http\Requesters\Company\Dashboard\Coach\StoreWorkoutPlanRequest;
use App\Http\Requesters\Company\Dashboard\Coach\StoreDietPlanRequest;
use App\Http\Requesters\Company\Dashboard\Coach\StoreCoachNoteRequest;
use App\Http\Requesters\Company\Dashboard\Coach\StoreClientGoalRequest;
use App\Http\Requesters\Company\Dashboard\Coach\UpdateClientGoalRequest;
use App\Http\Requesters\Company\Dashboard\Coach\RespondCoachRequestRequest;

/**
 * Coach-facing workspace (Company back office).
 *
 * A coach signs in as an employee and gets a private workspace listing only the
 * clients they actively train. Inside each client workspace they can author
 * workout plans, diet plans, private notes and goals, and review client
 * progress (attendance + InBody).
 *
 * Authorization:
 *  - index / show / create: `coach.manageClient` (admin or coach with an
 *    active assignment to the client)
 *  - plan / note / goal mutations additionally check `coach.managePlan` (plan
 *    ownership) or note/goal ownership.
 */
class CoachWorkspace extends Controller {
  public function __construct(
    private WorkoutPlanService $workoutPlans,
    private DietPlanService $dietPlans,
    private CoachService $coachService,
    private InbodyService $inbody,
    private \App\Services\ClientPurchaseSummary $purchases,
    private \App\Services\ClientPaymentSummary $payments,
    private \App\Services\ClientMembershipSummary $memberships,
    private \App\Services\WorkoutMediaLibrary $workoutMedia,
  ) {
  }

  /**
   * The coach's own client list (active assignments only).
   */
  private const INACTIVE_DAYS = 14;
  private const INBODY_STALE_DAYS = 30;

  public function index(Request $request) {
    $employee = $this->employee();
    if (!$employee || !Gate::forUser($employee)->allows('coach')) {
      notifyError(__('messages.unauthorized'));
      return redirect()->route('dashboardCompany');
    }

    $profile = CoachProfile::where('code_employee', $employee->code)->first();

    $q = trim((string) $request->input('q', ''));
    $sort = (string) $request->input('sort', 'name');
    $statusFilter = (string) $request->input('status', 'active');
    $attendanceFilter = (string) $request->input('attendance', 'all');
    $inbodyFilter = (string) $request->input('inbody', 'all');
    $planFilter = (string) $request->input('plan', 'all');
    $attentionOnly = $request->boolean('attention');

    $activeClientCount = CoachAssignment::where('code_coach', $employee->code)
      ->where('status', CoachRequestStatus::Active->value)
      ->count();

    $assignedClientCodes = CoachAssignment::where('code_coach', $employee->code)
      ->pluck('code_client')
      ->values()
      ->all();

    $openClientCodes = AttendanceSession::whereIn('code_client', $assignedClientCodes)
      ->where('status', 'open')
      ->pluck('code_client')
      ->values()
      ->all();

    $recentlyAttendedCodes = AttendanceSession::whereIn('code_client', $assignedClientCodes)
      ->where('entrance_at', '>=', now()->subDays(self::INACTIVE_DAYS))
      ->pluck('code_client')
      ->unique()
      ->values()
      ->all();

    $latestInbodyByClient = InbodyMeasurement::whereIn('code_client', $assignedClientCodes)
      ->orderByDesc('measured_at')
      ->get()
      ->unique('code_client')
      ->keyBy('code_client');

    $staleInbodyCodes = [];
    foreach ($assignedClientCodes as $code) {
      $measurement = $latestInbodyByClient->get($code);
      if (!$measurement || !$measurement->measured_at || $measurement->measured_at->lt(now()->subDays(self::INBODY_STALE_DAYS))) {
        $staleInbodyCodes[] = $code;
      }
    }

    $activeWorkoutCodes = WorkoutPlan::where('code_coach', $employee->code)
      ->where('status', 'active')
      ->pluck('code_client')
      ->unique()
      ->values()
      ->all();

    $activeDietCodes = DietPlan::where('code_coach', $employee->code)
      ->where('status', 'active')
      ->pluck('code_client')
      ->unique()
      ->values()
      ->all();

    $overdueGoalCodes = ClientGoal::where('code_coach', $employee->code)
      ->where('status', '!=', 'achieved')
      ->whereNotNull('target_date')
      ->whereDate('target_date', '<', now())
      ->pluck('code_client')
      ->unique()
      ->values()
      ->all();

    $attentionCodes = collect($assignedClientCodes)->filter(function ($code) use (
      $recentlyAttendedCodes, $staleInbodyCodes, $activeWorkoutCodes, $activeDietCodes, $overdueGoalCodes, $openClientCodes
    ) {
      return !in_array($code, $recentlyAttendedCodes, true)
        || in_array($code, $staleInbodyCodes, true)
        || !in_array($code, $activeWorkoutCodes, true)
        || !in_array($code, $activeDietCodes, true)
        || in_array($code, $overdueGoalCodes, true);
    })->values()->all();

    $query = CoachAssignment::where('code_coach', $employee->code)
      ->with(['client']);

    if ($statusFilter === 'active') {
      $query->where('status', CoachRequestStatus::Active->value);
    } elseif ($statusFilter === 'ended') {
      $query->where('status', '!=', CoachRequestStatus::Active->value);
    }

    if ($q !== '') {
      $query->whereHas('client', function ($clientQuery) use ($q) {
        $clientQuery->where('fname', 'like', '%' . $q . '%')
          ->orWhere('lname', 'like', '%' . $q . '%')
          ->orWhere('code', 'like', '%' . $q . '%')
          ->orWhere('phone', 'like', '%' . $q . '%');
      });
    }

    if ($attendanceFilter === 'inside') {
      $query->whereIn('code_client', $openClientCodes);
    } elseif ($attendanceFilter === 'outside') {
      $query->whereNotIn('code_client', $openClientCodes);
    } elseif ($attendanceFilter === 'inactive') {
      $query->whereNotIn('code_client', $recentlyAttendedCodes);
    }

    if ($inbodyFilter === 'stale') {
      $query->whereIn('code_client', $staleInbodyCodes);
    } elseif ($inbodyFilter === 'current') {
      $query->whereNotIn('code_client', $staleInbodyCodes);
    }

    if ($planFilter === 'missing_workout') {
      $query->whereNotIn('code_client', $activeWorkoutCodes);
    } elseif ($planFilter === 'missing_diet') {
      $query->whereNotIn('code_client', $activeDietCodes);
    } elseif ($planFilter === 'missing_both') {
      $query->whereNotIn('code_client', $activeWorkoutCodes)
        ->whereNotIn('code_client', $activeDietCodes);
    }

    if ($attentionOnly) {
      $query->whereIn('code_client', $attentionCodes);
    }

    $query->join('clients', 'clients.code', '=', 'coach_assignments.code_client')
      ->select('coach_assignments.*');

    switch ($sort) {
      case 'recent_attendance':
        $query->orderByDesc(AttendanceSession::select('entrance_at')
          ->whereColumn('code_client', 'coach_assignments.code_client')
          ->latest('entrance_at')
          ->limit(1));
        break;
      case 'oldest_attendance':
        $query->orderBy(AttendanceSession::select('entrance_at')
          ->whereColumn('code_client', 'coach_assignments.code_client')
          ->oldest('entrance_at')
          ->limit(1));
        break;
      case 'recent_inbody':
        $query->orderByDesc(InbodyMeasurement::select('measured_at')
          ->whereColumn('code_client', 'coach_assignments.code_client')
          ->latest('measured_at')
          ->limit(1));
        break;
      case 'attention':
        $query->orderByRaw('CASE WHEN coach_assignments.code_client IN (' . implode(',', array_fill(0, max(count($attentionCodes), 1), '?')) . ') THEN 0 ELSE 1 END', $attentionCodes ?: ['__none__']);
        break;
      default:
        $query->orderBy('clients.fname')->orderBy('clients.lname');
        break;
    }

    $assignments = $query->paginate(12)->withQueryString();

    $lastAttendanceByClient = AttendanceSession::whereIn('code_client', $assignedClientCodes)
      ->select('code_client', DB::raw('MAX(entrance_at) as last_entrance_at'))
      ->groupBy('code_client')
      ->pluck('last_entrance_at', 'code_client');

    $clients = Client::orderBy('fname')->get();

    $pendingRequests = CoachAssignment::where('code_coach', $employee->code)
      ->where('direction', CoachRequestDirection::ClientToCoach->value)
      ->where('status', CoachRequestStatus::Pending->value)
      ->count();

    $workoutPlansCount = WorkoutPlan::where('code_coach', $employee->code)->count();
    $dietPlansCount = DietPlan::where('code_coach', $employee->code)->count();

    return view('Company.Dashboard.Pages.coach_workspace', compact(
      'employee', 'assignments', 'profile', 'clients', 'pendingRequests',
      'workoutPlansCount', 'dietPlansCount', 'activeClientCount', 'q', 'sort',
      'statusFilter', 'attendanceFilter', 'inbodyFilter', 'planFilter', 'attentionOnly',
      'openClientCodes', 'recentlyAttendedCodes', 'latestInbodyByClient', 'staleInbodyCodes',
      'activeWorkoutCodes', 'activeDietCodes', 'overdueGoalCodes', 'attentionCodes',
      'lastAttendanceByClient'
    ));
  }

  /**
   * Cross-client progress dashboard: attendance, InBody trends and goals
   * across all clients the coach actively trains.
   */
  public function analysis(Request $request) {
    $employee = $this->employee();
    if (!$employee || !Gate::forUser($employee)->allows('coach')) {
      notifyError(__('messages.unauthorized'));
      return redirect()->route('coachWorkspace');
    }

    $clientCodes = CoachAssignment::where('code_coach', $employee->code)
      ->where('status', CoachRequestStatus::Active->value)
      ->pluck('code_client');

    $clients = Client::whereIn('code', $clientCodes)
      ->with(['goals' => function ($q) use ($employee) {
        $q->where('code_coach', $employee->code)->latest();
      }])
      ->orderBy('fname')
      ->get();

    $months = $this->lastTwelveMonths();

    $sessions = AttendanceSession::whereIn('code_client', $clientCodes)
      ->where('entrance_at', '>=', now()->subMonths(11)->startOfMonth())
      ->get(['code_client', 'entrance_at']);

    $monthly = [];
    foreach ($sessions as $session) {
      $key = $session->entrance_at ? $session->entrance_at->format('Y-m') : null;
      if ($key && isset($months[$key])) {
        $monthly[$session->code_client][$key] = ($monthly[$session->code_client][$key] ?? 0) + 1;
      }
    }

    $totalsByMonth = array_fill_keys(array_keys($months), 0);
    foreach ($monthly as $perClient) {
      foreach ($perClient as $key => $count) {
        $totalsByMonth[$key] += $count;
      }
    }

    $histories = $this->inbody->historiesForClients($clients);

    $lastMonthKey = now()->format('Y-m');
    $rows = $clients->map(function ($client) use ($histories, $monthly, $lastMonthKey) {
      $history = $histories[$client->code] ?? collect();
      $first = $history->first();
      $latest = $history->last();

      $delta = function (string $column) use ($first, $latest): ?float {
        if (!$first || !$latest) {
          return null;
        }
        return round((float) $latest->{$column} - (float) $first->{$column}, 1);
      };

      $goals = $client->goals;
      $goalsCount = $goals->count();
      $achievedCount = $goals->where('status', 'achieved')->count();
      $progressPercent = $goalsCount > 0 ? round($achievedCount / $goalsCount * 100) : null;

      return [
        'client' => $client,
        'name' => trim("{$client->fname} {$client->lname}"),
        'history' => $history,
        'latest' => $latest,
        'delta' => [
          'weight' => $delta('weight'),
          'pbf' => $delta('pbf'),
          'smm' => $delta('smm'),
          'fat_mass' => $delta('fat_mass'),
        ],
        'monthly' => $monthly[$client->code] ?? [],
        'sessionsLastMonth' => $monthly[$client->code][$lastMonthKey] ?? 0,
        'goals' => $goals,
        'goalsCount' => $goalsCount,
        'achievedCount' => $achievedCount,
        'progressPercent' => $progressPercent,
      ];
    });

    $maxCount = $rows->max(fn ($row) => $row['history']->count()) ?? 0;
    $trend = ['labels' => $maxCount > 0 ? range(1, $maxCount) : []];
    foreach ($rows as $row) {
      if ($row['history']->isEmpty()) {
        continue;
      }
      $data = $row['history']
        ->pluck('weight')
        ->map(fn ($value) => $value === null ? null : round((float) $value, 1))
        ->values()
        ->pad($maxCount, null)
        ->all();
      $trend['datasets'][] = [
        'label' => $row['name'],
        'data' => $data,
      ];
    }

    $stats = [
      'clients' => $rows->count(),
      'sessions' => $totalsByMonth[$lastMonthKey] ?? 0,
      'inbody' => collect($histories)->sum(fn ($history) => $history->count()),
      'goals' => $rows->sum('goalsCount'),
      'achieved' => $rows->sum('achievedCount'),
    ];

    return view('Company.Dashboard.Pages.coach_workspace_analysis', compact(
      'employee', 'clients', 'rows', 'months', 'totalsByMonth', 'trend', 'stats',
    ));
  }

  protected function lastTwelveMonths(): array {
    $months = [];
    $cursor = now()->startOfMonth();
    for ($i = 11; $i >= 0; $i--) {
      $month = $cursor->copy()->subMonths($i);
      $months[$month->format('Y-m')] = $month->format('M');
    }
    return $months;
  }

  /**
   * Incoming training requests: clients who asked to train with this coach.
   */
  public function requests(Request $request) {
    $employee = $this->employee();
    if (!$employee || !Gate::forUser($employee)->allows('coach')) {
      notifyError(__('messages.unauthorized'));
      return redirect()->route('dashboardCompany');
    }

    $requests = CoachAssignment::where('code_coach', $employee->code)
      ->where('direction', CoachRequestDirection::ClientToCoach->value)
      ->where('status', CoachRequestStatus::Pending->value)
      ->with('client')
      ->latest('requested_at')
      ->get();

    return view('Company.Dashboard.Pages.coach_workspace_requests', compact('employee', 'requests'));
  }

  /**
   * Accept or reject a client's training request.
   */
  public function respondRequest(RespondCoachRequestRequest $request) {
    $employee = $this->employee();
    $assignment = CoachAssignment::find($request->input('assignment_id'));

    if (!$employee || !$assignment || !Gate::forUser($employee)->allows('respond', $assignment)) {
      notifyError(__('messages.unauthorized'));
      return back();
    }

    try {
      if ($request->input('action') === 'accept') {
        $this->coachService->approve($assignment, $employee->code);
        notifySuccess(__('messages.training-request-accepted'));
      } else {
        $this->coachService->reject($assignment, $employee->code, $request->input('note'));
        notifySuccess(__('messages.training-request-rejected'));
      }
    } catch (\Throwable $e) {
      notifyError($e->getMessage());
    }

    return redirect()->route('coachWorkspace.requests');
  }

  /**
   * Client body analysis: an InBody analysis card for the selected client.
   */
  public function inbodyAnalysis(Request $request, string $codeClient) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (!$employee || !$client || !Gate::forUser($employee)->allows('coach.manageClient', $client)) {
      notifyError(__('messages.unauthorized'));
      return redirect()->route('coachWorkspace');
    }

    $clients = Client::whereIn(
      'code',
      CoachAssignment::where('code_coach', $employee->code)
        ->where('status', CoachRequestStatus::Active->value)
        ->pluck('code_client'),
    )->orderBy('fname')->get();

    $measurements = $this->inbody->historyForClient($client)->sortByDesc('measured_at')->values();
    $latest = $measurements->first();

    return view('Company.Dashboard.Pages.coach_workspace_inbody', compact(
      'employee', 'client', 'clients', 'measurements', 'latest',
    ));
  }

  /**
   * Full-page exercise writer for a client.
   */
  public function workoutEditor(Request $request, string $codeClient) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (!$employee || !$client || !Gate::forUser($employee)->allows('coach.manageClient', $client)) {
      notifyError(__('messages.unauthorized'));
      return redirect()->route('coachWorkspace');
    }

    $mediaFiles = $this->workoutMedia->filesFor($employee, $client);
    return view('Company.Dashboard.Pages.coach_workspace_workout', compact('employee', 'client', 'mediaFiles'));
  }

  public function editWorkoutPlan(Request $request, string $codeClient, WorkoutPlan $plan) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (
      !$employee
      || !$client
      || (string) $plan->code_client !== (string) $client->code
      || !Gate::forUser($employee)->allows('coach.manageClient', $client)
      || !Gate::forUser($employee)->allows('coach.managePlan', $plan)
    ) {
      notifyError(__('messages.unauthorized'));
      return redirect()->route('coachWorkspace');
    }

    $plan->load('days.exercises');
    $mediaFiles = $this->workoutMedia->filesFor($employee, $client);

    return view('Company.Dashboard.Pages.coach_workspace_workout', compact(
      'employee', 'client', 'plan', 'mediaFiles',
    ));
  }

  /**
   * A single client's workspace: plans, diet, notes, goals, progress.
   */
  public function show(Request $request, string $codeClient) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (!$employee || !$client || !Gate::forUser($employee)->allows('coach.manageClient', $client)) {
      notifyError(__('messages.unauthorized'));
      return redirect()->route('coachWorkspace');
    }

    $activeAssignment = CoachAssignment::where('code_client', $client->code)
      ->where('status', CoachRequestStatus::Active->value)
      ->latest('started_at')
      ->first();

    $workoutPlans = $this->workoutPlans->listForClient($client, $employee->code);
    $dietPlans = $this->dietPlans->listForClient($client, $employee->code);
    $notes = CoachNote::where('code_client', $client->code)
      ->where('code_coach', $employee->code)
      ->latest()
      ->get();
    $goals = ClientGoal::where('code_client', $client->code)
      ->where('code_coach', $employee->code)
      ->latest()
      ->get();
    $progress = $client->attendanceSessions()
      ->latest('entrance_at')
      ->limit(30)
      ->get();
    $inbody = $this->inbody->historyForClient($client);
    $inbodyLatest = $this->inbody->latestForClient($client);
    $purchaseSummary = $this->purchases->forClient($client);
    $paymentSummary = $this->payments->forClient($client);
    $membershipSummary = $this->memberships->forClient($client);

    return view('Company.Dashboard.Pages.coach_workspace_client', compact(
      'employee', 'client', 'activeAssignment', 'workoutPlans', 'dietPlans',
      'notes', 'goals', 'progress', 'inbody', 'inbodyLatest',
      'purchaseSummary', 'paymentSummary', 'membershipSummary',
    ));
  }

  /**
   * Create a workout plan for the client.
   */
  public function storeWorkoutPlan(StoreWorkoutPlanRequest $request, string $codeClient) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (!$employee || !$client || !Gate::forUser($employee)->allows('coach.manageClient', $client)) {
      notifyError(__('messages.unauthorized'));
      return back();
    }

    try {
      $days = $this->workoutDaysWithUploads($request);

      $this->workoutPlans->createForCoach(
        $employee,
        $client,
        $request->input('title'),
        $request->input('description'),
        $days,
        $request->input('status', 'active'),
      );
      notifySuccess(__('messages.workout-plan-created'));
    } catch (ValidationException $e) {
      throw $e;
    } catch (\Throwable $e) {
      notifyError($e->getMessage());
    }
    return redirect()->route('coachWorkspace.show', ['code_client' => $client->code]);
  }

  public function updateWorkoutPlan(StoreWorkoutPlanRequest $request, string $codeClient, WorkoutPlan $plan) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (
      !$employee
      || !$client
      || (string) $plan->code_client !== (string) $client->code
      || !Gate::forUser($employee)->allows('coach.manageClient', $client)
      || !Gate::forUser($employee)->allows('coach.managePlan', $plan)
    ) {
      notifyError(__('messages.unauthorized'));
      return back();
    }

    try {
      $this->workoutPlans->reviseForCoach(
        $employee,
        $client,
        $plan,
        $request->input('title'),
        $request->input('description'),
        $this->workoutDaysWithUploads($request),
        $request->input('status', 'active'),
      );
      notifySuccess(__('messages.workout-plan-updated'));
    } catch (ValidationException $e) {
      throw $e;
    } catch (\Throwable $e) {
      notifyError($e->getMessage());
    }

    return redirect()->route('coachWorkspace.show', ['code_client' => $client->code]);
  }

  private function workoutDaysWithUploads(Request $request): array {
    $days = $request->input('days', []);
    foreach ($days as $dayIndex => $day) {
      foreach ($day['exercises'] ?? [] as $exerciseIndex => $exercise) {
        $days[$dayIndex]['exercises'][$exerciseIndex]['image'] =
          $request->file("days.{$dayIndex}.exercises.{$exerciseIndex}.image");
        $days[$dayIndex]['exercises'][$exerciseIndex]['video'] =
          $request->file("days.{$dayIndex}.exercises.{$exerciseIndex}.video");

      }
    }

    return $days;
  }

  /**
   * Create a diet plan for the client.
   */
  public function storeDietPlan(StoreDietPlanRequest $request, string $codeClient) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (!$employee || !$client || !Gate::forUser($employee)->allows('coach.manageClient', $client)) {
      notifyError(__('messages.unauthorized'));
      return back();
    }

    try {
      $this->dietPlans->createForCoach(
        $employee,
        $client,
        $request->input('title'),
        $request->input('description'),
        $request->input('target_calories'),
        $request->input('target_protein'),
        $request->input('target_carbs'),
        $request->input('target_fats'),
        $request->input('meals', []),
        $request->input('status', 'active'),
      );
      notifySuccess(__('messages.diet-plan-created'));
    } catch (\Throwable $e) {
      notifyError($e->getMessage());
    }
    return redirect()->route('coachWorkspace.show', ['code_client' => $client->code]);
  }

  /**
   * Activate / pause / archive a workout plan.
   */
  public function updateWorkoutStatus(Request $request, string $codeClient, WorkoutPlan $plan) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (
      !$employee
      || !$client
      || (string) $plan->code_client !== (string) $client->code
      || !Gate::forUser($employee)->allows('coach.managePlan', $plan)
    ) {
      notifyError(__('messages.unauthorized'));
      return back();
    }

    $request->validate(['status' => ['required', 'string', 'in:active,paused,archived,draft']]);

    try {
      $this->workoutPlans->changeStatus($plan, $request->input('status'));
      notifySuccess(__('messages.plan-status-updated'));
    } catch (\Throwable $e) {
      notifyError($e->getMessage());
    }
    return redirect()->route('coachWorkspace.show', ['code_client' => $client->code]);
  }

  public function reopenWorkoutPlanExercise(Request $request, string $codeClient, WorkoutPlanExercise $exercise) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);
    $exercise->loadMissing('day.plan');
    $plan = $exercise->day?->plan;

    if (
      !$employee
      || !$client
      || !$plan
      || (string) $plan->code_client !== (string) $client->code
      || $plan->status !== 'active'
      || !Gate::forUser($employee)->allows('coach.manageClient', $client)
      || !Gate::forUser($employee)->allows('coach.managePlan', $plan)
    ) {
      notifyError(__('messages.unauthorized'));
      return back();
    }

    $exercise->is_locked = false;
    $exercise->locked_until = null;
    $exercise->save();
    notifySuccess(__('messages.workout-exercise-reopened'));

    return redirect()->route('coachWorkspace.show', ['code_client' => $client->code]);
  }

  /**
   * Activate / pause / archive a diet plan.
   */
  public function updateDietStatus(Request $request, string $codeClient, DietPlan $plan) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (
      !$employee
      || !$client
      || (string) $plan->code_client !== (string) $client->code
      || !Gate::forUser($employee)->allows('coach.managePlan', $plan)
    ) {
      notifyError(__('messages.unauthorized'));
      return back();
    }

    $request->validate(['status' => ['required', 'string', 'in:active,paused,archived,draft']]);

    try {
      $this->dietPlans->changeStatus($plan, $request->input('status'));
      notifySuccess(__('messages.plan-status-updated'));
    } catch (\Throwable $e) {
      notifyError($e->getMessage());
    }
    return redirect()->route('coachWorkspace.show', ['code_client' => $client->code]);
  }

  /**
   * Add a private note about the client (visible to this coach only).
   */
  public function storeNote(StoreCoachNoteRequest $request, string $codeClient) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (!$employee || !$client || !Gate::forUser($employee)->allows('coach.manageClient', $client)) {
      notifyError(__('messages.unauthorized'));
      return back();
    }

    CoachNote::create([
      'code_client' => $client->code,
      'code_coach' => $employee->code,
      'note' => $request->input('note'),
      'visibility' => $request->input('visibility', 'private'),
    ]);
    notifySuccess(__('messages.note-created'));

    return redirect()->route('coachWorkspace.show', ['code_client' => $client->code]);
  }

  /**
   * Delete one of the coach's own notes.
   */
  public function destroyNote(Request $request, string $codeClient, CoachNote $note) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (
      !$employee
      || !$client
      || $note->code_coach !== $employee->code
      || (string) $note->code_client !== (string) $client->code
    ) {
      notifyError(__('messages.unauthorized'));
      return back();
    }

    $note->delete();
    notifySuccess(__('messages.note-deleted'));

    return redirect()->route('coachWorkspace.show', ['code_client' => $codeClient]);
  }

  /**
   * Create a client goal.
   */
  public function storeGoal(StoreClientGoalRequest $request, string $codeClient) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (!$employee || !$client || !Gate::forUser($employee)->allows('coach.manageClient', $client)) {
      notifyError(__('messages.unauthorized'));
      return back();
    }

    ClientGoal::create([
      'code_client' => $client->code,
      'code_coach' => $employee->code,
      'title' => $request->input('title'),
      'description' => $request->input('description'),
      'target_value' => $request->input('target_value'),
      'unit' => $request->input('unit'),
      'start_date' => $request->input('start_date'),
      'target_date' => $request->input('target_date'),
      'status' => $request->input('status', 'active'),
    ]);
    notifySuccess(__('messages.goal-created'));

    return redirect()->route('coachWorkspace.show', ['code_client' => $client->code]);
  }

  /**
   * Update goal progress / status.
   */
  public function updateGoal(UpdateClientGoalRequest $request, string $codeClient, ClientGoal $goal) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (
      !$employee
      || !$client
      || $goal->code_coach !== $employee->code
      || (string) $goal->code_client !== (string) $client->code
    ) {
      notifyError(__('messages.unauthorized'));
      return back();
    }

    if ($request->has('current_value')) {
      $goal->current_value = $request->input('current_value');
    }
    if ($request->has('status')) {
      $goal->status = $request->input('status');
    }
    if ($request->has('target_date')) {
      $goal->target_date = $request->input('target_date');
    }
    $goal->save();
    notifySuccess(__('messages.goal-updated'));

    return redirect()->route('coachWorkspace.show', ['code_client' => $codeClient]);
  }

  /**
   * Delete a goal this coach created.
   */
  public function destroyGoal(Request $request, string $codeClient, ClientGoal $goal) {
    $employee = $this->employee();
    $client = $this->findClient($codeClient);

    if (
      !$employee
      || !$client
      || $goal->code_coach !== $employee->code
      || (string) $goal->code_client !== (string) $client->code
    ) {
      notifyError(__('messages.unauthorized'));
      return back();
    }

    $goal->delete();
    notifySuccess(__('messages.goal-deleted'));

    return redirect()->route('coachWorkspace.show', ['code_client' => $codeClient]);
  }

  protected function findClient(string $codeClient): ?Client {
    return Client::where('code', $codeClient)->first();
  }

  protected function employee(): ?Employee {
    return Auth::guard('employee')->user();
  }
}