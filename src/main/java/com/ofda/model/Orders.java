package com.ofda.model;

import java.sql.Timestamp;
import java.util.Date;

public class Orders {
    private int order_Id;
    private int user_Id;
    private int restaurant_Id;
    private Timestamp order_Date;
    private double total_Amount;
    private String status;
    private String payment_Mode;
    private String address;
    public Orders() {
		// TODO Auto-generated constructor stub
    	
	}
	public Orders(int order_Id, int user_Id, int restaurant_Id,Timestamp order_Date,double total_Amount, String status,
			String payment_Mode,String address) {
		super();
		this.order_Id = order_Id;
		this.user_Id = user_Id;
		this.restaurant_Id = restaurant_Id;
		this.order_Date = order_Date;
		this.total_Amount = total_Amount;
		this.status = status;
		this.payment_Mode = payment_Mode;
		this.address=address;
				}
	public int getOrder_Id() {
		return order_Id;
	}
	public void setOrder_Id(int order_Id) {
		this.order_Id = order_Id;
	}
	public int getUser_Id() {
		return user_Id;
	}
	public void setUser_Id(int user_Id) {
		this.user_Id = user_Id;
	}
	public int getRestaurant_Id() {
		return restaurant_Id;
	}
	public void setRestaurant_Id(int restaurant_Id) {
		this.restaurant_Id = restaurant_Id;
	}
	public Date getOrder_Date() {
		return order_Date;
	}
	public void setOrder_Date(Timestamp order_Date) {
		this.order_Date = order_Date;
	}
	public double getTotal_Amount() {
		return total_Amount;
	}
	public void setTotal_Amount(double total_Amount) {
		this.total_Amount = total_Amount;
	}
	public String getStatus() {
		return status;
	}
	public void setStatus(String status) {
		this.status = status;
	}
	public String getPayment_Mode() {
		return payment_Mode;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public void setPayment_Mode(String payment_Mode) {
		this.payment_Mode = payment_Mode;
	}
    
    
    
}
