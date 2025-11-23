# 🛒 Online Electronic Store 
### Java Servlets • JSP • JDBC • Oracle Database • MVC Architecture

A full-stack web application designed to manage product inventory, handle customer orders, and provide separate workflows for Admin and Customer roles. Built using **Java Servlets**, **JSP**, **JDBC**, and **Oracle Database**, structured using the **MVC pattern** to ensure clean separation of concerns.

This project demonstrates real-world implementation of:
✔ User sessions  
✔ Inventory CRUD operations  
✔ Order placement workflow  
✔ Stock validation & auto-update  
✔ DAO design pattern  
✔ JSP UI components  

---

## 🚀 **Key Features**

### 👨‍💼 **Admin Module**
- Secure Admin Login (Session Managed)
- Add New Products
- Update Stock & Price
- Delete Products
- View All Products
- View All Customer Orders (with customer info)
- Automatic stock deduction on new order

### 👤 **Customer Module**
- Customer Login Authentication
- View All Available Products
- Product Purchase Flow with Quantity Input
- Stock Check Before Order
- Order Success & Failure Pages
- Session-based Navigation

---


### **Design Patterns Used**
- **DAO Pattern** for database operations  
- **JavaBean Pattern** for data models  
- **Session Management** for auth  
- **JSP Expression Language** for dynamic UI  

---

### **🛠 Tech Stack**

- **Backend : -** Java Servlets, JDBC
- **Frontend : -**	JSP, HTML5, CSS3
- **Database : -**	Oracle 11g/19c
- **Server : -**	Apache Tomcat 9/10
- **Architecture : -**	MVC
- **Libraries : -**	ojdbc8.jar

---



### **⚡ Core Functional Workflows**

#### *🔄 Product Purchase Workflow*

##### 1- **Customer selects a product**

##### 2- **System loads product details**

##### 3- **Customer enters quantity**

##### 4- **Stock validation**

##### 5- **Order gets placed & inserted into DB**

##### 6- **Product stock is updated automatically**
---
### **🤝 Admin Workflow**

- Admin can perform all CRUD operations

- Admin can monitor customer orders

- System maintains full order history

---
## 🔧 Project Setup & Configuration

Follow the steps below to configure the project locally.

---

## 1️⃣ Configure the Oracle Database

Update your database connection credentials inside:


### Example:

```java
public interface DBInfo {
    String Dburl   = "jdbc:oracle:thin:@localhost:1521:orcl";
    String DbUname = "system";
    String Dbpwd   = "your_password";
}
```

## 2️⃣ Add Oracle JDBC Driver

Download **ojdbc8.jar** and place it inside:

**WebContent/WEB-INF/lib/**

This JAR is required for Oracle JDBC connectivity. 
If the lib folder doesn't exist, create it manually.

## 3️⃣ Deploy the Project on Apache Tomcat

**1-Open Eclipse → File → Import → Dynamic Web Project**

**2-Attach Apache Tomcat 9 or 10**

**3-Right-click project → Run on Server**

## 4️⃣ Access the Application

Once Tomcat starts successfully, open:


### 👤 Customer Login

```java
http://localhost:8080/ProductApp/CustomerLogin.html
```

### 👨‍💼 Admin Login
```java
http://localhost:8080/ProductApp/AdminLogin.html
```


## 🧑‍💻 Author

### **Mohammed Kaif Dalvi**
**Full Stack Java Developer**
