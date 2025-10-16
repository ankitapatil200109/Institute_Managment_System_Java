<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Faculty Dashboard</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .sidebar {
            background-color: #343a40;
            min-height: 100vh;
            color: white;
            padding: 15px;
        }
        .sidebar a {
            color: white;
            text-decoration: none;
            margin: 15px 0;
            display: block;
        }
        .sidebar a:hover {
            background-color: #495057;
            padding-left: 10px;
        }
        .main-content {
            margin-right: 90px;
        }
        .card-custom {
            border: none;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        .logo
        {
        width:200px
        }
    </style>
</head>

<body>
<%
String name=(String)session.getAttribute("fname");
String department=(String)session.getAttribute("department");





%>



    <div class="d-flex">
        <!-- Sidebar -->
        <div class="sidebar p-3">
            <img src="imges/logo.PNG" class="logo" alt="Course Image">
      
            <hr>
            
            <a href="courses.jsp">Courses</a>
            <a href="viewAttendanceRecord.jsp">Attendance</a>
            <a href="AssignmnetRecord.jsp">Assignments</a>
            <a href="viewstudentRecord.jsp">Students</a>
            <a href="facultyInfo.jsp">Profile</a>
            
            <a href="index.jsp">Logout</a>
        </div>

        <!-- Main Content -->
        <div class="main-content container p-4">
            <div class="d-flex justify-content-between">
                <h2 class="mb-4">Welcome, <%= name %></h2>
               
            </div>
             <%
                int totalabsent=0;
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
                PreparedStatement ps = conn.prepareStatement("SELECT * FROM attendance");
            
                ResultSet rs = ps.executeQuery();
               
                while(rs.next())
                {
                	String Status = rs.getString("status");
                	 if("absent".equals(Status))
                	 {
                		 totalabsent++;
                	 }
                }
                	 
                %>
            

            <!-- Cards Row -->
            <div class="row mb-4">
                <!-- Total Courses Card -->
               <div class="col-md-4">
                    <div class="card card-custom p-4">
                        <div class="d-flex justify-content-between">
                            <div>
                                <h4>Total Absent </h4>
                                <p class="fs-3"><%=totalabsent %></p>
                            </div>
                            <div>
                                <i class="fas fa-user-check fs-1"></i>
                            </div>
                        </div>
                    </div>
                </div>
                <%
                int totalstudent=0;
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn1 = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
                PreparedStatement ps1 = conn1.prepareStatement("SELECT * FROM attendance");
            
                ResultSet rs1 = ps1.executeQuery();
               
                while(rs1.next())
                {
                	String Status = rs1.getString("status");
                	 if("present".equals(Status))
                	 {
                		 totalstudent++;
                	 }
                }
                	 
                %>

                <!-- Attendance Rate Card -->
                <div class="col-md-4">
                    <div class="card card-custom p-4">
                        <div class="d-flex justify-content-between">
                            <div>
                                <h4>Total Present </h4>
                                <p class="fs-3"><%= totalstudent %></p>
                            </div>
                            <div>
                                <i class="fas fa-user-check fs-1"></i>
                            </div>
                        </div>
                    </div>
                </div>
                
                
                
                

                <!-- Pending Assignments Card -->
                
                 <%
                int totalAssignmnet=0;
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection conn2 = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
                PreparedStatement ps2 = conn2.prepareStatement("SELECT * FROM assignment");
            
                ResultSet rs2 = ps2.executeQuery();
               
                while(rs2.next())
                {
                	String status = rs2.getString("assfile");
                	 if(status != null)
                	 {
                		 totalAssignmnet++;
                	 }
                }
                	 
                %>
                
                <div class="col-md-4">
                    <div class="card card-custom p-4">
                        <div class="d-flex justify-content-between">
                            <div>
                                <h4>Total Assignments</h4>
                                <p class="fs-3"><%=totalAssignmnet %></p>
                            </div>
                            <div>
                                <i class="fas fa-tasks fs-1"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            

            <!-- Recent Activity Table -->
        
            <h4 class="mb-3">Last Recent Activities</h4>
            <table class="table table-hover table-bordered">
                <thead class="table-dark">
                    <tr>
                    <th>student Name</th>
                        <th>Date</th>
                        <th>Activity</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                     <%
Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn3= DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
PreparedStatement ps3 = conn3.prepareStatement("SELECT * FROM assignment ORDER BY a_id DESC LIMIT 5");
ResultSet rs3=ps3.executeQuery();
while(rs3.next())
{
	String id = rs3.getString("a_id");
	String assfile = rs3.getString("assfile");


%>
                    <tr>
                    <td><%=rs3.getString("name") %>
                        <td><%=rs3.getString("date") %></td>
                        <td><%=rs3.getString("course") %></td>
                        <td><span class="badge p-2 <%= (assfile != null && !assfile.equals("")) ? "bg-success" : "bg-danger" %>">
        <%= (assfile != null && !assfile.equals("")) ? "submitted" : "Pending" %>
    </span></td>
 
                        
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
    </div>




    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Font Awesome for Icons -->
    <script src="https://kit.fontawesome.com/a076d05399.js"></script>
</body>

</html>
    