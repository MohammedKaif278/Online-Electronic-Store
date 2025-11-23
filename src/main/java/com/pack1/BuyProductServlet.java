//
//
//
//package com.pack1;
//
//import java.io.IOException;
//
//import javax.servlet.ServletException;
//import javax.servlet.annotation.WebServlet;
//import javax.servlet.http.HttpServlet;
//import javax.servlet.http.HttpServletRequest;
//import javax.servlet.http.HttpServletResponse;
//
//@WebServlet("/buy")
//public class BuyProductServlet extends HttpServlet {
//
//    // STEP 1 → Show product details
//    protected void doGet(HttpServletRequest req, HttpServletResponse res)
//            throws ServletException, IOException {
//
//        String pcode = req.getParameter("pcode");
//
//        ProductBean pb = new ViewProductDAO().getAllProduct(pcode);
//
//        req.setAttribute("product", pb);
//        req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
//    }
//
//    // STEP 2 → Process order + reduce stock
//    protected void doPost(HttpServletRequest req, HttpServletResponse res)
//            throws ServletException, IOException {
//
//        String pcode = req.getParameter("pcode");
//        int qty = Integer.parseInt(req.getParameter("qty"));
//
//        ProductBean pb = new ViewProductDAO().getAllProduct(pcode);
//
//        int stock = Integer.parseInt(pb.getP_qty());
//
//        // 1️⃣ Check stock
//        if (qty > stock) {
//            req.setAttribute("msg", "Only " + stock + " items left!");
//            req.getRequestDispatcher("OrderFail.jsp").forward(req, res);
//            return;
//        }
//
//        // 2️⃣ Reduce stock
//        int updated = new ProductStockDAO().reduceStock(pcode, qty);
//        if (updated <= 0) {
//            req.setAttribute("msg", "Stock update failed!");
//            req.getRequestDispatcher("OrderFail.jsp").forward(req, res);
//            return;
//        }
//
//        // 3️⃣ Insert order
//        double total = qty * Double.parseDouble(pb.getP_price());
//
//        CustomerBean cb = (CustomerBean) session.getAttribute("cbean");
//
//        
//        OrderBean ob = new OrderBean();
//        ob.setPcode(pcode);
//        ob.setPqty(String.valueOf(qty));
//        ob.setTotal(total);
//        ob.setUname(cb.getUname());
//        
//        int inserted = new OrderDAO().placeOrder(ob);
//
//        if (inserted > 0) {
//            req.setAttribute("pname", pb.getP_name());
//            req.setAttribute("total", total);
//            req.getRequestDispatcher("OrderSuccess.jsp").forward(req, res);
//        } else {
//            req.setAttribute("msg", "Order failed!");
//            req.getRequestDispatcher("OrderFail.jsp").forward(req, res);
//        }
//    }
//}


package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/buy")
public class BuyProductServlet extends HttpServlet {

    // STEP 1 → Show product details
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String pcode = req.getParameter("pcode");

        // Correct method name
        ProductBean pb = new ViewProductDAO().getAllProduct(pcode);

        req.setAttribute("product", pb);
        req.getRequestDispatcher("BuyProduct.jsp").forward(req, res);
    }

    // STEP 2 → Process order + reduce stock
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null) {
            req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
            return;
        }

        CustomerBean cb = (CustomerBean) session.getAttribute("cbean");
        if (cb == null) {
            req.setAttribute("msg", "Session expired — login again!");
            req.getRequestDispatcher("CustomerLogin.html").forward(req, res);
            return;
        }

        String pcode = req.getParameter("pcode");
        int qty = Integer.parseInt(req.getParameter("qty"));

        ProductBean pb = new ViewProductDAO().getAllProduct(pcode);
        int stock = Integer.parseInt(pb.getP_qty());

        if (qty > stock) {
            req.setAttribute("msg", "Only " + stock + " items left!");
            req.getRequestDispatcher("OrderFail.jsp").forward(req, res);
            return;
        }

        new ProductStockDAO().reduceStock(pcode, qty);

        double total = qty * Double.parseDouble(pb.getP_price());

        OrderBean ob = new OrderBean();
        ob.setPcode(pcode);
        ob.setPqty(String.valueOf(qty));
        ob.setTotal(total);
        ob.setUname(cb.getC_uname()); // now safe

        int inserted = new OrderDAO().placeOrder(ob);

        if (inserted > 0) {
            req.setAttribute("pname", pb.getP_name());
            req.setAttribute("total", total);
            req.getRequestDispatcher("OrderSuccess.jsp").forward(req, res);
        } else {
            req.setAttribute("msg", "Order failed!");
            req.getRequestDispatcher("OrderFail.jsp").forward(req, res);
        }
    }
}