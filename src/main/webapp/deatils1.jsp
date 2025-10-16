<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
table, th, td {
  border: 1px solid black;
  border-collapse: collapse;
}
</style>
</head>
<body>
<h1>Application Details</h1>
<table>
<thead>
<tr>
<th>student ID</th>
<th>Student Name</th>
<th>Student age</th>
<th>Student address</th>
<th>delete</th>
<th>Update</th>
</tr>
</thead>
<tbody>
 <%
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/data", "root", "root");
            PreparedStatement ps = conn.prepareStatement("select * from info");
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                String sr = rs.getString("sr");
                
      %>
                      
                        <tr>
                            <th><%=rs.getString("sr") %></th>
                            <td><%=rs.getString("name") %>  </td>
                            <td><%=rs.getInt("age")%></td>
                            <td><%=rs.getString("address") %></td>
                            <td>
                            <a href="infodelete.jsp?sr=<%= sr %>">Delete</a>
                        </td>
                        <td>
                            <form action="infoupdate.jsp" method="post">
                                <input type="hidden" name="sr" value="<%= sr %>">
                                <button type="submit" >Update</button>
                            </form>
                        </td>
                            
                        </tr>
                         <%
            }
            rs.close();
            ps.close();
            conn.close();
        %>
</tbody>
</table>

</body>
</html>