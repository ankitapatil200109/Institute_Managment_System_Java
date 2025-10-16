
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Faculty Details</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

    <div class="container mt-5">
        <h2 class="mb-4">Update Faculty Details</h2>

        <%
            Connection conn = null;
            PreparedStatement ps = null;
            ResultSet rs = null;
            String facultyId = request.getParameter("f_id");  // Get faculty ID from a query parameter or form submission
            boolean facultyFound = false;  // Flag to check if faculty exists

            try {
                // Database connection
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");

                if (facultyId != null && !facultyId.isEmpty()) {
                    ps = conn.prepareStatement("SELECT * FROM facultyregister WHERE f_id = ?");
                    ps.setString(1, facultyId);

                    rs = ps.executeQuery();

                    if (rs.next()) {
                        facultyFound = true;
                        String department = rs.getString("f_department");
        %>

        <!-- Form to update faculty details -->
        <form action="FacultyUpdate" method="post">
            <!-- ID (Hidden field for safety) -->
            <input type="hidden" name="f_id" value="<%= rs.getString("f_id") %>">

            <!-- Name -->
            <div class="mb-3 row">
                <label for="fullName" class="col-sm-2 col-form-label">Full Name</label>
                <div class="col-sm-10">
                    <input type="text" class="form-control" name="f_name" value="<%= rs.getString("f_name") %>" required>
                </div>
            </div>

            <!-- Department -->
            <div class="mb-3 row">
                <label for="department" class="col-sm-2 col-form-label">Department</label>
                <div class="col-sm-10">
                    <select class="form-select" id="department" name="f_department" required>
                        <option value="" selected hidden>Select Department</option>
                        <option value="web development" <%= department.equals("web development") ? "selected" : "" %>>Web development</option>
                        <option value="Data Science" <%= department.equals("Data Science") ? "selected" : "" %>>Data Science</option>
                        <option value="java full stack development" <%= department.equals("java full stack development") ? "selected" : "" %>>Java Full Stack Development</option>
                    </select>
                </div>
            </div>

            <!-- Email -->
            <div class="mb-3 row">
                <label for="email" class="col-sm-2 col-form-label">Email</label>
                <div class="col-sm-10">
                    <input type="email" class="form-control" name="f_email" value="<%= rs.getString("f_email") %>" required>
                </div>
            </div>

            <!-- Phone Number -->
            <div class="mb-3 row">
                <label for="phone" class="col-sm-2 col-form-label">Phone Number</label>
                <div class="col-sm-10">
                    <input type="tel" class="form-control" name="f_phone_number" value="<%= rs.getString("f_phone_number") %>" pattern="[0-9]{10}" required>
                    <div class="form-text">Enter 10-digit phone number</div>
                </div>
            </div>

            <!-- Qualification -->
            <div class="mb-3 row">
                <label for="qualification" class="col-sm-2 col-form-label">Qualification</label>
                <div class="col-sm-10">
                    <input type="text" class="form-control" name="f_qualification" value="<%= rs.getString("f_qualification") %>" required>
                </div>
            </div>

            <!-- Years of Experience -->
            <div class="mb-3 row">
                <label for="yearOfEx" class="col-sm-2 col-form-label">Years of Experience</label>
                <div class="col-sm-10">
                    <input type="text" class="form-control" name="f_yearofex" value="<%= rs.getString("f_yearofex") %>" required>
                </div>
            </div>

            <!-- Address -->
            <div class="mb-3 row">
                <label for="address" class="col-sm-2 col-form-label">Address</label>
                <div class="col-sm-10">
                    <input type="text" class="form-control" name="f_address" value="<%= rs.getString("f_address") %>" required>
                </div>
            </div>

            <!-- Submit Button -->
            <div class="d-flex justify-content-end">
                <button type="submit" class="btn btn-primary">Update Details</button>
            </div>
        </form>

        <%
                    } else {
                        // No faculty found
                        facultyFound = false;
                    }
                } else {
                    out.println("<div class='alert alert-danger'>Invalid faculty ID.</div>");
                }
            } catch (Exception e) {
                out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
            } finally {
                // Close resources
                if (rs != null) try { rs.close(); } catch (SQLException e) { }
                if (ps != null) try { ps.close(); } catch (SQLException e) { }
                if (conn != null) try { conn.close(); } catch (SQLException e) { }
            }

            if (!facultyFound) {
                out.println("<div class='alert alert-danger'>No faculty found with the provided ID.</div>");
            }
        %>
    </div>
</body>

</html>
