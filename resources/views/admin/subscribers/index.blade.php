@extends('layouts.admin')

@section('content')
<h1>Gửi mã giảm giá cho khách hàng</h1>

@if(session('message'))
<div class="alert alert-success">{{ session('message') }}</div>
@endif

<form method="POST" action="{{ route('admin.subscribers.send_coupon') }}" class="card p-4 mb-4 shadow-sm">
    @csrf
    <div class="row g-3 align-items-center mb-3">
        <div class="col-md-4">
            <label for="coupon_id" class="form-label fw-bold">Chọn mã giảm giá</label>
            <select name="coupon_id" id="coupon_id" class="form-select">
                <option value="">-- Chọn mã giảm giá --</option>
                @foreach($coupons as $coupon)
                <option value="{{ $coupon->id }}">{{ $coupon->code }} - {{ number_format($coupon->value, 0, ',', '.') }} VNĐ</option>
                @endforeach
            </select>
        </div>
    </div>
    <div class="row g-3 mb-3">
        <div class="col-md-6">
            <label class="form-label fw-bold">Chọn khách hàng nhận ưu đãi (từ bảng users)</label>
            <div class="border rounded p-2 bg-light" style="max-height: 300px; overflow-y: auto;">
                <div class="form-check mb-2">
                    <input type="checkbox" id="checkAllUsers" class="form-check-input" onclick="toggleAllUsers(this)">
                    <label for="checkAllUsers" class="form-check-label">Chọn tất cả</label>
                </div>
                @foreach($users as $user)
                <div class="form-check mb-1">
                    <input type="checkbox" name="user_ids[]" value="{{ $user->id }}" class="form-check-input" id="user_{{ $user->id }}">
                    <label for="user_{{ $user->id }}" class="form-check-label">
                        <span class="fw-semibold text-primary">{{ $user->name }}</span>
                        <span class="text-muted">({{ $user->email }})</span>
                    </label>
                </div>
                @endforeach
            </div>
        </div>
    </div>
    <div class="mt-3">
        <button type="submit" class="btn btn-primary px-4 py-2">Gửi mã giảm giá</button>
    </div>
</form>

<h2 class="mt-4">Lịch sử gửi mã giảm giá</h2>
<table class="table table-bordered">
    <thead>
        <tr>
            <th>#</th>
            <th>Email</th>
            <th>Họ tên</th>
            <th>Mã giảm giá</th>
            <th>Giá trị</th>
            <th>Thời gian gửi</th>
        </tr>
    </thead>
    <tbody>
        @foreach($sentCoupons as $sent)
        <tr>
            <td>{{ $sent->id }}</td>
            <td>{{ $sent->email }}</td>
            <td>
                @if($sent->user)
                {{ $sent->user->name }}
                @elseif($sent->subscriber)
                {{ $sent->subscriber->email }}
                @else
                -
                @endif
            </td>
            <td>{{ $sent->coupon->code ?? '-' }}</td>
            <td>{{ $sent->coupon->value ?? '-' }} {{ $sent->coupon->type ?? '' }}</td>
            <td>{{ $sent->sent_at }}</td>
        </tr>
        @endforeach
    </tbody>
</table>

<script>
    function toggleAllUsers(source) {
        checkboxes = document.querySelectorAll('input[name="user_ids[]"]');
        for (var i = 0; i < checkboxes.length; i++) {
            checkboxes[i].checked = source.checked;
        }
    }
</script>
@endsection