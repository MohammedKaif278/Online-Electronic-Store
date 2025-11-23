package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CustomerLoginDAO 
{
	public CustomerBean checkCustomer(String cuname,String cpword)
	{
		CustomerBean cbean=null;
		try
		{
			Connection con=DBConnect.connect();
			PreparedStatement pstm=con.prepareStatement("select * from customer where uname=? and pword=?");
			pstm.setString(1, cuname);
			pstm.setString(2, cpword);
			
			ResultSet rs=pstm.executeQuery();
			
			while(rs.next())
			{
				cbean=new CustomerBean();
				cbean.setC_uname(rs.getString(1));
				cbean.setC_pword(rs.getString(2));
				cbean.setC_fname(rs.getString(3));
				cbean.setC_lname(rs.getString(4));
				cbean.setC_addr(rs.getString(5));
				cbean.setC_mid(rs.getString(6));
				cbean.setC_phno(rs.getString(7));
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return cbean;
	}
}
