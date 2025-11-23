package com.pack1;

import java.io.IOException;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/viewOrders")
public class AdminOrderListServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null) {
            req.getRequestDispatcher("AdminLogin.html").forward(req, res);
            return;
        }

        ArrayList<OrderDetailsBean> list = new AdminOrderListDAO().getAllOrders();

        req.setAttribute("OrderList", list);
        req.getRequestDispatcher("AdminOrderList.jsp").forward(req, res);
    }
}
