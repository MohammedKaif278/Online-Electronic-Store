<%-- 
<%@page import="com.pack1.ProductBean"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="EditProduct.css"> 
</head>
<body>
	<center>
	<h1>
		<%
			AdminBean abean=(AdminBean)session.getAttribute("AdminBean");
			ProductBean pb=(ProductBean)request.getAttribute("pbitem");
			out.println("Hello "+abean.getA_fname()+" please edit<br><br>");
			
		%>
		</h1>
		<div class="container">
		<div class="ProductBox">
			<h1>Edit Product</h1>
			
		<form action="update" method="post">
			<div class="input-group">
					<label>Product Price : </label>
					<input type="text" name="pprice" value="<%=pb.getP_price() %>">
					
				</div>
				
				<div class="input-group">
					<label>Product Quantity : </label>
					<input type="text" name="pqty" value="<%=pb.getP_qty() %>">
				</div>
				<div>
					<input type="hidden" name="pcode" value="<%=pb.getP_code() %>">
				</div>
				<button type="submit" value="EditProduct" class="btn">Update Product</button>
		</form>
		</div>
	</div>
	
</body>
</html>

--%>


<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Product</title>

<style>

    body {
        margin: 0;
        padding: 0;
        font-family: "Poppins", sans-serif;
        background: #f3f4f6;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .card {
        background: #ffffff;
        width: 360px;
        padding: 25px 30px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.1);
        border-radius: 12px;
        text-align: center;
        animation: fadeIn 0.5s ease-in-out;
    }

    h2 {
        margin-bottom: 20px;
        color: #333;
        font-weight: 600;
        font-size: 22px;
    }

    .input-group {
        text-align: left;
        margin-bottom: 15px;
    }

    .input-group label {
        font-size: 14px;
        font-weight: 600;
        color: #444;
    }

    .input-group input {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 15px;
        outline: none;
        transition: 0.2s;
    }

    .input-group input:focus {
        border-color: #4e73df;
        box-shadow: 0 0 4px rgba(78,115,223,0.4);
    }

    .btn {
        width: 100%;
        padding: 10px;
        border: none;
        background: #4e73df;
        color: white;
        font-size: 16px;
        border-radius: 8px;
        cursor: pointer;
        transition: 0.3s;
        margin-top: 10px;
    }

    .btn:hover {
        background: #2e59d9;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(15px); }
        to { opacity: 1; transform: translateY(0); }
    }

</style>

</head>
<body>

    <%
        AdminBean abean = (AdminBean)session.getAttribute("AdminBean");
        ProductBean pb = (ProductBean)request.getAttribute("pbitem");
    %>

    <div class="card">
        <h2>Edit Product</h2>

        <p style="color:#666; font-size:14px; margin-bottom:20px;">
            Hello <b><%=abean.getA_fname()%></b>, update product details
        </p>

        <form action="update" method="post">

            <div class="input-group">
                <label>Product Price</label>
                <input type="text" name="pprice" value="<%=pb.getP_price()%>">
            </div>

            <div class="input-group">
                <label>Product Quantity</label>
                <input type="text" name="pqty" value="<%=pb.getP_qty()%>">
            </div>

            <input type="hidden" name="pcode" value="<%=pb.getP_code()%>">

            <button type="submit" class="btn">Update Product</button>
        </form>
    </div>

</body>
</html>

