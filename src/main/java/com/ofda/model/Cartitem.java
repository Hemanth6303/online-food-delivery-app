package com.ofda.model;

public class Cartitem {
	
	int cart_Item_Id;
	String item_Name;
	int price;
	int quantity;
	public Cartitem() {
		super(); 
		// TODO Auto-generated constructor stub
	}
	public Cartitem(int cart_Item_Id, String item_Name, int price, int quantity) {
		super();
		this.cart_Item_Id = cart_Item_Id;
		this.item_Name = item_Name;
		this.price = price;
		this.quantity = quantity;
	}
	
	public int getCart_Item_Id() {
		return cart_Item_Id;
	}
	public void setCart_Item_Id(int cart_Item_Id) {
		this.cart_Item_Id = cart_Item_Id;
	}
	public String getItem_Name() {
		return item_Name;
	}
	public void setItem_Name(String item_Name) {
		this.item_Name = item_Name;
	}
	public int getPrice() {
		return price;
	}
	public void setPrice(int price) {
		this.price = price;
	}
	public int getQuantity() {
		return quantity;
	}
	public void setQuantity(int quantity) {
		this.quantity = quantity;
	}
	@Override
	public String toString() {
	    return "Cartitem{" +
	            "cartItemId=" + cart_Item_Id +
	            ", itemName='" + item_Name + '\'' +
	            ", price=" + price +
	            ", quantity=" + quantity +
	            '}';
	}
}
