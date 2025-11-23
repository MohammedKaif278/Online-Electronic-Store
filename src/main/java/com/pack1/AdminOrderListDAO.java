package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

public class AdminOrderListDAO {

    public ArrayList<OrderDetailsBean> getAllOrders() {

        ArrayList<OrderDetailsBean> list = new ArrayList<>();

        try {
            Connection con = DBConnect.connect();

            PreparedStatement ps = con.prepareStatement(
                "SELECT o.pcode, o.pqty, o.total, o.order_date, " +
                "c.fname, c.lname, c.addr, c.mid, c.phno " +
                "FROM orders o JOIN customer c ON o.uname = c.uname " +
                "ORDER BY o.order_date DESC"
            );

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                OrderDetailsBean ob = new OrderDetailsBean();

                ob.setPcode(rs.getString("pcode"));
                ob.setPqty(rs.getString("pqty"));
                ob.setTotal(rs.getDouble("total"));
                ob.setOrderDate(rs.getTimestamp("order_date"));
                ob.setFname(rs.getString("fname"));
                ob.setLname(rs.getString("lname"));
                ob.setAddr(rs.getString("addr"));
                ob.setMid(rs.getString("mid"));
                ob.setPhno(rs.getString("phno"));

                list.add(ob);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}
