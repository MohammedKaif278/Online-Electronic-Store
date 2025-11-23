



package com.pack1;

import java.sql.*;
import java.util.ArrayList;

public class ViewProductDAO {

    // for view1 / view2 product list
    public ArrayList<ProductBean> viewProducts() {
        ArrayList<ProductBean> al = new ArrayList<>();

        try {
            Connection con = DBConnect.connect();
            PreparedStatement ps = con.prepareStatement("SELECT * FROM product");
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                ProductBean pb = new ProductBean();
                pb.setP_code(rs.getString(1));
                pb.setP_name(rs.getString(2));
                pb.setP_company(rs.getString(3));
                pb.setP_price(rs.getString(4));
                pb.setP_qty(rs.getString(5));
                al.add(pb);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return al;
    }

    // ⭐ SINGLE PRODUCT FETCH (required for Buy page)
    public ProductBean getAllProduct(String pcode) {
        ProductBean pb = null;

        try {
            Connection con = DBConnect.connect();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM product WHERE pcode=?"
            );
            ps.setString(1, pcode);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                pb = new ProductBean();
                pb.setP_code(rs.getString(1));
                pb.setP_name(rs.getString(2));
                pb.setP_company(rs.getString(3));
                pb.setP_price(rs.getString(4));
                pb.setP_qty(rs.getString(5));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return pb;
    }
}


