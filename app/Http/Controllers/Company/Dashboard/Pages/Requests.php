<?php

namespace App\Http\Controllers\Company\Dashboard\Pages;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Mail;
use Illuminate\Validation\Rule;
use Illuminate\Support\Str;
use App\Models\Front\Client;
use App\Models\Front\SettingClient;
use App\Models\Back\Employee;
use App\Models\Back\RequestsPayment;
use App\Models\Back\Payment;
use App\Models\Back\PaymentRegistry;
use App\Models\Back\Supplement;
use App\Models\Back\System;
use App\Models\Back\Imports;
use App\Models\Back\Snacks;
use App\Models\Back\History;
use App\Models\Back\Lineage;
use App\Models\Back\CustomerRequests;
use App\Models\Coach\CoachAssignment;
use App\Services\WorkoutMediaLibrary;
use App\Enums\CoachRequestStatus;
use App\Enums\CoachRequestDirection;
use App\Traits\GetLineage;
use Carbon\Carbon;

class Requests extends Controller {
  use GetLineage;
  public function index(Request $request) {
    $requestsPayment = RequestsPayment::with(['client', 'employee'])->get();
    $customerRequests = CustomerRequests::all();
    $supplements = $this->get(Lineage::class, "supplement", false);

    $clients = Client::orderBy('fname')->get();
    $clientOptions = $clients->mapWithKeys(function ($client) {
      return [$client->code => trim(($client->fname ?? '') . ' ' . ($client->lname ?? '')) . ' (' . $client->code . ')'];
    })->all();

    $productOptions = ['' => __('messages.choose-product')];
    $productPrices = [];
    foreach (Supplement::orderBy('name')->get() as $supplement) {
      $productOptions[$supplement->code] = "{$supplement->name} - " . abs($supplement->amount);
      $productPrices[$supplement->code] = abs($supplement->amount);
    };
    $trainerOptions = ['' => __('messages.choose-trainer')];
    foreach (Employee::whereIn('job_role', ['coach', 'trainer'])->orderBy('fname')->get() as $trainer) {
      $trainerOptions[$trainer->code] = trim(($trainer->fname ?? '') . ' ' . ($trainer->lname ?? ''));
    };
    $paydayOptions = ['' => __('messages.choose-pay-day')];
    foreach (['Saturday', 'Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'] as $day) {
      $paydayOptions[$day] = $day;
    };

    $clientCodeByName = [];
    foreach (Client::all() as $clientRow) {
      $clientCodeByName[mb_strtolower(trim(($clientRow->fname ?? '') . ' ' . ($clientRow->lname ?? '')))] = $clientRow->code;
    }

    return view('Company.Dashboard.Pages.requests', compact("requestsPayment", "supplements", "customerRequests", "clientOptions", "productOptions", "trainerOptions", "paydayOptions", "productPrices", "clientCodeByName"));
  }

