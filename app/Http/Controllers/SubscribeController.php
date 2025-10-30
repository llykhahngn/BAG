<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Log;
use App\Mail\SubscriberThankYouMail;
use App\Models\Subscriber;

class SubscribeController extends Controller
{
    public function subscribe(Request $request)
    {
        $request->validate([
            'email' => 'required|email|unique:subscribers,email',
        ]);

        // Lưu email vào database
        $subscriber = Subscriber::create([
            'email' => $request->email,
        ]);

        // Gửi mail cảm ơn
        try {
            Mail::to($request->email)->send(new SubscriberThankYouMail());
        } catch (\Exception $e) {
            Log::error('Send mail failed: ' . $e->getMessage());
        }

        return back()->with('message', 'Đăng ký thành công! Vui lòng kiểm tra email.');
    }
}
