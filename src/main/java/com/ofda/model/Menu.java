package com.ofda.model;

public class Menu {
    private int menu_Id;
    private int restaurant_Id;
    private String item_Name;
    private String description;
    private int price;
    private int ratings;
    private String is_Available;
    private String image_Path;
    public Menu() {
		// TODO Auto-generated constructor stub
	}
	public Menu(int menu_Id, int restaurant_Id, String item_Name, String description, int price, int ratings,
			String is_Available, String image_Path) {
		super();
		this.menu_Id = menu_Id;
		this.restaurant_Id = restaurant_Id;
		this.item_Name = item_Name;
		this.description = description;
		this.price = price;
		this.ratings = ratings;
		this.is_Available = is_Available;
		this.image_Path = image_Path;
	}
	public int getMenu_Id() {
		return menu_Id;
	}
	public void setMenu_Id(int menu_Id) {
		this.menu_Id = menu_Id;
	}
	public int getRestaurant_Id() {
		return restaurant_Id;
	}
	public void setRestaurant_Id(int restaurant_Id) {
		this.restaurant_Id = restaurant_Id;
	}
	public String getItem_Name() {
		return item_Name;
	}
	public void setItem_Name(String item_Name) {
		this.item_Name = item_Name;
	}
	public String getDescription() {
		return description;
	}
	public void setDescription(String description) {
		this.description = description;
	}
	public int getPrice() {
		return price;
	}
	public void setPrice(int price) {
		this.price = price;
	}
	public int getRatings() {
		return ratings;
	}
	public void setRatings(int ratings) {
		this.ratings = ratings;
	}
	public String getIs_Available() {
		return is_Available;
	}
	public void setIs_Available(String is_Available) {
		this.is_Available = is_Available;
	}
	public String getImage_Path() {
		return image_Path;
	}
	public void setImagePath(String image_Path) {
		this.image_Path = image_Path;
	}
    
    
}
