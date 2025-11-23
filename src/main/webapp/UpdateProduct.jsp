<%-- 

<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
.btnbox{
display:flex;
justify-content:center;

gap:20px;
}

a{
width: 150px;
border: 2px solid black;
color:white;
text-decoration:none;
Background-color:black;
}
</style>
</head>
<body>
	<center>
		<h1>
			<%
				AdminBean abean=(AdminBean)session.getAttribute("AdminBean");
				String data=(String)request.getAttribute("msg");
				out.println("Hello "+abean.getA_fname()+"<br><br>");
				out.println(data+"<br><br>");
			%>
			<div class="btnbox">
		<a href="AddProduct.html">Add Product</a><br><br>
		<a href="view1">View Product</a><br><br>
		<a href="logout">Logout</a><br><br>
		</div>
		</h1>
</body>
</html>

--%>

<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Message</title>

<style>
    
    
        /* Popup (toast) container */
.toast {
    position: fixed;
    top: 20px;
    right: 20px;
    background: #333;
    color: white;
    padding: 15px 25px;
    border-radius: 8px;
    font-size: 16px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.2);
    opacity: 0;
    transform: translateY(-30px);
    transition: all 0.4s ease;
    z-index: 9999;
}

/* Show the popup */
.toast.show {
    opacity: 1;
    transform: translateY(0);
}
    
    
    
</style>

</head>
<body>

<%
    AdminBean abean = (AdminBean)session.getAttribute("AdminBean");
    String data = (String)request.getAttribute("msg");
%>



    

    <!-- Popup container -->
<div id="popup" class="toast">
   Hello  Mr. <%= abean.getA_fname() %> 👋 <%= data %>  👋
</div>

<script>
// Show popup after page loads
window.onload = function() {
    const pop = document.getElementById("popup");
    pop.classList.add("show");

    // Hide after 3 seconds
    setTimeout(() => {
        pop.classList.remove("show");
    }, 3000);
};
</script>


    


	
	<jsp:include page="AdminHome.jsp" />

</body>
</html>
