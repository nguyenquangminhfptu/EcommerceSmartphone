# TechStore - Cửa hàng điện thoại thông minh
Nguyễn Quang Minh
## Giới thiệu
TechStore là một ứng dụng web bán điện thoại thông minh được xây dựng bằng Java Servlet và JSP. Giao diện được thiết kế hiện đại, responsive và thân thiện với người dùng.

## Tính năng chính

### 🏠 Trang chủ
- Hero section với thiết kế gradient đẹp mắt
- Hiển thị danh sách sản phẩm nổi bật
- Bộ lọc sản phẩm theo thương hiệu và giá
- Tìm kiếm sản phẩm theo tên và mô tả

### 🛒 Giỏ hàng
- Thêm/xóa sản phẩm vào giỏ hàng
- Cập nhật số lượng sản phẩm
- Lưu trữ giỏ hàng trong localStorage
- Sidebar giỏ hàng với animation mượt mà

### 📱 Chi tiết sản phẩm
- Hiển thị thông tin chi tiết sản phẩm
- Gallery hình ảnh với thumbnail
- Thông số kỹ thuật
- Chọn số lượng và thêm vào giỏ hàng
- Sản phẩm liên quan

### 🎨 Giao diện
- Thiết kế responsive cho mọi thiết bị
- Animation và transition mượt mà
- Màu sắc hiện đại và chuyên nghiệp
- Typography đẹp mắt với font Inter

## Cấu trúc dự án

```
src/
├── main/
│   ├── java/
│   │   └── org/example/ecommerceproject/
│   │       ├── controller/
│   │       │   └── HomeController.java
│   │       ├── dao/
│   │       │   └── DAO.java
│   │       ├── entity/
│   │       │   └── Product.java
│   │       └── context/
│   │           └── DBConnection.java
│   ├── resources/
│   │   └── META-INF/
│   │       └── persistence.xml
│   └── webapp/
│       ├── WEB-INF/
│       │   ├── assets/
│       │   │   ├── css/
│       │   │   │   └── style.css
│       │   │   └── js/
│       │   │       └── script.js
│       │   └── web.xml
│       ├── home.jsp
│       ├── product-detail.jsp
│       └── index.jsp
```

## Công nghệ sử dụng

### Backend
- **Java Servlet**: Xử lý request/response
- **JSP**: Template engine cho giao diện
- **JPA/Hibernate**: ORM cho database
- **Maven**: Quản lý dependencies

### Frontend
- **HTML5**: Cấu trúc trang web
- **CSS3**: Styling với Flexbox và Grid
- **JavaScript (ES6+)**: Tương tác người dùng
- **Font Awesome**: Icons
- **Google Fonts**: Typography

## Hướng dẫn chạy dự án

### Yêu cầu hệ thống
- Java 11 hoặc cao hơn
- Maven 3.6+
- Tomcat 9.0+
- MySQL 8.0+

### Cài đặt và chạy

1. **Clone repository**
```bash
git clone <repository-url>
cd EcommerceProject
```

2. **Cấu hình database**
- Tạo database MySQL
- Cập nhật thông tin kết nối trong `DBConnection.java`
- Cập nhật `persistence.xml` với thông tin database

3. **Build project**
```bash
mvn clean compile
```

4. **Deploy lên Tomcat**
- Copy file WAR vào thư mục `webapps` của Tomcat
- Hoặc sử dụng Maven Tomcat plugin:
```bash
mvn tomcat7:deploy
```

5. **Truy cập ứng dụng**
- Mở trình duyệt và truy cập: `http://localhost:8080/EcommerceProject`

## Tính năng JavaScript

### Giỏ hàng
- Thêm/xóa sản phẩm
- Cập nhật số lượng
- Lưu trữ local storage
- Tính tổng tiền

### Tìm kiếm và lọc
- Tìm kiếm real-time
- Lọc theo thương hiệu
- Lọc theo khoảng giá
- Animation khi hiển thị kết quả

### UI/UX
- Smooth scrolling
- Loading animations
- Notification system
- Responsive design

## Customization

### Thay đổi màu sắc
Chỉnh sửa CSS variables trong `style.css`:
```css
:root {
    --primary-color: #2563eb;
    --secondary-color: #64748b;
    --accent-color: #fbbf24;
}
```

### Thêm sản phẩm mới
1. Thêm dữ liệu vào database
2. Cập nhật `DAO.java` nếu cần
3. Sản phẩm sẽ tự động hiển thị trên trang chủ

### Tùy chỉnh layout
- Chỉnh sửa `home.jsp` cho trang chủ
- Chỉnh sửa `product-detail.jsp` cho chi tiết sản phẩm
- Cập nhật `style.css` cho styling

## Browser Support
- Chrome 80+
- Firefox 75+
- Safari 13+
- Edge 80+

## License
MIT License

## Đóng góp
Mọi đóng góp đều được chào đón! Vui lòng tạo issue hoặc pull request.

## Liên hệ
- Email: info@techstore.com
- Website: https://techstore.com
- Phone: 1900 1234


