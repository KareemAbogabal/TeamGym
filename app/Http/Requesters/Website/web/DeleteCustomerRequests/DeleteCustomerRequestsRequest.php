<?php

namespace App\Http\Requesters\Website\web\DeleteCustomerRequests;

use Illuminate\Foundation\Http\FormRequest;

class DeleteCustomerRequestsRequest extends FormRequest {
    public function authorize(): bool {
        return true;
    }
    public function rules(): array {
        return [
            'id' => ['nullable', 'integer', 'required_without:code', 'exists:customer_requests,id'],
            'code' => ['nullable', 'string', 'required_without:id'],
        ];
    }
}
