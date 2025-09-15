<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết sản phẩm - TechStore</title>
    <link rel="stylesheet" href="assets/css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        .product-detail-container {
            max-width: 1200px;
            margin: 2rem auto;
            padding: 0 20px;
        }
        
        .breadcrumb {
            margin-bottom: 2rem;
            color: #64748b;
        }
        
        .breadcrumb a {
            color: #2563eb;
            text-decoration: none;
        }
        
        .product-detail {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 3rem;
            background: white;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        }
        
        .product-images {
            position: relative;
        }
        
        .main-image {
            width: 100%;
            height: 400px;
            object-fit: cover;
            border-radius: 15px;
            margin-bottom: 1rem;
        }
        
        .thumbnail-images {
            display: flex;
            gap: 0.5rem;
            overflow-x: auto;
        }
        
        .thumbnail {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px;
            cursor: pointer;
            border: 2px solid transparent;
            transition: border-color 0.3s ease;
        }
        
        .thumbnail.active {
            border-color: #2563eb;
        }
        
        .product-info h1 {
            font-size: 2rem;
            color: #1e293b;
            margin-bottom: 1rem;
        }
        
        .product-rating {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            margin-bottom: 1rem;
        }
        
        .stars {
            color: #fbbf24;
        }
        
        .rating-text {
            color: #64748b;
        }
        
        .product-price {
            font-size: 2rem;
            font-weight: 700;
            color: #2563eb;
            margin-bottom: 1rem;
        }
        
        .product-description {
            color: #64748b;
            line-height: 1.6;
            margin-bottom: 2rem;
        }
        
        .product-specs {
            margin-bottom: 2rem;
        }
        
        .spec-item {
            display: flex;
            justify-content: space-between;
            padding: 0.5rem 0;
            border-bottom: 1px solid #e2e8f0;
        }
        
        .spec-label {
            font-weight: 500;
            color: #374151;
        }
        
        .spec-value {
            color: #64748b;
        }
        
        .quantity-selector {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 2rem;
        }
        
        .quantity-controls {
            display: flex;
            align-items: center;
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            overflow: hidden;
        }
        
        .quantity-btn {
            width: 40px;
            height: 40px;
            border: none;
            background: #f8fafc;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: background 0.3s ease;
        }
        
        .quantity-btn:hover {
            background: #e2e8f0;
        }
        
        .quantity-input {
            width: 60px;
            height: 40px;
            border: none;
            text-align: center;
            font-weight: 500;
        }
        
        .action-buttons {
            display: flex;
            gap: 1rem;
        }
        
        .btn-primary {
            background: #2563eb;
            color: white;
            border: none;
            padding: 1rem 2rem;
            border-radius: 10px;
            font-weight: 500;
            cursor: pointer;
            transition: background 0.3s ease;
            flex: 1;
        }
        
        .btn-primary:hover {
            background: #1d4ed8;
        }
        
        .btn-secondary {
            background: white;
            color: #2563eb;
            border: 2px solid #2563eb;
            padding: 1rem 2rem;
            border-radius: 10px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .btn-secondary:hover {
            background: #2563eb;
            color: white;
        }
        
        .related-products {
            margin-top: 4rem;
        }
        
        .related-products h2 {
            text-align: center;
            margin-bottom: 2rem;
            color: #1e293b;
        }
        
        @media (max-width: 768px) {
            .product-detail {
                grid-template-columns: 1fr;
                gap: 2rem;
                padding: 1rem;
            }
            
            .action-buttons {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header class="header">
        <div class="container">
            <div class="header-content">
                <div class="logo">
                    <i class="fas fa-mobile-alt"></i>
                    <span>TechStore</span>
                </div>
                
                <nav class="nav">
                    <ul class="nav-list">
                        <li><a href="home" class="nav-link">Trang chủ</a></li>
                        <li><a href="home#products" class="nav-link">Sản phẩm</a></li>
                        <li><a href="home#about" class="nav-link">Giới thiệu</a></li>
                        <li><a href="home#contact" class="nav-link">Liên hệ</a></li>
                    </ul>
                </nav>
                
                <div class="header-actions">
                    <div class="search-box">
                        <input type="text" placeholder="Tìm kiếm điện thoại..." id="searchInput">
                        <button class="search-btn"><i class="fas fa-search"></i></button>
                    </div>
                    <div class="cart-icon">
                        <i class="fas fa-shopping-cart"></i>
                        <span class="cart-count">0</span>
                    </div>
                </div>
            </div>
        </div>
    </header>

    <!-- Product Detail -->
    <div class="product-detail-container">
        <div class="breadcrumb">
            <a href="home">Trang chủ</a> / <a href="home#products">Sản phẩm</a> / <span>Chi tiết sản phẩm</span>
        </div>
        
        <div class="product-detail">
            <div class="product-images">
                <img src="${product.imageUrl}" alt="${product.title}" class="main-image" id="mainImage" onerror="this.src='https://via.placeholder.com/500x400?text=No+Image'">
                <div class="thumbnail-images">
                    <img src="${product.imageUrl}" alt="${product.title}" class="thumbnail active" onclick="changeMainImage(this.src)" onerror="this.src='https://via.placeholder.com/80x80?text=No+Image'">
                    <img src="https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80" alt="Product view 2" class="thumbnail" onclick="changeMainImage(this.src)">
                    <img src="https://images.unsplash.com/photo-1592750475338-74b7b21085ab?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80" alt="Product view 3" class="thumbnail" onclick="changeMainImage(this.src)">
                    <img src="https://images.unsplash.com/photo-1510557880182-3d4d3cba35a5?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80" alt="Product view 4" class="thumbnail" onclick="changeMainImage(this.src)">
                </div>
            </div>
            
            <div class="product-info">
                <h1>${product.title}</h1>
                
                <div class="product-rating">
                    <div class="stars">
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="fas fa-star"></i>
                        <i class="far fa-star"></i>
                    </div>
                    <span class="rating-text">(4.0) - 128 đánh giá</span>
                </div>
                
                <div class="product-price">${String.format("%.0f", product.price)} VNĐ</div>
                
                <div class="product-description">
                    ${product.description}
                </div>
                
                <div class="product-specs">
                    <h3>Thông số kỹ thuật</h3>
                    <div class="spec-item">
                        <span class="spec-label">Màn hình:</span>
                        <span class="spec-value">6.1 inch Super Retina XDR</span>
                    </div>
                    <div class="spec-item">
                        <span class="spec-label">Chip:</span>
                        <span class="spec-value">A15 Bionic</span>
                    </div>
                    <div class="spec-item">
                        <span class="spec-label">Camera:</span>
                        <span class="spec-value">12MP Dual Camera</span>
                    </div>
                    <div class="spec-item">
                        <span class="spec-label">Pin:</span>
                        <span class="spec-value">Lên đến 17 giờ video</span>
                    </div>
                    <div class="spec-item">
                        <span class="spec-label">Bộ nhớ:</span>
                        <span class="spec-value">128GB</span>
                    </div>
                </div>
                
                <div class="quantity-selector">
                    <label>Số lượng:</label>
                    <div class="quantity-controls">
                        <button class="quantity-btn" onclick="decreaseQuantity()">-</button>
                        <input type="number" class="quantity-input" id="quantityInput" value="1" min="1" max="10">
                        <button class="quantity-btn" onclick="increaseQuantity()">+</button>
                    </div>
                </div>
                
                <div class="action-buttons">
                    <button class="btn-primary" onclick="addToCartFromDetail()">
                        <i class="fas fa-shopping-cart"></i>
                        Thêm vào giỏ hàng
                    </button>
                    <button class="btn-secondary" onclick="addToWishlist(${product.id})">
                        <i class="far fa-heart"></i>
                        Yêu thích
                    </button>
                </div>
            </div>
        </div>
        
        <!-- Related Products -->
        <div class="related-products">
            <h2>Sản phẩm liên quan</h2>
            <div class="products-grid">
                <!-- Related products would be loaded here -->
                <div class="product-card">
                    <div class="product-image">
                        <img src="https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80" alt="Related Product 1">
                        <div class="product-badge">Mới</div>
                    </div>
                    <div class="product-info">
                        <h3 class="product-title">iPhone 14 Pro</h3>
                        <p class="product-description">Điện thoại thông minh cao cấp với camera chuyên nghiệp</p>
                        <div class="product-price">
                            <span class="current-price">25,000,000 VNĐ</span>
                        </div>
                        <button class="add-to-cart-btn">
                            <i class="fas fa-shopping-cart"></i>
                            Thêm vào giỏ
                        </button>
                    </div>
                </div>
                
                <div class="product-card">
                    <div class="product-image">
                        <img src="https://images.unsplash.com/photo-1592750475338-74b7b21085ab?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80" alt="Related Product 2">
                    </div>
                    <div class="product-info">
                        <h3 class="product-title">Samsung Galaxy S23</h3>
                        <p class="product-description">Hiệu năng mạnh mẽ với camera 200MP</p>
                        <div class="product-price">
                            <span class="current-price">18,000,000 VNĐ</span>
                        </div>
                        <button class="add-to-cart-btn">
                            <i class="fas fa-shopping-cart"></i>
                            Thêm vào giỏ
                        </button>
                    </div>
                </div>
                
                <div class="product-card">
                    <div class="product-image">
                        <img src="https://images.unsplash.com/photo-1510557880182-3d4d3cba35a5?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80" alt="Related Product 3">
                    </div>
                    <div class="product-info">
                        <h3 class="product-title">Xiaomi 13 Pro</h3>
                        <p class="product-description">Camera Leica chuyên nghiệp</p>
                        <div class="product-price">
                            <span class="current-price">15,000,000 VNĐ</span>
                        </div>
                        <button class="add-to-cart-btn">
                            <i class="fas fa-shopping-cart"></i>
                            Thêm vào giỏ
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Cart Sidebar -->
    <div class="cart-sidebar" id="cartSidebar">
        <div class="cart-header">
            <h3>Giỏ hàng</h3>
            <button class="close-cart" onclick="closeCart()">
                <i class="fas fa-times"></i>
            </button>
        </div>
        <div class="cart-items" id="cartItems">
            <!-- Cart items will be added here dynamically -->
        </div>
        <div class="cart-footer">
            <div class="cart-total">
                <span>Tổng cộng: </span>
                <span id="cartTotal">0 VNĐ</span>
            </div>
            <button class="checkout-btn">Thanh toán</button>
        </div>
    </div>

    <!-- Cart Overlay -->
    <div class="cart-overlay" id="cartOverlay" onclick="closeCart()"></div>

    <script src="assets/js/script.js"></script>
    <script>
        // Product detail specific functions
        function changeMainImage(src) {
            document.getElementById('mainImage').src = src;
            
            // Update active thumbnail
            document.querySelectorAll('.thumbnail').forEach(thumb => {
                thumb.classList.remove('active');
            });
            event.target.classList.add('active');
        }
        
        function increaseQuantity() {
            const input = document.getElementById('quantityInput');
            const currentValue = parseInt(input.value);
            if (currentValue < 10) {
                input.value = currentValue + 1;
            }
        }
        
        function decreaseQuantity() {
            const input = document.getElementById('quantityInput');
            const currentValue = parseInt(input.value);
            if (currentValue > 1) {
                input.value = currentValue - 1;
            }
        }
        
        function addToCartFromDetail() {
            const quantity = parseInt(document.getElementById('quantityInput').value);
            const productId = ${product.id};
            const productName = '${product.title}';
            const price = ${product.price};
            const imageUrl = '${product.imageUrl}';
            
            // Add multiple items to cart
            for (let i = 0; i < quantity; i++) {
                addToCart(productId, productName, price, imageUrl);
            }
        }
    </script>
</body>
</html>
