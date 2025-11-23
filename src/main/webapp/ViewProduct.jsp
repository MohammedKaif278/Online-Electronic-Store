<%--  /*
<%@page import="java.util.Iterator"%>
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
</head>
<body>
	<center>
		<h1>
			<%
				AdminBean abean=(AdminBean)session.getAttribute("AdminBean");
				ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("ProductList");
				out.println("Hello "+abean.getA_fname()+" these are your product details<br><br>");
				
				if(al.size()==0)
				{
					out.println("Product Inventory is Empty :");					
				}
				else
				{
					Iterator<ProductBean> i=al.iterator();
					out.println("<table border='1' cellpadding='10' cellspacing='0' style='border-collapse: collapse;'> "
					+""+"<tr  style='background-color: #f2f2f2;'> <th>Product Code</th> <th>Product Name</th> <th>Product Company</th> <th>Product Price</th> <th>Product Quantity</th> <th>Edit</th> <th>Delete</th> </tr>");
					while(i.hasNext())
					{
						ProductBean pb=i.next();
						
						out.println("<tr> <td>"+pb.getP_code()+"</td> <td>"+pb.getP_name()+"</td> <td>"+pb.getP_company()
						+"</td> <td>"+pb.getP_price()+"</td> <td>"+pb.getP_qty()+"</td> <td><a href='edit?pcode="+pb.getP_code()
						+"'>Edit</a></td>  <td><a href='delete?pcode="+pb.getP_code()+"'>Delete</a></td> </tr> ");
						
						//out.println(pb.getP_code()+" "+pb.getP_name()+" "+pb.getP_company()+" "+pb.getP_price()+" "+pb.getP_qty()+" "
						//+"<a href='edit?pcode="+pb.getP_code()+"'>Edit</a>"+" "
						//+"<a href='delete?pcode="+pb.getP_code()+"'>Delete</a>"+"<br><br> ");
					}
					out.println("</table>");
				}
				
			%>
		</h1>	 
</body>
</html>
*/--%>


<%@page import="java.util.Iterator"%>
<%@page import="com.pack1.ProductBean"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Product View</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: #eef2f3;
        margin: 0;
        padding: 20px;
        display: flex;
        justify-content: center;
    }

    .container {
        width: 90%;
        background: #fff;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 8px 25px rgba(0,0,0,0.1);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        color: #444;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        overflow: hidden;
        border-radius: 10px;
    }

    th {
        background: #4a90e2;
        color: white;
        padding: 12px;
        font-size: 15px;
    }

    td {
        padding: 12px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }

    tr:hover {
        background: #f1f7ff;
    }

    .btn-edit {
        padding: 6px 12px;
        background: #28a745;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-size: 14px;
    }

    .btn-edit:hover {
        background: #1e7e34;
    }

    .btn-delete {
        padding: 6px 12px;
        background: #dc3545;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-size: 14px;
    }

    .btn-delete:hover {
        background: #b51d2b;
    }
</style>

</head>
<body>

<div class="container">

<%
    AdminBean abean = (AdminBean) session.getAttribute("AdminBean");
    ArrayList<ProductBean> al = (ArrayList<ProductBean>) session.getAttribute("ProductList");
%>

<h2>Hello <%= abean.getA_fname() %>, here are your product details:</h2>

<%
    if (al.size() == 0) {
%>

<h3 style="text-align:center; color:#777;">Product Inventory is Empty</h3>

<%
    } else {
%>

<table>
    <tr>
        <th>Product Code</th>
        <th>Product Name</th>
        <th>Company</th>
        <th>Price</th>
        <th>Quantity</th>
        <th>Edit</th>
        <th>Delete</th>
    </tr>

<%
        Iterator<ProductBean> i = al.iterator();
        while (i.hasNext()) {
            ProductBean pb = i.next();
%>

    <tr>
        <td><%= pb.getP_code() %></td>
        <td><%= pb.getP_name() %></td>
        <td><%= pb.getP_company() %></td>
        <td><%= pb.getP_price() %></td>
        <td><%= pb.getP_qty() %></td>

        <td>
            <a class="btn-edit" href="edit?pcode=<%= pb.getP_code() %>">Edit</a>
        </td>

        <td>
            <a class="btn-delete" href="delete?pcode=<%= pb.getP_code() %>">Delete</a>
        </td>
    </tr>

<%
        }
%>

</table>

<%
    }
%>

</div>

</body>
</html>
