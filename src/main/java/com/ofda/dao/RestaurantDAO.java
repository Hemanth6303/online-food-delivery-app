package com.ofda.dao;

import java.util.List;

import com.ofda.model.Restaurant;


public interface RestaurantDAO {

	void addRestaurant(Restaurant restaurant);
	Restaurant getRestaurant(int restaurant_Id);
    void updateRestaurant(Restaurant restaurant);
     void deleteRestaurant(int restaurant_Id);
     List<Restaurant> getAllRestaurants();
     List<Restaurant> getActiveRestaurants();
     List<Restaurant> searchRestaurants(String search);
}
