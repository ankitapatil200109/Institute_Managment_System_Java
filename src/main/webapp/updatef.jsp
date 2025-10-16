<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Faculty Details</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

    <!-- CSS Animations -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

    <style>
        /* Full-page background color */
        body {
            background-color: #E0BBE4; /* Light purple background */
            font-family: 'Poppins', sans-serif;
            animation: fadeIn 1s ease-in-out;
            margin: 0;
            padding: 0;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
            }
            to {
                opacity: 1;
            }
        }

        /* Styling for the title */
        h1 {
            font-weight: bold;
            color: #000000; /* Black text color */
            text-transform: uppercase;
            letter-spacing: 2px;
            margin-top: 40px;
            animation: fadeInDown 1s ease;
            text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.1);
        }

        /* Table styles */
        .table {
            margin-top: 30px;
            background-color: transparent;
            border-collapse: collapse;
            overflow: hidden;
        }

        .table thead th {
            background-color: #6f42c1; /* Purple header */
            color: black; /* Black text color */
            text-transform: uppercase;
            padding: 15px;
            font-size: 16px;
            letter-spacing: 1px;
        }

        .table tbody td {
            font-size: 14px;
            color: #000000; /* Black text color */
            padding: 10px;
        }

        .table tbody tr {
            transition: all 0.3s ease-in-out;
            background-color: #c084dc; /* Lighter purple */
        }

        .table tbody tr:hover {
            background-color: #ab7ed8; /* Hover color */
            transform: scale(1.02);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .btn {
            transition: all 0.3s ease;
            border-radius: 30px;
            font-size: 14px;
            font-weight: bold;
        }

        .btn-danger {
            background-color: #dc3545;
            color: #fff;
        }

        .btn-warning {
            background-color: #ffc107;
            color: #fff;
        }

        .btn-success {
            background-color: #28a745;
            color: #fff;
        }

        .btn:hover {
            transform: scale(1.1);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        }

        /* Add glow effect to the add button */
        .glowing-btn {
            background: linear-gradient(90deg, #f8a5c2, #6a11cb);
            color: #fff;
            border: none;
            box-shadow: 0 5px 15px rgba(0, 123, 255, 0.4);
        }

        .glowing-btn:hover {
            box-shadow: 0 10px 30px rgba(0, 123, 255, 0.6);
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            h1 {
                font-size: 1.8rem;
            }

            .table thead th, .table tbody td {
                font-size: 12px;
            }

            .btn {
                font-size: 12px;
                padding: 8px 15px;
            }

            .btn-lg {
                font-size: 16px;
            }
        }

        @media (max-width: 576px) {
            .table thead th, .table tbody td {
                font-size: 10px;
            }

            .btn {
                padding: 6px 10px;
            }

            .btn-lg {
                font-size: 14px;
                padding: 10px 20px;
            }
        }
    </style>
</head>

<body>
    <div class="container-fluid">
        <h1 class="text-center animate__animated animate__fadeInDown">Faculty Details</h1>

        <div class="table-responsive">
            <table class="table table-bordered table-striped text-center animate__animated animate__zoomIn">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Department</th>
                        <th>Qualification</th>
                        <th>Experience</th>
                        <th>Address</th>
                        <th>Delete</th>
                        <th>Update</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    try {
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
                        PreparedStatement ps = conn.prepareStatement("select * from facultyregister");
                        ResultSet rs = ps.executeQuery();

                        while (rs.next()) {
                            String id = rs.getString("f_id");
                    %>
                    <tr>
                        <td><%= rs.getString("f_id") %></td>
                        <td><%= rs.getString("f_name") %></td>
                        <td><%= rs.getString("f_email") %></td>
                        <td><%= rs.getString("f_phone_number") %></td>
                        <td><%= rs.getString("f_department") %></td>
                        <td><%= rs.getString("f_qualification") %></td>
                        <td><%= rs.getString("f_yearofex") %></td>
                        <td><%= rs.getString("f_address") %></td>
                        <td><a class="btn btn-danger p-2" href="delete.jsp?id=<%= id %>"><i class="fas fa-trash"></i></a></td>
                        <td>
                            <form action="fupdate.jsp" method="post">
                                <input type="hidden" name="userId" value="<%= id %>">
                                <button type="submit" class="btn btn-warning p-2"><i class="fas fa-edit"></i></button>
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

        <div class="text-center mt-4">
            <a class="btn glowing-btn btn-lg m-2" href="faculty.jsp">Add New Faculty</a>
            <a class="btn glowing-btn btn-lg" href="dashboard.jsp">Back To Dashboard</a>
        </div>
        
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>
