package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class AdminLoginDAO 
{
	public AdminBean checkAdminLogin(String aname,String apwd)
	{
		AdminBean abean=null;
		try
		{
			Connection con=DBConnect.connect();
			PreparedStatement pstm=con.prepareStatement("select * from admin where uname=? and pword=?");
			pstm.setString(1, aname);
			pstm.setString(2, apwd);
			
			ResultSet rs=pstm.executeQuery();
			
			while(rs.next())
			{
				abean=new AdminBean();
				abean.setA_uname(rs.getString(1));
				abean.setA_pwd(rs.getString(2));
				abean.setA_fname(rs.getString(3));
				abean.setA_lname(rs.getString(4));
				abean.setA_addr(rs.getString(5));
				abean.setA_mail(rs.getString(6));
				abean.setA_phn(rs.getString(7));
			}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return abean;
	}
}
