<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>

<!DOCTYPE html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Fee Details Form</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
    body
    {
        background-color: #DFCCFB;
          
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
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card">
                    <div class="card-header text-center">
                        <h2>Update Fee Details</h2>
                    </div>
                    <div class="card-body">
                        <form action="UpdateFeeDetails" method="post">
                            <!-- Student Name -->
                            <div class="mb-3">
                                <label for="student_name" class="form-label">Student ID</label>
                                <input type="text" class="form-control" value="<%= Id %>" name="input1" placeholder="<%= Id %>"  required>
                           </div>
                           
                           <div class="mb-3">
                                <label for="student_name" class="form-label">Receipt ID</label>
                                <input type="text" class="form-control" value="" name="input" placeholder="Enter Receipt Id" >
                           </div>
                            
                              <div class="mb-3">
                                <label for="student_name" class="form-label">Student First Name</label>
                                <input type="text" class="form-control" value="<%=Name %>" name="input2" placeholder="<%=Name %>" required>
                            </div>
                             <div class="mb-3">
                                <label for="student_name" class="form-label">Student Last Name</label>
                                <input type="text" class="form-control" value="<%=lname %>" name="input3" placeholder="<%=lname %>" required>
                            </div>

                            <!-- Email -->
                            <div class="mb-3">
                                <label for="student_email" class="form-label">Email</label>
                                <input type="email" class="form-control" value="<%=Email1  %>"  name="input4" placeholder="<%=Email1  %>" required>
                            </div>

                            <!-- Phone -->
                           
                            

                            <!-- Course Selection -->
                            <div class="mb-3">
                                <label for="course_id" class="form-label">Select Course</label>
                                <select class="form-select" id="course_id" name="input5" required>
                                    <option selected disabled>Choose a course</option>
                                    
                            <option value="Backend-Developer">Back -End Developer</option>
                            <option value="webDevlopment">Web development</option>
                            <option value="fullstack delopment">full stack development</option>
                                </select>
                            </div>
                            
                            <div class="mb-3">
                                <label for="student_name" class="form-label"> Total Fee Amount (₹):</label>
                                <input type="number" class="form-control" value="30000"  name="" placeholder="30000" required>
                            </div>
                            
                            
                             <div class="mb-3">
                                <label for="student_name" class="form-label">Amount (₹):</label>
                                <input type="number" class="form-control"  name="input7" placeholder="Enter fees paid Amount" required >
                            </div>
                            
                             
                             <div class="mb-3">
                                <label for="student_name" class="form-label">Enter Date OF Payment</label>
                                <input type="date" class="form-control"  name="input8" placeholder="Enter Date of Payment" required>
                            </div>

                           
                            <div class="text-center">
                                <a href="GenerateReceipt.jsp">
                                <button type="submit" class="btn btn-primary btn-lg m-2">Update Details</button>
                                </a>
                            </div>
                           
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
  

    <!-- Bootstrap JS and dependencies -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
