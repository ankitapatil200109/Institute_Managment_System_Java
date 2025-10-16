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
<%@ page import="java.sql.*" %>
<h1>Update User Details</h1>

<%
    String sr = request.getParameter("sr");

    if (sr != null && !sr.isEmpty()) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/data", "root", "root");
            String query = "SELECT * FROM info WHERE sr = ?";
            PreparedStatement ps = conn.prepareStatement(query);
            ps.setInt(1, Integer.parseInt(sr));
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
%>
<form action="infoupdate" method="post">
    <input type="hidden" name="sr" value="<%= rs.getInt("sr") %>">
    <input type="text" name="name" value="<%= rs.getString("name") %>" placeholder="Enter Name">
    <br><br>
    <input type="text" name="age" value="<%= rs.getString("age") %>" placeholder="Enter Age">
    <br><br>
    <input type="text" name="address" value="<%= rs.getString("address") %>" placeholder="Enter Address">
    <br><br>
    <button type="submit">Save Changes</button>
</form>
<%
            }
            conn.close();
        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    } else {
        out.println("<script>alert('Invalid Record ID'); window.location='deatils1.jsp';</script>");
    }
%>


  

</body>
</html>