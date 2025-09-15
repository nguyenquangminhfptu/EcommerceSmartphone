Create DATABASE ecommerceProject
go

CREATE TABLE Category (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(100) NOT NULL
);

CREATE TABLE Product (
    id INT IDENTITY(1,1) PRIMARY KEY,
    name NVARCHAR(255) NOT NULL,
    image NVARCHAR(500),
    price DECIMAL(18,2) NOT NULL,
    title NVARCHAR(255),
    description NVARCHAR(MAX),
    cateID INT,
    sell_ID INT,
    CONSTRAINT FK_Product_Category FOREIGN KEY (cateID) REFERENCES Category(id)
);





INSERT INTO Category (name) VALUES
(N'iPhone'),
(N'Samsung'),
(N'Xiaomi'),
(N'OPPO'),
(N'Vivo');

INSERT INTO Product (name, image, price, title, description, cateID, sell_ID)
VALUES
(N'iPhone 15 Pro Max', 
 'https://512pixels.net/wp-content/uploads/2023/12/iphone-15-pro-max-natural.jpg',
 22990000,
 N'Apple iPhone 15 Pro Max 256GB',
 N'iPhone 15 Pro Max với chip A18 Pro, thiết kế titan siêu nhẹ, camera tele 5x độc quyền.',
 1, 1),

(N'iPhone 16 Pro Max', 
 'https://512pixels.net/downloads/files/iphone-13-pro.jpg',
 25990000,
 N'Apple iPhone 16 Pro Max 256GB',
 N'iPhone 16 Pro Max với chip A18 Pro, thiết kế titan siêu nhẹ, camera tele 5x độc quyền.',
 1, 1),

 (N'Samsung Galaxy S24 Ultra',
 'https://product.hstatic.net/200000409445/product/3_95c54066ba184e7b971052f3ad2b5bc6_master.jpg',
 28990000,
 N'Samsung Galaxy S24 Ultra 12GB/256GB',
 N'Galaxy S24 Ultra với Snapdragon 8 Gen 3, màn hình Dynamic AMOLED 2X, hỗ trợ S Pen.',
 2, 2),

(N'Xiaomi 14',
 'https://viostore.vn/wp-content/uploads/2023/10/1-6.png',
 18990000,
 N'Xiaomi 14 12GB/512GB',
 N'Xiaomi 14 trang bị Snapdragon 8 Gen 3, camera Leica, sạc nhanh 90W.',
 3, 3),

(N'OPPO Find X7 Ultra',
 'https://cdn2.cellphones.com.vn/x/media/catalog/product/e/d/eda006276802c_1_1.jpg',
 23990000,
 N'OPPO Find X7 Ultra 16GB/512GB',
 N'Find X7 Ultra với camera Hasselblad, màn hình AMOLED 120Hz, pin 5000mAh sạc nhanh 100W.',
 4, 4);

 select top 1 * from Product
 order by id desc