<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fancy Student Details</title>

    <!-- Bootstrap CSS (CDN) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- CSS Animations Library -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

    <!-- Custom Internal CSS -->
    <style>
        body {
            background-color: #f3e7fe;
            font-family: 'Arial', sans-serif;
            padding: 20px;
            animation: fadeIn 1s ease-in-out;
        }

        /* Fade-in animation */
        @keyframes fadeIn {
            0% {
                opacity: 0;
            }
            100% {
                opacity: 1;
            }
        }

        h1 {
            font-weight: bold;
            color: #6f42c1;
            text-transform: uppercase;
            letter-spacing: 2px;
            animation: fadeInDown 1s ease-in-out;
        }

        /* Custom animations for headings and tables */
        @keyframes fadeInDown {
            from {
                opacity: 0;
                transform: translateY(-50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .table-container {
            margin-top: 30px;
            background-color: #fff;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0px 5px 25px rgba(0, 0, 0, 0.2);
            animation: zoomIn 1s ease;
        }

        @keyframes zoomIn {
            from {
                transform: scale(0.9);
                opacity: 0;
            }
            to {
                transform: scale(1);
                opacity: 1;
            }
        }

        .table {
            margin-top: 20px;
            border-radius: 10px;
            animation: slideUp 1.5s ease;
        }

        @keyframes slideUp {
            from {
                transform: translateY(100px);
                opacity: 0;
            }
            to {
                transform: translateY(0);
                opacity: 1;
            }
        }

        .table th {
            background-color: #6f42c1;
            color: white;
            text-transform: uppercase;
            padding: 15px;
            font-size: 16px;
            letter-spacing: 1px;
        }

        .table td {
            vertical-align: middle;
            font-size: 14px;
            font-weight: 500;
        }

        /* Fancy hover effect on table rows */
        .table tbody tr {
            transition: all 0.3s ease-in-out;
        }

        .table tbody tr:hover {
            background-color: #f2f2f2;
            transform: scale(1.02);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        /* Buttons with hover effects */
        .btn {
            transition: all 0.3s ease;
            border-radius: 30px;
            font-size: 14px;
            font-weight: bold;
        }

        .btn-danger {
            background-color: #dc3545;
        }

        .btn-warning {
            background-color: #ffc107;
        }

        .btn-success {
            background-color: #28a745;
        }

        /* Animated Button Hover */
        .btn:hover {
            transform: scale(1.1);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
        }

        .btn-lg {
            padding: 12px 30px;
            font-size: 18px;
            text-transform: uppercase;
        }

        /* Add a glow effect to "Add New Student" button */
        .glowing-btn {
            background: linear-gradient(90deg, #6a11cb, #2575fc);
            color: #fff;
            border: none;
            box-shadow: 0 5px 15px rgba(0, 123, 255, 0.4);
        }

        .glowing-btn:hover {
            box-shadow: 0 10px 30px rgba(0, 123, 255, 0.6);
        }
    </style>
</head>

<body>
    <div class="container">
        <h1 class="text-center animate__animated animate__fadeInDown pt-5 pb-5">Student Details</h1>

        <div class="table-container animate__animated animate__zoomIn">
            <table class="table table-bordered table-striped text-center">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>First Name</th>
                        <th>Last Name</th>
                        <th>Email</th>
                        <th>Gender</th>
                        <th>Date of Birth</th>
                        <th>Delete</th>
                        <th>Update</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
                        PreparedStatement ps = conn.prepareStatement("SELECT * FROM studentregistration");
                        ResultSet rs = ps.executeQuery();

                        while (rs.next()) {
                            String id = rs.getString("s_id");
                    %>
                    <tr>
                        <td><%= rs.getString("s_id") %></td>
                        <td><%= rs.getString("s_fname") %></td>
                        <td><%= rs.getString("s_lname") %></td>
                        <td><%= rs.getString("s_email") %></td>
                        <td><%= rs.getString("s_gender") %></td>
                        <td><%= rs.getString("date") %></td>
                        <td>
                            <a class="btn btn-danger p-2" href="studentDelete.jsp?id=<%= id %>">Delete</a>
                        </td>
                        <td>
                            <form action="studentupdateform.jsp" method="post">
                                <input type="hidden" name="userId" value="<%= id %>">
                                <button type="submit" class="btn btn-warning p-2">Update</button>
                            </form>
                        </td>
                    </tr>
                    <%
                        }
                        conn.close();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                    %>
                </tbody>
            </table>
        </div>

        <!-- Add New Student Button with Glowing Effect -->
        <div class="text-center mt-4">
            <a class="btn glowing-btn btn-lg m-2" href="fancyRegistrationform.jsp">Add New Student</a>
             <a class="btn glowing-btn btn-lg" href="dashboard.jsp">Home</a>
        </div>
    </div>

    <!-- Bootstrap JavaScript Bundle (for Bootstrap functionality) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>
