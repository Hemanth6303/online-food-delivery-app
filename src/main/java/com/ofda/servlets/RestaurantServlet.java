package com.ofda.servlets;

import java.io.IOException;
import java.util.List;

import com.ofda.daoimplementation.RestaurantDAOImp1;
import com.ofda.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class RestaurantServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        RestaurantDAOImp1 restaurantdao = new RestaurantDAOImp1();
        String search = req.getParameter("search");

        List<Restaurant> restaurantlist;
        if (search != null && !search.trim().isEmpty()) {
            // If a search query is present, fetch matching restaurants
            restaurantlist = restaurantdao.searchRestaurants(search.trim());
        } else {
            // Otherwise, fetch all active restaurants
            restaurantlist = restaurantdao.getActiveRestaurants();
        }

        if (restaurantlist != null) {
            req.setAttribute("restaurants", restaurantlist);
        } else {
            req.setAttribute("error", "Failed to load restaurants.");
        }

        RequestDispatcher rd = req.getRequestDispatcher("restaurants.jsp");
        rd.forward(req, resp);
    }
}
