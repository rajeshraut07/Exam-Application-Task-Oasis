<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="css/style.css">
</head>
<body>


<div class="container">
    <h2>Your Score: ${score}</h2>

    <div style="text-align:center;">
        <a href="dashboard.jsp" class="btn">Go Home</a>
        <a href="<%= request.getContextPath() %>/logout" class="btn">Logout</a>
    </div>
</div>
</body>
</html>