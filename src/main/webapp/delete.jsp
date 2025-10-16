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
      String id = request.getParameter("id");
      Class.forName("com.mysql.cj.jdbc.Driver");
      Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject" , "root" , "root");
      PreparedStatement ps = conn.prepareStatement("delete from facultyregister where f_id=?");
      ps.setString(1, id);
      ps.executeUpdate();
      response.sendRedirect("updatef.jsp");
   %>
</body>
</html>