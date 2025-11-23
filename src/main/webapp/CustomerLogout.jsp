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
	<%
		session.invalidate();
	out.println("<h1>Customer Logout Successfully!!!</h1><br><br> ");
	%>
	<%@ include file="index.html" %>
</body>
</html>