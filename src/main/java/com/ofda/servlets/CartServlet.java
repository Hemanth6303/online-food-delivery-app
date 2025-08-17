package com.ofda.servlets;

import java.io.IOException;

import com.ofda.daoimplementation.MenuDAOImp1;
import com.ofda.model.Cart;
import com.ofda.model.Cartitem;
import com.ofda.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
public class CartServlet extends HttpServlet{
   @Override
   protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
      
	   
	   HttpSession session = request.getSession();
       Cart cart = (Cart) session.getAttribute("cart");
       Integer new_Restaurant_Id=Integer.parseInt(request.getParameter("restaurant_Id"));
       Integer current_Restaurant_Id = (Integer) session.getAttribute("restaurant_Id");
       if (cart == null||!new_Restaurant_Id.equals(current_Restaurant_Id)) {
    	   cart= new Cart();
    	   session.setAttribute("cart", cart);
    	   session.setAttribute("restaurant_Id",new_Restaurant_Id);
       }
       String action=request.getParameter("action");
       
       if(action.equals("add"))
       {
    	   addItemToCart(request,cart);
       }
       
       else if(action.equals("update"))
       {
    	   updateCartItem(request,cart);
       }
       else if(action.equals("remove"))
       {
    	   removeItemFromCart(request,cart);
       }
       response.sendRedirect("cart.jsp");

     
   }
   private void addItemToCart(HttpServletRequest request, Cart cart) {
	   int item_Id=Integer.parseInt(request.getParameter("menu_Id"));
	   int quantity=Integer.parseInt(request.getParameter("quantity"));
	    MenuDAOImp1 menuDAO=new MenuDAOImp1();
	    Menu menuItem=menuDAO.getMenu(item_Id);
	    if (menuItem != null) {
            Cartitem cartItem = new Cartitem(menuItem.getMenu_Id(),menuItem.getItem_Name(),menuItem.getPrice(),quantity);
            cart.addItem(cartItem);
        }
	
   }
   private void updateCartItem(HttpServletRequest request, Cart cart) {
	// TODO Auto-generated method stub
	   int item_Id=Integer.parseInt(request.getParameter("menu_Id"));
	   int quantity=Integer.parseInt(request.getParameter("quantity"));
	   cart.updateItem(item_Id, quantity);
   }
   private void removeItemFromCart(HttpServletRequest request, Cart cart) {
	// TODO Auto-generated method stub
	   int item_Id=Integer.parseInt(request.getParameter("menu_Id"));
	   cart.removeItem(item_Id);
   }

}

