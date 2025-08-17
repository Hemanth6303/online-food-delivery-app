package com.ofda.utility;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
	private final static String URL="jdbc:mysql://localhost:3306/onlinefood";
	private final static String USERNAME="root";
	private final static String PASSWORD="root";
	public final static Connection getConnection()
	{
		Connection con=null;
	   try { 
		Class.forName("com.mysql.cj.jdbc.Driver");
		con=DriverManager.getConnection(URL,USERNAME,PASSWORD);
		
	} catch (ClassNotFoundException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	} catch (SQLException e) {
		// TODO Auto-generated catch block
		e.printStackTrace();
	}
	   return con;
	}
}
