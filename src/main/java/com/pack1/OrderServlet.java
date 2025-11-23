//package com.pack1;
//
//import java.io.IOException;
//import java.util.ArrayList;
//
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.HttpServlet;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.http.HttpServletResponse;
//import javax.servlet.http.HttpSession;
//
//@WebServlet("/order")
//public class OrderServlet extends HttpServlet {
//
//    protected void doPost(HttpServletRequest req, HttpServletResponse res)
//            throws ServletException, IOException {
//
//        HttpSession session = req.getSession(false);
//        if (session == null) {
//            req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
//            return;
//        }
//
//        String pcode = req.getParameter("pcode");
//        String qty = req.getParameter("qty");
//
//        ProductBean selected = null;
//        for (ProductBean pb : (ArrayList<ProductBean>) session.getAttribute("ProductList")) {
//            if (pb.getP_code().equals(pcode)) {
//                selected = pb;
//                break;
//            }
//        }
//
//        double price = Double.parseDouble(selected.getP_price());
//        double total = price * Integer.parseInt(qty);
//
//        OrderBean ob = new OrderBean();
//        ob.setPcode(pcode);
//        ob.setPqty(qty);
//        ob.setTotal(total);
//
//        int row = new OrderDAO().placeOrder(ob);
//        if (row > 0) {
//            req.setAttribute("total", total);
//            req.setAttribute("pname", selected.getP_name());
//            req.getRequestDispatcher("OrderSuccess.jsp").forward(req, res);
//        } 
//        else {
//            throw new RuntimeException("Order Failed!");
//        }
//    }
//}

//
//package com.pack1;
//
//import java.io.IOException;
//import java.util.ArrayList;
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//
//@WebServlet("/order")
//public class OrderServlet extends HttpServlet {
//
//    protected void doPost(HttpServletRequest req, HttpServletResponse res)
//            throws ServletException, IOException {
//
//        HttpSession session = req.getSession(false);
//        if (session == null) {
//            req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
//            return;
//        }
//
//        String pcode = req.getParameter("pcode");
//        int qty = Integer.parseInt(req.getParameter("qty"));
//
//        ArrayList<ProductBean> list =
//                (ArrayList<ProductBean>) session.getAttribute("ProductList");
//
//        ProductBean selected = null;
//
//        for (ProductBean pb : list) {
//            if (pb.getP_code().equals(pcode)) {
//                selected = pb;
//                break;
//            }
//        }
//
//        if (selected == null) {
//            req.setAttribute("msg", "Product Not Found!");
//            req.getRequestDispatcher("OrderFail.jsp").forward(req, res);
//            return;
//        }
//
//        int availableQty = Integer.parseInt(selected.getP_qty());
//
//        // stock check
//        if (qty > availableQty) {
//            req.setAttribute("msg", "Only " + availableQty + " items available!");
//            req.getRequestDispatcher("OrderFail.jsp").forward(req, res);
//            return;
//        }
//
//        double price = Double.parseDouble(selected.getP_price());
//        double total = price * qty;
//
//        // Create order bean
//        OrderBean ob = new OrderBean();
//        ob.setPcode(pcode);
//        ob.setPqty(String.valueOf(qty));
//        ob.setTotal(total);
//
//        int row = new OrderDAO().placeOrder(ob);
//
//        if (row > 0) {
//            // reduce stock
//            new ProductStockDAO().reduceStock(pcode, qty);
//
//            req.setAttribute("total", total);
//            req.setAttribute("pname", selected.getP_name());
//            req.getRequestDispatcher("OrderSuccess.jsp").forward(req, res);
//        } else {
//            req.setAttribute("msg", "Order Failed!");
//            req.getRequestDispatcher("OrderFail.jsp").forward(req, res);
//        }
//    }
//}
//


//package com.pack1;

//import java.io.IOException;
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.*;
//
//@WebServlet("/order")
//public class OrderServlet extends HttpServlet {
//
//    protected void doPost(HttpServletRequest req, HttpServletResponse res)
//            throws ServletException, IOException {
//
//        HttpSession session = req.getSession(false);
//        if (session == null || session.getAttribute("cbean") == null) {
//            req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
//            return;
//        }
//
//        String pcode = req.getParameter("pcode");
//        String qtyStr = req.getParameter("qty");
//
//        if (pcode == null || qtyStr == null) {
//            throw new RuntimeException("Invalid Request Parameters!");
//        }
//
//        // Get product from DB instead of session
//        ProductBean selected = new ViewProductDAO().getAllProduct(pcode);
//
//        if (selected == null) {
//            throw new RuntimeException("Product Not Found in DB!");
//        }
//
//        double price = Double.parseDouble(selected.getP_price());
//        int qty = Integer.parseInt(qtyStr);
//        double total = price * qty;
//
//        // Prepare Order bean
//        OrderBean ob = new OrderBean();
//        ob.setPcode(pcode);
//        ob.setPqty(qtyStr);
//        ob.setTotal(total);
//
//        // Insert into order table
//        int row = new OrderDAO().placeOrder(ob);
//
//        if (row > 0) {
//            req.setAttribute("total", total);
//            req.setAttribute("pname", selected.getP_name());
//            req.getRequestDispatcher("OrderSuccess.jsp").forward(req, res);
//        } else {
//            throw new RuntimeException("Order Failed!");
//        }
//    }
//}

