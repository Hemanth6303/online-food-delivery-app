package com.ofda.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import com.ofda.dao.RestaurantDAO;
import com.ofda.model.Restaurant;
import com.ofda.model.User;
import com.ofda.utility.DBConnection;

public class RestaurantDAOImp1 implements RestaurantDAO{
    
	private final static String insert_query = "INSERT INTO restaurant(name,address,phone,rating,cusine_Type,is_Active,user_Id,image_Path) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
	private final static String get_restaurant_query= "SELECT * FROM restaurant WHERE restaurant_Id = ?";
	private final static String update_restaurant_query="UPDATE restaurant SET name=?, address=?, phone=?, rating=?, cusine_Type=?, is_Active=?,user_Id=?, image_Path=? WHERE restaurant_Id=?";
	private final static String delete_restaurant_query="DELETE FROM restaurant WHERE restaurant_Id = ?";
	private final static String get_all_restaurant_query="select * from restaurant";
	private final static String get_active_restaurant_query= "SELECT * FROM restaurant WHERE  is_Active=TRUE order by name";

	
	@Override
	public void addRestaurant(Restaurant restaurant) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(insert_query)) {
            ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getAddress());
            ps.setString(3, restaurant.getPhone());
            ps.setInt(4, restaurant.getRating());
            ps.setString(5, restaurant.getCusine_Type());
            ps.setBoolean(6, Boolean.parseBoolean(restaurant.getIs_Active()));
            ps.setInt(7, restaurant.getuser_Id());
            ps.setString(8, restaurant.getImage_Path());
            ps.executeUpdate();
            System.out.println("Restaurant added successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }


	@Override
	
	public Restaurant getRestaurant(int restaurant_Id) {
        Restaurant restaurant = null;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(get_restaurant_query)) {

            ps.setInt(1, restaurant_Id);
            ResultSet res = ps.executeQuery();
            restaurant=extractRestaurant(res);

        } catch (Exception e) {
            e.printStackTrace();
        }

        return restaurant;
    }


	@Override
	public void updateRestaurant(Restaurant restaurant) {
		// TODO Auto-generated method stub
		try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(update_restaurant_query)) {
			ps.setString(1, restaurant.getName());
            ps.setString(2, restaurant.getAddress());
            ps.setString(3, restaurant.getPhone());
            ps.setInt(4, restaurant.getRating());
            ps.setString(5, restaurant.getCusine_Type());
            ps.setBoolean(6, Boolean.parseBoolean(restaurant.getIs_Active()));
            ps.setInt(7, restaurant.getuser_Id());
            ps.setString(8, restaurant.getImage_Path());
            ps.setInt(9,restaurant.getRestaurant_Id());
            ps.executeUpdate();
            System.out.println("Restaurant updated successfully!");

	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	}

	@Override
	public void deleteRestaurant(int restaurant_Id) {
		// TODO Auto-generated method stub
		try(
		Connection con=DBConnection.getConnection();
		PreparedStatement pstmt=con.prepareStatement(delete_restaurant_query);
		)
				{
					 pstmt.setInt(1,restaurant_Id);
					    pstmt.executeUpdate();

				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
	}

	@Override
	public List<Restaurant> getAllRestaurants() {
		// TODO Auto-generated method stub
		List<Restaurant> restaurantlist=new ArrayList<Restaurant>();
		try(
				Connection con=DBConnection.getConnection();
				Statement stmt=con.createStatement();)
				{
					ResultSet res=stmt.executeQuery(get_all_restaurant_query);
					while(res.next())
					{
					 Restaurant restaurant=extractRestaurant(res);
					 restaurantlist.add(restaurant);
					}
				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
		return restaurantlist;
	}
	public Restaurant extractRestaurant (ResultSet res) throws SQLException
	{
		int restaurant_Id=res.getInt("restaurant_Id");
        String name=res.getString("name");
        String address=res.getString("address");
        String phone=res.getString("phone");
        int rating=res.getInt("rating");
        String cusine_Type=res.getString("cusine_Type");
        String is_Active=Boolean.toString(res.getBoolean("is_Active"));
        int user_Id=res.getInt("user_Id");
        String image_Path=res.getString("image_Path");
        Restaurant r=new Restaurant(restaurant_Id,name,address,phone,rating,cusine_Type,is_Active,user_Id,image_Path);
        return r;
	}


	@Override
	public List<Restaurant> getActiveRestaurants() {
		// TODO Auto-generated method stub
		List<Restaurant> restaurantlist=new ArrayList<Restaurant>();
		try(
				Connection con=DBConnection.getConnection();
				Statement stmt=con.createStatement();)
				{
					ResultSet res=stmt.executeQuery(get_active_restaurant_query);
					while(res.next())
					{
					 Restaurant restaurant=extractRestaurant(res);
					 restaurantlist.add(restaurant);
					}
				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
		return restaurantlist;
	}


	private final static String search_restaurant_query = "SELECT * FROM restaurant WHERE  is_Active=TRUE AND (LOWER(name) LIKE ? OR LOWER(cusine_Type) LIKE ?) order by name";
	@Override
	public List<Restaurant> searchRestaurants(String search) {
		// TODO Auto-generated method stub
		List<Restaurant> search_Restaurant = new ArrayList<>();

	    try (
				Connection con=DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(search_restaurant_query)) {

	        //String searchPattern = "%" + search+ "%";
	        ps.setString(1,"%" + search.toLowerCase() + "%");
	        ps.setString(2,"%" + search.toLowerCase() + "%");

	        ResultSet rs = ps.executeQuery();
	        while (rs.next()) {
	            Restaurant r= extractRestaurant(rs);
	            search_Restaurant.add(r);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return search_Restaurant;
	}

}
