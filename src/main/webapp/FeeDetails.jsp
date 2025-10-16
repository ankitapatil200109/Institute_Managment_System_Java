<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Fee Details</title>
  
  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
  
  <!-- Animate CSS for Animations -->
  <link href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" rel="stylesheet">
  
  <style>
    /* General Styling */
    body {
      background-color: #f4f7fa;
      font-family: 'Arial', sans-serif;
    }
    
    .container {
      max-width: 1200px;
    }
    
    .table-custom {
      border-radius: 12px;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
      overflow: hidden;
    }

    .table-custom thead {
      background-color: #343a40;
      color: white;
    }

    .table-custom tbody tr:hover {
      background-color: rgba(0, 123, 255, 0.1);
      cursor: pointer;
    }

    .table-custom th, .table-custom td {
      text-align: center;
      vertical-align: middle;
    }

    .section-title {
      margin-top: 30px;
      margin-bottom: 30px;
      text-align: center;
      color: #007bff;
      font-weight: bold;
      letter-spacing: 2px;
      animation: fadeInDown 1s;
    }

    /* Animations */
    @keyframes fadeInDown {
      from {
        opacity: 0;
        transform: translateY(-20px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    /* Custom hover effect on rows */
    .table-hover tbody tr:hover {
      background-color: #eaf1ff !important;
      transition: background-color 0.3s;
    }
    
    /* Button hover animations */
    .btn-custom {
      background-color: #007bff;
      color: white;
      transition: all 0.3s ease;
      border-radius: 50px;
      padding: 10px 30px;
    }
    .btn-custom:hover {
      background-color: #0056b3;
      transform: scale(1.05);
    }
    
    /* Card for table display */
    .card {
      margin-top: 20px;
      border-radius: 15px;
      box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
      padding: 20px;
      background-color: white;
    }
  </style>
</head>
<body>
  <div class="container mt-5">
    <!-- First Installation Fee Section -->
    <div class="section-title animate__animated animate__fadeInDown">First Installation Fee Details</div>
    
    <div class="card">
      <div class="table-responsive">
        <table class="table table-bordered table-hover table-striped table-custom">
          <thead>
            <tr>
              <th>Receipt ID</th>
              <th>Student ID</th>
              <th>First Name</th>
              <th>Last Name</th>
              <th>Email</th>
              <th>Course Name</th>
              <th>Paid Amount</th>
              <th>Payment Date</th>
            </tr>
          </thead>
          <tbody class="animate__animated animate__fadeIn">
          <%
            Connection conn = null;
            try {
              Class.forName("com.mysql.cj.jdbc.Driver");
              conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
              PreparedStatement ps = conn.prepareStatement("SELECT * FROM fee");
              ResultSet rs = ps.executeQuery();
              while (rs.next()) {
          %>
            <tr>
              <td><%=rs.getString("Receipt_id") %></td>
              <td><%=rs.getString("s_id") %></td>
              <td><%=rs.getString("s_fname") %></td>
              <td><%=rs.getString("s_lname") %></td>
              <td><%=rs.getString("e_emil") %></td> <!-- Assuming this is a typo for "email" -->
              <td><%=rs.getString("course_name") %></td>
              <td><%=rs.getString("paid_amount") %></td>
              <td><%=rs.getString("date") %></td>
            </tr>
          <%
              }
          %>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <div class="container mt-5">
    <!-- Second Installation Fee Section -->
    <div class="section-title animate__animated animate__fadeInDown">Second Installation Fee Details</div>

    <div class="card">
      <div class="table-responsive">
        <table class="table table-bordered table-hover table-striped table-custom">
          <thead>
            <tr>
              <th>Receipt ID</th>
              <th>Student ID</th>
              <th>First Name</th>
              <th>Last Name</th>
              <th>Email</th>
              <th>Course Name</th>
              <th>Paid Amount</th>
              <th>Payment Date</th>
            </tr>
          </thead>
          <tbody class="animate__animated animate__fadeIn">
          <%
              PreparedStatement ps1 = conn.prepareStatement("SELECT * FROM secondfeeinstallation");
              ResultSet rs1 = ps1.executeQuery();
              while (rs1.next()) {
          %>
            <tr>
              <td><%=rs1.getString("Recipt_id") %></td>
              <td><%=rs1.getString("s_id") %></td>
              <td><%=rs1.getString("s_name") %></td>
              <td><%=rs1.getString("s_lname") %></td>
              <td><%=rs1.getString("s_email") %></td>
              <td><%=rs1.getString("course_name") %></td>
              <td><%=rs1.getString("paid_amount") %></td>
              <td><%=rs1.getString("date") %></td>
            </tr>
          <%
              }
            } catch (Exception e) {
              e.printStackTrace();
            } finally {
              if (conn != null) {
                try {
                  conn.close();
                } catch (SQLException e) {
                  e.printStackTrace();
                }
              }
            }
          %>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- Smooth Scrolling Button -->
  <div class="text-center mt-5">
    <a href="#top" class="btn btn-custom animate__animated animate__fadeInUp m-2">Back to Top</a>
    <a href="dashboard.jsp" class="btn btn-custom animate__animated animate__fadeInUp">Back to Home</a>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
