<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to right, #ffeaa7, #fab1a0);
            margin: 0;
            padding: 0;
        }

        .checkout-container {
            max-width: 600px;
            margin: 60px auto;
            background: #ffffff;
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
        }

        h2 {
            text-align: center;
            color: #d63031;
            margin-bottom: 30px;
        }

        label {
            display: block;
            margin-bottom: 10px;
            font-weight: bold;
            color: #2d3436;
        }

        textarea,
        select,
        input[type="text"] {
            width: 100%;
            padding: 12px;
            margin-bottom: 25px;
            border: 2px solid #dfe6e9;
            border-radius: 10px;
            font-size: 16px;
            background-color: #f9f9f9;
        }

        textarea:focus,
        select:focus,
        input[type="text"]:focus {
            outline: none;
            border-color: #ff7675;
        }

        .btn-place-order {
            width: 100%;
            padding: 15px;
            background: linear-gradient(to right, #ff7675, #e84393);
            border: none;
            color: white;
            font-size: 18px;
            font-weight: bold;
            border-radius: 12px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .btn-place-order:hover {
            background: linear-gradient(to right, #e84393, #ff7675);
        }
    </style>
</head>
<body>

<div class="checkout-container">
    <h2>Checkout</h2>
    <form action="CheckoutServlet" method="post">
        <!-- Delivery Address -->
        <label for="address">Delivery Address:</label>
        <textarea id="address" name="address" rows="4" placeholder="Enter your full address here" required></textarea>

        <!-- Payment Mode -->
        <label for="paymentMode">Payment Mode:</label>
        <select id="paymentMode" name="paymentMode" required>
            <option value="">-- Select Payment Mode --</option>
            <option value="Cash on Delivery">Cash on Delivery</option>
            <option value="UPI">UPI</option>
            <option value="NetBanking">Net Banking</option>
            <option value="Card Payment">Card Payment</option>
        </select>

        <!-- Place Order Button -->
        <button type="submit" class="btn-place-order">Place Order</button>
    </form>
</div>

</body>
</html>
