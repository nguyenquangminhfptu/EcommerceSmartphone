package org.example.ecommerceproject.controller;

import org.example.ecommerceproject.dao.DAO;
import org.example.ecommerceproject.entity.Product;

public class TestLastP {
    public static void main(String[] args) {
        DAO dao = new DAO();
        Product product = dao.getLastProduct();
        System.out.println("DEBUG: productLast is null? " + (product == null));
        if (product != null) {
            System.out.println("DEBUG: productLast.name = " + product.getProductName());
        }
    }
}
