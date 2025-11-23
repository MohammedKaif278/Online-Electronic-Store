<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Successful</title>
<style>
.box {
    width: 350px;
    margin: 60px auto;
    padding: 25px;
    background: #fff;
    border-radius: 12px;
    text-align: center;
    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
    font-family: Arial;
}
button {
    width: 100%;
    padding: 12px;
    margin-top: 15px;
    background: #007bff;
    color: white;
    font-size: 16px;
    border-radius: 8px;
}
</style>
</head>
<body>

<div class="box">
    <h2>Order Placed 🎉</h2>

    <p>Your order for <b><%= request.getAttribute("pname") %></b> is confirmed.</p>
    <p><b>Total Amount:</b> ₹<%= request.getAttribute("total") %></p>

    <form action="view2">
        <button type="submit">Continue Shopping</button>
    </form>
</div>

</body>
</html>