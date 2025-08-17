<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.ofda.model.Cart, com.ofda.model.Cartitem" %>
<%
    Cart cart = (Cart) session.getAttribute("cart");
    Collection<Cartitem> cartItems = (cart != null) ? cart.getCartItems() : null;
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Cart</title>
<style>
    body {
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(to right, #ffe0b2, #fff3e0);
        margin: 0;
        padding: 0;
    }
    h1 {
        text-align: center;
        padding: 20px;
        background: #ff6f00;
        color: white;
        margin-bottom: 30px;
    }
    .cart-container {
        max-width: 1000px;
        margin: auto;
        padding: 0 20px 40px;
    }
    .cart-item {
        background: #ffffff;
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 15px;
        border-radius: 12px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        padding: 20px;
        transition: transform 0.2s;
    }
    .cart-item:hover {
        transform: scale(1.02);
    }
    .item-info h3 {
        margin: 0;
        color: #333;
    }
    .item-info p {
        margin: 5px 0 0;
        color: #777;
        font-weight: bold;
    }
    .item-actions form {
        display: flex;
        align-items: center;
        gap: 10px;
    }
    .update-btn, .remove-btn {
        border: none;
        padding: 8px 12px;
        border-radius: 6px;
        cursor: pointer;
        font-weight: bold;
    }
    .update-btn {
        background-color: #ff6f00;
        color: white;
    }
    .update-btn:hover {
        background-color: #e65100;
    }
    .remove-btn {
        background-color: #d32f2f;
        color: white;
    }
    .remove-btn:hover {
        background-color: #b71c1c;
    }
    .grand-total {
        text-align: right;
        font-size: 20px;
        font-weight: bold;
        margin-top: 30px;
    }
    .empty-message {
        text-align: center;
        font-size: 20px;
        margin-top: 100px;
        color: #777;
    }
    .cart-actions {
        text-align: right;
        margin-top: 20px;
    }
    .cart-actions form {
        display: inline-block;
        margin-left: 10px;
    }
</style>
</head>
<body>

<h1>Your Shopping Cart</h1>

<div class="cart-container">
<%
    if (cartItems != null && !cartItems.isEmpty()) {
        for (Cartitem item : cartItems) {
%>
    <div class="cart-item">
        <div class="item-info">
            <h3><%= item.getItem_Name() %></h3>
            <p>₹ <%= item.getPrice() %> × <%= item.getQuantity() %> = ₹ <%= item.getPrice() * item.getQuantity() %></p>
        </div>
        <div class="item-actions">
            <!-- Update quantity form -->
            <form action="CartServlet" method="post">
                <input type="hidden" name="menu_Id" value="<%= item.getCart_Item_Id() %>"/>
                <input type="hidden" name="restaurant_Id" value="<%= session.getAttribute("restaurant_Id") %>"/>
                <input type="hidden" name="action" value="update"/>
                <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" style="width:60px;" required/>
                <button type="submit" class="update-btn">Update</button>
            </form>
            <!-- Remove item form -->
            <form action="CartServlet" method="post">
                <input type="hidden" name="menu_Id" value="<%= item.getCart_Item_Id() %>"/>
                <input type="hidden" name="restaurant_Id" value="<%= session.getAttribute("restaurant_Id") %>"/>
                <input type="hidden" name="action" value="remove"/>
                <button type="submit" class="remove-btn">Remove</button>
            </form>
        </div>
    </div>
<%
        }
%>
    <div class="grand-total">
        Grand Total: ₹ <%= cart.getGrandTotal() %>
    </div>

    <div class="cart-actions">
        <!-- Add More Items Button -->
        <form action="MenuServlet" method="get">
           <input type="hidden" name="restaurant_Id" value="<%= session.getAttribute("restaurant_Id") %>" />
           <button type="submit" class="update-btn">Add More Items</button>
        </form>
        <!-- Proceed to Checkout Button -->
        <form action="checkout.jsp" method="get">
            <button type="submit" class="remove-btn">Proceed to Checkout</button>
        </form>
    </div>
<%
    } else {
%>
    <div class="empty-message">
        Your cart is empty. Start adding delicious items from the menu!
    </div>
<%
    }
%>
</div>

</body>
</html>
