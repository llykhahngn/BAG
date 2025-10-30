<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class WelcomeController extends Controller
{
    public function index(Request $request)
    {
        // Lấy top 3 danh mục bán chạy (theo doanh thu)
        $topCategoryIds = \App\Models\Category::select('categories.id')
            ->join('products', 'products.category_id', '=', 'categories.id')
            ->join('order_items', 'order_items.product_id', '=', 'products.id')
            ->groupBy('categories.id')
            ->orderByRaw('SUM(order_items.price * order_items.quantity) DESC')
            ->limit(3)
            ->pluck('categories.id');
        
        // Lấy thông tin đầy đủ của các danh mục
        $bestsellerCategories = \App\Models\Category::whereIn('id', $topCategoryIds)->get();

        $query = \App\Models\Product::with('category');

        // Lọc theo danh mục
        if ($request->has('category') && $request->category) {
            if ($request->category === 'banchay') {
                $topCategoryIds = $bestsellerCategories->pluck('id');
                $query->whereIn('category_id', $topCategoryIds);
            } else {
                $query->where('category_id', $request->category);
            }
        }

        // Tìm kiếm gần đúng theo tên sản phẩm
        if ($request->has('search') && $request->search) {
            $search = trim($request->search);
            $query->where(function ($q) use ($search) {
                $q->where('name', 'LIKE', "%$search%")
                    ->orWhere('description', 'LIKE', "%$search%");
            });
        }

        // Sắp xếp
        if ($request->has('sort')) {
            switch ($request->sort) {
                case 'name':
                    $query->orderBy('name', 'asc');
                    break;
                case 'name_desc':
                    $query->orderBy('name', 'desc');
                    break;
                case 'price_asc':
                    $query->orderBy('price', 'asc');
                    break;
                case 'price_desc':
                    $query->orderBy('price', 'desc');
                    break;
                case 'newest':
                    $query->orderBy('created_at', 'desc');
                    break;
                default:
                    $query->orderBy('name', 'asc');
            }
        } else {
            // Mặc định sắp xếp theo tên
            $query->orderBy('name', 'asc');
        }

        // Lấy danh sách sản phẩm, phân trang 8 sản phẩm mỗi trang
        $products = $query->paginate(8)->appends($request->all());

        // Lấy tất cả danh mục để hiển thị select
        $categories = \App\Models\Category::all();

        return view('welcome', compact('products', 'categories', 'bestsellerCategories'));
    }
}
