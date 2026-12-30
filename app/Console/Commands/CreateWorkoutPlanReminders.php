<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use App\Enums\WorkoutPlanStatus;
use App\Models\Coach\WorkoutPlan;
use App\Models\Coach\WorkoutPlanExercise;
use App\Models\Front\Client;
use App\Services\NotificationService;
use Carbon\Carbon;

class CreateWorkoutPlanReminders extends Command {
  protected $signature = 'teamgym:create-workout-plan-reminders';
  protected $description = 'Create weekly reminders for pending coach-assigned exercises';

  public function handle(NotificationService $notifications): int {
    $now = Carbon::now('Africa/Cairo');
    WorkoutPlanExercise::unlockExpiredAt($now);
    $today = strtolower($now->format('l'));
    $clientCodes = WorkoutPlan::where('status', WorkoutPlanStatus::Active->value)
      ->whereHas('days', function ($query) use ($today) {
        $query->whereRaw('LOWER(TRIM(day_name)) = ?', [$today])
          ->whereHas('exercises', function ($exerciseQuery) {
            $exerciseQuery->where('is_locked', false);
          });
      })
      ->distinct()
      ->pluck('code_client');

    $notifications->cleanStaleWorkoutPlanReminders();
    $clients = Client::whereIn('code', $clientCodes)->get();
    foreach ($clients as $client) {
      $notifications->createWorkoutPlanRemindersForClient($client, $now);
    }

    $this->info('Workout plan reminders processed for ' . $clients->count() . ' client(s).');
    return Command::SUCCESS;
  }
}
