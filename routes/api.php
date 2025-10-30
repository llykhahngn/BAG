<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\ProductSearchController;

Route::get('/search-products', [ProductSearchController::class, 'search']);
