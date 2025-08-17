package com.ofda.daoimplementation;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.*; 
import com.ofda.dao.UserDAO;
import com.ofda.model.User;
import com.ofda.utility.DBConnection;
public class UserDAOImp1 implements UserDAO{

	private static final String insert_query="insert into user(name,user_Name,password,email,phone,address,role) values(?,?,?,?,?,?,?)";
	private static final String get_user_query="select * from user where user_Id=?";
	private static final String update_user_query="update user set name=? password=? phone=? address=? role=?  where user_Id=?"; 
	private static final String delete_user_query="delete from user where user_Id=?"; 
	private static final String get_all_user_query="select * from user";
	private static final String update_last_login_date= "UPDATE user SET last_Login_Date = NOW() WHERE email = ? and password = ?";
	private static final String validate_user_query = "SELECT * FROM user WHERE email=? AND password=?";

	@Override
	public void addUser(User user){ 
		// TODO Auto-generated method stub
	    int res=0;
	    try(
	        Connection con=DBConnection.getConnection();
			PreparedStatement pstmt=con.prepareStatement(insert_query);
	    ){
	    	
			pstmt.setString(1,user.getName());
			pstmt.setString(2,user.getUser_name());
			pstmt.setString(3,user.getPassword() );
			pstmt.setString(4,user.getEmail() );
			pstmt.setString(5,user.getPhone() ); 
			pstmt.setString(6,user.getAddress());
			pstmt.setString(7,user.getRole() );
			res=pstmt.executeUpdate();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	    
		
	} 
	@Override
	public User getUser(int user_Id) {
		// TODO Auto-generated method stub
		User user=null;
		try(
		Connection con=DBConnection.getConnection();
		PreparedStatement pstmt=con.prepareStatement(get_user_query);)
		{
			pstmt.setInt(1,user_Id);
			ResultSet res=pstmt.executeQuery();
			user=extractUser(res);
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block 
			e.printStackTrace();
		}
		return user;
	}

	@Override
	public void updateUser(User user) {
		// TODO Auto-generated method stub
	 
		try(
		Connection con=DBConnection.getConnection();
	    PreparedStatement pstmt=con.prepareStatement(update_user_query);)
		{
			
			 pstmt.setString(1,user.getName());
			    pstmt.setString(2,user.getPassword());
			    pstmt.setString(3,user.getPhone());
			    pstmt.setString(4,user.getAddress());
			    pstmt.setString(5,user.getRole());
			    pstmt.setInt(6, user.getUserId());
			    pstmt.executeUpdate();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	   
	    
	}

	@Override
	public void deleteUser(int user_Id) {
		// TODO Auto-generated method stub
		 
		try(
		Connection con=DBConnection.getConnection();
	    PreparedStatement pstmt=con.prepareStatement(delete_user_query);)
		{
			 pstmt.setInt(1,user_Id);
			    pstmt.executeUpdate();

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	@Override
	public List<User> getAllUsers() {
		// TODO Auto-generated method stub
		List<User> userlist=new ArrayList<User>();

		try(
		Connection con=DBConnection.getConnection();
		Statement stmt=con.createStatement();)
		{
			ResultSet res=stmt.executeQuery(get_all_user_query);
			while(res.next())
			{
			 User user=extractUser(res);
			 userlist.add(user);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return userlist;
		
	}

	public User extractUser (ResultSet res) throws SQLException
	{
		int userId=res.getInt("user_Id");
		String name=res.getString("name");
		String username=res.getString("user_Name"); 
		String password=res.getString("password");
		String email=res.getString("email");
		String phone=res.getString("phone");
		String address=res.getString("address");
		String role=res.getString("role");
		Timestamp create_Date= res.getTimestamp("create_Date");
		Timestamp last_Login_Date= res.getTimestamp("last_Login_Date");

		User user=new User(userId,name,username,password,email,phone,address,role,create_Date,last_Login_Date);
        return user;
	}
	@Override
	public User validateUser(String email, String password) 
	{
	    User user = null;
	    try (
	        Connection con = DBConnection.getConnection();
	        PreparedStatement pstmt = con.prepareStatement(validate_user_query);
	    ) {
	        pstmt.setString(1, email);
	        pstmt.setString(2, password);
	        ResultSet res = pstmt.executeQuery();
	        if (res.next()) {
	            user = extractUser(res);
	        }
	    } 
	    catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return user;
	}
	@Override
	public void updateLastLogin(String email,String password)
	{
	        try 
	        {
	        	Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(update_last_login_date);
	            ps.setString(1, email);
	            ps.setString(2, password);
	            ps.executeUpdate();
	            con.close();
	        } 
	        catch (Exception e) 
	        {
	            e.printStackTrace();
	        }
	}
}

