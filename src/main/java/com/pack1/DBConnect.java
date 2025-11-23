package com.pack1;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {
	
	public static Connection con=null;
	private DBConnect() {}
	static
	{
		try
		{
			Class.forName("oracle.jdbc.OracleDriver");
			con=DriverManager.getConnection(DBInfo.Dburl,DBInfo.DbUname,DBInfo.Dbpwd);
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
	}
	
	public static Connection connect()
	{
		return con;
	}
}
