<!-- resources/views/welcome.blade.php -->
@extends('layouts.app')

@section('title', 'LADY BAG - Thời trang túi xách cao cấp')

@section('content')
<div class="container-fluid mt-4">
    <!-- Banner -->
    <div class="jumbotron text-center bg-light mb-4 p-4 rounded">
        <h1 class="display-4">LADY BAG</h1>
        <p class="lead">Bộ sưu tập túi xách cao cấp dành cho phái đẹp</p>
        <hr class="my-4">
        <p>Tự tin - Sang trọng - Đẳng cấp</p>
    </div>

    <!-- Lọc sản phẩm với danh mục Bán chạy (không lưu DB) -->
    <div class="row mb-4">
        <div class="col-md-12">
            <div class="card">
                <div class="card-body">
                    <form action="{{ route('welcome') }}" method="GET" class="form-inline justify-content-center">
                        <div class="form-group mx-2 mb-2">
                            <label for="category" class="mr-2">Danh mục:</label>
                            <select name="category" id="category" class="form-control">
                                <option value="">Tất cả danh mục</option>
                                <option value="banchay" {{ request('category') === 'banchay' ? 'selected' : '' }}>Bán chạy</option>
                                @foreach($categories as $category)
                                <option value="{{ $category->id }}" {{ (string)request('category') === (string)$category->id ? 'selected' : '' }}>
                                    {{ $category->name }}
                                    @if(isset($bestsellerCategories) && $bestsellerCategories->pluck('id')->contains($category->id))
                                    (Bán chạy)
                                    @endif
                                </option>
                                @endforeach
                            </select>
                        </div>
                        <!-- Tìm kiếm sản phẩm -->
                        <div class="form-group mx-2 mb-2">
                            <label for="search" class="mr-2">Tìm kiếm:</label>
                            <input type="text" name="search" id="search" class="form-control" placeholder="Nhập tên sản phẩm..." value="{{ request('search') }}">
                        </div>
                        <div class="form-group mx-2 mb-2">
                            <label for="sort" class="mr-2">Sắp xếp:</label>
                            <select name="sort" id="sort" class="form-control">
                                <option value="name" {{ request('sort') === 'name' ? 'selected' : '' }}>Tên A-Z</option>
                                <option value="name_desc" {{ request('sort') === 'name_desc' ? 'selected' : '' }}>Tên Z-A</option>
                                <option value="price_asc" {{ request('sort') === 'price_asc' ? 'selected' : '' }}>Giá tăng dần</option>
                                <option value="price_desc" {{ request('sort') === 'price_desc' ? 'selected' : '' }}>Giá giảm dần</option>
                                <option value="newest" {{ request('sort') === 'newest' ? 'selected' : '' }}>Mới nhất</option>
                                <option value="bestseller" {{ request('sort') === 'bestseller' ? 'selected' : '' }}>Bán chạy</option>
                            </select>
                        </div>
                        <button type="submit" class="btn btn-primary mx-2 mb-2">Lọc</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <!-- Danh sách sản phẩm -->
    @php
    $isBanchay = request('category') === 'banchay' || request('sort') === 'bestseller';
    @endphp
    <h2 class="mb-4 text-center">
        @if($isBanchay)
        Sản phẩm bán chạy
        @else
        Sản phẩm nổi bật
        @endif
    </h2>

    <div class="row">
        @forelse ($products as $product)
        @php
        // Giả lập: Nếu có thuộc tính $product->revenue hoặc $product->is_bestseller, hoặc tự tính doanh thu
        $isBestseller = isset($product->revenue) ? $product->revenue > 10000000 : (isset($product->is_bestseller) ? $product->is_bestseller : false);
        @endphp
        @if(!$isBanchay || $isBestseller)
        <div class="col-md-3 mb-4">
            <div class="card h-100 product-card {{ $isBestseller ? 'border-danger shadow' : '' }}">
                <div class="product-image">
                    @if($product->image)
                    <img src="{{ asset('storage/' . $product->image) }}" class="card-img-top" alt="{{ $product->name }}">
                    @else
                    <img src="https://via.placeholder.com/300x200?text=No+Image" class="card-img-top" alt="No Image">
                    @endif
                    <div class="product-overlay">
                        <a href="{{ route('products.show', $product->id) }}" class="btn btn-sm btn-light">Xem chi tiết</a>
                    </div>
                </div>
                <div class="card-body">
                    <h5 class="card-title text-center">
                        {{ $product->name }}
                        @if($isBestseller)
                        <span class="badge badge-danger ml-1">Bán chạy</span>
                        @endif
                    </h5>
                    <p class="card-text text-truncate">{{ $product->description }}</p>
                    <p class="card-text text-center text-danger font-weight-bold">
                        {{ number_format($product->price, 0, ',', '.') }} VND
                    </p>
                    <p class="card-text text-center">
                        <small class="text-muted">Danh mục: {{ optional($product->category)->name }}</small>
                    </p>
                </div>
                <div class="card-footer text-center bg-white border-top-0">
                    <a href="{{ route('products.show', $product->id) }}" class="btn btn-outline-primary btn-block">Xem chi tiết</a>
                </div>
            </div>
        </div>
        @endif
        @empty
        <div class="col-12">
            <div class="alert alert-info text-center">Chưa có sản phẩm phù hợp.</div>
        </div>
        @endforelse
    </div>

    <!-- CSS cho card sản phẩm -->
    <style>
        .product-card {
            transition: all 0.3s;
            border-radius: 8px;
            overflow: hidden;
        }

        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
        }

        .product-image {
            position: relative;
            overflow: hidden;
            height: 200px;
        }

        .product-image img {
            height: 100%;
            width: 100%;
            object-fit: cover;
            transition: all 0.5s;
        }

        .product-image:hover img {
            transform: scale(1.1);
        }

        .product-overlay {
            position: absolute;
            inset: 0;
            background: rgba(0, 0, 0, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            opacity: 0;
            transition: all 0.3s;
        }

        .product-image:hover .product-overlay {
            opacity: 1;
        }

        /* Khóa kích thước icon phân trang nếu có CSS toàn cục đè svg */
        nav[role="navigation"] svg {
            width: 1rem !important;
            height: 1rem !important;
        }
    </style>

    <!-- Chatbot popup styles & widget -->
    <style>
        #chatbot-toggle-btn {
            position: fixed;
            bottom: 24px;
            right: 24px;
            z-index: 9998;
            background: #e83e8c;
            color: #fff;
            border: none;
            border-radius: 50%;
            width: 56px;
            height: 56px;
            font-size: 28px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.18);
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
        }

        #chatbot-popup {
            position: fixed;
            bottom: 90px;
            right: 24px;
            width: 340px;
            max-width: 95vw;
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 4px 24px rgba(0, 0, 0, 0.18);
            z-index: 9999;
            font-size: 15px;
            display: none;
            flex-direction: column;
            overflow: hidden;
            animation: chatbot-pop-in 0.2s;
        }

        @keyframes chatbot-pop-in {
            from {
                transform: scale(0.8);
                opacity: 0;
            }

            to {
                transform: scale(1);
                opacity: 1;
            }
        }

        #chatbot-header {
            background: #e83e8c;
            color: #fff;
            padding: 12px 16px;
            font-weight: bold;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        #chatbot-messages {
            flex: 1;
            padding: 12px;
            overflow-y: auto;
            background: #faf9fa;
            min-height: 120px;
            max-height: 320px;
        }

        .chatbot-msg {
            margin-bottom: 10px;
            display: flex;
        }

        .chatbot-msg.user {
            justify-content: flex-end;
        }

        .chatbot-msg.bot {
            justify-content: flex-start;
        }

        .chatbot-bubble {
            padding: 8px 14px;
            border-radius: 16px;
            max-width: 80%;
            word-break: break-word;
        }

        .chatbot-msg.user .chatbot-bubble {
            background: #e83e8c;
            color: #fff;
            border-bottom-right-radius: 4px;
        }

        .chatbot-msg.bot .chatbot-bubble {
            background: #f1f1f1;
            color: #222;
            border-bottom-left-radius: 4px;
        }

        #chatbot-input-area {
            display: flex;
            border-top: 1px solid #eee;
            background: #fff;
        }

        #chatbot-input {
            flex: 1;
            border: none;
            padding: 10px;
            font-size: 15px;
            outline: none;
        }

        #chatbot-send-btn {
            background: #e83e8c;
            color: #fff;
            border: none;
            padding: 0 18px;
            font-size: 16px;
            cursor: pointer;
            border-radius: 0 0 12px 0;
        }

        #chatbot-close-btn {
            background: none;
            border: none;
            color: #fff;
            font-size: 18px;
            cursor: pointer;
        }

        @media (max-width: 500px) {
            #chatbot-popup {
                width: 98vw;
                right: 1vw;
            }
        }

        /* Product cards trong chatbot */
        .product-card-chatbot {
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            padding: 12px;
            margin: 8px 0;
            background: #fff;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        .product-info {
            display: flex;
            gap: 10px;
            margin-bottom: 10px;
        }

        .product-image-small {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 4px;
            flex-shrink: 0;
        }

        .product-details {
            flex: 1;
        }

        .product-name {
            font-size: 14px;
            font-weight: bold;
            margin: 0 0 4px 0;
            color: #333;
        }

        .product-category {
            font-size: 11px;
            color: #666;
            margin: 0 0 4px 0;
        }

        .product-price {
            font-size: 13px;
            color: #e83e8c;
            font-weight: bold;
            margin: 0 0 4px 0;
        }

        .product-desc {
            font-size: 11px;
            color: #777;
            margin: 0;
            line-height: 1.3;
        }

        .product-actions {
            text-align: center;
        }

        .btn-view-detail {
            display: inline-block;
            background: #e83e8c;
            color: white;
            padding: 6px 12px;
            border-radius: 4px;
            text-decoration: none;
            font-size: 12px;
            font-weight: bold;
            transition: background 0.2s;
        }

        .btn-view-detail:hover {
            background: #d1285e;
            color: white;
            text-decoration: none;
        }

        /* Mini cards cho nhiều sản phẩm */
        .products-list-chatbot {
            max-height: 200px;
            overflow-y: auto;
        }

        .product-card-chatbot.mini {
            padding: 8px;
            margin: 4px 0;
        }

        .product-card-chatbot.mini .product-info {
            margin-bottom: 0;
        }

        .product-image-mini {
            width: 40px;
            height: 40px;
            object-fit: cover;
            border-radius: 4px;
            flex-shrink: 0;
        }

        .product-info-mini {
            flex: 1;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .product-name-mini {
            font-size: 12px;
            font-weight: bold;
            margin: 0;
            color: #333;
            flex: 1;
        }

        .product-price-mini {
            font-size: 11px;
            color: #e83e8c;
            font-weight: bold;
            margin: 0 8px 0 0;
        }

        .btn-view-mini {
            background: #e83e8c;
            color: white;
            padding: 4px 8px;
            border-radius: 3px;
            text-decoration: none;
            font-size: 10px;
            font-weight: bold;
            white-space: nowrap;
        }

        .btn-view-mini:hover {
            background: #d1285e;
            color: white;
            text-decoration: none;
        }
    </style>

    <button id="chatbot-toggle-btn" title="Tư vấn túi xách">💬</button>
    <div id="chatbot-popup">
        <div id="chatbot-header">
            <span>LadyBag Chatbot</span>
            <button id="chatbot-close-btn" title="Đóng">×</button>
        </div>
        <div id="chatbot-messages"></div>
        <form id="chatbot-input-area" autocomplete="off">
            <input type="text" id="chatbot-input" placeholder="Tư vấn về túi xách nữ..." autocomplete="off" required />
            <button type="submit" id="chatbot-send-btn">Gửi</button>
        </form>
    </div>

    <script>
        // Chatbot popup logic
        const chatbotPopup = document.getElementById('chatbot-popup');
        const chatbotToggleBtn = document.getElementById('chatbot-toggle-btn');
        const chatbotCloseBtn = document.getElementById('chatbot-close-btn');
        const chatbotMessages = document.getElementById('chatbot-messages');
        const chatbotInput = document.getElementById('chatbot-input');
        const chatbotInputArea = document.getElementById('chatbot-input-area');

        function showChatbot() {
            chatbotPopup.style.display = 'flex';
            chatbotToggleBtn.style.display = 'none';
            chatbotInput.focus();
        }

        function hideChatbot() {
            chatbotPopup.style.display = 'none';
            chatbotToggleBtn.style.display = 'flex';
        }
        chatbotToggleBtn.onclick = showChatbot;
        chatbotCloseBtn.onclick = hideChatbot;

        // Hiển thị tin nhắn lên giao diện
        function appendMessage(text, sender = 'bot', isHtml = false) {
            const msgDiv = document.createElement('div');
            msgDiv.className = 'chatbot-msg ' + sender;
            const bubble = document.createElement('div');
            bubble.className = 'chatbot-bubble';
            if (isHtml) {
                bubble.innerHTML = text;
            } else {
                bubble.innerText = text;
            }
            msgDiv.appendChild(bubble);
            chatbotMessages.appendChild(msgDiv);
            chatbotMessages.scrollTop = chatbotMessages.scrollHeight;
        }

        // Lời chào mặc định (chỉ hiện 1 lần)
        let greeted = false;

        function greetIfNeeded() {
            if (!greeted) {
                appendMessage('Xin chào! Tôi là LadyBag Chatbot. Hãy hỏi tôi về túi xách nữ hoặc tư vấn sản phẩm phù hợp cho bạn.', 'bot');
                greeted = true;
            }
        }
        chatbotToggleBtn.addEventListener('click', greetIfNeeded);

        // Xử lý gửi tin nhắn
        chatbotInputArea.onsubmit = async function(e) {
            e.preventDefault();
            const userMsg = chatbotInput.value.trim();
            if (!userMsg) return;
            appendMessage(userMsg, 'user');
            chatbotInput.value = '';
            appendMessage('Đang trả lời...', 'bot');

            // Gọi API search sản phẩm trước
            try {
                console.log('Đang gọi API search với query:', userMsg);
                const apiRes = await fetch('/api/search-products?query=' + encodeURIComponent(userMsg));
                const apiData = await apiRes.json();
                console.log('Kết quả API:', apiData);

                if (apiData.products && apiData.products.length > 0) {
                    chatbotMessages.removeChild(chatbotMessages.lastChild);
                    let html = '';
                    if (apiData.products.length === 1) {
                        const p = apiData.products[0];
                        html = `
                            <div class="product-card-chatbot">
                                <div class="product-info">
                                    <img src="${p.image}" alt="${p.name}" class="product-image-small">
                                    <div class="product-details">
                                        <h6 class="product-name">${p.name}</h6>
                                        <p class="product-category">Danh mục: ${p.category}</p>
                                        <p class="product-price">${p.price}</p>
                                        <p class="product-desc">${p.description}</p>
                                    </div>
                                </div>
                                <div class="product-actions">
                                    <a href="${p.url}" target="_blank" class="btn-view-detail">Xem chi tiết</a>
                                </div>
                            </div>
                        `;
                    } else {
                        html = '<div class="products-list-chatbot">';
                        html += '<p><strong>Tôi tìm thấy ' + apiData.products.length + ' sản phẩm phù hợp:</strong></p>';
                        apiData.products.forEach(p => {
                            html += `
                                <div class="product-card-chatbot mini">
                                    <div class="product-info">
                                        <img src="${p.image}" alt="${p.name}" class="product-image-mini">
                                        <div class="product-info-mini">
                                            <h6 class="product-name-mini">${p.name}</h6>
                                            <p class="product-price-mini">${p.price}</p>
                                            <a href="${p.url}" target="_blank" class="btn-view-mini">Xem chi tiết</a>
                                        </div>
                                    </div>
                                </div>
                            `;
                        });
                        html += '</div>';
                    }
                    appendMessage(html, 'bot', true);
                    return;
                }
            } catch (err) {
                console.error('Lỗi khi gọi API:', err);
                // Nếu lỗi API thì tiếp tục gọi Gemini như cũ
            }

            // Nếu không có sản phẩm, gọi Gemini API như cũ
            try {
                const res = await fetch('https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=THAY_API_KEY', {
                    // const res = await fetch('https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=THAY_API_KEY', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/json'
                    },
                    body: JSON.stringify({
                        contents: [{
                            parts: [{
                                text: `Bạn là chuyên gia tư vấn bán túi xách nữ. Hãy trả lời người dùng khi khách hàng yêu cầu về 1 thông tin. Yêu cầu: Trả lời như nhân viên bán hàng, chỉ trả lời dạng đoạn văn, KHÔNG dùng dấu *, không dùng bullet, không dùng số đầu dòng, không xuống dòng liên tục, chỉ trả lời đoạn văn tự nhiên.  ${userMsg}`
                            }]
                        }]
                    })
                });
                const data = await res.json();
                chatbotMessages.removeChild(chatbotMessages.lastChild);
                let botReply = data?.candidates?.[0]?.content?.parts?.[0]?.text || 'Xin lỗi, tôi chưa có câu trả lời phù hợp.';
                appendMessage(botReply, 'bot');
            } catch (err) {
                chatbotMessages.removeChild(chatbotMessages.lastChild);
                appendMessage('Có lỗi khi kết nối chatbot. Vui lòng thử lại sau.', 'bot');
            }
        };
    </script>

    <!-- Phân trang (Bootstrap) -->
    <div class="d-flex justify-content-center mt-4">
        {{-- Giữ tham số lọc khi đổi trang --}}
        {{ $products->appends([
            'category' => request('category'),
            'sort'     => request('sort'),
        ])->onEachSide(1)->links('pagination::bootstrap-4') }}
    </div>
    <!-- Form chuyển đến trang mong muốn -->
    <div class="d-flex justify-content-center mt-2">
        <form method="GET" action="{{ route('welcome') }}" class="form-inline">
            <input type="hidden" name="category" value="{{ request('category') }}">
            <input type="hidden" name="sort" value="{{ request('sort') }}">
            <input type="hidden" name="search" value="{{ request('search') }}">
            <label for="jump_page" class="mr-2">Đến trang:</label>
            <input type="number" min="1" max="{{ $products->lastPage() }}" name="page" id="jump_page" class="form-control mx-2" style="width: 80px;" value="{{ $products->currentPage() }}">
            <button type="submit" class="btn btn-outline-primary">Chuyển</button>
        </form>
    </div>
</div>
@endsection