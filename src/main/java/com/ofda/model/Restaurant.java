package com.ofda.model;

import java.time.LocalDateTime;

public class Restaurant {
     private int restaurant_Id;
     private String name;
     private String address;
     private String phone;
     private int rating;
     private String cusine_Type;
     private String is_Active;
     private int user_Id;
     private String image_Path;
     public Restaurant() {
		// TODO Auto-generated constructor stub
	}
	public Restaurant(int restaurant_Id, String name, String address, String phone, int rating, String cusine_Type,
			String is_Active,int user_Id, String image_Path) {
		super();
		this.restaurant_Id = restaurant_Id;
		this.name = name;
		this.address = address;
		this.phone = phone;
		this.rating = rating;
		this.cusine_Type = cusine_Type;
		this.is_Active = is_Active;
		this.user_Id = user_Id;
		this.image_Path = image_Path;
	}
	public int getRestaurant_Id() {
		return restaurant_Id;
	}
	public void setRestaurant_Id(int restaurant_Id) {
		this.restaurant_Id = restaurant_Id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public int getRating() {
		return rating;
	}
	public void setRating(int rating) {
		this.rating = rating;
	}
	public String getCusine_Type() {
		return cusine_Type;
	}
	public void setCusine_Type(String cusine_Type) {
		this.cusine_Type = cusine_Type;
	}
	public String getIs_Active() {
		return is_Active;
	}
	public void setIs_Active(String is_Active) {
		this.is_Active = is_Active;
	}
	
	public int getuser_Id() {
		return user_Id;
	}
	public void setuser_Id(int user_Id) {
		this.user_Id = user_Id;
	}
	public String getImage_Path() {
		return image_Path;
	}
	public void setImage_Path(String image_Path) {
		this.image_Path = image_Path;
	}
     
     
}
