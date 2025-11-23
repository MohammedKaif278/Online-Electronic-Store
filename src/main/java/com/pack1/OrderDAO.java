


package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class OrderDAO {

    public int placeOrder(OrderBean ob) {
        int count = 0;

        try {
            Connection con = DBConnect.connect();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO orders (pcode, pqty, total, uname, order_date) " +
                "VALUES (?, ?, ?,?, CURRENT_TIMESTAMP)"
            );

            ps.setString(1, ob.getPcode());         // VARCHAR2 OK
            ps.setString(2, ob.getPqty());          // VARCHAR2 OK
            ps.setDouble(3, ob.getTotal());         // NUMBER OK
            ps.setString(4, ob.getUname());
            
            count = ps.executeUpdate();

            con.commit();   // REQUIRED FOR ORACLE

        } catch (Exception e) {
            System.out.println("❌ ORDER INSERT ERROR:");
            e.printStackTrace();
        }

        return count;
    }
}
