<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: #f8d7da;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.box {
    background: #ffffff;
    padding: 30px;
    border-radius: 12px;
    text-align: center;
    width: 350px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.15);
}

h2 {
    color: #b71c1c;
}

p {
    font-size: 16px;
    color: #333;
}

.btn {
    margin-top: 20px;
    display: inline-block;
    padding: 10px 20px;
    background: #007bff;
    color: white;
    text-decoration: none;
    border-radius: 8px;
}
</style>

</head>
<body>

<div class="box">
    <h2>❌ Order Failed!</h2>
    <p><%= request.getAttribute("msg") %></p>

    <a href="view2" class="btn">Back to Products</a>
</div>

</body>
</html>