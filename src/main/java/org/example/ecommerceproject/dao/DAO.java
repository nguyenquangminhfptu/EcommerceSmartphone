package org.example.ecommerceproject.dao;

import org.example.ecommerceproject.context.DBConnection;
import org.example.ecommerceproject.entity.Category;
import org.example.ecommerceproject.entity.Product;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class DAO {
    Connection conn = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    public List<Product>  getProducts() {
        List<Product> products = new ArrayList<>();
        String query = "SELECT * FROM product";
        try{
            conn= new DBConnection().getConnection();//mở kết nối với sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while(rs.next()){
                products.add(new Product(rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6)));
            }
        }catch(Exception e){
            e.printStackTrace();
            // Nếu không kết nối được database, trả về dữ liệu mẫu
            System.out.println("Không thể kết nối database, sử dụng dữ liệu mẫu...");
            //return getSampleProducts();
        }
        return products;
    }
    
    // Dữ liệu mẫu để test khi không có database
    private List<Product> getSampleProducts() {
        List<Product> products = new ArrayList<>();
        products.add(new Product(1, "iPhone", "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80", 25000000, "iPhone 15 Pro Max", "Điện thoại iPhone 15 Pro Max với chip A17 Pro mạnh mẽ, camera 48MP chuyên nghiệp"));
        products.add(new Product(2, "Samsung", "https://images.unsplash.com/photo-1592750475338-74b7b21085ab?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80", 18000000, "Samsung Galaxy S23 Ultra", "Samsung Galaxy S23 Ultra với camera 200MP, S Pen và hiệu năng vượt trội"));
        products.add(new Product(3, "Xiaomi", "https://images.unsplash.com/photo-1510557880182-3d4d3cba35a5?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80", 15000000, "Xiaomi 13 Pro", "Xiaomi 13 Pro với camera Leica chuyên nghiệp và chip Snapdragon 8 Gen 2"));
        products.add(new Product(4, "OPPO", "https://images.unsplash.com/photo-1592750475338-74b7b21085ab?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80", 12000000, "OPPO Find X5 Pro", "OPPO Find X5 Pro với camera Hasselblad và sạc nhanh 80W"));
        products.add(new Product(5, "Vivo", "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80", 10000000, "Vivo X90 Pro", "Vivo X90 Pro với camera ZEISS và chip MediaTek Dimensity 9200"));
        products.add(new Product(6, "iPhone", "https://images.unsplash.com/photo-1510557880182-3d4d3cba35a5?ixlib=rb-4.0.3&auto=format&fit=crop&w=500&q=80", 20000000, "iPhone 14 Pro", "iPhone 14 Pro với Dynamic Island và camera 48MP ProRAW"));
        return products;
    }

    public List<Category>  getCategories() {
        List<Category> categories = new ArrayList<>();
        String query = "select * from Category ";
        try{
            conn= new DBConnection().getConnection();//mở kết nối với sql
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            while(rs.next()){
                categories.add(new Category(rs.getInt(1),
                        rs.getString(2)));
            }
        }catch(Exception e){
            e.printStackTrace();
            // Nếu không kết nối được database, trả về dữ liệu mẫu
            System.out.println("Không thể kết nối database, sử dụng dữ liệu mẫu...");
            //return getSampleCategories();
        }
        return categories;
    }

    // Dữ liệu mẫu Category để test khi không có database
    private List<Category> getSampleCategories() {
        List<Category> categories = new ArrayList<>();
        categories.add(new Category(1, "iPhone"));
        categories.add(new Category(2, "Samsung"));
        categories.add(new Category(3, "Xiaomi"));
        categories.add(new Category(4, "OPPO"));
        categories.add(new Category(5, "Vivo"));
        return categories;
    }

    public Product getLastProduct() {
        Product product = null;
        String query = "SELECT TOP 1 * FROM product ORDER BY id DESC"; // thống nhất tên bảng
        try {
            conn = new DBConnection().getConnection();
            ps = conn.prepareStatement(query);
            rs = ps.executeQuery();
            if (rs.next()) {
                product = new Product(
                        rs.getInt(1),
                        rs.getString(2),
                        rs.getString(3),
                        rs.getDouble(4),
                        rs.getString(5),
                        rs.getString(6)
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        // Fallback: nếu không lấy được từ DB, dùng sản phẩm mẫu cuối cùng
        if (product == null) {
            List<Product> samples = getSampleProducts();
            if (!samples.isEmpty()) {
                product = samples.get(samples.size() - 1);
            }
        }
        return product;
    }



    public static void main(String[] args) {
        DAO dao = new DAO();
        List<Product> products = dao.getProducts();
        for(Product p : products){
            System.out.println(p);
        }
        List<Category> categories = dao.getCategories();
        for(Category c : categories){
            System.out.println(c);
        }
        System.out.println("Latest product");
        System.out.println(dao.getLastProduct());
    }

}
