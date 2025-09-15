package org.example.ecommerceproject.controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.example.ecommerceproject.dao.DAO;
import org.example.ecommerceproject.entity.Product;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.List;

@WebServlet("/test")
public class TestController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.setContentType("text/html; charset=UTF-8");
        PrintWriter out = resp.getWriter();
        
        try {
            out.println("<html><body>");
            out.println("<h1>Test Controller</h1>");
            
            DAO dao = new DAO();
            List<Product> products = dao.getProducts();
            
            out.println("<p>Products count: " + products.size() + "</p>");
            for (Product product : products) {
                out.println("<p>" + product.getTitle() + " - " + product.getPrice() + "</p>");
            }
            
            out.println("</body></html>");
        } catch (Exception e) {
            out.println("<p style='color: red;'>Error: " + e.getMessage() + "</p>");
            e.printStackTrace(out);
        }
    }
}
