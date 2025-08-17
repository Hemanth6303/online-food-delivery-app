package com.ofda.daoimplementation;

import java.sql.Connection;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.ofda.dao.OrdersDAO;
import com.ofda.model.Orders;
import com.ofda.utility.DBConnection;

public class OrdersDAOImp1 implements OrdersDAO{

	private static final String insert_query= "INSERT INTO orders (user_Id, restaurant_Id,total_Amount, status, payment_Mode,address) VALUES ( ?, ?, ?, ?, ?,?)";
	private static final String get_order_query= "SELECT * FROM orders WHERE order_Id = ?";
	private static final String update_order_query= "UPDATE orders SET user_Id=?, restaurant_Id=?,total_Amount=?, status=?, payment_Mode=?,address=? WHERE order_Id=?";
	private static final String delete_order_query= "DELETE FROM orders WHERE order_Id = ?";
	private static final String get_all_orders= "SELECT * FROM orders";
	@Override
	public int addOrder(Orders order) {
		// TODO Auto-generated method stub
		int generatedId = -1;
        try (
        	 Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(insert_query,Statement.RETURN_GENERATED_KEYS)) {	
            ps.setInt(1, order.getUser_Id());
            ps.setInt(2, order.getRestaurant_Id());
            ps.setDouble(3, order.getTotal_Amount());
            ps.setString(4, order.getStatus());
            ps.setString(5, order.getPayment_Mode());
            ps.setString(6,order.getAddress());
            int rowsInserted=ps.executeUpdate();
            if(rowsInserted>0)
            {
            	ResultSet rs=ps.getGeneratedKeys();
            	if(rs.next())
            	{
            		generatedId = rs.getInt(1);
            	}
            	System.out.println("Order added successfully!");
            }

        } 
        catch (Exception e) {
            e.printStackTrace();
        }
        return generatedId;
		
	}

	@Override
	public Orders getOrder(int order_Id) {
		// TODO Auto-generated method stub
		
        Orders order = null;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(get_order_query)) {
            ps.setInt(1, order_Id);
            ResultSet res = ps.executeQuery();
            if(res.next())
            {
               order = extractOrder(res);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return order;
	}

	@Override
	public void updateOrder(Orders order) {
		// TODO Auto-generated method stub

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(update_order_query)) {
            ps.setInt(1, order.getUser_Id());
            ps.setInt(2, order.getRestaurant_Id());
            ps.setDouble(3, order.getTotal_Amount());
            ps.setString(4, order.getStatus());
            ps.setString(5, order.getPayment_Mode());
            ps.setString(6, order.getAddress());
            ps.setInt(7, order.getUser_Id());
            ps.executeUpdate();
            System.out.println("Order updated successfully!");

        } 
        catch (Exception e) {
            e.printStackTrace();
        }
		
	}

	@Override
	public void deleteOrder(int order_Id) {
		// TODO Auto-generated method stub

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(delete_order_query)) {

            ps.setInt(1, order_Id);
            ps.executeUpdate();
            System.out.println("Order deleted successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
		
		
	}

	@Override
	public List<Orders> getAllOrders() {
		// TODO Auto-generated method stub
		  List<Orders> orderList = new ArrayList<>();
	        try (Connection con = DBConnection.getConnection();
	             PreparedStatement ps = con.prepareStatement(get_all_orders);
	             ResultSet res = ps.executeQuery()) {
	            while (res.next()) {
	                Orders order = extractOrder(res);
	                orderList.add(order);
	            }
	        } 
	        catch (Exception e) {
	            e.printStackTrace();
	        }

	        return orderList;
	}
	private Orders extractOrder(ResultSet res) throws SQLException {
		int order_Id=res.getInt("order_Id");
		int user_Id=res.getInt("user_Id");
		int restaurant_Id=res.getInt("restaurant_Id");
		Timestamp order_Date=res.getTimestamp("order_Date");
		double total_Amount=res.getDouble("total_Amount");
		String status=res.getString("status");
		String payment_Mode=res.getString("payment_Mode");
		String address=res.getString("address");
		Orders o=new Orders(order_Id,user_Id,restaurant_Id,order_Date,total_Amount,status,payment_Mode,address);
		return o;
        
    }

	

}
