package com.ofda.model;

import java.sql.Timestamp;
import java.util.*;

public class User {
    
	private int user_Id;
    private String name;
    private String user_Name;
    private String password;
    private String email;
    private String phone;
    private String address;
    private String role;
    private Timestamp create_Date;
    private Timestamp last_Login_Date;
    
    
    public User() {
		// TODO Auto-generated constructor stub
	}
    public User(int user_Id,String name,String user_Name, String password, String email, String phone, String address, String role,
			Timestamp create_Date,Timestamp last_Login_Date) {
		super();
		this.user_Id = user_Id;
		this.user_Name=user_Name;
		this.name = name;
		this.password = password;
		this.email = email;
		this.phone = phone;
		this.address = address;
		this.role = role;
		this.create_Date = create_Date;
		this.last_Login_Date = last_Login_Date;
	}
	public int getUserId() {
		return user_Id;
	}
	public void setUserId(int user_Id) {
		this.user_Id = user_Id;
	}
	public String getName() {
		return name;
	}
	public void setName(String name) {
		this.name = name;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPhone() {
		return phone;
	}
	public void setPhone(String phone) {
		this.phone = phone;
	}
	public String getAddress() {
		return address;
	}
	public void setAddress(String address) {
		this.address = address;
	}
	public String getRole() {
		return role;
	}
	public void setRole(String role) {
		this.role = role;
	}
	public Date getCreateDate() {
		return create_Date;
	}
	public void setCreateDate(Timestamp create_Date) {
		this.create_Date = create_Date;
	}
	public Date getLastLoginDate() {
		return last_Login_Date;
	}
	public void setLastLoginDate(Timestamp last_Login_Date) {
		this.last_Login_Date = last_Login_Date;
	}
	public String getUser_name() {
		return user_Name;
	}
	public void setUser_name(String user_Name) {
		this.user_Name = user_Name;
	}
}
