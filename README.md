---

# 🍔 Online Food Delivery Application

A **Java Full Stack Web Application** that allows users to browse restaurants, view menus, and place food orders online.
Built using **Java, JDBC, J2EE, JSP, HTML, CSS, and MySQL**.

---

## 🚀 Features

* 👤 **User Authentication** – Register/Login
* 🍽 **Restaurant Listing** – Browse restaurants
* 📜 **Menu Display** – View items of each restaurant
* 🛒 **Place Orders** – Add items and confirm orders
* 📦 **Order History** – View previous orders

---

## 📋 Prerequisites

* Java **JDK 8** or above
* Apache **Tomcat 9+**
* **MySQL 8.0+**
* IDE (**Eclipse / IntelliJ**)
* **Git**

---

## 🛠️ Technologies Used

* **Frontend**: HTML, CSS, JSP
* **Backend**: Java, JDBC, J2EE (Servlets, JSP)
* **Database**: MySQL
* **Server**: Apache Tomcat

---

## ⚙️ Installation

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/your-username/online-food-delivery.git
cd online-food-delivery
```

### 2️⃣ Database Setup

1. Open **MySQL Workbench** or command line.
2. Run the following command to create schema and tables:

   ```sql
   source database/schema.sql;
   ```
3. (Optional) Insert sample data:

   ```sql
   source database/sample_data.sql;
   ```

📌 Default Sample User:

* **Email:** [bhupalamhemanth1042@gmail.com](mailto:bhupalamhemanth1042@gmail.com)
* **Password:** your_password_here

---

### 3️⃣ Configure Database Connection

In `DBConnection.java`, update with your MySQL details:

```java
private static final String URL = "jdbc:mysql://localhost:3306/onlinefood";
private static final String USER = "root";
private static final String PASSWORD = "your_password_here";
```

---

### 4️⃣ Deploy on Tomcat

1. Open **Eclipse/IntelliJ**.
2. Add project to **Tomcat server**.
3. Run the project.
4. Open in browser:

   ```
   http://localhost:8080/OnlineFoodDelivery
   ```

---

## 📂 Project Structure

```
onlinefooddelivery/
│
├── 📂 src/
│   └── 📂 main/
│       ├── 📂 java/
│       │   ├── com.ofda.dao/                 # DAO Interfaces  
│       │   ├── com.ofda.daoimplementation/   # DAO Implementations  
│       │   ├── com.ofda.model/               # Model/Entity Classes  
│       │   └── com.ofda.servlets/            # Servlets (Controllers)  
│       │
│       ├── 📂 webapp/
│       │   ├── 📂 css/                       # Stylesheets  
│       │   │   └── styles.css  
│       │   ├── 📂 images/                    # Project Images / Screenshots  
│       │   ├── 📂 WEB-INF/                   # Config files  
│       │   │   ├── lib/                      # External Libraries (JARs)  
│       │   │   └── web.xml                   # Deployment Descriptor  
│       │   ├── cart.jsp  
│       │   ├── checkout.jsp  
│       │   ├── invalidlogin.html  
│       │   ├── login.html  
│       │   ├── menu.jsp  
│       │   ├── order_confirmation.jsp  
│       │   ├── register.html  
│       │   └── restaurants.jsp  
│       │
│       └── 📂 META-INF/                      # Meta configuration  
│
├── 📂 database/                              # Database SQL files  
│   ├── onlinefood_menu.sql  
│   ├── onlinefood_orderitem.sql  
│   ├── onlinefood_orders.sql  
│   ├── onlinefood_restaurant.sql  
│   └── onlinefood_user.sql  
│
├── mysql-connector-j-8.0.33.jar              # MySQL JDBC Driver  
│
└── README.md                                 # Documentation  
```

---
📊 Database ER Diagram

The ER Diagram represents the relationships between the main entities:

+-------------+        +---------------+        +-------------+
|   USER      |        |  RESTAURANT   |        |   ORDERS    |
+-------------+        +---------------+        +-------------+
| user_Id PK  |<------ | restaurant_Id PK |     | order_Id PK |
| name        |        | name             |     | user_Id FK  |
| user_Name U |        | address          |     | restaurant_Id FK |
| password    |        | phone            |     | order_Date  |
| email U     |        | rating           |     | total_Amount|
| phone       |        | cusine_Type      |     | status      |
| address     |        | is_Active        |     | payment_Mode|
| role        |        | user_Id FK ------>     | address     |
| create_Date |        | image_Path       |     +-------------+
| last_Login  |        +---------------+              |
+-------------+                |                      |
                               |                      v
                               v              +---------------+
                        +-------------+       |  ORDERITEM    |
                        |    MENU     |       +---------------+
                        +-------------+       | order_Item_Id PK |
                        | menu_Id PK  |       | order_Id FK      |
                        | restaurant_Id FK <--| menu_Id FK       |
                        | item_Name   |       | quantity         |
                        | description |       | total_Price      |
                        | price       |       +---------------+
                        | ratings     |
                        | is_Available|
                        | image_Path  |_
                        +-------------+
                        
---
## 🔮 Future Enhancements

* Add **payment gateway integration**
* Implement **responsive design** for mobile
* Add **real-time order tracking**
* Role-based access (**Admin, Restaurant Owner, User**)

---

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature-name`)
3. Commit changes (`git commit -m 'Added feature'`)
4. Push to branch (`git push origin feature-name`)
5. Open a Pull Request

---

## 📄 License

This project is licensed under the **MIT License** – see the [LICENSE](LICENSE) file for details.

---
Contact:
Name:Hemanth Bhupalam
phone number:6303500737


