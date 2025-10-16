<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
int count=0;
Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
PreparedStatement ps = conn.prepareStatement(" SELECT COUNT(*) AS total FROM  facultyregister");
ResultSet rs = ps.executeQuery();
if(rs.next())
{
	count=rs.getInt("total");
}
%>
<h1><%=count %></h1>
</body>
</html>