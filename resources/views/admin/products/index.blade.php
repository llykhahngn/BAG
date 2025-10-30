@extends('layouts.admin')
@section('content')
<div class="container-fluid">
    <h1>Danh sách sản phẩm</h1>
    <style>
        .table-responsive {
            overflow-x: visible;
        }

        /* Nút tìm kiếm đẹp cho admin */
        .btn-search {
            background: rgb(116, 101, 220);
            color: #fff;
            border-radius: 6px;
            font-weight: 600;
            border: none;
            box-shadow: 0 1px 4px rgba(116, 101, 220, 0.08);
            transition: background 0.2s;
        }

        .btn-search:hover {
            background: #5f4bb6;
            color: #fff;
        }

        .table td {
            word-wrap: break-word;
            max-width: 300px;
            vertical-align: middle;
        }

        .description-cell {
            white-space: normal;
            overflow: hidden;
            text-overflow: ellipsis;
            max-height: 100px;
        }

        .features-cell {
            white-space: normal;
        }
    </style>
    <a href="{{ route('admin.products.create') }}" class="btn btn-primary mb-3">Thêm sản phẩm</a>
    <!-- Form tìm kiếm sản phẩm -->
    <form method="GET" action="{{ route('admin.products.index') }}" class="form-inline mb-3" style="max-width:400px;">
        <div class="input-group">
            <input type="text" name="search" class="form-control" placeholder="Tìm kiếm sản phẩm..." value="{{ request('search') }}">
            <div class="input-group-append">
                <button class="btn btn-search" type="submit">🔍 Tìm kiếm</button>
            </div>
        </div>
    </form>
    @if(session('success'))
    <div class="alert alert-success">{{ session('success') }}</div>
    @endif
    <div class="table-responsive">
        <table class="table table-bordered table-hover">
            <thead class="thead-light">
                <tr>
                    <th style="width: 5%">ID</th>
                    <th style="width: 15%">Tên</th>
                    <th style="width: 20%">Mô tả</th>
                    <th style="width: 8%">Số lượng</th>
                    <th style="width: 15%">Giá</th>
                    <th style="width: 15%">Đặc điểm</th>
                    <th style="width: 8%">Hình ảnh</th>
                    <th style="width: 8%">Danh mục</th>
                    <th style="width: 13%">Hành động</th>
                </tr>
            </thead>
            <tbody>
                @foreach($products as $product)
                <tr>
                    <td>{{ $product->id }}</td>
                    <td>{{ $product->name }}</td>
                    <td class="description-cell">{{ $product->description }}</td>
                    <td>{{ $product->quantity }}</td>
                    <td>{{ number_format($product->price, 0, ',', ' ') }} VND</td>
                    <td class="features-cell">{{ $product->features }}</td>
                    <td>
                        @if($product->image)
                        <img src="{{ asset('storage/' . $product->image) }}" width="80" />
                        @endif
                    </td>
                    <td>{{ $product->category->name ?? '' }}</td>
                    <td>
                        <div class="d-flex flex-column">
                            <a href="{{ route('admin.products.show', $product->id) }}" class="btn btn-info btn-sm mb-1">Xem</a>
                            <a href="{{ route('admin.products.edit', $product->id) }}" class="btn btn-warning btn-sm mb-1">Sửa</a>
                            <form action="{{ route('admin.products.destroy', $product->id) }}" method="POST">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Bạn có chắc muốn xóa?')">Xóa</button>
                            </form>
                        </div>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>
    <!-- Phân trang cho danh sách sản phẩm -->
    <div class="d-flex justify-content-center mt-3">
        {{ $products->appends(request()->except('page'))->onEachSide(1)->links('pagination::bootstrap-4') }}
    </div>
</div>
@endsection