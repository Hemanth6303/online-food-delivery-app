package com.ofda.daoimplementation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.ofda.dao.OrderitemDAO;
import com.ofda.model.Orderitem;
import com.ofda.utility.DBConnection;

public class OrderitemDAOImp1 implements OrderitemDAO{

	private static final String insert_query= "INSERT INTO orderitem ( order_Id, menu_Id, quantity, total_Price) VALUES (?, ?, ?, ?)";
	private static final String get_orderitem_query= "SELECT * FROM orderitem WHERE order_Item_Id = ?";
	private static final String update_orderitem_query= "UPDATE orderitem SET order_Id=?, menu_Id=?, quantity=?, total_Price=? WHERE order_Item_Id=?";
	private static final String delete_orderitem_query = "DELETE FROM orderitem WHERE order_Item_Id = ?";
	private static final String get_all_orderitems = "SELECT * FROM orderitem";
	@Override
	public void addOrderitem(Orderitem orderitem) {
		// TODO Auto-generated method stub

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(insert_query)) {

            ps.setInt(1, orderitem.getOrder_Id());
            ps.setInt(2, orderitem.getMenu_Id());
            ps.setInt(3, orderitem.getQuantity());
            ps.setDouble(4, orderitem.getTotal_Price());
            ps.executeUpdate();
            System.out.println("Order item added successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
		
	}

	@Override
	public Orderitem getOrderitem(int order_Item_Id) {
		// TODO Auto-generated method stub
        Orderitem item = null;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(get_orderitem_query)) {

            ps.setInt(1, order_Item_Id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                item = extractOrderItem(rs);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return item;
		
	}

	@Override
	public void updateOrderitem(Orderitem orderitem) {
		// TODO Auto-generated method stub

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(update_orderitem_query)) {

            ps.setInt(1, orderitem.getOrder_Id());
            ps.setInt(2, orderitem.getMenu_Id());
            ps.setInt(3, orderitem.getQuantity());
            ps.setDouble(4, orderitem.getTotal_Price());
            ps.setInt(5, orderitem.getOrder_Item_Id());
            ps.executeUpdate();
            System.out.println("Order item updated successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
		
	}

	@Override
	public void deleteOrderitem(int order_Item_Id) {
		// TODO Auto-generated method stub

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(delete_orderitem_query)) {

            ps.setInt(1, order_Item_Id);
            ps.executeUpdate();
            System.out.println("Order item deleted successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }
		
	}

	@Override
	public List<Orderitem> getAllOrderitems() {
		// TODO Auto-generated method stub
		List<Orderitem> orderitemList = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(get_all_orderitems);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Orderitem orderitem = extractOrderItem(rs);
                orderitemList.add(orderitem);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orderitemList;
	
	}
	private Orderitem extractOrderItem(ResultSet res) throws SQLException {
		int order_Item_Id=res.getInt("order_Item_Id");
		int order_Id=res.getInt("order_Id");
		int menu_Id=res.getInt("menu_Id");
		int quantity=res.getInt("quantity");
		double total_Price=res.getDouble("total_Price");
		Orderitem orderitem=new Orderitem(order_Id,menu_Id,quantity,total_Price);	
        return orderitem;
    }

	
    
}
