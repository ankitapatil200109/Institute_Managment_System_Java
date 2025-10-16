<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Responsive Attractive Table</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Custom CSS -->
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8f9fa;
        }
        
        .table-container {
            margin-top: 50px;
        }

        /* Custom table styling */
        table {
            border-collapse: collapse;
            width: 100%;
            background-color: white;
        }

        thead th {
            background-color: #343a40;
            color: white;
            text-align: center;
        }

        tbody td {
            text-align: center;
        }

        tbody tr:hover {
            background-color: #f1f1f1;
            transition: 0.3s;
        }

        .table th,
        .table td {
            padding: 15px;
            border: 1px solid #ddd;
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .table th,
            .table td {
                padding: 10px;
                font-size: 14px;
            }
        }

        @media (max-width: 576px) {
            .table th,
            .table td {
                padding: 8px;
                font-size: 12px;
            }
        }
    </style>
</head>
<body>
<%
	
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
	
	PreparedStatement ps = conn.prepareStatement("select * from facultyregister where f_department=?");
	ps.setString(1, "web-development");
	 ResultSet rs = ps.executeQuery();
	while(rs.next())
	{
		String department=rs.getString("f_department");
	
	
	
	%>

<div class="container table-container">
    <h2 class="text-center mb-4">Web Development Department Details</h2>

    <!-- Bootstrap responsive table wrapper -->
    <div class="table-responsive">
        <table class="table table-striped table-hover table-bordered">
            <thead>
                <tr>
                    <th class="text-dark">ID</th>
                    <th class="text-dark">Full Name</th>
                    <th class="text-dark">Email</th>
                    <th class="text-dark">Phone Number</th>
                    <th class="text-dark">qualification</th>
                    <th class="text-dark">Year OF Experience</th>
                    <th class="text-dark">Address</th>
                    
                </tr>
                <tr>
                <td><%=rs.getString("f_id") %></td>
                <td><%=rs.getString("f_name") %></td>
                <td><%=rs.getString("f_email") %></td>
                <td><%=rs.getString("f_phone_number") %></td>
                <td><%=rs.getString("f_department") %></td>
                <td><%=rs.getString("f_yearofex") %></td>
                <td><%=rs.getString("f_address") %></td>
                
                </tr>
            </thead>
            <tbody>
                <tr>
                    
                   
                </tr>
                
                
                
            </tbody>
        </table>
    </div>
</div>

<%
	}
%>

<body>
<%
	
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection conn1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
	
	PreparedStatement ps1 = conn1.prepareStatement("select * from facultyregister where f_department=?");
	ps1.setString(1, "Java full Stack development");
	 ResultSet rs1 = ps1.executeQuery();
	while(rs1.next())
	{
		String department=rs1.getString("f_department");
	
	
	
	%>

<div class="container table-container">
    <h2 class="text-center mb-4">Java Full Stack Development Department Details</h2>

    <!-- Bootstrap responsive table wrapper -->
    <div class="table-responsive">
        <table class="table table-striped table-hover table-bordered">
            <thead>
                <tr>
                    <th class="text-dark">ID</th>
                    <th class="text-dark">Full Name</th>
                    <th class="text-dark">Email</th>
                    <th class="text-dark">Phone Number</th>
                    <th class="text-dark">qualification</th>
                    <th class="text-dark">Year OF Experience</th>
                    <th class="text-dark">Address</th>
                    
                </tr>
                <tr>
                <td><%=rs1.getString("f_id") %></td>
                <td><%=rs1.getString("f_name") %></td>
                <td><%=rs1.getString("f_email") %></td>
                <td><%=rs1.getString("f_phone_number") %></td>
                <td><%=rs1.getString("f_department") %></td>
                <td><%=rs1.getString("f_yearofex") %></td>
                <td><%=rs1.getString("f_address") %></td>
                
                </tr>
            </thead>
            <tbody>
                <tr>
                    
                   
                </tr>
                
                
                
            </tbody>
        </table>
    </div>
</div>

<%
	}
%>
<%
	
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection conn2 = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
	
	PreparedStatement ps2 = conn2.prepareStatement("select * from facultyregister where f_department=?");
	ps2.setString(1, "back End development");
	 ResultSet rs2 = ps1.executeQuery();
	while(rs2.next())
	{
		String department=rs2.getString("f_department");
	
	
	
	%>

<div class="container table-container">
    <h2 class="text-center mb-4">Backend Development Department Details</h2>

    <!-- Bootstrap responsive table wrapper -->
    <div class="table-responsive">
        <table class="table table-striped table-hover table-bordered">
            <thead>
                <tr>
                    <th class="text-dark">ID</th>
                    <th class="text-dark">Full Name</th>
                    <th class="text-dark">Email</th>
                    <th class="text-dark">Phone Number</th>
                    <th class="text-dark">qualification</th>
                    <th class="text-dark">Year OF Experience</th>
                    <th class="text-dark">Address</th>
                    
                </tr>
                <tr>
                <td><%=rs2.getString("f_id") %></td>
                <td><%=rs2.getString("f_name") %></td>
                <td><%=rs2.getString("f_email") %></td>
                <td><%=rs2.getString("f_phone_number") %></td>
                <td><%=rs2.getString("f_department") %></td>
                <td><%=rs2.getString("f_yearofex") %></td>
                <td><%=rs2.getString("f_address") %></td>
                
                </tr>
            </thead>
            <tbody>
                <tr>
                    
                   
                </tr>
                
                
                
            </tbody>
        </table>
    </div>
</div>

<%
	}
%>
<!-- Bootstrap JS (Optional for functionality like modals, dropdowns, etc.) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
    