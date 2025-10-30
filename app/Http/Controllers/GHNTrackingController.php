<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;

class GHNTrackingController extends Controller
{
    public function track(Request $request)
    {
        $orderCode = $request->input('order_code', 'SAMPLE_ORDER_CODE');
        $token = config('services.ghn.token');
        $apiUrl = config('services.ghn.order_detail_url', 'https://online-gateway.ghn.vn/shiip/public-api/v2/shipping-order/detail');
        $response = Http::withHeaders([
            'Token' => $token,
            'Content-Type' => 'application/json',
        ])->post($apiUrl, [
            'order_code' => $orderCode,
        ]);

        $data = $response->json();
        $error = null;
        if (!$response->successful() || ($data['code'] ?? 0) != 200) {
            $error = $data;
        }
        return view('user.payment.order', [
            'tracking' => $data,
            'order_code' => $orderCode,
            'error' => $error,
        ]);
    }
}
