package org.example.ecommerceproject.controller;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.example.ecommerceproject.dao.DAO;
import org.example.ecommerceproject.entity.Category;
import org.example.ecommerceproject.entity.Product;

import java.io.IOException;
import java.util.List;

@WebServlet("/home")
public class HomeController extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private DAO dao = new DAO();
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            System.out.println("HomeController: Processing GET request...");
            
            //get data from dao
            List<Product> products = dao.getProducts();
            List<Category> categories = dao.getCategories();
            Product product = dao.getLastProduct();
            System.out.println("productLast from DAO/fallback = " + product);

            System.out.println("HomeController: Retrieved " + products.size() + " products");

            //set data to jsp
            req.setAttribute("products", products);
            req.setAttribute("categories", categories);
            req.setAttribute("productLast", product);
            RequestDispatcher rd = req.getRequestDispatcher("/home.jsp");
            rd.forward(req, resp);
            
            System.out.println("HomeController: Forwarded to home.jsp");
        } catch (Exception e) {
            System.err.println("HomeController Error: " + e.getMessage());
            e.printStackTrace();
            //req.setAttribute("error", "Không thể tải dữ liệu sản phẩm: " + e.getMessage());
            //RequestDispatcher rd = req.getRequestDispatcher("/error.jsp");
            //rd.forward(req, resp);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }


}

