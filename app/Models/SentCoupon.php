<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SentCoupon extends Model
{
    protected $table = 'sent_coupons';
    protected $fillable = [
        'user_id',
        'subscriber_id',
        'coupon_id',
        'email',
        'sent_at'
    ];

    public $timestamps = false;

    public function coupon()
    {
        return $this->belongsTo(Coupon::class);
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function subscriber()
    {
        return $this->belongsTo(Subscriber::class);
    }
}
