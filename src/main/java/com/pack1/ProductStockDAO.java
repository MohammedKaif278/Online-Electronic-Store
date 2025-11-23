



package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class ProductStockDAO {

    public int reduceStock(String pcode, int qty) {

        int rows = 0;

        try {
            Connection con = DBConnect.connect();

            PreparedStatement ps = con.prepareStatement(
                "UPDATE product SET pqty = TO_CHAR(TO_NUMBER(pqty) - ?) WHERE pcode = ?"
            );

            ps.setInt(1, qty);
            ps.setString(2, pcode);

            rows = ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rows;
    }
}
