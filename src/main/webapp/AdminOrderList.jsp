<%@page import="com.pack1.OrderDetailsBean"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.util.*"%>



<!DOCTYPE html>
<html>
<head>
<title>Order List</title>

<style>
body {
    background: #f4f6f9;
    font-family: Arial;
    padding: 20px;
}

.table-container {
    width: 90%;
    margin: auto;
    background: #fff;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 15px;
}

th, td {
    padding: 12px;
    text-align: center;
    border-bottom: 1px solid #ddd;
}

th {
    background: #4e73df;
    color: #fff;
    font-size: 16px;
}

tr:hover {
    background: #f1f5ff;
}

.heading {
    text-align: center;
    font-size: 26px;
    margin-bottom: 15px;
}
</style>

</head>

<body>

<div class="table-container">

<h2 class="heading">📦 Customer Order List</h2>

<table>
    <tr>
        <th>Customer Name</th>
        <th>Mobile</th>
        <th>Product Code</th>
        <th>Qty</th>
        <th>Total Amount</th>
        <th>Order Date</th>
    </tr>

    <%
        ArrayList<OrderDetailsBean> list =
            (ArrayList<OrderDetailsBean>) request.getAttribute("OrderList");

        if (list != null) {
            for (OrderDetailsBean o : list) {
    %>

    <tr>
        <td><%= o.getFname() %> <%= o.getLname() %></td>
        <td><%= o.getPhno() %></td>
        <td><%= o.getPcode() %></td>
        <td><%= o.getPqty() %></td>
        <td>₹ <%= o.getTotal() %></td>
        <td><%= o.getOrderDate() %></td>
    </tr>

    <%  }} %>

</table>

</div>

</body>
</html>
