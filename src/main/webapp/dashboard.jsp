<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Enhanced Admin Dashboard</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome CSS -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f8f9fa;
            transition: background-color 0.3s ease;
        }

        .sidebar {
            height: 100vh;
            width: 200px;
            position: fixed;
            top: 0;
            left: 0;
            background-color: #343a40;
            padding-top: 20px;
            transition: width 0.3s ease;
        }

        .sidebar:hover {
            width: 220px; /* Expand on hover */
        }

        .sidebar a {
            padding: 10px;
            font-size: 16px;
            color: #ddd;
            display: flex; /* Use flexbox for alignment */
            align-items: center; /* Center vertically */
            text-decoration: none;
            transition: background-color 0.3s ease, color 0.3s ease;
        }

        .sidebar a i {
            margin-right: 10px; /* Space between icon and text */
        }

        .sidebar a:hover {
            background-color: #495057;
            color: #fff;
        }

        .main-content {
            margin-left: 200px;
            padding: 20px;
            transition: margin-left 0.3s ease;
        }

        .card {
            margin-bottom: 20px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        }

        .logo {
            width: 200px; /* Adjust logo size */
            margin: 10px auto; /* Center logo */
            display: block; /* Center the logo */
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .sidebar {
                width: 100px; /* Smaller sidebar on smaller screens */
            }

            .sidebar a {
                font-size: 14px;
            }

            .main-content {
                margin-left: 100px;
            }

            .card {
                margin-bottom: 15px;
            }
        }
    </style>
</head>

<body>



<%
int totalstudent = 0;
Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
PreparedStatement ps1 = conn1.prepareStatement("SELECT COUNT(*) AS total FROM studentregistration");
ResultSet rs1 = ps1.executeQuery();
if (rs1.next()) {
    totalstudent = rs1.getInt("total");
}
%>

<%
int totalAmount = 0;
Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn2 = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
PreparedStatement ps2 = conn2.prepareStatement("SELECT SUM(paid_amount) AS total FROM fee");
ResultSet rs2 = ps2.executeQuery();
if (rs2.next()) {
    totalAmount = rs2.getInt("total");
}
%>

<!-- Sidebar -->
<div class="sidebar">
    <img src="imges/logo.PNG" alt="Logo" class="logo"> <!-- Add your logo here -->
    <a href="#dashboard"><i class="fas fa-tachometer-alt"></i>Dashboard</a>
    <a href="studentUpdate.jsp"><i class="fas fa-user-graduate"></i>Student</a>
    <a href="updatef.jsp"><i class="fas fa-user-tie"></i>Staff</a>
    <a href="FeeDetails.jsp"><i class="fas fa-dollar-sign"></i>Fee</a>
    <a href="Department.jsp"><i class="fas fa-building"></i>Department</a>
    <a href="index.jsp"><i class="fas fa-sign-out-alt"></i>Logout</a>
</div>

<!-- Main Content -->
<div class="main-content">
    <h1 class="mb-4">Admin Dashboard</h1>

    <!-- Card Section -->
    <div class="row">
        <div class="col-md-3">
            <div class="card text-white bg-primary mb-3">
                <div class="card-body">
                    <h5 class="card-title">Total Teachers</h5>
                    <p class="card-text"><%= totalstudent %></p>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-white bg-success mb-3">
                <div class="card-body">
                    <h5 class="card-title">Total Students</h5>
                    <p class="card-text"><%= totalstudent %></p>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-white bg-danger mb-3">
                <div class="card-body">
                    <h5 class="card-title">Total Amount</h5>
                    <p class="card-text"><%= totalAmount %></p>
                </div>
            </div>
        </div>
    </div>

    <!-- Simple Table Section -->
    <div class="card">
        <div class="card-header">
            Last Recent Users
        </div>
        <div class="card-body">
            <table class="table table-bordered">
                <thead>
                    <tr>
                        <th>Student ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Gender</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn3 = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
                    PreparedStatement ps3 = conn3.prepareStatement("SELECT * FROM studentregistration ORDER BY s_id DESC LIMIT 5");
                    ResultSet rs3 = ps3.executeQuery();
                    while (rs3.next()) {
                        String id = rs3.getString("s_id");
                    %>
                    <tr>
                        <td><%= rs3.getString("s_id") %></td>
                        <td><%= rs3.getString("s_fname") %> <%= rs3.getString("s_lname") %></td>
                        <td><%= rs3.getString("s_email") %></td>
                        <td><%= rs3.getString("s_gender") %></td>
                        <td><%= rs3.getString("date") %></td>
                    </tr>
                    <%
                    }
                    rs3.close();
                    ps3.close();
                    conn3.close();
                    %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
