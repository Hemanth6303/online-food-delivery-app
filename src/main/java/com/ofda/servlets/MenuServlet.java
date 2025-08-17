package com.ofda.servlets;

import java.io.IOException;
import java.util.List;

import com.ofda.daoimplementation.MenuDAOImp1;
import com.ofda.model.Menu;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
public class MenuServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String restaurantIdStr = req.getParameter("restaurant_Id");
        String searchKeyword = req.getParameter("search");

        // Prevent null or invalid restaurant ID
        if (restaurantIdStr == null || restaurantIdStr.trim().isEmpty()) {
            resp.getWriter().println("Error: Restaurant ID is missing.");
            return;
        }

        int restaurant_Id;
        try {
            restaurant_Id = Integer.parseInt(restaurantIdStr);
        } catch (NumberFormatException e) {
            resp.getWriter().println("Error: Invalid Restaurant ID.");
            return;
        }

        MenuDAOImp1 menudao = new MenuDAOImp1();
        List<Menu> menulist;

        
        // If search keyword exists, filter menu
        if (searchKeyword != null && !searchKeyword.trim().isEmpty()) {
            menulist = menudao.searchMenusByRestaurant(restaurant_Id, searchKeyword.trim());
        } else {
            menulist = menudao.getAllMenusByRestaurant(restaurant_Id);
        }

        // Pass data to JSP
        req.setAttribute("menulist", menulist);
        req.setAttribute("restaurant_Id", restaurant_Id); 
        req.setAttribute("search", searchKeyword != null ? searchKeyword : ""); // ✅ FIXED: retain search text

        RequestDispatcher rd = req.getRequestDispatcher("/menu.jsp");
        rd.forward(req, resp);
    }
}
