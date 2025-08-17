<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.ofda.model.Restaurant, com.ofda.model.User"%>

<%
User user = (User) session.getAttribute("user");
String username = (user != null && user.getUser_name() != null) ? user.getUser_name() : "Guest";

String searchQuery = request.getParameter("search");
List<Restaurant> list = (List<Restaurant>) request.getAttribute("restaurants");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Restaurant Listings</title>
<style>
    body {
        font-family: 'Segoe UI', sans-serif;
        background: linear-gradient(to right, #ffe0b2, #fff3e0);
        margin: 0;
        padding: 0;
    }

    /* ---------- HEADER ---------- */
    .topbar {
        display: flex;
        align-items: center;
        justify-content: space-between;
        background: #ff6f00;
        color: white;
        padding: 12px 20px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    }
    .top-left {
        display: flex;
        align-items: center;
        gap: 15px;
        font-size: 22px;
        font-weight: bold;
    }
    .top-left .location input {
        padding: 5px 10px;
        border: none;
        border-radius: 4px;
        font-size: 14px;
        outline: none;
        width: 160px;
    }
    .top-center form {
        display: flex;
        align-items: center;
    }
    .top-center input[type="text"] {
        padding: 6px 10px;
        border-radius: 4px;
        border: none;
        outline: none;
        font-size: 14px;
        width: 250px;
    }
    .top-center input[type="submit"] {
        background: #e65100;
        color: white;
        border: none;
        padding: 7px 12px;
        margin-left: 5px;
        border-radius: 4px;
        cursor: pointer;
        font-weight: bold;
    }
    .top-center input[type="submit"]:hover {
        background: #d84315;
    }
    .top-right {
        display: flex;
        align-items: center;
        gap: 15px;
        font-size: 16px;
        font-weight: bold;
    }
    .top-right a {
        text-decoration: none;
        background: white;
        color: #ff6f00;
        padding: 6px 10px;
        border-radius: 6px;
        font-weight: bold;
        transition: background 0.3s;
    }
    .top-right a:hover {
        background: #ffe0b2;
    }

    /* ---------- RESTAURANT CARDS ---------- */
    .restaurant-container {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        padding: 20px;
        gap: 20px;
    }
    .card {
        background: #ffffff;
        width: 260px;
        border-radius: 12px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        transition: transform 0.2s;
        text-align: left;
    }
    .card:hover {
        transform: scale(1.05);
    }
    .card img {
        width: 100%;
        height: 180px;
        object-fit: cover;
        border-top-left-radius: 12px;
        border-top-right-radius: 12px;
    }
    .card-body {
        padding: 15px;
    }
    .card-body h2 {
        margin: 5px 0;
        font-size: 18px;
        color: #333;
    }
    .card-body p {
        margin: 3px 0;
        color: #555;
        font-size: 14px;
    }
    .card-body .rating {
        font-weight: bold;
        color: #ff6f00;
    }

    /* ---------- FOOTER ---------- */
    .footer {
        text-align: center;
        background: #ff6f00;
        color: white;
        padding: 12px;
        margin-top: 20px;
        font-size: 14px;
    }
</style>

<script>
function fetchLocation() {
	if (navigator.geolocation) {
		navigator.geolocation.getCurrentPosition(
			function (position) {
				const lat = position.coords.latitude;
				const lon = position.coords.longitude;
				fetch(`https://nominatim.openstreetmap.org/reverse?format=json&lat=${lat}&lon=${lon}`)
					.then(response => response.json())
					.then(data => {
						document.getElementById("userLocation").value =
							data.address.city || data.address.town || data.address.village || "Unknown";
					})
					.catch(() => {
						document.getElementById("userLocation").value = "Location not found";
					});
			},
			function () {
				document.getElementById("userLocation").value = "Permission denied";
			}
		);
	} else {
		document.getElementById("userLocation").value = "Not supported";
	}
}
window.onload = fetchLocation;
</script>
</head>

<body>

<!-- Topbar -->
<div class="topbar">
	<div class="top-left">
		<strong>🍽 Foodie</strong>
		<div class="location">
			📍 <input type="text" id="userLocation" readonly />
		</div>
	</div>

	<div class="top-center">
		<form method="get" action="RestaurantServlet">
			<input type="text" name="search" placeholder="Search restaurant/cuisine..." value="<%=searchQuery != null ? searchQuery : ""%>" />
			<input type="submit" value="Search" />
		</form>
	</div>

	<div class="top-right">
		<a href="cart.jsp">🛒 Cart</a>
		<div>👤 <%=username%></div>
	</div>
</div>

<!-- Restaurant Cards -->
<div class="restaurant-container">
<%
if (list == null || list.isEmpty()) {
%>
	<p style="margin-top: 60px; font-size: 20px; color: gray;">No restaurants found.</p>
<%
} else {
	for (Restaurant r : list) {
%>
	<form action="MenuServlet" method="get">
		<input type="hidden" name="restaurant_Id" value="<%=r.getRestaurant_Id()%>" />
		<button type="submit" style="border: none; background: none; padding: 0; cursor: pointer;">
			<div class="card">
				<img src="<%=r.getImage_Path() != null ? r.getImage_Path() : "images/default.jpg"%>" alt="Image">
				<div class="card-body">
				    <h2><%=r.getName()%></h2>
					<p><strong>📍 Address:</strong> <%=r.getAddress()%></p>
					<p><strong>🍽 Cuisine:</strong> <%=r.getCusine_Type()%></p>
					<p class="rating">⭐ <%=r.getRating()%></p>
				</div>
			</div>
		</button>
	</form>
<%
	}
}
%>
</div>

<!-- Footer -->
<div class="footer">&copy; 2025 Foodie App. All Rights Reserved.</div>

</body>
</html>