  /**
   * Hero "New request" form: creates a pending request for a client and a
   * specific product (system or supplement).
   */
  public function addNewRequest(Request $request) {
    $request->validate([
      'code_client' => ['required', 'string', 'exists:clients,code'],
      'request_type' => ['required', 'string', 'in:training,product'],
      'code_product' => ['nullable', 'string', 'required_if:request_type,product'],
      'code_trainer' => ['nullable', 'string', 'required_if:request_type,training'],
      'amount' => ['required', 'numeric', 'min:0'],
      'payday' => ['nullable', 'string', 'max:20', 'required_if:request_type,product'],
    ]);
    $employee = Auth::guard('employee')->user();
    if (!$employee) {
      return back()->withErrors(['error' => 'Employee is not present']);
    };
    $client = Client::where('code', $request->input('code_client'))->first();
    if (!$client) {
      return back()->withErrors(['error' => 'Client not found']);
    };
    $requestType = $request->input('request_type');
    if ($requestType === 'training') {
      $trainer = Employee::where('code', $request->input('code_trainer'))->whereIn('job_role', ['coach', 'trainer'])->first();
      if (!$trainer) {
        return back()->withErrors(['error' => 'Trainer not found']);
      };
      $orderName = 'training - ' . trim(($trainer->fname ?? '') . ' ' . ($trainer->lname ?? ''));

      $requestsPayment = new RequestsPayment();
      $requestsPayment->addRequest($client->code, $orderName, null, null, $request->input('amount'), 'daily', $employee->code);
    } else {
      $product = Supplement::where('code', $request->input('code_product'))->first();
      if (!$product) {
        return back()->withErrors(['error' => 'Product not found']);
      };
      $orderName = 'supplement';

      $requestsPayment = new RequestsPayment();
      $requestsPayment->addRequest($client->code, $orderName, $product->code, null, $request->input('amount'), $request->input('payday'), $employee->code);
    }

    $history = new History();
    $history->recordHistory("$client->fname $client->lname", $client->code, null, "request", null, $orderName, "$employee->fname $employee->lname");

    notifySuccess(__('messages.saved-successfully'));
    return back();
  }
  public function addPayments(Request $request) {
    return DB::transaction(function () use ($request) {
    $request->validate([
      'fname' => ['required', 'string'],
      'lname' => ['required', 'string'],
      'code_client' => ['required', 'string'],
      'code_supplements' => ['nullable', 'string'],
      'code_systems' => ['nullable', 'string'],
      'code_snacks' => ['nullable', 'string'],
      'code_request_payment' => ['required', 'string'],
      'order_name' => ['required', 'string'],
      'amount' => ['required', 'string'],
      'payday' => ['required', 'string'],
      'action' => ['required', 'string'],
    ]);
    $rand = rand(100000, time());
    $action = $request->input('action');
    $employee = Auth::guard('employee')->user();
    $requestsPayment = RequestsPayment::where("code", $request->input("code_request_payment"))->lockForUpdate()->first();
    if (!$requestsPayment) {
      return back()->withErrors(['error' => 'Request payment not found']);
    };
    if ($requestsPayment->state !== "request") {
      return back()->withErrors(['error' => __('messages.request-already-processed')]);
    };
    $client = Client::where("code", $requestsPayment->code_client)->first();
    if (!$client) {
      return back()->withErrors(['error' => 'Client not found']);
    };
    $skipPaymentSave = false;
    if ($action == "acceptance") {
      $getSupplement = Supplement::where("code", $request->input("code_supplements"))->first();
      $getSystem = System::where("code", $request->input("code_systems"))->first();
      $getSnacks = Snacks::where("code", $request->input("code_snacks"))->first();
      $month = strtolower(Carbon::now('Africa/Cairo')->format('F'));
      $paymentSystem = Payment::where("code_client", $client->code)->where("type", "system")->first();
      $payment = new Payment();
      $payment->code = $rand;
      $payment->code_client = $requestsPayment->code_client;
      $payment->code_employee = $employee->code;
      if ($getSupplement) {
        $payment->code_supplements = $getSupplement->code;
        $payment->order_name = $getSupplement->name;
        $payment->type = "supplement";
        Lineage::addLineage($getSupplement->code, null, null, null, null, $request->input("order_name"), 1);
        Imports::updateQuantit($getSupplement->code, null);
      } else if ($getSystem) {
        if ($paymentSystem) {
          $skipPaymentSave = true;
          $paymentSystem->code_systems = $getSystem->code;
          $paymentSystem->order_name = $getSystem->name;
          $client->category = $getSystem->name;
          $paymentSystem->type = "system";
          $paymentSystem->code_request_payment = $request->input("code_request_payment");
          $paymentSystem->amount = $request->input("amount");
          $paymentSystem->paid = 0;
          $paymentSystem->payday = $request->input("payday");
          $paymentSystem->paymonth = $month;
          $paymentSystem->save();
          $requestsPayment->state = "acceptance";
          $requestsPayment->save();
          $client->save();
          Lineage::addLineage(null, $getSystem->code, null, null, null, $request->input("order_name"), 1);
        } else {
          $payment->code_systems = $getSystem->code;
          $payment->order_name = $getSystem->name;
          $client->category = $getSystem->name;
          $payment->type = "system";
          Lineage::addLineage(null, $getSystem->code, null, null, null, $request->input("order_name"), 1);
        };
      } else if ($getSnacks) {
        $payment->code_snacks = $getSnacks->code;
        $payment->order_name = $getSnacks->name;
        $payment->type = "snacks";
        Lineage::addLineage(null, null, null, null, $getSnacks->code, $request->input("order_name"), 1);
        Imports::updateQuantit(null, $getSnacks->code);
      };
      if (!$skipPaymentSave) {
        $payment->code_request_payment = $request->input("code_request_payment");
        $payment->amount = $request->input("amount");
        $payment->paid = 0;
        $payment->payday = $request->input("payday");
        $payment->paymonth = $month;
        $payment->save();
      };
      $requestsPayment->state = "acceptance";
      $requestsPayment->save();
      $client->save();
    } else {
      $requestsPayment->state = "reject";
      $requestsPayment->save();
    };
    $history = new History();
    $history->recordHistory("$employee->fname $employee->lname", null, $employee->code, "acceptance", $request->input("amount"), $request->input("order_name"), "$employee->fname $employee->lname");
    notifySuccess(__('messages.updated-successfully'));
    return back();
    });
  }
  /**
   * Approve a subscription request for a person without an account:
   * creates the client account with the admin-set password, emails the
   * credentials, assigns the chosen trainer and closes the request.
   */
  public function acceptNewClient(Request $request, WorkoutMediaLibrary $workoutMedia) {
    $request->validate([
      'id_request' => ['required', 'integer', 'exists:customer_requests,id'],
      'fname' => ['required', 'string', 'max:100'],
      'lname' => ['required', 'string', 'max:100'],
      'phone' => ['required', 'string', 'max:20'],
      'email' => ['required', 'email', 'max:255'],
      'password' => ['required', 'string', 'min:6', 'confirmed'],
      'code_trainer' => ['required', 'string'],
      'action' => ['required', 'string', 'in:accept,acceptance,reject'],
    ]);
    $employee = Auth::guard('employee')->user();
    if (!$employee) {
      return back()->withErrors(['error' => 'Employee is not present']);
    };
    $customerRequests = CustomerRequests::find($request->input('id_request'));
    if (!$customerRequests) {
      return back()->withErrors(['error' => __('messages.request-not-found')]);
    };
    if ($request->input('action') === 'reject') {
      $customerRequests->state = 'reject';
      $customerRequests->save();
      notifySuccess(__('messages.updated-successfully'));
      return back();
    };
    $trainer = Employee::where('code', $request->input('code_trainer'))->whereIn('job_role', ['coach', 'trainer'])->first();
    if (!$trainer) {
      return back()->withErrors(['error' => 'Trainer not found']);
    };

    $fname = $request->input('fname');
    $lname = $request->input('lname');
    $password = $request->input('password');
    $client = Client::whereRaw('LOWER(fname) = ?', [mb_strtolower($fname)])->whereRaw('LOWER(lname) = ?', [mb_strtolower($lname)])->first();
    if (!$client) {
      $rand = rand(100000, time());
      $system = System::where('defult', 'true')->first();
      $client = new Client();
      $client->code = $rand;
      $client->fname = $fname;
      $client->lname = $lname;
      $client->phone = $request->input('phone');
      $client->email = $request->input('email');
      $client->category = $system ? $system->name : ($customerRequests->system ?: 'Gym');
      $client->password = Hash::make($password);
      $client->save();
      $settings = new SettingClient();
      $settings->code = $rand;
      $settings->code_client = $rand;
      $settings->class_reminders = 1;
      $settings->payment_date = 1;
      $settings->promotions = 1;
      $settings->save();
    } else {
      $client->password = Hash::make($password);
      $client->save();
    };

    $workoutMedia->ensureDirectories($trainer->code, $client->code);
    $customerRequests->code_client = $client->code;
    $customerRequests->state = 'acceptance';
    $customerRequests->save();

    // Assign the trainer (end any previous active assignment first).
    CoachAssignment::where('code_client', $client->code)
      ->where('status', CoachRequestStatus::Active->value)
      ->update(['status' => CoachRequestStatus::Ended->value, 'ended_at' => now()]);
    $assignment = new CoachAssignment();
    $assignment->code_client = $client->code;
    $assignment->code_coach = $trainer->code;
    $assignment->requested_by_type = 'admin';
    $assignment->requested_by_id = null;
    $assignment->direction = CoachRequestDirection::ClientToCoach->value;
    $assignment->status = CoachRequestStatus::Active->value;
    $assignment->requested_at = now();
    $assignment->approved_at = now();
    $assignment->started_at = now();
    $assignment->approved_by = $employee->code;
    $assignment->save();

    // Email the credentials to the client.
    try {
      $data = [
        'userName' => "$client->fname $client->lname",
        'name' => "$client->fname",
        'email' => $client->email,
        'password' => $password,
        'code' => "$client->code",
        'trainer' => trim(($trainer->fname ?? '') . ' ' . ($trainer->lname ?? '')),
      ];
      Mail::send('Mail.accountMail', $data, function ($message) use ($client) {
        $message->embed(public_path('images/header/Team-Gym.png'));
        $message->to($client->email)->subject('Your Team Gym account');
      });
    } catch (\Throwable $e) {
      \Illuminate\Support\Facades\Log::warning('acceptNewClient mail failed', ['client' => $client->code, 'message' => $e->getMessage()]);
    };

    notifySuccess(__('messages.saved-successfully'));
    return back();
  }
  public function customerRequests(Request $request, WorkoutMediaLibrary $workoutMedia) {
    return DB::transaction(function () use ($request, $workoutMedia) {
    $request->validate([
      'id_request' => ['required', 'integer', 'exists:customer_requests,id'],
      'code_order' => ['required', 'string'],
      'fname' => ['required', 'string'],
      'lname' => ['required', 'string'],
      'email' => ['nullable', 'email'],
      'phone' => ['required', 'string'],
      'order_name' => ['required', 'string'],
      'action' => ['required', Rule::in(['acceptance','send','reject'])],
      'paid' => ['nullable','numeric','min:0'],
      'code_trainer' => ['nullable', 'string'],
    ]);
    $randClient = rand(100000, time());
    $rand = rand(100000, time());
    $action = $request->input('action');
    $employee = Auth::guard('employee')->user();
    $customerRequests = CustomerRequests::where('id', $request->input("id_request"))->lockForUpdate()->first();
    if (!$customerRequests) {
      return back()->withErrors(['error' => 'Customer request not found']);
    };
    $client = null;
    if ($customerRequests->code_client) {
      $client = Client::where('code', $customerRequests->code_client)->first();
    };
    if (!$client) {
      $client = Client::whereRaw('LOWER(fname) = ?', [mb_strtolower($request->input("fname"))])->whereRaw('LOWER(lname) = ?', [mb_strtolower($request->input("lname"))])->first();
    };
    $getSupplement = Supplement::where("code", $request->input("code_order"))->first();
    $getSystem = System::where("code", $request->input("code_order"))->first();
    if ($action == "acceptance" && $customerRequests->state == "request") {
      // Training requests: link the client to the selected trainer so the
      // training starts as soon as the request is accepted.
      if ($customerRequests->type == "system" && $client) {
        $trainer = Employee::where('code', $request->input('code_trainer'))->whereIn('job_role', ['coach', 'trainer'])->first();
        if (!$trainer) {
          return back()->withErrors(['error' => __('messages.choose-a-coach')]);
        };
        CoachAssignment::where('code_client', $client->code)
          ->where('status', CoachRequestStatus::Active->value)
          ->update(['status' => CoachRequestStatus::Ended->value, 'ended_at' => now()]);
        $assignment = new CoachAssignment();
        $assignment->code_client = $client->code;
        $assignment->code_coach = $trainer->code;
        $assignment->requested_by_type = 'admin';
        $assignment->requested_by_id = null;
        $assignment->direction = CoachRequestDirection::ClientToCoach->value;
        $assignment->status = CoachRequestStatus::Active->value;
        $assignment->requested_at = now();
        $assignment->approved_at = now();
        $assignment->started_at = now();
        $assignment->approved_by = $employee->code;
        $workoutMedia->ensureDirectories($trainer->code, $client->code);
        $assignment->save();
      };
      $customerRequests->state = "waiting";
      $customerRequests->save();
    } else if ($action == "send" && $customerRequests->state == "waiting") {
      $payday = Carbon::now()->format('l');
      $requestsPayment = new RequestsPayment();
      if ($customerRequests->type == "system" && $client) {
        if (!$getSystem) {
          return redirect()->back()->with('error', __('messages.system-empty'));
        };
        $requestsPayment->addRequest($client->code, $request->input("order_name"), $request->input("code_order"), null, $getSystem->amount, $payday, $employee->code);
      } else if ($customerRequests->type == "system" && !$client) {
        if (!$getSystem) {
          return redirect()->back()->with('error', __('messages.system-empty'));
        };
        if (!$employee) {
          return redirect()->back()->with('error', __('messages.employee-empty'));
        };
        $fname = $customerRequests->fname;
        $lname = $customerRequests->lname;
        $phone = $customerRequests->phone;
        if ($customerRequests->email) {
          $email = $customerRequests->email;
        } else {
          $email = $fname . "@gmail.com";
        };
        $password = Str::lower(Str::random(8));
        $rand = rand(100000, time());
        $randSetting = rand(100000, time());
        $randPayment = rand(100000, time());
        $clientNew = new Client();
        $clientNew->code = $rand;
        $clientNew->fname = $fname;
        $clientNew->lname = $lname;
        $clientNew->phone = $phone;
        $clientNew->email = $email;
        $clientNew->password = Hash::make($password);
        $clientNew->category = $getSystem->name;
        $clientNew->save();
        // $clientRequests = CustomerRequests::where("code", Cookie::get('code_request_client'))->get();
        $customerRequests->code_client = $rand;
        $customerRequests->save();
        $settings = new SettingClient();
        $settings->code = $randSetting;
        $settings->code_client = $clientNew->code;
        $settings->class_reminders = 1;
        $settings->payment_date = 1;
        $settings->promotions = 1;
        $settings->save();
        // $requestsPayment = new RequestsPayment();
        // $requestsPayment->addRequest($clientNew->code, "system", $getSystem->code, null, $getSystem->amount, "daily", $employee->code);
        $requestsPayment->addRequest($clientNew->code, $request->input("order_name"), $request->input("code_order"), null, $getSystem->amount, $payday, $employee->code);
        $requestsPayment->state = "acceptance";
        $requestsPayment->save();
        $month = strtolower(Carbon::now('Africa/Cairo')->format('F'));
        $payday = Carbon::now()->format('l');
        if ($getSystem) {
          $payment = new Payment();
          $payment->code = $randPayment;
          $payment->code_client = $clientNew->code;
          $payment->code_employee = $employee->code;
          $payment->code_systems = $getSystem->code;
          $payment->order_name = $getSystem->name;
          // $clientNew->category = $getSystem->name;
          // $clientNew->save();
          Lineage::addLineage(null, $getSystem->code, null, null, null, "system", 1);
          $payment->code_request_payment = $requestsPayment->code;
          $payment->type = "system";
          $payment->amount = $getSystem->amount;
          $payment->paid = 0;
          $payment->payday = $payday;
          $payment->paymonth = $month;
          $payment->save();
        };
        $employeeAdmin = Employee::where("job_role", "admin")->get();
        foreach ($employeeAdmin as $e) {
          date_default_timezone_set("Africa/Cairo");
          $d = date_create();
          $time = date_format($d, "Y-m-j_g-i_A");
          $data = ["userName" => "$e->fname $e->lname", 'name' => "$clientNew->fname $clientNew->lname", 'code' => "$clientNew->code", 'time' => "$time", "phone" => "$clientNew->phone"];
          Mail::send('Mail.pageMail', $data, function ($message) use ($e) {
            $message->embed(public_path('images/header/Team-Gym.png'));
            $message->to($e->email)->subject('Sign up in Team Gym');
          });
        };
        $customerRequests->code_payment = $payment->code;
        $customerRequests->save();
      } else if ($customerRequests->type == "supplement") {
        if (!$getSupplement) {
          return redirect()->back()->with('error', __('messages.supplement-empty'));
        };
        if (!$client) {
          return redirect()->back()->with('error', __('messages.supplement-client-required'));
        };
        $requestsPayment->addRequest($client->code, $request->input("order_name"), $request->input("code_order"), null, $getSupplement->amount, $payday, $employee->code);
        $month = strtolower(Carbon::now('Africa/Cairo')->format('F'));
        $payment = new Payment();
        $payment->code = $rand;
        $payment->code_client = $client->code;
        $payment->code_employee = $employee->code;
        if ($getSupplement) {
          $payment->code_supplements = $getSupplement->code;
          $payment->order_name = $getSupplement->name;
          Lineage::addLineage($getSupplement->code, null, null, null, null, $request->input("order_name"), $customerRequests->quantity);
        };
        if ($requestsPayment) {
          $payment->code_request_payment = $requestsPayment->code;
        };
        if ($getSupplement) {
          $payment->type = "supplement";
          $payment->amount = $getSupplement->amount;
          $payment->paid = 0;
          $payment->payday = $payday;
          $payment->paymonth = $month;
          $payment->save();
          $requestsPayment->state = "acceptance";
          $requestsPayment->save();
          $customerRequests->code_payment = $payment->code;
          $customerRequests->save();
          if ($request->input("paid") > 0) {
            $paymentAcceptance = Payment::where("code", $customerRequests->code_payment)->first();
            $customerRequests->state = "acceptance";
            $customerRequests->paid = $request->input("paid");
            $paymentAcceptance->paid = $request->input("paid");
            Imports::updateQuantit($customerRequests->code_order, null, $customerRequests->quantity);
            $randPaymentRegistry = rand(100000, time());
            $date = strtolower(Carbon::now('Africa/Cairo')->format('F'));
            $paymentRegistry = new PaymentRegistry();
            $paymentRegistry->code = $randPaymentRegistry;
            $paymentRegistry->order_name = $paymentAcceptance->order_name;
            $paymentRegistry->type = $paymentAcceptance->type;
            $paymentRegistry->amount = $request->input("paid");
            $paymentRegistry->paymonth = $date;
            $paymentRegistry->code_payments = $paymentAcceptance->code;
            $paymentRegistry->code_employee = $employee->code;
            $paymentAcceptance->save();
            $paymentRegistry->save();
            $customerRequests->save();
          };
        };
      };
      if ($customerRequests->state === "waiting") {
        $customerRequests->state = "acceptance";
        $customerRequests->save();
      };
    } else if ($action == "reject" && $customerRequests->state == "request") {
      $customerRequests->state = "reject";
      $customerRequests->save();
    } else {
      return back()->withErrors(['error' => 'Request rejected']);
    };
    $history = new History();
    if ($getSystem) {
      $history->recordHistory("$employee->fname $employee->lname", null, $employee->code, "acceptance", $getSystem->amount, $request->input("order_name"), "$employee->fname $employee->lname");
    } else if ($getSupplement) {
      $history->recordHistory("$employee->fname $employee->lname", null, $employee->code, "acceptance", $getSupplement->amount, $request->input("order_name"), "$employee->fname $employee->lname");
    };
    // $CustomerRequests->delete();
    notifySuccess(__('messages.updated-successfully'));
    return back();
    });
  }
}
