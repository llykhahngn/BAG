<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;

class GHNTrackingService
{
    protected $token;
    protected $apiUrl;

    public function __construct()
    {
        // Lấy token và URL từ config/services.php
        $this->token = config('services.ghn.token', '637170d5-942b-11ea-9821-0281a26fb5d4');
        $this->apiUrl = config('services.ghn.order_detail_url', 'https://dev-online-gateway.ghn.vn/shiip/public-api/v2/shipping-order/detail');
    }

    /**
     * Lấy chi tiết đơn hàng từ GHN
     * @param string $orderCode
     * @return array|null
     */
    /**
     * Lấy chi tiết đơn hàng từ GHN
     * @param string $orderCode
     * @param string $method 'POST' hoặc 'GET' (default POST)
     * @return array|null
     */
    public function getOrderDetail($orderCode, $method = 'POST')
    {
        $headers = [
            'Content-Type' => 'application/json',
            'Token' => $this->token,
        ];
        $payload = [
            'order_code' => $orderCode,
        ];
        if (strtoupper($method) === 'GET') {
            $response = Http::withHeaders($headers)->get($this->apiUrl, $payload);
        } else {
            $response = Http::withHeaders($headers)->post($this->apiUrl, $payload);
        }

        if ($response->successful() && $response->json('code') == 200) {
            $data = $response->json('data');
            if (is_array($data) && count($data) > 0) {
                // Nếu chỉ có 1 đơn, trả về phần tử đầu tiên, nếu nhiều thì trả về cả mảng
                return count($data) === 1 ? $data[0] : $data;
            } else {
                // Không có đơn hàng, trả về null
                return null;
            }
        }
        return null;
    }
}
