<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Information</title>
    <!-- Bootstrap CSS -->
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <style>
        body {
            background-color: #f7f8fa;
            font-family: 'Arial', sans-serif;
        }

        .fancy-table {
            background-color: white;
            border-radius: 12px;
            box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
            padding: 20px;
            max-width: 600px;
            margin: 50px auto;
        }

        .fancy-table table {
            width: 100%;
        }

        .fancy-table th,
        .fancy-table td {
            padding: 15px;
            text-align: left;
        }

        .fancy-table th {
            background-color: #007BFF;
            color: white;
            font-size: 16px;
            text-transform: uppercase;
            letter-spacing: 1px;
            text-align: center;
            border-radius: 8px;
        }

        .fancy-table td:first-child {
            font-weight: bold;
            background-color: #f0f4f7;
            color: #333;
            width: 40%;
            border-radius: 8px;
        }

        .fancy-table td {
            background-color: #ffffff;
            color: #555;
            border-bottom: 1px solid #e9ecef;
        }

        .fancy-table tr:nth-child(odd) td {
            background-color: #f7f8fa;
        }

        .fancy-table tr:last-child td {
            border-bottom: none;
        }

        .fancy-table tr:hover td {
            background-color: #e2e6ea;
        }
        
        .fancy-button {
            background: linear-gradient(135deg, #ff7e5f, #feb47b);
            color: white;
            padding: 12px 24px;
            font-size: 18px;
            border: none;
            border-radius: 30px;
            box-shadow: 0 8px 15px rgba(0, 0, 0, 0.2);
            transition: all 0.3s ease;
        }

        .fancy-button:hover {
            background: linear-gradient(135deg, #feb47b, #ff7e5f);
            box-shadow: 0 15px 20px rgba(0, 0, 0, 0.4);
            transform: translateY(-5px);
        }

        .fancy-button:focus {
            outline: none;
        }
        
       
         .attractive-button {
            background: linear-gradient(45deg, #6a11cb, #2575fc);
            color: white;
            padding: 12px 30px;
            font-size: 18px;
            font-weight: bold;
            text-transform: uppercase;
            border: none;
            border-radius: 50px;
            transition: all 0.4s ease;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        }

        .attractive-button:hover {
            background: linear-gradient(45deg, #2575fc, #6a11cb);
            transform: translateY(-3px);
            box-shadow: 0 12px 24px rgba(0, 0, 0, 0.3);
        }

        .attractive-button:focus {
            outline: none;
        }
        
        .fancy-btn {
            background-color: #007bff; /* Bootstrap Primary Color */
            border: none;
            color: white;
            padding: 15px 30px;
            font-size: 18px;
            font-weight: bold;
            text-transform: uppercase;
            border-radius: 50px;
            transition: all 0.3s ease-in-out;
            box-shadow: 0 4px 15px rgba(0, 123, 255, 0.4); /* Box shadow for 3D effect */
        }

        .fancy-btn:hover {
            background-color: #0056b3; /* Darker shade on hover */
            box-shadow: 0 6px 20px rgba(0, 123, 255, 0.6); /* Increased shadow on hover */
            transform: scale(1.05); /* Slight enlargement */
        }

        .fancy-btn:focus {
            outline: none;
            box-shadow: 0 6px 20px rgba(0, 123, 255, 0.6); /* Retain hover effect when focused */
        }

        .fancy-btn:active {
            transform: scale(0.95); /* Slight shrink when clicked */
            box-shadow: 0 2px 10px rgba(0, 123, 255, 0.2); /* Less shadow on click */
        }
        
        
    
    </style>
</head>
<body>
<%
   int Id=(int)session.getAttribute("id");
  String Name = (String) session.getAttribute("fname");
  String lname = (String) session.getAttribute("lname");
  String Email1=(String) session.getAttribute("Email1");
  String Password=(String)session.getAttribute("pass");
  String Gender=(String)session.getAttribute("gender");
  String Date=(String)session.getAttribute("date");

%>

    <div class="container">
        <div class="fancy-table">
            <table class="table table-hover">
                <thead>
                    <tr>
                        <th colspan="2">Profile Details</th>
                    </tr>
                </thead>
                <tbody>
                <tr>
               
                        <td>Student ID</td>
                        <td><%= Id %></td>
                   
                </tr>
                    <tr>
                        <td> First Name</td>
                        <td><%= Name %></td>
                    </tr>
                     <tr>
                        <td>Last Name</td>
                        <td><%= lname %></td>
                    </tr>
                    <tr>
                        <td>Email</td>
                        <td><%= Email1 %></td>
                    </tr>
                    <tr>
                        <td>Password</td>
                        <td><%=Password %></td>
                    </tr>
                    <tr>
                        <td>Gender</td>
                        <td><%=Gender %></td>
                    </tr>
                  
                     <tr>
                        <td>Date Of Birth</td>
                        <td><%=Date %></td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
    
    
     <div class="container text-center" style="margin-top: 10px; margin-bottom:50px">
      <a href="enrollform.jsp">  <button class="fancy-button pr-4">Buy Course</button></a>
        
        
        <a href="updateFeeDetails.jsp">
        <button class="fancy-button pr-4">Update Fee Details</button></a>
        
        <a href="index.jsp">
        <button class="fancy-button pr-4">Back</button></a>
        
         
        <a href="takeAttendance.jsp">
        <button class="fancy-button pr-4">Mark Attendance</button></a>
        
        <a href="Assignmentform.jsp">
        <button class="fancy-button pr-4">Submit Assignment</button></a>
        
      
    </div>
    
    

    <!-- Bootstrap JS and dependencies -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
    