<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.ofda.model.Menu, com.ofda.model.User" %>
<%
    List<Menu> menuList = (List<Menu>) request.getAttribute("menulist");
    User user = (User) session.getAttribute("user");
    String username = (user != null && user.getUser_name() != null) ? user.getUser_name() : "Guest";

    Object restIdObj = request.getAttribute("restaurant_Id");
    String restaurant_Id = restIdObj != null ? restIdObj.toString() : "";

    String searchQuery = request.getAttribute("search") != null ? request.getAttribute("search").toString() : "";
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Menu Page</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #ffe0b2, #fff3e0);
            margin: 0;
            padding: 0;
        }
        header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: #ff6f00;
            color: white;
            padding: 12px 20px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .logo {
            font-size: 22px;
            font-weight: bold;
        }
        .search-bar {
            display: flex;
            align-items: center;
        }
        .search-bar input[type="text"] {
            padding: 6px 10px;
            border-radius: 4px;
            border: none;
            outline: none;
            font-size: 14px;
            width: 250px;
        }
        .search-bar button {
            background: #e65100;
            color: white;
            border: none;
            padding: 7px 12px;
            margin-left: 5px;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
        }
        .nav-buttons {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .nav-buttons a {
            text-decoration: none;
            background: white;
            color: #ff6f00;
            padding: 6px 12px;
            border-radius: 6px;
            font-weight: bold;
            transition: background 0.3s;
        }
        .nav-buttons a:hover {
            background: #ffe0b2;
        }
        .username {
            font-size: 14px;
            font-weight: bold;
            margin-right: 10px;
        }
        h1 {
            text-align: center;
            padding: 20px;
            color: #e65100;
            margin-bottom: 20px;
        }
        .menu-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            padding: 0 20px 40px;
        }
        .menu-card {
            background: #ffffff;
            width: 260px;
            margin: 15px;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            transition: transform 0.2s;
        }
        .menu-card:hover {
            transform: scale(1.05);
        }
        .menu-card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            border-top-left-radius: 12px;
            border-top-right-radius: 12px;
        }
        .menu-info {
            padding: 15px;
        }
        .menu-info h3 {
            margin: 10px 0 5px;
            font-size: 18px;
            color: #333;
        }
        .menu-info p {
            margin: 0;
            color: #777;
            font-weight: bold;
        }
        .add-to-cart-btn {
            background-color: #ff6f00;
            color: white;
            border: none;
            padding: 8px 14px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }
        .add-to-cart-btn:hover {
            background-color: #e65100;
        }
    </style>
</head>
<body>

<header>
    <div class="logo">🍽 Foodie</div>

    <!-- Search Bar -->
    <form class="search-bar" action="MenuServlet" method="get">
        <input type="hidden" name="restaurant_Id" value="<%= restaurant_Id %>">
        <input type="text" name="search" placeholder="Search food..." value="<%= searchQuery %>">
        <button type="submit">Search</button>
    </form>

    <!-- Navigation & User Info -->
    <div class="nav-buttons">
        <a href="RestaurantServlet">🏠 Home</a>
        <a href="cart.jsp">🛒 Cart</a>
        <a href="login.html">🚪 Logout</a>
        <% if (username != null) { %>
            <span class="username">👤 <%= username %></span>
        <% } %>
    </div>
</header>

<h1>Our Delicious Menu</h1>

<div class="menu-container">
<%
    if (menuList != null && !menuList.isEmpty()) {
        for (Menu m : menuList) {
%>
    <div class="menu-card">
        <img src="<%= m.getImage_Path() != null ? m.getImage_Path() : "images/food-placeholder.jpg" %>" 
             alt="<%= m.getItem_Name() %>">
        <div class="menu-info">
            <h3><%= m.getItem_Name() %></h3>
            <p>₹ <%= m.getPrice() %></p>
            <form action="CartServlet" method="post" style="margin-top: 10px;">
                <input type="hidden" name="menu_Id" value="<%= m.getMenu_Id() %>"/>
                <input type="hidden" name="restaurant_Id" value="<%= m.getRestaurant_Id() %>"/>
                <input type="hidden" name="action" value="add"/>
                <input type="number" name="quantity" value="1" min="1" style="width:50px; margin-right:10px;" required/>
                <button type="submit" class="add-to-cart-btn">Add to cart</button>
            </form>
        </div>
    </div>
<%
        }
    } else {
%>
    <p style="text-align: center; font-size: 18px;">No menu items available.</p>
<%
    }
%>
</div>

</body>
</html>
