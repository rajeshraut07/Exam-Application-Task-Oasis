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
<%@ page import="java.util.*" %>


<div class="container">

<h3>Time Left: <span id="timer">60</span> seconds</h3>

<form action="submit" method="post">

<script>
let time = 60;
setInterval(function(){
    time--;
    document.getElementById("timer").innerHTML = time;

    if(time <= 0){
        document.forms[0].submit();
    }
},1000);
</script>

<%
List<Map<String,String>> qs = (List<Map<String,String>>)request.getAttribute("questions");

for(Map<String,String> q : qs){
%>

<div class="question">
<p><b><%= q.get("question") %></b></p>

<label><input type="radio" name="<%= q.get("id") %>" value="<%= q.get("option1") %>"> <%= q.get("option1").replace("<","&lt;").replace(">","&gt;") %></label><br>
<label><input type="radio" name="<%= q.get("id") %>" value="<%= q.get("option2") %>"> <%= q.get("option2").replace("<","&lt;").replace(">","&gt;") %></label><br>
<label><input type="radio" name="<%= q.get("id") %>" value="<%= q.get("option3") %>"> <%= q.get("option3").replace("<","&lt;").replace(">","&gt;") %></label><br>
<label><input type="radio" name="<%= q.get("id") %>" value="<%= q.get("option4") %>"> <%= q.get("option4").replace("<","&lt;").replace(">","&gt;") %></label><br>

<input type="hidden" name="correct_<%= q.get("id") %>" value="<%= q.get("answer") %>">
</div>

<% } %>

<div style="text-align:center;">
    <button type="submit">Submit Exam</button>
</div>

</form>

</div>

</form>
</body>
</html>