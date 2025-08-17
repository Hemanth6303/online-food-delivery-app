package com.ofda.dao;

import java.util.List;


import com.ofda.model.Menu;



public interface MenuDAO {
	
	void addMenu(Menu menu);
	Menu getMenu(int menu_Id);
    void updateMenu(Menu menu);
     void deleteMenu(int menu_Id);
     List<Menu> getAllMenus();
     List<Menu> getAllMenusByRestaurant(int restaurant_Id);
	List<Menu> searchMenusByRestaurant(int restaurantId, String keyword);

}
