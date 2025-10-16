<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Assignment Records</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Custom CSS -->
    <style>
        body {
            background-color: #f8f9fa;
        }
        .container {
            margin-top: 50px;
        }
        h1 {
            text-align: center;
            color: #495057;
            margin-bottom: 30px;
        }
        .card-header {
            background-color: #007bff;
            color: white;
        }
        .assignment-table {
            margin-top: 20px;
        }
        table {
            background-color: white;
            border-radius: 5px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
        }
        .table th {
            background-color: #007bff;
            color: white;
        }
        .table-hover tbody tr:hover {
            background-color: #f1f1f1;
        }
        .badge-success {
            background-color: #28a745;
        }
        .badge-warning {
            background-color: #ffc107;
        }
        .badge-danger {
            background-color: #dc3545;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>Assignment Records</h1>

    <!-- Filter and Search Section -->
    

  
    <!-- Assignment Table -->
    <div class="assignment-table">
        <table class="table table-hover table-bordered">
            <thead class="thead-dark">
                <tr>
                     <th>Student Name</th>
                    <th>Assignment Name</th>
                    <th>Date</th>
                    <th>Assignment File</th>
                    <th>Submission Status</th>
                    
                </tr>
            </thead>
            <tbody>
            <%
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
            PreparedStatement ps = conn.prepareStatement("select * from assignment");
            ResultSet rs = ps.executeQuery();
            while(rs.next()) {
                String id = rs.getString("a_id");
                String assfile = rs.getString("assfile");
       
            %>
                <tr>
                    <td><%=rs.getString("name") %></td>
                    <td><%=rs.getString("course") %></td>
                    <td><%=rs.getString("date") %>
                      <td>
    <span class="badge p-2 <%= (assfile != null && !assfile.equals("")) ? "bg-info" : "bg-danger" %>">
        <%= (assfile != null && !assfile.equals("")) ? rs.getString("assfile") : " Pending " %>
    </span>
</td>                                                  
                                                                          
                                                                         
                   <td>
    <span class="badge p-2 <%= (assfile != null && !assfile.equals("")) ? "bg-success" : "bg-danger" %>">
        <%= (assfile != null && !assfile.equals("")) ? "submitted" : "Pending" %>
    </span>
           </td>
                </tr>
                 <%
            }
            rs.close();
            ps.close();
            conn.close();
        %>
               
               
                <!-- Additional assignment records will be dynamically added here using JSP or JSTL -->
            </tbody>
        </table>
    </div>
</div>

<!-- Bootstrap JS and dependencies -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.1/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
    