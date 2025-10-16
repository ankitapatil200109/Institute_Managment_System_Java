<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
      String sr = request.getParameter("sr");
      Class.forName("com.mysql.cj.jdbc.Driver");
      Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/data" , "root" , "root");
      PreparedStatement ps = conn.prepareStatement("delete from info where sr=?");
      ps.setString(1, sr);
      ps.executeUpdate();
      response.sendRedirect("deatils1.jsp");
   %>

</body>
</html>