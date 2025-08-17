package com.ofda.model;

public class Orderitem {
    int order_Item_Id;
    int order_Id;
    int menu_Id;
    int quantity;
    double total_Price;
    public Orderitem() {
		// TODO Auto-generated constructor stub
	}
	public Orderitem( int order_Id, int menu_Id, int quantity, double total_Price) {
		super();
		this.order_Id = order_Id;
		this.menu_Id = menu_Id;
		this.quantity = quantity;
		this.total_Price = total_Price;
	}
	public int getOrder_Item_Id() {
		return order_Item_Id;
	}
	public void setOrder_Item_Id(int order_Item_Id) {
		this.order_Item_Id = order_Item_Id;
	}
	public int getOrder_Id() {
		return order_Id;
	}
	public void setOrder_Id(int order_Id) {
		this.order_Id = order_Id;
	}
	public int getMenu_Id() {
		return menu_Id;
	}
	public void setMenu_Id(int menu_Id) {
		this.menu_Id = menu_Id;
	}
	public int getQuantity() {
		return quantity;
	}
	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}
	public double getTotal_Price() {
		return total_Price;
	}
	public void setTotal_Price(double total_Price) {
		this.total_Price = total_Price;
	}
    
}
