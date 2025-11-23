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
<h3>


	<div>
	
	<%
	String data=(String)request.getAttribute("msg");
	out.println("<h1> "+ data +"</h1>");
	%>
	</div>
	</h3>
		
	<jsp:include page="CustomerLogin.html" />
</body>
</html>