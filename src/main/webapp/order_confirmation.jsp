<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.ofda.model.Orders" %>
<%
    Orders order = (Orders) session.getAttribute("orders");
    if (order == null) {
        response.sendRedirect("cart.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Confirmation</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg, #ffecd2, #fcb69f);
        margin: 0;
        padding: 0;
        text-align: center;
        color: #333;
    }

    .container {
        background-color: #ffffffcc;
        max-width: 600px;
        margin: 80px auto;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0px 8px 16px rgba(0,0,0,0.2);
        animation: fadeIn 1.2s ease-in-out;
    }

    h1 {
        color: #ff6b6b;
        margin-bottom: 10px;
    }

    h2 {
        color: #444;
    }

    .order-details {
        margin-top: 20px;
        text-align: left;
        font-size: 16px;
    }

    .order-details p {
        margin: 8px 0;
    }

    .btn {
        display: inline-block;
        background: #ff6b6b;
        color: white;
        padding: 12px 20px;
        border-radius: 6px;
        text-decoration: none;
        font-size: 16px;
        transition: background 0.3s;
    }

    .btn:hover {
        background: #ff3b3b;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>
<body>
    <div class="container">
        <h1>🎉 Order Confirmed!</h1>
        <h2>Thank you for your order, <%= session.getAttribute("username") != null ? session.getAttribute("username") : "Customer" %>!</h2>
        
        <div class="order-details">
            <p><strong>Order ID:</strong> <%= order.getOrder_Id() %></p>
            <p><strong>Payment Mode:</strong> <%= order.getPayment_Mode() %></p>
            <p><strong>Total Amount:</strong> ₹<%= order.getTotal_Amount() %></p>
            <p><strong>Delivery Address:</strong> <%= order.getAddress() %></p>
            <p><strong>Status:</strong> <%= order.getStatus() %></p>
        </div>

        <br>
        <a class="btn" href="RestaurantServlet">🍔 Order Again</a>
    </div>
</body>
</html>
