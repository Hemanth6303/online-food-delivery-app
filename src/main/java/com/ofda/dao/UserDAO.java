package com.ofda.dao;

import java.util.List;


import com.ofda.model.User;

public interface UserDAO {
	
	void addUser(User user);
	User getUser(int user_Id);
    void updateUser(User user);
     void deleteUser(int user_Id);
     List<User> getAllUsers();
     User validateUser(String email, String password);
     void updateLastLogin(String email,String password);
}
