<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background: #f5f7fa;
    }

    .container {
        width: 350px;
        background: #ffffff;
        margin: 80px auto;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        text-align: center;
    }

    h2 {
        margin-bottom: 15px;
        color: #333;
    }

    .welcome {
        font-size: 18px;
        margin-bottom: 25px;
        color: #444;
        font-weight: 500;
    }

    .btnbox {
        display: flex;
        flex-direction: column;
        gap: 15px;
    }

    a {
        display: block;
        padding: 12px;
        text-decoration: none;
        color: white;
        background: #007bff;
        border-radius: 8px;
        font-size: 16px;
        transition: 0.3s;
        font-weight: bold;
    }

    a:hover {
        background: #0056b3;
        transform: translateY(-2px);
    }

    .logout {
        background: #dc3545;
    }

    .logout:hover {
        background: #a71d2a;
    }
</style>
</head>
<body>
	
	<div class="container">
	
		<% String msg=(String)request.getAttribute("msg");
			//out.println(msg);
			//response.sendError(405,msg);
			//response.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED,msg);
		%>
		  <div class="welcome">
		<%=msg %><br><br>
		</div>
	
	
		<div class="btnbox">
            <a href="AddProduct.html">➕ Add Product</a>
            <a href="view1">📦 View Product</a>
            <a href="viewOrders" class="btn">View Orders</a>
            <a class="logout" href="logout">🚪 Logout</a>
        </div>
        </div>
</body>
</html>