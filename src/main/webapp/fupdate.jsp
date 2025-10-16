<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Faculty Details</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #E0BBE4; /* Light purple background */
            font-family: 'Poppins', sans-serif;
        }
        h2 {
            color: #6f42c1; /* Darker purple for headings */
            font-weight: bold;
            margin-bottom: 20px;
        }
        .form-control, .form-select {
            border-radius: 25px;
        }
        .btn-primary {
            background-color: #6f42c1; /* Primary button color */
            border-radius: 25px;
        }
        .btn-primary:hover {
            background-color: #5a3181; /* Darker shade on hover */
        }
        .card {
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }
    </style>
</head>

<body>
    <div class="container mt-5">
        <div class="card p-4">
            <h2 class="text-center">Update Faculty Details</h2>
            <%
            String userId = request.getParameter("userId");
            if (userId != null && !userId.isEmpty()) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
                String query = "SELECT * FROM facultyregister WHERE f_id= ?";
                PreparedStatement ps = conn.prepareStatement(query);
                ps.setInt(1, Integer.parseInt(userId));
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
            %>
                <form action="FacultyUpdate" method="post">
                    <input type="hidden" name="input" value="<%= rs.getString("f_id") %>">
                    <!-- Full Name -->
                    <div class="mb-3">
                        <label for="fullName" class="form-label">Full Name</label>
                        <input type="text" class="form-control" name="input1" value="<%= rs.getString("f_name") %>" required>
                    </div>
                    <!-- Department -->
                    <div class="mb-3">
                        <label for="department" class="form-label">Department</label>
                        <select class="form-select" id="department" name="input2" required>
                            <option value="" disabled>Select Department</option>
                            <option value="web development">Web Development</option>
                            <option value="Data Science">Data Science</option>
                            <option value="java full stack development">Java Full Stack Development</option>
                        </select>
                    </div>
                    <!-- Email -->
                    <div class="mb-3">
                        <label for="email" class="form-label">Email</label>
                        <input type="email" class="form-control" name="input3" value="<%= rs.getString("f_email") %>" required>
                    </div>
                    <!-- Phone Number -->
                    <div class="mb-3">
                        <label for="phone" class="form-label">Phone Number</label>
                        <input type="tel" class="form-control" name="input4" value="<%= rs.getString("f_phone_number") %>" pattern="[0-9]{10}" required>
                        <div class="form-text">Enter 10-digit phone number</div>
                    </div>
                    <!-- Qualification -->
                    <div class="mb-3">
                        <label for="qualification" class="form-label">Qualification</label>
                        <input type="text" class="form-control" name="input5" value="<%= rs.getString("f_qualification") %>" required>
                    </div>
                    <!-- Year Of Experience -->
                    <div class="mb-3">
                        <label for="experience" class="form-label">Year Of Experience</label>
                        <input type="text" class="form-control" name="input6" value="<%= rs.getString("f_yearofex") %>" required>
                    </div>
                    <!-- Address -->
                    <div class="mb-3">
                        <label for="address" class="form-label">Address</label>
                        <input type="text" class="form-control" name="input7" value="<%= rs.getString("f_address") %>" required>
                    </div>
                    <div class="mb-3">
                        <label for="Password" class="form-label">Password</label>
                        <input type="password" class="form-control" name="input8" value="<%= rs.getString("paasword") %>" required>
                    </div>
                    <!-- Submit Button -->
                    <div class="d-flex justify-content-end">
                        <button type="submit" class="btn btn-primary">Update Details</button>
                    </div>
                </form>
                <%
                } 
                conn.close();
            } else {
                out.println("<script>alert('Invalid User ID');window.location='updatef.jsp';</script>");
            }
            %>
        </div>
    </div>
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>
