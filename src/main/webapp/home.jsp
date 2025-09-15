<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>


<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TechStore - Cửa hàng điện thoại hàng đầu VN</title>
    <link rel="stylesheet" href="assets/css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        /* Decor cho thanh danh mục */
        .category-card { background: #0f172a; border-radius: 12px; padding: 16px; box-shadow: 0 8px 20px rgba(0,0,0,0.15); }
        .category-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 12px; }
        .category-header h2 { font-size: 18px; color: #e2e8f0; margin: 0; display: flex; align-items: center; gap: 8px; }
        .category-header .refresh-btn { background: transparent; border: 1px solid #334155; color: #cbd5e1; padding: 6px 10px; border-radius: 8px; cursor: pointer; }
        .category_block { list-style: none; margin: 0; padding: 0; display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 8px; }
        .category_block .list-group-item { background: #111827; border: 1px solid #1f2937; border-radius: 10px; padding: 10px 12px; display: flex; align-items: center; gap: 8px; transition: all .2s ease; }
        .category_block .list-group-item a { color: #e5e7eb; text-decoration: none; display: inline-flex; align-items: center; gap: 8px; width: 100%; }
        .category_block .list-group-item:hover { transform: translateY(-2px); border-color: #334155; background: #0b1220; }
        .category-icon { width: 28px; height: 28px; border-radius: 8px; background: #0b1220; display: inline-flex; align-items: center; justify-content: center; color: #60a5fa; }
        .category-name { flex: 1; }

        /* Khu vực Last Product */
        .last-product-section { padding: 40px 0; }
        .last-product-card { display: grid; grid-template-columns: 320px 1fr; gap: 24px; align-items: center; background: #0b1220; border: 1px solid #1f2937; padding: 20px; border-radius: 16px; box-shadow: 0 10px 24px rgba(0,0,0,0.15); }
        .last-product-image { width: 100%; height: 0; padding-bottom: 100%; position: relative; overflow: hidden; border-radius: 12px; background: #0f172a; }
        .last-product-image img { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; }
        .last-product-info h3 { margin: 0 0 8px 0; color: #e5e7eb; font-size: 22px; }
        .last-product-info p { margin: 0 0 12px 0; color: #94a3b8; }
        .last-product-price { font-size: 20px; font-weight: 600; color: #fbbf24; }
        .last-product-actions { margin-top: 14px; display: flex; gap: 10px; }
        .btn { display: inline-flex; align-items: center; gap: 8px; padding: 10px 14px; border-radius: 10px; border: 1px solid #334155; color: #e5e7eb; background: #111827; cursor: pointer; text-decoration: none; }
        .btn-primary { background: #2563eb; border-color: #2563eb; }
        .btn:hover { opacity: .95; }
        @media (max-width: 768px) { .last-product-card { grid-template-columns: 1fr; } .category_block { grid-template-columns: 1fr; } }
        /* Layout 2 cột: sidebar trái + nội dung phải */
        .page { padding: 24px 0; }
        .page-grid { display: grid; grid-template-columns: 300px 1fr; gap: 24px; align-items: start; }
        .sidebar { display: flex; flex-direction: column; gap: 16px; }
        .content { display: flex; flex-direction: column; gap: 16px; }
        .section-header h2 { margin: 0 0 6px 0; }
        .section-header p { margin: 0; color: #94a3b8; }
        @media (max-width: 992px) { .page-grid { grid-template-columns: 1fr; } }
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
                        <li><a href="#home" class="nav-link active">Trang chủ</a></li>
                        <li><a href="#products" class="nav-link">Sản phẩm</a></li>
                        <li><a href="#about" class="nav-link">Giới thiệu</a></li>
                        <li><a href="#contact" class="nav-link">Liên hệ</a></li>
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

    <!-- Hero Section -->
    <section class="hero">
        <div class="container">
            <div class="hero-content">
                <h1 class="hero-title">Điện thoại thông minh tốt nhất </h1>
                <p class="hero-subtitle">Khám phá bộ sưu tập điện thoại mới nhất với công nghệ tiên tiến và giá cả hợp lý</p>
                <button class="cta-button">Mua ngay</button>
            </div>
            <div class="hero-image">
                <img src="https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80" alt="Smartphones">
            </div>
        </div>
    </section>

    <!-- New 2-column Layout: Sidebar + Products -->
    <section class="page">
        <div class="container">
            <div class="page-grid">
                <!-- Sidebar left -->
                <aside class="sidebar">
                    <!-- Categories -->
                    <div class="category-card">
                        <div class="category-header">
                            <h2><i class="fas fa-list"></i> Danh mục sản phẩm</h2>
                            <button class="refresh-btn" type="button"><i class="fas fa-rotate"></i> Làm mới</button>
                        </div>
                        <ul class="list-group category_block">
                            <c:forEach items="${categories}" var="o">
                                <li class="list-group-item text-white">
                                    <a href="#">
                                        <span class="category-icon"><i class="fas fa-tag"></i></span>
                                        <span class="category-name">${o.name}</span>
                                        <span class="category-arrow"><i class="fas fa-chevron-right" style="color:#64748b"></i></span>
                                    </a>
                                </li>
                            </c:forEach>
                        </ul>
                    </div>

                    <!-- Last Product -->
                    <div class="last-product-section">
                        <div class="section-header">
                            <h2>Sản phẩm mới nhất</h2>
                            <p>Hiển thị sản phẩm vừa được thêm gần đây</p>
                        </div>
                        <c:choose>
                            <c:when test="${not empty productLast}">
                                <div class="last-product-card">
                                    <div class="last-product-image">
                                        <img src="${productLast.imageUrl}" alt="${productLast.productName}" onerror="this.src='https://via.placeholder.com/600x600?text=No+Image'">
                                    </div>
                                    <div class="last-product-info">
                                        <h3>${productLast.productName}</h3>
                                        <p>${productLast.description}</p>
                                        <div class="last-product-price"><fmt:formatNumber value="${productLast.price}" type="number" maxFractionDigits="0"/> VNĐ</div>
                                        <div class="last-product-actions">
                                            <a class="btn btn-primary" href="#"><i class="fas fa-eye"></i> Xem chi tiết</a>
                                        </div>
                                    </div>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="last-product-card">
                                    <div class="last-product-image">
                                        <img src="https://via.placeholder.com/600x600?text=No+Product" alt="Last Product">
                                    </div>
                                    <div class="last-product-info">
                                        <h3>Chưa có sản phẩm mới nhất</h3>
                                        <p>Thêm sản phẩm vào cơ sở dữ liệu để hiển thị tại đây.</p>
                                        <div class="last-product-price">0 VNĐ</div>
                                    </div>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </aside>

                <!-- Content right: list all products -->
                <main class="content">
                    <div class="section-header">
                        <h2>Tất cả sản phẩm</h2>
                        <p>Danh sách sản phẩm hiện có</p>
                    </div>
                    <div class="products-grid" id="productsGrid">
                        <c:forEach var="product" items="${products}">
                            <div class="product-card" data-brand="${product.productName}" data-price="${product.price}">
                                <div class="product-image">
                                    <img src="${product.imageUrl}" alt="${product.productName}" onerror="this.src='https://via.placeholder.com/300x300?text=No+Image'">
                                    <div class="product-badge">Mới</div>
                                    <div class="product-actions">
                                        <button class="action-btn wishlist-btn" data-product-id="${product.id}">
                                            <i class="far fa-heart"></i>
                                        </button>
                                        <button class="action-btn quick-view-btn" data-product-id="${product.id}">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </div>
                                </div>
                                <div class="product-info">
                                    <h3 class="product-title">${product.title}</h3>
                                    <p class="product-description">${product.description}</p>
                                    <div class="product-price">
                                        <span class="current-price"><fmt:formatNumber value="${product.price}" type="number" maxFractionDigits="0"/> VNĐ</span>
                                    </div>
                                    <div class="product-rating">
                                        <div class="stars">
                                            <i class="fas fa-star"></i>
                                            <i class="fas fa-star"></i>
                                            <i class="fas fa-star"></i>
                                            <i class="fas fa-star"></i>
                                            <i class="far fa-star"></i>
                                        </div>
                                        <span class="rating-text">(4.0)</span>
                                    </div>
                                    <button class="add-to-cart-btn" data-product-id="${product.id}" data-product-title="${product.title}" data-product-price="${product.price}" data-product-image="${product.imageUrl}">
                                        <i class="fas fa-shopping-cart"></i>
                                        Thêm vào giỏ
                                    </button>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </main>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features-section">
        <div class="container">
            <div class="features-grid">
                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-shipping-fast"></i>
                    </div>
                    <h3>Giao hàng nhanh</h3>
                    <p>Miễn phí giao hàng trong 24h cho đơn hàng trên 2 triệu</p>
                </div>
                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-shield-alt"></i>
                    </div>
                    <h3>Bảo hành chính hãng</h3>
                    <p>Bảo hành 12-24 tháng tùy sản phẩm từ nhà sản xuất</p>
                </div>
                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-undo"></i>
                    </div>
                    <h3>Đổi trả dễ dàng</h3>
                    <p>Đổi trả miễn phí trong 7 ngày nếu không hài lòng</p>
                </div>
                <div class="feature-item">
                    <div class="feature-icon">
                        <i class="fas fa-headset"></i>
                    </div>
                    <h3>Hỗ trợ 24/7</h3>
                    <p>Đội ngũ tư vấn chuyên nghiệp luôn sẵn sàng hỗ trợ</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <div class="footer-logo">
                        <i class="fas fa-mobile-alt"></i>
                        <span>TechStore</span>
                    </div>
                    <p>Địa chỉ tin cậy để mua điện thoại thông minh với giá tốt nhất và dịch vụ chuyên nghiệp.</p>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-youtube"></i></a>
                    </div>
                </div>
                <div class="footer-section">
                    <h3>Liên kết nhanh</h3>
                    <ul>
                        <li><a href="#">Trang chủ</a></li>
                        <li><a href="#">Sản phẩm</a></li>
                        <li><a href="#">Giới thiệu</a></li>
                        <li><a href="#">Liên hệ</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h3>Hỗ trợ khách hàng</h3>
                    <ul>
                        <li><a href="#">Hướng dẫn mua hàng</a></li>
                        <li><a href="#">Chính sách bảo hành</a></li>
                        <li><a href="#">Đổi trả sản phẩm</a></li>
                        <li><a href="#">Câu hỏi thường gặp</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h3>Thông tin liên hệ</h3>
                    <div class="contact-info">
                        <p><i class="fas fa-phone"></i> 1900 1234</p>
                        <p><i class="fas fa-envelope"></i> info@techstore.com</p>
                        <p><i class="fas fa-map-marker-alt"></i> 123 Đường ABC, Quận 1, TP.HCM</p>
                    </div>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2024 TechStore. Tất cả quyền được bảo lưu.</p>
            </div>
        </div>
    </footer>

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
</body>
</html>
