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
    // Retrieve parameters from the request
    String sr = request.getParameter("sr");
    String name = request.getParameter("input1");
    String ageParam = request.getParameter("input2");
    String address = request.getParameter("input3");

    // Validate `sr`
    if (sr == null || sr.trim().isEmpty()) {
        out.println("<script>alert('Invalid Record ID. Please provide a valid ID.'); window.location='deatils1.jsp';</script>");
        return;
    }

    // Validate `name`
    if (name == null || name.trim().isEmpty()) {
        out.println("<script>alert('Name field cannot be empty. Please provide a valid name.'); window.location='deatils1.jsp';</script>");
        return;
    }

    // Validate `address`
    if (address == null || address.trim().isEmpty()) {
        out.println("<script>alert('Address field cannot be empty. Please provide a valid address.'); window.location='deatils1.jsp';</script>");
        return;
    }

    // Validate and parse `age`
    int age;
    try {
        if (ageParam == null || ageParam.trim().isEmpty()) {
            throw new NumberFormatException("Age is empty.");
        }
        age = Integer.parseInt(ageParam);
    } catch (NumberFormatException e) {
        out.println("<script>alert('Invalid age format. Age must be a number.'); window.location='deatils1.jsp';</script>");
        return;
    }

    // Perform database operations
    try {
        // Load MySQL JDBC driver
        Class.forName("com.mysql.cj.jdbc.Driver");

        // Establish database connection
        try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/data", "root", "root");
             PreparedStatement ps = conn.prepareStatement("UPDATE info SET name = ?, age = ?, address = ? WHERE sr = ?")) {

            // Set query parameters
            ps.setString(1, name);
            ps.setInt(2, age);
            ps.setString(3, address);
            ps.setInt(4, Integer.parseInt(sr));

            // Execute the update query
            int rowsUpdated = ps.executeUpdate();

            if (rowsUpdated > 0) {
                out.println("<script>alert('Record updated successfully.'); window.location='deatils1.jsp';</script>");
            } else {
                out.println("<script>alert('No matching record found for the provided ID.'); window.location='deatils1.jsp';</script>");
            }
        }
    } catch (Exception e) {
        // Log error for debugging
        e.printStackTrace();
        // Show user-friendly error message
        out.println("<script>alert('An error occurred while updating the record. Please try again later.'); window.location='deatils1.jsp';</script>");
    }
%>


</body>
</html>