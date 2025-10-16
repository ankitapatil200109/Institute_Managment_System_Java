
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fancy Student Record</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Animated CSS (Optional for extra effects) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />

    <!-- Internal CSS for Styling and Animation -->
    <style>
        /* Body Styling */
        body {
            background-color: #f0f4f8;
            font-family: 'Poppins', sans-serif;
        }

        /* Fancy Header */
        h2 {
            color: #333;
            font-weight: 700;
            text-align: center;
            text-transform: uppercase;
            margin-bottom: 30px;
            text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.1);
        }

        /* Table Container Styling */
        .table-container {
            background-color: #fff;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            margin-bottom: 50px;
            animation: fadeInUp 1s ease-in-out;
        }

        /* Table Header Styling */
        .table thead {
            background-color: #343a40;
            color: white;
        }

        /* Table Row Hover Effect */
        .table tbody tr:hover {
            background-color: #f8f9fa;
            box-shadow: 0 5px 10px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease-in-out;
            transform: scale(1.02);
        }

        /* Table Cell Styling */
        .table td, .table th {
            text-align: center;
            padding: 15px;
        }

        /* Fetch Button Styling */
        .btn-fetch {
            display: inline-block;
            background-color: #007bff;
            color: white;
            border-radius: 30px;
            padding: 10px 25px;
            font-size: 16px;
            font-weight: 600;
            transition: all 0.3s ease;
            animation: bounceIn 1.5s ease;
        }

        /* Fetch Button Hover Effect */
        .btn-fetch:hover {
            background-color: #0056b3;
            transform: scale(1.1);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
        }

        /* Keyframe Animation for Fade In Effect */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translate3d(0, 100%, 0);
            }
            to {
                opacity: 1;
                transform: none;
            }
        }

        /* Footer Styling */
        .footer {
            text-align: center;
            padding: 20px;
            background-color: #343a40;
            color: white;
            border-radius: 10px;
            margin-top: 50px;
        }

        .footer a {
            color: #00d1b2;
            text-decoration: none;
        }

        .footer a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
 
      
      
    <div class="container mt-5">
        <h2 class="animate__animated animate__fadeInDown">Student Records</h2>
        
        <!-- Table Container -->
        <div class="table-container animate__animated animate__zoomIn">
            <!-- Fetch Student Records Button -->
            
            
            <!-- Fancy Table to Display Student Records -->
            <div class="table-responsive">
                <table class="table table-bordered table-hover">
                    <thead>
                        <tr>
                            
                            <th>Student ID</th>
                            <th>Name</th>
                            
                            <th>Email</th>
                            <th>Date Of Birth</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
            PreparedStatement ps = conn.prepareStatement("select * from studentregistration");
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                String id = rs.getString("s_id");
                
      %>
                        <!-- Example data rows -->
                        <tr class="animate__animated animate__fadeInUp">
                            <th scope="row"><%=rs.getString("s_id") %></th>
                            <td class="student-info"><%=rs.getString("s_fname") %> <%=rs.getString("s_lname") %> </td>
                            <td><%=rs.getString("s_email") %></td>
                            <td><%=rs.getString("date") %></td>
                            
                        </tr>
                         <%
            }
            rs.close();
            ps.close();
            conn.close();
        %>
                        
                        <!-- More rows can be dynamically added here -->
                    </tbody>
                </table>
            </div>
        </div>


        <!-- Footer -->
     

    <!-- Bootstrap JS (Optional for interactive elements) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
