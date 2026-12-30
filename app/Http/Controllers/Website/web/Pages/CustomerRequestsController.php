<?php

namespace App\Http\Controllers\Website\web\Pages;

use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Cookie;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\ValidationException;
use App\Models\Front\Client;
use App\Models\Back\Employee;
use App\Models\Back\Supplement;
use App\Models\Back\Imports;
use App\Models\Back\System;
use App\Models\Back\RequestsPayment;
use App\Models\Back\History;
use App\Models\Back\CustomerRequests;
use App\Models\Back\SettingCompany;
use App\Traits\Warning;
use App\Traits\GetLineage;
use App\Events\NewRequestCreated;
use Carbon\Carbon;
use App\Http\Requesters\Website\web\AddRequestProduct\AddRequestProductRequest;
use App\Http\Requesters\Website\web\AddRequestCustomer\AddRequestCustomerRequest;
use App\Http\Requesters\Website\web\DeleteCustomerRequests\DeleteCustomerRequestsRequest;

class CustomerRequestsController extends Controller {
  use Warning, GetLineage;
  public function addRequestProduct(AddRequestProductRequest $request) {
    $employee = Employee::find(1);
    $settingCompany = SettingCompany::current();
    if ($settingCompany->supplements_requests != true) {
      return redirect()->back()->withErrors(['error' => __('messages.request-not-allowed')]);
    };
    $client = Client::where("code", Cookie::get('login_client'))->first();
    if (!$client) {
      return redirect()->back()->withErrors(['error' => __('messages.not-registered')]);
    };
    $payday = Carbon::now()->format('l');
    event(new NewRequestCreated(1, Auth::id(), 'requests'));
    $requestsPayment = new RequestsPayment();
    $requestsPayment->addRequest($client->code, $request->input("order_name"), $request->input("code"), null, $request->input("amount"), $payday, $employee->code);
    $history = new History();
    $history->recordHistory("$client->fname $client->lname", $client->code, null, "request", null, $request->input("order_name"), "system");
    return back();
  }
  public function addRequestCustomer(AddRequestCustomerRequest $request) {
    $settingCompany = SettingCompany::current();
    if ($settingCompany->subscription_application_form != true) {
      return redirect()->back()->withErrors(['error' => __('messages.request-not-allowed')]);
    };
    $codes = $request->input('code', []);
    $types = $request->input('type', []);
    $order_names = $request->input('order_name', []);
    $quantity = $request->input('quantity', []);
    if (in_array('supplement', $types, true)) {
      return $this->createSupplementRequests($request, $codes, $types, $quantity);
    }
    $fname = $request->input('fname');
    $lname = $request->input('lname');
    $phone = $request->input('phone');
    $email = $request->input('email');
    $client = Client::where("code", Cookie::get('login_client'))->first();
    $basketCode = null;
    if (!$client) {
      $basketCode = Cookie::get('code_request_client');
      if (!$basketCode) {
        $basketCode = (string) rand(100000, time());
        Cookie::queue(Cookie::forever('code_request_client', $basketCode));
      };
    };
    $payday = Carbon::now()->format('l');
    foreach ($codes as $index => $c) {
      $currentType = isset($types[$index]) ? $types[$index] : null;
      $currentOrderName = isset($order_names[$index]) ? trim($order_names[$index]) : '';
      $currentQuantity = isset($quantity[$index]) ? trim($quantity[$index]) : NULL;
      if ($currentOrderName === '') {
        continue;
      };
      event(new NewRequestCreated(count($items), Auth::id(), 'requests'));
      $checkSupplement = Supplement::where("name", $currentOrderName)->first();
      $checkSystem = System::where("name", $currentOrderName)->first();
      $customerRequests = new CustomerRequests();
      if ($client) {
        $customerRequests->code = (string) rand(100000, time());
        $customerRequests->code_client = $client->code;
      } else {
        $customerRequests->code = $basketCode;
      };
      $customerRequests->code_order = $c;
      $customerRequests->fname = $fname;
      $customerRequests->lname = $lname;
      if ($email) {
        $customerRequests->email = $email;
      };
      $customerRequests->quantity = $currentQuantity;
      $customerRequests->phone = $phone;
      $customerRequests->type = $currentType;
      $customerRequests->state = "request";
      if ($checkSupplement) {
        $customerRequests->supplement = $currentOrderName;
        $customerRequests->amount = $checkSupplement->amount;
      } elseif ($checkSystem) {
        $customerRequests->system = $currentOrderName;
        $customerRequests->amount = $checkSystem->amount;
      };
      $customerRequests->paid = 0;
      $customerRequests->save();
    };
    return back();
  }
  private function createSupplementRequests(AddRequestCustomerRequest $request, array $codes, array $types, array $quantities) {
    if (count($codes) === 0 || count($codes) !== count($types) || count($codes) !== count($quantities)) {
      throw ValidationException::withMessages(['code' => 'The product request is incomplete.']);
    }
    if (count(array_unique($types)) !== 1 || $types[0] !== 'supplement') {
      throw ValidationException::withMessages(['type' => 'Only supplement products can be ordered together.']);
    }

    $fname = trim((string) $request->input('fname'));
    $lname = trim((string) $request->input('lname'));
    $phone = trim((string) $request->input('phone'));
    if ($fname === '' || $lname === '') {
      throw ValidationException::withMessages(['full_name' => 'Please enter your first and last name.']);
    }

    $items = [];
    foreach ($codes as $index => $code) {
      $quantity = filter_var($quantities[$index] ?? null, FILTER_VALIDATE_INT);
      if ($quantity === false || $quantity < 1) {
        throw ValidationException::withMessages(["quantity.$index" => 'Enter a valid product quantity.']);
      }
      $items[(string) $code] = ($items[(string) $code] ?? 0) + $quantity;
    }

    $client = Client::where("code", Cookie::get('login_client'))->first();
    $basketCode = $client
      ? (string) random_int(100000, 9999999999)
      : (Cookie::get('code_request_client') ?: (string) random_int(100000, 9999999999));
    $email = $request->input('email');
    $supplementCodes = array_keys($items);

    DB::transaction(function () use ($items, $supplementCodes, $client, $basketCode, $fname, $lname, $phone, $email) {
      $supplements = Supplement::whereIn('code', $supplementCodes)->get()->keyBy('code');
      $inventories = Imports::whereIn('code_supplements', $supplementCodes)
        ->lockForUpdate()
        ->get()
        ->keyBy('code_supplements');

      foreach ($items as $code => $quantity) {
        $supplement = $supplements->get($code);
        $inventory = $inventories->get($code);
        if (!$supplement || !$inventory || $quantity > (int) $inventory->quantity) {
          throw ValidationException::withMessages([
            'quantity' => 'One or more products no longer have enough stock. Please review your cart.',
          ]);
        }

        $customerRequest = new CustomerRequests();
        $customerRequest->code = $basketCode;
        if ($client) {
          $customerRequest->code_client = $client->code;
        }
        $customerRequest->code_order = $supplement->code;
        $customerRequest->fname = $fname;
        $customerRequest->lname = $lname;
        $customerRequest->email = $email;
        $customerRequest->quantity = $quantity;
        $customerRequest->phone = $phone;
        $customerRequest->type = 'supplement';
        $customerRequest->supplement = $supplement->name;
        $customerRequest->amount = $supplement->amount;
        $customerRequest->state = 'request';
        $customerRequest->paid = 0;
        $customerRequest->save();
      }
    });

    if (!$client && !Cookie::get('code_request_client')) {
      Cookie::queue(Cookie::forever('code_request_client', $basketCode));
    }
    event(new NewRequestCreated(1, Auth::id(), 'requests'));
    return back();
  }
  public function deleteCustomerRequests(DeleteCustomerRequestsRequest $request) {
    $id = $request->input("id");
    $code = $request->input("code");
    $customerRequests = $id
      ? CustomerRequests::find($id)
      : CustomerRequests::where("code", $code)->first();

    if (!$customerRequests) {
      return back()->withErrors(['error' => __('messages.request-not-found')]);
    }

    // Ownership is enforced server-side: the current authenticated client or
    // the session-bound anonymous basket must own the request being deleted.
    $client = Auth::guard('client')->user();
    $ownsRequest = $client && $customerRequests->code_client === $client->code;
    $ownsBasket = !$client && Cookie::get('code_request_client') === $customerRequests->code;
    if (!$ownsRequest && !$ownsBasket) {
      abort(403);
    }

    $basketCode = $customerRequests->code;
    $customerRequests->delete();

    // Only clear the guest basket cookie once the last item is gone.
    if (!$client && Cookie::get('code_request_client') === $basketCode
        && CustomerRequests::where('code', $basketCode)->count() === 0) {
      Cookie::queue(Cookie::forget('code_request_client'));
    }

    return back();
  }
}
