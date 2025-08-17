package com.ofda.servlets;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Date;
import java.sql.Timestamp;

import com.ofda.dao.OrderitemDAO;
import com.ofda.dao.OrdersDAO;
import com.ofda.daoimplementation.OrderitemDAOImp1;
import com.ofda.daoimplementation.OrdersDAOImp1;
import com.ofda.model.Cart;
import com.ofda.model.Cartitem;
import com.ofda.model.Orderitem;
import com.ofda.model.Orders;
import com.ofda.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet{
	private OrdersDAO orderDAO;
	private OrderitemDAO orderitemDAO;
	@Override
		public void init() throws ServletException {
			// TODO Auto-generated method stub
		    orderDAO=new OrdersDAOImp1();
		    orderitemDAO=new OrderitemDAOImp1();
		}
   @Override
   protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	     HttpSession session=req.getSession();
	     Cart cart=(Cart) session.getAttribute("cart");
	     User user=(User) session.getAttribute("user");
	    
	     if(cart!=null && user!=null && !cart.getCartItems().isEmpty())
	     {
	    	 String payment_Mode=req.getParameter("paymentMode");
	    	 String address=req.getParameter("address");
	    	 Orders order=new Orders();
	    	 order.setUser_Id(user.getUserId());
	    	 order.setRestaurant_Id((int)session.getAttribute("restaurant_Id"));
	    	 order.setOrder_Date(new Timestamp(System.currentTimeMillis()));
	    	 order.setPayment_Mode(payment_Mode);
	    	 order.setStatus("pending");
	    	 order.setAddress(address);
	    	 double total_Amount=0;
	    	 for(Cartitem item:cart.getCartItems())
	    	 {
	    		 total_Amount +=item.getPrice()*item.getQuantity();
	    	 }
	    	 order.setTotal_Amount(total_Amount);
	    	 int order_Id = orderDAO.addOrder(order);
	    	 order.setOrder_Id(order_Id);
	    	 for(Cartitem item:cart.getCartItems())
	    	 {
	    		 
	    		 int item_Id=item.getCart_Item_Id();
	    		 double price=item.getPrice();
	    		 int quantity=item.getQuantity();
	    		 double total_Price=item.getPrice()*item.getQuantity();
	    		  //out.println(item_Id+" "+price+" "+quantity);
	    		 Orderitem orderitem=new Orderitem(order_Id,item_Id,quantity,total_Price);
	    	     orderitemDAO.addOrderitem(orderitem);
	    	 }
	    	 
	    	 session.removeAttribute("cart");
	    	 session.setAttribute("orders", order);
	    	 resp.sendRedirect("order_confirmation.jsp");
	    	 
	     }
	     else
	     {
	    	 resp.sendRedirect("cart.jsp");
	     }
	     
	     
   }
}
