package com.ofda.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.ofda.dao.MenuDAO;
import com.ofda.model.Menu;
import com.ofda.utility.DBConnection;

public class MenuDAOImp1 implements MenuDAO{

	private static final String insert_query = "INSERT INTO menu(restaurant_Id,item_Name,description,price,ratings,is_Available,image_Path) VALUES (?, ?, ?, ?, ?, ?, ?)";
	private static final String  get_menu_query= "SELECT * FROM menu WHERE menu_Id = ?";
	private static final String update_menu_query = "UPDATE menu SET restaurant_Id=?, item_Name=?, description=?, price=?, ratings=?, is_Available=?, image_Path=? WHERE menu_Id=?";
	private static final String delete_menu_query= "DELETE FROM menu WHERE menu_Id = ?";
	private static final String  get_all_menu_query= "SELECT * FROM menu";
	private static final String  get_specific_menu_query= "SELECT * FROM menu where restaurant_Id=?";
	@Override
	public void addMenu(Menu menu) {
		// TODO Auto-generated method stub
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(insert_query)) {
            ps.setInt(1, menu.getRestaurant_Id());
            ps.setString(2, menu.getItem_Name());
            ps.setString(3, menu.getDescription());
            ps.setInt(4, menu.getPrice());
            ps.setInt(5, menu.getRatings());
            ps.setString(6, menu.getIs_Available());
            ps.setString(7, menu.getImage_Path());

            ps.executeUpdate();
            System.out.println("Menu item added successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
		
	}

	@Override
	public Menu getMenu(int menu_Id) {
		// TODO Auto-generated method stub
	        Menu menu = null;
	        try (Connection con = DBConnection.getConnection();
	             PreparedStatement ps = con.prepareStatement(get_menu_query)) {

	            ps.setInt(1, menu_Id);
	            ResultSet res = ps.executeQuery();
	            if(res.next())
	            {
	               menu = extractMenu(res);
	            }
	         
	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return menu;
	
	}

	@Override
	public void updateMenu(Menu menu) {
		// TODO Auto-generated method stub

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(update_menu_query)) {

            ps.setInt(1, menu.getRestaurant_Id());
            ps.setString(2, menu.getItem_Name());
            ps.setString(3, menu.getDescription());
            ps.setInt(4, menu.getPrice());
            ps.setInt(5, menu.getRatings());
            ps.setString(6, menu.getIs_Available());
            ps.setString(7, menu.getImage_Path());
            ps.setInt(8, menu.getMenu_Id());

            ps.executeUpdate();
            System.out.println("Menu item updated successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
		
	}

	@Override
	public void deleteMenu(int menu_Id) {
		// TODO Auto-generated method stub

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(delete_menu_query)) {

            ps.setInt(1, menu_Id);
            ps.executeUpdate();
            System.out.println("Menu item deleted successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
		
	}
	
	

	@Override
	public List<Menu> getAllMenus() {
		// TODO Auto-generated method stub
		List<Menu> menus=new ArrayList<>();
		try (Connection con = DBConnection.getConnection();
	             PreparedStatement ps = con.prepareStatement(get_all_menu_query);
	             ResultSet res = ps.executeQuery()) {

	            while (res.next()) {
	                menus.add(extractMenu(res));
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }

	        return menus;
	}
	@Override
	public List<Menu> getAllMenusByRestaurant(int restaurant_Id) {
	    List<Menu> menus = new ArrayList<>();

	    String get_specific_menu_query = "SELECT * FROM menu WHERE restaurant_Id = ? AND is_Available = true";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(get_specific_menu_query)) {

	        ps.setInt(1, restaurant_Id);

	        try (ResultSet res = ps.executeQuery()) {
	            while (res.next()) {
	                menus.add(extractMenu(res));  // Make sure this method is implemented properly
	            }
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return menus;
	}
	private static final String sql = "SELECT * FROM menu WHERE restaurant_Id = ? AND LOWER(item_Name) LIKE ?";
	@Override
	public List<Menu> searchMenusByRestaurant(int restaurant_Id, String keyword) {
	    List<Menu> menuList = new ArrayList<>();
	    try (Connection con = DBConnection.getConnection()) {
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setInt(1, restaurant_Id);
	        ps.setString(2, "%" + keyword.toLowerCase() + "%");
	        ResultSet rs = ps.executeQuery();
	        while (rs.next()) {
	            menuList.add(extractMenu(rs));
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return menuList;
	}


	public Menu extractMenu(ResultSet res) throws SQLException
	{
		int menu_Id=res.getInt("menu_Id");
		int restaurant_Id=res.getInt("restaurant_Id");
		String item_Name=res.getString("item_Name");
		String description=res.getString("description");
		int price=res.getInt("price");
		int ratings=res.getInt("ratings");
        String is_Available=res.getString("is_Available");
        String image_Path=res.getString("image_Path");
		Menu m=new Menu(menu_Id,restaurant_Id,item_Name,description,price,ratings,is_Available,image_Path);
		return m;
		
	}

	

}
