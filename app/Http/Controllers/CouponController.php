<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\Coupon;

class CouponController extends Controller
{
    public function apply(Request $request)
    {
        $code = trim($request->input('coupon'));
        $cart = session('cart', []);
        if (!$code) {
            return back()->with('error', 'Vui lòng nhập mã giảm giá.');
        }
        $coupon = Coupon::where('code', $code)->first();
        if (!$coupon) {
            return back()->with('error', 'Mã giảm giá không tồn tại.');
        }

        // Kiểm tra nếu là voucher cá nhân
        if ($coupon->user_id && $coupon->user_id !== Auth::id()) {
            return back()->with('error', 'Mã voucher này không thuộc về bạn.');
        }

        if (!$coupon->isValid()) {
            return back()->with('error', 'Mã giảm giá đã hết hạn hoặc đã sử dụng hết.');
        }

        // Tính tổng đơn hàng
        $total = 0;
        foreach ($cart as $item) {
            $total += $item['price'] * $item['quantity'];
        }

        // Kiểm tra min_order_value
        if ($coupon->min_order_value && $total < $coupon->min_order_value) {
            return back()->with('error', 'Đơn hàng chưa đạt giá trị tối thiểu để áp dụng mã giảm giá.');
        }

        // Tính discount
        if ($coupon->type === 'percent') {
            $discount = $total * $coupon->value / 100;
            if ($coupon->max_discount_value && $discount > $coupon->max_discount_value) {
                $discount = $coupon->max_discount_value;
            }
        } else {
            $discount = $coupon->value;
        }
        if ($discount > $total) $discount = $total;

        // Nếu discount = 0 thì không áp dụng
        if ($discount <= 0) {
            return back()->with('error', 'Mã giảm giá không hợp lệ với đơn hàng này.');
        }

        // Tăng số lần đã dùng
        $coupon->increment('used');
        // Lưu coupon vào session (lưu cả min/max để view dùng)
        session(['applied_coupon' => $coupon->only(['id', 'code', 'type', 'value', 'min_order_value', 'max_discount_value'])]);
        return back()->with('success', 'Áp dụng mã giảm giá thành công!');
    }
    public function remove()
    {
        // Giảm số lần đã dùng nếu có coupon trong session
        $coupon = session('applied_coupon');
        if ($coupon && isset($coupon['id'])) {
            $model = \App\Models\Coupon::find($coupon['id']);
            if ($model && $model->used > 0) {
                $model->decrement('used');
            }
        }
        session()->forget('applied_coupon');
        return back()->with('success', 'Đã hủy mã giảm giá!');
    }
}
