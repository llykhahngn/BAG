<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Product;

class ProductSearchController extends Controller
{
    public function search(Request $request)
    {
        $query = $request->input('query');
        if (!$query) {
            return response()->json(['products' => []]);
        }
        $products = Product::with('category')
            ->whereRaw('LOWER(name) LIKE ?', ['%' . mb_strtolower($query) . '%'])
            ->limit(5)
            ->get()
            ->map(function ($product) {
                // Link trang chi tiết sản phẩm cho user (showNormal)
                return [
                    'id' => $product->id,
                    'name' => $product->name,
                    'description' => $product->description ? (strlen($product->description) > 100 ? substr($product->description, 0, 100) . '...' : $product->description) : 'Không có mô tả',
                    'price' => number_format($product->price, 0, ',', '.') . ' VND',
                    'image' => $product->image ? asset('storage/' . $product->image) : 'https://via.placeholder.com/150x150?text=No+Image',
                    'category' => optional($product->category)->name ?? 'Chưa phân loại',
                    'url' => route('products.show', $product),
                ];
            });
        return response()->json(['products' => $products]);
    }
}
