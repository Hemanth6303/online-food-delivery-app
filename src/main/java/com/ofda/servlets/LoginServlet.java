package com.ofda.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;

import com.ofda.dao.UserDAO;
import com.ofda.daoimplementation.UserDAOImp1;
import com.ofda.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class LoginServlet extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String email = req.getParameter("email");
        String password = req.getParameter("password");
        PrintWriter out=resp.getWriter();
        try {
           
            UserDAOImp1 userDAO= new UserDAOImp1();
            User user= userDAO.validateUser(email, password);
            userDAO.updateLastLogin(email,password);
            if (user!=null) {
            	System.out.println("Login successfull");
            	 HttpSession session = req.getSession();
            	 session.setAttribute("user",user);
                 resp.sendRedirect("RestaurantServlet");

            } else {
                RequestDispatcher rd=req.getRequestDispatcher("invalidlogin.html");
                rd.forward(req,resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.println("Login error: " + e.getMessage());
        }
	}

}
