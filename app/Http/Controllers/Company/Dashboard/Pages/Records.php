<?php

namespace App\Http\Controllers\Company\Dashboard\Pages;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Cookie;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Mail;
use App\Models\Front\Client;
use App\Models\Front\SettingClient;
use App\Models\Back\Employee;
use App\Models\Back\Record;
use App\Services\AttendanceService;
use App\Models\Back\RequestsPayment;
use App\Models\Back\Supplement;
use App\Models\Back\System;
use App\Models\Back\Snacks;
use App\Models\Back\Payment;
use App\Models\Back\History;
use App\Models\Back\SettingCompany;
use App\Models\Back\Lineage;
use App\Models\Back\Imports;
use App\Events\NewRequestCreated;
use App\Traits\Payments;
use App\Traits\Warning;
use App\Traits\Notifications;
use Pusher\Pusher;
use Carbon\Carbon;

class Records extends Controller {
  use Warning, Payments, Notifications;

  public function __construct(private AttendanceService $attendance) {
  }
  public function index(Request $request) {
    $record = Record::with(['client', 'employee'])->get();
    $clients = Client::with(['payment.registries'])->get();
    $supplements = Supplement::whereHas('imports', function ($q) {
      $q->where('quantity', '>', 0);
    })->with(['imports' => function ($q) {
      $q->where('quantity', '>', 0);
    }])->get();
    $systems = System::whereNot("defult", "true")->get();
    $systemDefult = System::where("defult", "true")->first();
    $snacks = Snacks::with([
      'imports' => function ($q) {
        $q->where('quantity', '!=', 0);
      }
    ])->get();
    $settingCompany = SettingCompany::current();
    return view('Company.Dashboard.Pages.records', compact('record', 'supplements', 'systems', 'settingCompany', 'snacks', 'systemDefult', 'clients'));
  }
  public function getPaymentCustomer(Request $request) {
    $data = $request->validate([
      'code' => ['required', 'string'],
    ]);
    $code = $request->input("code");
    $client = Client::where('code', $code)->with(['payment.registries'])->first();
    if (!$client) {
      return response()->json(['check' => 'no'], 200);
    };
    return response()->json($client, 200);
  }
  public function searchClient(Request $request) {
    $data = $request->validate([
      'fname' => ['required', 'string'],
      'lname' => ['required', 'string'],
    ]);
    $fname = mb_strtolower(trim($data['fname']));
    $lname = mb_strtolower(trim($data['lname']));
    $client = Client::whereRaw('LOWER(fname) = ?', [$fname])->whereRaw('LOWER(lname) = ?', [$lname])->first();
    if (!$client) {
      return response()->json(['check' => 'no'], 200);
    };
    return response()->json($client, 200);
  }
  public function record(Request $request) {
    $request->validate([
      'code_client' => ['required', 'string'],
      'fname' => ['required', 'string'],
      'lname' => ['required', 'string'],
    ]);
    // event(new NewRequestCreated(1, Auth::id()));
    $code_client = $request->input("code_client");
    $fname = $request->input("fname");
    $lname = $request->input("lname");
    $employee = Auth::guard('employee')->user();
    if (!$employee) {
      return back()->withErrors(['error' => 'Employee is not present']);
    };
    $client = Client::where('code', $code_client)->first();
    if (!$client) {
      return back()->withErrors(['error' => 'Client not found']);
    };
    $this->attendance->checkIn($client, $employee);
    notifySuccess(__('messages.updated-successfully'));
    return back();
  }
  public function recordExit(Request $request) {
    $request->validate([
      'code' => ['required', 'string'],
      'fname' => ['required', 'string'],
      'lname' => ['required', 'string'],
      'order_name' => ['nullable', 'string'],
      'attachment' => ['nullable', 'string'],
      'snack_code' => ['nullable', 'string'],
      'amount' => ['nullable', 'numeric', 'min:0'],
      'attachment_supplement_code' => ['nullable', 'string'],
      'attachment_supplement' => ['nullable', 'string'],
      'attachment_system_code' => ['nullable', 'string'],
      'attachment_system' => ['nullable', 'string'],
    ]);

    $code = trim($request->input("code"));
    $fname = $request->input("fname");
    $lname = $request->input("lname");
    $amount = (int) abs((int) $request->input("amount"));
    $employee = Auth::guard('employee')->user();
    $client = Client::where("code", $code)->first();
    if (!$client) {
      return back()->withErrors(['error' => 'Client not found']);
    };

    $system = System::where("name", $client->category)->first();
    $target = $request->input("order_name");
    if (!in_array($target, ["system", "supplement", "snacks"], true)) {
      if ($request->input("attachment_system") != null) {
        $target = "system";
      } elseif ($request->input("attachment_supplement") != null) {
        $target = "supplement";
      } else {
        $target = "snacks";
      };
    };
    $snack = Snacks::where("code", $request->input("snack_code") ?: $request->input("attachment"))->first();
    $installmentPayment = Payment::where("code", $request->input("attachment_supplement_code"))
      ->where("code_client", $client->code)
      ->first();
    $wantSystem = $request->input("attachment_system") != null || $target === "system";
    $wantProduct = $installmentPayment != null;

    $allotSystem = 0;
    $allotInstallment = 0;
    $allotSnack = 0;
    $remaining = $amount;
    if ($snack) {
      $allotSnack = min($remaining, (int) abs($snack->amount));
      $remaining -= $allotSnack;
    };
    if ($amount == 0 && $wantSystem && !$snack && !$wantProduct && $system) {
      $allotSystem = (int) abs($system->amount);
    } elseif ($remaining > 0) {
      if ($wantSystem && $wantProduct) {
        $half = intdiv($remaining, 2);
        $allotSystem = $remaining - $half;
        $allotInstallment = $half;
      } elseif ($wantSystem) {
        $allotSystem = $remaining;
      } elseif ($wantProduct) {
        $allotInstallment = $remaining;
      } else {
        $allotSnack += $remaining;
      };
    };

    if ($allotSnack > 0 && $snack) {
      $snackInvoice = Payment::where("code_client", $code)->where("code_snacks", $snack->code)
        ->where("paid", 0)->latest('created_at')->first();
      if (!$snackInvoice) {
        $requestsPayment = new RequestsPayment();
        $requestsPayment->addRequest($code, "snacks", $snack->code, $snack->code, $snack->amount, "daily", $employee->code);
        $requestsPayment->state = "acceptance";
        $requestsPayment->save();
        $month = strtolower(Carbon::now('Africa/Cairo')->format('F'));
        $payment = new Payment();
        $payment->code = rand(100000, time());
        $payment->code_client = $code;
        $payment->code_employee = $employee->code;
        $payment->code_snacks = $snack->code;
        $payment->order_name = $snack->name;
        Lineage::addLineage(null, null, null, null, $snack->code, $snack->name, 1);
        $payment->code_request_payment = $requestsPayment->code;
        $payment->type = "snacks";
        $payment->amount = $snack->amount;
        $payment->paid = 0;
        $payment->payday = "daily";
        $payment->paymonth = $month;
        $payment->save();
      };
      Imports::updateQuantit(null, $snack->code);
    };

    if ($allotSystem > 0 && $system) {
      $this->registration($code, $system->code, $allotSystem);
    };
    if ($allotInstallment > 0 && $installmentPayment) {
      $this->registration($code, $installmentPayment->code, $allotInstallment);
    };
    if ($allotSnack > 0 && $snack) {
      $this->registration($code, $snack->code, $allotSnack);
    };

    $recordAmount = $amount > 0 ? (string) $amount : ($target === "system" && $system ? (string) abs($system->amount) : "exit");
    $attachmentCode = $snack ? $snack->code : ($installmentPayment ? $installmentPayment->code : ($system ? $system->code : $request->input("attachment")));

    $this->attendance->checkOut($client, $employee, [
      'amount' => $recordAmount,
      'attachment' => $attachmentCode,
    ]);
    notifySuccess(__('messages.updated-successfully'));
    return back();
  }
  public function autoRecord(Request $request) {
    $client = Client::where("code", Cookie::get('login_client'))->first();
    $systemDefult = System::where("defult", "true")->first();
    $employee = Employee::find(1);
    if (!$client) {
      return redirect()->route("aboutUs");
    };
    event(new NewRequestCreated(1, Auth::id(), "records"));
    $nowCairo = Carbon::now('Africa/Cairo');
    $lockTimeStart = $nowCairo->copy()->subHours(2)->setTimezone('UTC');
    $lockTimeEnd = $nowCairo->copy()->subMinutes(1)->setTimezone('UTC');
    $start = $nowCairo->copy()->subHours(5)->setTimezone('UTC');
    $end = $nowCairo->copy()->setTimezone('UTC');
    $lockRecordEntrance = Record::where("code_client", $client->code)->where("state", "entrance")->whereBetween('created_at', [$lockTimeStart, $lockTimeEnd])->latest('created_at')->first();
    $recordCheckEntrance = Record::where("code_client", $client->code)->where("state", "entrance")->whereBetween('created_at', [$start, $end])->latest('created_at')->first();
    $recordCheckExit = Record::where("code_client", $client->code)->latest('created_at')->first();
    if ($lockRecordEntrance && $recordCheckExit && $recordCheckExit->state == "exit") {
      return redirect()->route("dashboard")->withErrors(['error' => __('messages.lock-entrance')]);
    };
    if ($recordCheckEntrance && $recordCheckExit && $recordCheckExit->state !== "exit") {
      if ($client->category == $systemDefult->name) {
        $this->attendance->checkOut($client, $employee, [
          'amount' => $systemDefult->amount,
          'attachment' => $systemDefult->code,
        ]);
      } else {
        $this->attendance->checkOut($client, $employee, [
          'amount' => 'exit',
          'attachment' => null,
        ]);
      };
    } else {
      $this->attendance->checkIn($client, $employee);
    };
    return redirect()->route("schedule");
  }
  public function addRequests(Request $request) {
    $request->validate([
      'fname' => ['required', 'string'],
      'lname' => ['required', 'string'],
      'order_name' => ['required', 'string'],
      'attachment' => ['required', 'string'],
      'amount' => ['required', 'string'],
    ]);
    $fname = mb_strtolower(trim($request->input("fname")));
    $lname = mb_strtolower(trim($request->input("lname")));
    $client = Client::whereRaw('LOWER(fname) = ?', [$fname])->whereRaw('LOWER(lname) = ?', [$lname])->first();
    if (!$client) {
      return back()->withErrors(['error' => 'Client not found']);
    };
    $employee = Auth::guard('employee')->user();
    $payday = Carbon::now()->format('l');
    $requestsPayment = new RequestsPayment();
    $requestsPayment->addRequest($client->code, $request->input("order_name"), $request->input("attachment"), null, $request->input("amount"), $payday, $employee->code);
    $history = new History();
    $history->recordHistory("$client->fname $client->lname", $client->code, null, "request", null, $request->input("order_name"), "$employee->fname $employee->lname");
    if ($request->has("remember")) {
      $name = "Payment request has been sent";
      $type = "RequestsPayment";
      $description = "Hello, the request has been sent [ {$request->input('order_name')} ] and is awaiting approval. Have a nice day.";
      $this->makeNotification($name, $type, $description, $client->code, null, "iconPayment");
    };
    notifySuccess(__('messages.saved-successfully'));
    return back();
  }
  public function registrationRequestsPayment(Request $request) {
    $data = $request->validate([
      'fname' => ['required', 'string'],
      'lname' => ['required', 'string'],
      'attachment' => ['required', 'string'],
      'amount' => ['required', 'string'],
    ]);
    $employee = Auth::guard('employee')->user();
    $fname = mb_strtolower(trim($data['fname']));
    $lname = mb_strtolower(trim($data['lname']));
    $attachment = trim($request->input('attachment', ''));
    $client = Client::whereRaw('LOWER(fname) = ?', [$fname])->whereRaw('LOWER(lname) = ?', [$lname])->first();
    if (!$client) {
      return back()->withErrors(['error' => 'Client not found']);
    };
    $query = Payment::where('code_client', $client->code);
    if (ctype_digit($attachment)) {
      $query->where(function($q) use ($attachment) {
        $q->where('code', $attachment)
          ->orWhere('code_supplements', $attachment)
          ->orWhere('code_systems', $attachment)
          ->orWhere('code_snacks', $attachment);
      });
    } else {
      $query->where('type', $attachment);
    };
    $this->registration($client->code, $request->input("attachment"), $request->input("amount"));
    $history = new History();
    $history->recordHistory("$client->fname $client->lname", $client->code, null, "paid", $request->input("amount"), $attachment, "$employee->fname $employee->lname");
    $paymentsClient = $query->first();
    if ($request->has("remember")) {
      $name = "You have a receipt for the payment collected.";
      $type = "Payment";
      $description = "Hello, you have paid [ {$request->input('amount')} ] for product [ " . optional($paymentsClient)->order_name . " ] Now you are achieving your goals step by step. Have a nice day.";
      $this->makeNotification($name, $type, $description, $client->code, null, "iconPayment");
    };
    notifySuccess(__('messages.saved-successfully'));
    return back();
  }
  /**
   * Single popup form replacing "Register a request" and "Installment
   * registration": saves the request AND registers the payment, then
   * optionally signs the client into the client portal.
   */
  public function popupFormSubmit(Request $request) {
    $data = $request->validate([
      'fname' => ['required', 'string'],
      'lname' => ['required', 'string'],
      'order_name' => ['required', 'string'],
      'attachment' => ['required', 'string'],
      'amount' => ['required', 'numeric', 'min:0'],
      'remember' => ['nullable'],
      'log_client_in' => ['nullable', 'in:on,1,true,false,0'],
    ]);
    $employee = Auth::guard('employee')->user();
    if (!$employee) {
      return back()->withErrors(['error' => 'Employee is not present']);
    };
    $fname = mb_strtolower(trim($data['fname']));
    $lname = mb_strtolower(trim($data['lname']));
    $client = Client::whereRaw('LOWER(fname) = ?', [$fname])->whereRaw('LOWER(lname) = ?', [$lname])->first();
    if (!$client) {
      return back()->withErrors(['error' => 'Client not found']);
    };

    $orderName = $data['order_name'];
    $attachment = trim($data['attachment']);
    $amount = $data['amount'];
    $payday = Carbon::now()->format('l');

    // 1) Register the request (old "Register a request" form).
    $requestsPayment = new RequestsPayment();
    $requestsPayment->addRequest($client->code, $orderName, $attachment, null, $amount, $payday, $employee->code);
    $history = new History();
    $history->recordHistory("$client->fname $client->lname", $client->code, null, "request", null, $orderName, "$employee->fname $employee->lname");

    // 2) Register the paid installment (old "Installment registration" form).
    $registration = $this->registration($client->code, $attachment, $amount);
    $paymentFailed = $registration instanceof \Illuminate\Http\RedirectResponse;
    if (!$paymentFailed) {
      $history = new History();
      $history->recordHistory("$client->fname $client->lname", $client->code, null, "paid", $amount, $attachment, "$employee->fname $employee->lname");
    };

    if ($request->boolean('remember')) {
      $name = "Payment request has been sent";
      $type = "RequestsPayment";
      $description = "Hello, the request has been sent [ {$orderName} ] and is awaiting approval. Have a nice day.";
      $this->makeNotification($name, $type, $description, $client->code, null, "iconPayment");
    };

    // 3) Optional: log the person into the client portal while saving.
    if ($request->boolean('log_client_in')) {
      Auth::guard('client')->login($client, true);
      Cookie::queue(Cookie::forever('login_client', $client->code));
    };

    if (!$paymentFailed) {
      notifySuccess(__('messages.saved-successfully'));
    };
    return back();
  }
  /**
   * All products a client is subscribed to (used by the installment popup).
   */
  public function getClientProducts(Request $request) {
    $data = $request->validate([
      'fname' => ['required', 'string'],
      'lname' => ['required', 'string'],
    ]);
    $fname = mb_strtolower(trim($data['fname']));
    $lname = mb_strtolower(trim($data['lname']));
    $client = Client::whereRaw('LOWER(fname) = ?', [$fname])->whereRaw('LOWER(lname) = ?', [$lname])->first();
    if (!$client) {
      return response()->json(['check' => 'no_client'], 200);
    };
    $products = Payment::where('code_client', $client->code)
      ->get()
      ->map(function ($payment) {
        $productCode = $payment->code_systems ?: ($payment->code_supplements ?: ($payment->code_snacks ?: $payment->code));
        return [
          'code' => $productCode,
          'payment_code' => $payment->code,
          'name' => $payment->order_name,
          'type' => $payment->type,
          'amount' => (float) $payment->amount,
          'paid' => (float) $payment->paid,
          'remaining' => (float) $payment->amount - (float) $payment->paid,
          'paymonth' => $payment->paymonth,
        ];
      })
      ->values();
    return response()->json($products, 200);
  }
  public function getSupplementClient(Request $request) {
    $data = $request->validate([
      'fname' => ['required', 'string'],
      'lname' => ['required', 'string'],
    ]);
    $fname = mb_strtolower(trim($data['fname']));
    $lname = mb_strtolower(trim($data['lname']));
    $client = Client::whereRaw('LOWER(fname) = ?', [$fname])->whereRaw('LOWER(lname) = ?', [$lname])->first();
    if (!$client) {
      return response()->json(['check' => 'no_client'], 200);
    };
    $paymentsClient = Payment::where('code_client', $client->code)->where("type", "supplement")->whereColumn('amount', '>', 'paid')->with(["supplement"])->get();
    if (!$paymentsClient) {
      return response()->json(['check' => 'no_payment'], 200);
    };
    if ($paymentsClient) {
      return response()->json([$paymentsClient], 200);
    };
    return response()->json(['check' => 'no'], 200);
  }
  public function signUp(Request $request) {
    $request->validate([
      "lname" => ["required", "string", "max:7"],
      "fname" => ["required", "string", "max:7"],
      "phone" => ["required", "numeric", "digits:11"],
      "email" => ["required", "email"],
      "password" => ["required", "min:5"],
    ]);
    $system = System::where("defult", "true")->first();
    $fname = $request->input('fname');
    $lname = $request->input('lname');
    $phone = $request->input('phone');
    if ($request->has('email')) {
      $email = $request->input('email');
      $this->warning($request->input('email'), __('messages.email-empty'));
    } else {
      $email = $fname . "@gmail.com";
    };
    $password = $request->input('password');
    $this->warning($request->input('fname'), __('messages.fname-empty'));
    $this->warning($request->input('lname'), __('messages.lname-empty'));
    $this->warning($request->input('phone'), __('messages.phone-empty'));
    $this->warning($request->input('password'), __('messages.password-empty'));
    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
      $this->warning($request->input('email'), __('messages.email-check'));
    };
    $rand = rand(100000, time());
    $employee = Auth::guard('employee')->user();
    $signUp = new Client();
    $signUp->code = $rand;
    $signUp->fname = $fname;
    $signUp->lname = $lname;
    $signUp->phone = $phone;
    $signUp->email = $email;
    $signUp->category = $system->name;
    $signUp->password = bcrypt($password);
    $signUp->save();
    $settings = new SettingClient();
    $settings->code = $rand;
    $settings->code_client = $rand;
    $settings->class_reminders = 1;
    $settings->payment_date = 1;
    $settings->promotions = 1;
    $settings->save();
    $requestsPayment = new RequestsPayment();
    $requestsPayment->addRequest($signUp->code, "system", $system->code, null, $system->amount, "daily", $employee->code);
    $requestsPayment->state = "acceptance";
    $requestsPayment->save();
    $month = strtolower(Carbon::now('Africa/Cairo')->format('F'));
    if ($system) {
      $payment = new Payment();
      $payment->code = $rand;
      $payment->code_client = $signUp->code;
      $payment->code_employee = $employee->code;
      $payment->code_systems = $system->code;
      $payment->order_name = $system->name;
      $signUp->category = $system->name;
      $signUp->save();
      Lineage::addLineage(null, $system->code, null, null, null, "system", 1);
      $payment->code_request_payment = $requestsPayment->code;
      $payment->type = $system->name;
      $payment->amount = $system->amount;
      $payment->paid = 0;
      $payment->payday = "daily";
      $payment->paymonth = $month;
      $payment->save();
    };
    date_default_timezone_set("Africa/Cairo");
    $d = date_create();
    $time = date_format($d, "Y-m-j_g-i_A");
    $data = ["userName" => "$signUp->fname $signUp->lname", 'name' => "$signUp->fname", 'code' => "$signUp->code", 'time' => "$time", "phone" => "$signUp->phone"];
    Mail::send('Mail.pageMail', $data, function ($message) use ($email) {
      $message->embed(public_path('images/header/Team-Gym.png'));
      $message->to($email)->subject('Sign up in Team Gym');
    });
    notifySuccess(__('messages.saved-successfully'));
    return back();
  }
}
