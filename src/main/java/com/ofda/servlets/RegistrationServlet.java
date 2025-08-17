package com.ofda.servlets;

import java.io.Console;
import java.io.IOException;
import java.io.PrintWriter;

import com.ofda.daoimplementation.UserDAOImp1;
import com.ofda.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class RegistrationServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String name=req.getParameter("name");
		String user_Name=req.getParameter("user_Name");
		String password = req.getParameter("password");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");
        String role = req.getParameter("role");
        User user=new User();
        user.setName(user_Name);
        user.setUser_name(user_Name);
        user.setPassword(password);
        user.setEmail(email);
        user.setPhone(phone);
        user.setAddress(address);
        user.setRole(role);
		UserDAOImp1 obj=new UserDAOImp1();
		obj.addUser(user);
		//PrintWriter out=resp.getWriter();
		System.out.println("Registration Successfull");
	}

}
