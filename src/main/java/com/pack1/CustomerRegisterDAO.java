package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class CustomerRegisterDAO {
	public int insert_NewUserRecord(CustomerBean cb)
	{
		int rowCount=0;
		try
		{
			Connection con=DBConnect.connect();
			PreparedStatement pstm=con.prepareStatement("insert into customer values(?,?,?,?,?,?,?)");
			pstm.setString(1, cb.getC_uname());
			pstm.setString(2, cb.getC_pword());
			pstm.setString(3, cb.getC_fname());
			pstm.setString(4, cb.getC_lname());
			pstm.setString(5, cb.getC_addr());
			pstm.setString(6, cb.getC_mid());
			pstm.setString(7, cb.getC_phno());
			
			rowCount=pstm.executeUpdate();
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return rowCount;
	}
}
