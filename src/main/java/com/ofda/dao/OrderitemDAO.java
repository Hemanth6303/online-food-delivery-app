package com.ofda.dao;

import java.util.List;

import com.ofda.model.Orderitem;


public interface OrderitemDAO {
	
	void addOrderitem(Orderitem orderitem);
	Orderitem getOrderitem(int order_Item_Id);
    void updateOrderitem(Orderitem orderitem);
     void deleteOrderitem(int order_Item_Id);
     List<Orderitem> getAllOrderitems();
}

