<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;
use App\Models\Subscriber;
use App\Models\User;
use App\Models\Coupon;
use App\Mail\SubscriberThankYouMail;

class SubscriberController extends Controller
{
    public function subscribe(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
        ]);

        $email = $request->input('email');

        // Gửi mail xác nhận/cảm ơn
        Mail::to($email)->send(new SubscriberThankYouMail(null));

        return back()->with('message', 'Đã gửi email xác nhận!');
    }

    public function index()
    {
        $subscribers = Subscriber::all();
        $users = User::all();
        $coupons = Coupon::where('expires_at', '>', now())
            ->where('code', 'LIKE', 'VOUCHER%')
            ->get();
        $sentCoupons = \App\Models\SentCoupon::with(['coupon', 'user', 'subscriber'])->orderByDesc('sent_at')->limit(50)->get();
        return view('admin.subscribers.index', compact('subscribers', 'users', 'coupons', 'sentCoupons'));
    }

    public function sendCoupon(Request $request)
    {
        $request->validate([
            'coupon_id' => 'required|exists:coupons,id',
        ]);
        $coupon = Coupon::find($request->coupon_id);
        $emails = [];
        $sent = [];
        if ($request->has('user_ids')) {
            $users = User::whereIn('id', $request->user_ids)->get();
            foreach ($users as $user) {
                $emails[] = $user->email;
                $sent[] = [
                    'user_id' => $user->id,
                    'subscriber_id' => null,
                    'coupon_id' => $coupon->id,
                    'email' => $user->email,
                    'sent_at' => now(),
                ];
            }
        }
        if ($request->has('subscriber_ids')) {
            $subscribers = Subscriber::whereIn('id', $request->subscriber_ids)->get();
            foreach ($subscribers as $subscriber) {
                $emails[] = $subscriber->email;
                $sent[] = [
                    'user_id' => null,
                    'subscriber_id' => $subscriber->id,
                    'coupon_id' => $coupon->id,
                    'email' => $subscriber->email,
                    'sent_at' => now(),
                ];
            }
        }
        foreach ($emails as $email) {
            Mail::to($email)->send(new SubscriberThankYouMail($coupon));
        }
        if (!empty($sent)) {
            \App\Models\SentCoupon::insert($sent);
        }
        return back()->with('message', 'Đã gửi mã giảm giá cho khách hàng đã chọn!');
    }
}
