<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
  String Name = (String) session.getAttribute("fname");
  String lname = (String) session.getAttribute("lname");

%>
   <h1>Profile WelCome : <%= Name %> </h1>
   <p> Name : <%= Name %> </p>
   <p> SurName : <%= lname %> </p>
</body>
</html>