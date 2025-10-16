<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Simple Attendance Record</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="container mt-5">
    <h2 class="text-center mb-4">Attendance Record</h2>
    <table class="table table-bordered table-striped">
        <thead class="table-light">
            <tr>
                <th>Student ID</th>
                <th>Name</th>
                <th>Date</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
        <%
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
            PreparedStatement ps = conn.prepareStatement("select * from attendance");
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                String id = rs.getString("a_id");
                String Status = rs.getString("status");
        %>
            <tr>
                <td><%= rs.getString("s_id") %></td>
                <td><%= rs.getString("s_name") %></td>
                <td><%= rs.getString("date") %></td>
                <td><span class="badge p-2 <%= Status.equals("present") ? "bg-success" : "bg-danger" %>">
                    <%= Status.equals("present") ? "Present" : "Absent" %></span></td>
            </tr>
        <%
            }
            rs.close();
            ps.close();
            conn.close();
        %>
        </tbody>
    </table>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
