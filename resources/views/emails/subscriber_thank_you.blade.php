<div style="font-family: Arial, sans-serif;">
    <h2>Cảm ơn bạn đã đăng ký nhận ưu đãi từ Lady Bag!</h2>
    <p>Bạn sẽ là người đầu tiên nhận được thông tin về các chương trình khuyến mãi, sản phẩm mới và ưu đãi đặc biệt từ chúng tôi.</p>
    @isset($coupon)
    <div style="margin: 20px 0; padding: 15px; background: #f5f5f5; border-radius: 8px;">
        <strong>Mã giảm giá dành cho bạn:</strong><br>
        <span style="font-size: 1.2em; color: #5e72e4; font-weight: bold;">{{ $coupon->code }}</span><br>
        Giá trị: {{ $coupon->value }} {{ $coupon->type }}<br>
        @if($coupon->expires_at)
        Hạn sử dụng: {{ $coupon->expires_at }}<br>
        @endif
    </div>
    @endisset
    <p>Trân trọng,<br>Lady Bag Team</p>
</div>