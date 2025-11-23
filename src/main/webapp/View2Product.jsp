<%@page import="java.util.Iterator"%>
<%@page import="com.pack1.ProductBean"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pack1.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product List</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #f5f7fa;
        margin: 0;
        padding: 0;
    }

    .container {
        width: 90%;
        max-width: 1200px;
        margin: 30px auto;
        text-align: center;
    }

    h2 {
        margin-bottom: 20px;
        color: #333;
    }

    .card-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 20px;
    }

    .card {
        background: #ffffff;
        border-radius: 12px;
        padding: 20px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.08);
        transition: 0.3s;
        border: 1px solid #eee;
    }

    .card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 16px rgba(0,0,0,0.12);
    }

    .product-title {
        font-size: 20px;
        font-weight: bold;
        color: #222;
        margin-bottom: 10px;
    }

    .product-company {
        font-size: 15px;
        color: #666;
        margin-bottom: 8px;
    }

    .details {
        font-size: 16px;
        margin: 6px 0;
        color: #444;
    }

    .btn {
        margin-top: 12px;
        display: inline-block;
        padding: 10px 20px;
        background: #007bff;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        transition: 0.3s;
        font-weight: bold;
    }

    .btn:hover {
        background: #0056cc;
    }

    .empty-msg {
        font-size: 20px;
        color: #777;
        margin-top: 40px;
    }
    
    .logout-btn {
        position: fixed;
        top: 20px;
        right: 20px;
        padding: 10px 18px;
        background: #dc3545;
        color: white;
        text-decoration: none;
        border-radius: 8px;
        font-size: 14px;
        font-weight: bold;
        transition: 0.2s ease-in-out;
        box-shadow: 0 3px 10px rgba(0,0,0,0.15);
    }

    .logout-btn:hover {
        background: #a71d2a;
        transform: translateY(-2px);
    }
</style>

</head>
<body>

<%
    CustomerBean cbean = (CustomerBean) session.getAttribute("cbean");
    ArrayList<ProductBean> al = (ArrayList<ProductBean>) session.getAttribute("ProductList");
%>

<!-- Logout Button -->
<a href="customerlogout" class="logout-btn">🚪 Logout</a>

<div class="container">
    <h2>Hello <%= cbean.getC_fname() %>, Here are Products</h2>

    <%
        if(al == null || al.size() == 0) {
    %>
        <div class="empty-msg">Product Inventory is Empty 😕</div>

    <%
        } else {
    %>

    <div class="card-grid">

        <%
            Iterator<ProductBean> i = al.iterator();
            while(i.hasNext()) {
                ProductBean pb = i.next();
        %>

        <div class="card">
            <div class="product-title"><%= pb.getP_name() %></div>
            <div class="product-company"><%= pb.getP_company() %></div>

            <div class="details">Price: <b>₹<%= pb.getP_price() %></b></div>
            <div class="details">Available Qty: <b><%= pb.getP_qty() %></b></div>

            <a class="btn" href="buy?pcode=<%= pb.getP_code() %>">Buy Now</a>
        </div>

        <% } %>

    </div>

    <% } %>

</div>

</body>
</html>