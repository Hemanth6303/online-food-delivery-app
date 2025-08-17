package com.ofda.dao;

import java.util.List;

import com.ofda.model.Orders;



public interface OrdersDAO {
	int addOrder(Orders order);
	Orders getOrder(int order_Id);
    void updateOrder(Orders order);
     void deleteOrder(int order_Id);
     List<Orders> getAllOrders();
}
