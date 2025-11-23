<%@page import="com.pack1.ProductBean"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>


<%
    ProductBean pb = (ProductBean) request.getAttribute("product");
%>

<!DOCTYPE html>
<html>
<head>
<title>Buy Product</title>

<style>

    body {
        margin: 0;
        padding: 0;
        background: #f5f7fa;
        font-family: "Poppins", sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .card {
        background: #ffffff;
        width: 380px;
        padding: 30px;
        border-radius: 16px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        animation: fadeIn 0.5s ease-in-out;
        text-align: center;
    }

    h2 {
        color: #333;
        margin-bottom: 20px;
        font-size: 26px;
        font-weight: 700;
    }

    .details {
        margin: 12px 0;
        font-size: 17px;
        color: #444;
        font-weight: 500;
    }

    .details span {
        color: #111;
        font-weight: 600;
    }

    .input-group {
        text-align: left;
        margin-top: 20px;
    }

    .input-group label {
        font-size: 15px;
        font-weight: 600;
        color: #444;
    }

    .input-group input {
        width: 100%;
        padding: 12px;
        border-radius: 10px;
        border: 1px solid #ccc;
        font-size: 16px;
        margin-top: 8px;
        outline: none;
        transition: 0.25s;
    }

    .input-group input:focus {
        border-color: #4e73df;
        box-shadow: 0 0 5px rgba(78,115,223,0.4);
    }

    .btn {
        width: 100%;
        margin-top: 25px;
        padding: 14px;
        border: none;
        background: linear-gradient(135deg, #4e73df, #3756c6);
        color: white;
        font-size: 17px;
        border-radius: 50px;
        cursor: pointer;
        font-weight: 600;
        transition: 0.3s ease;
    }

    .btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 18px rgba(0,0,0,0.2);
        background: linear-gradient(135deg, #3756c6, #223a9c);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

</style>

</head>

<body>
<div class="card">

    <h2>Buy Product</h2>

    <div class="details"><b>Name:</b> <span><%= pb.getP_name() %></span></div>
    <div class="details"><b>Price:</b> <span>₹<%= pb.getP_price() %></span></div>
    <div class="details"><b>Available:</b> <span><%= pb.getP_qty() %></span></div>

    <form action="buy" method="post">

        <input type="hidden" name="pcode" value="<%= pb.getP_code() %>">

        <div class="input-group">
            <label>Enter Quantity:</label>
            <input type="number" 
                   name="qty" 
                   min="1" 
                   max="<%= pb.getP_qty() %>" 
                   placeholder="Enter Quantity" 
                   required>
        </div>

        <button type="submit" class="btn">Buy Now</button>

    </form>

</div>

</body>
</html>