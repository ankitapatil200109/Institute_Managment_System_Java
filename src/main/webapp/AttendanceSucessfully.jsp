<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Attendance Recorded</title>
    <!-- Bootstrap CSS -->
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Arial', sans-serif;
        }
        .attendance-container {
            margin-top: 80px;
        }
        .success-card {
            background-color: #28a745;
            color: white;
            border-radius: 10px;
            padding: 40px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
        }
        .success-card h1 {
            font-size: 2.5rem;
            font-weight: bold;
        }
        .success-card p {
            font-size: 1.2rem;
            margin-top: 10px;
        }
        .student-info {
            background-color: white;
            color: #333;
            padding: 15px;
            border-radius: 10px;
            margin-top: 20px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }
        .student-info strong {
            font-weight: bold;
        }
        .btn-home, .btn-attendance {
            margin-top: 30px;
            padding: 10px 20px;
            font-size: 1rem;
            border-radius: 50px;
        }
        .btn-home {
            background-color: #007bff;
            color: white;
        }
        .btn-attendance {
            background-color: #ffc107;
            color: white;
        }
    </style>
</head>
<body>

<%
 int Id=(int)session.getAttribute("id");
  String Name = (String) session.getAttribute("fname");
  String lname = (String) session.getAttribute("lname");
  String Date=(String)session.getAttribute("attendanceDate");
  %>

<div class="container attendance-container text-center">
    <!-- Success Card -->
    <div class="success-card">
        <h1>Attendance Successfully Recorded!</h1>
        <p>The attendance for <strong><%=Name %> <%=lname %></strong> has been successfully recorded on <strong><%=Date %></strong>.</p>
        
        <!-- Student Information -->
        <div class="student-info">
            <p><strong>Student Name:</strong> <%=Name %> <%=lname %></p>
            <p><strong>Roll No:</strong> <%=Id %></p>
            
        </div>

        <!-- Action Buttons -->
        <a href="studentInfo.jsp" class="btn btn-home">Back to Home</a>
        
    </div>
</div>

<!-- Bootstrap JS and dependencies (optional for interactive components) -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>
</html>
    