<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
        <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Simple Attendance Form</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
<%
 int Id=(int)session.getAttribute("id");
  String Name = (String) session.getAttribute("fname");
  String lname = (String) session.getAttribute("lname");
  
  try{
	     
		Class.forName("com.mysql.cj.jdbc.Driver");
		Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject","root","root");
		PreparedStatement ps =  conn.prepareStatement("select * from attendance where a_id=?");
		
		ResultSet rs = ps.executeQuery();
		
		if(rs.next()){
			
			HttpSession ses = request.getSession();
			String attendanceDate = rs.getString("date");
            ses.setAttribute("attendanceDate", attendanceDate);
		
			
            rs.close();
            ps.close();
            conn.close();
		   
			
		}else{
			out.print("<script>alert('UserName and Password didnt match !!')</script>");
		}
	}catch(Exception e){
		 e.getMessage();
	}
  %>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-body">
                    <h2 class="text-center mb-4">Attendance Form</h2>
                    <form action="Attendance" method="post">
                     <div class="mb-3">
                            <label for="name" class="form-label">student Id</label>
                            <input type="text" class="form-control" name="input1" value="<%=Id %>" placeholder="<%=Id %>" required>
                        </div>
                        <div class="mb-3">
                            <label for="name" class="form-label">Full Name</label>
                            <input type="text" class="form-control" name="input2" value="<%=Name %>  <%=lname %>" placeholder="<%=Name %>  <%=lname %>" required>
                        </div>
                        
                        <div class="mb-3">
                            <label for="date" class="form-label">Date</label>
                            <input type="date" class="form-control" name="input3" required>
                        </div>

                        <!-- Radio Button Group for Present/Absent -->
                        <div class="mb-3">
                            <label class="form-label">Attendance Status:</label>
                            <div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="input4" id="present" value="present" required>
                                    <label class="form-check-label" for="present">Present</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="input4" id="absent" value="absent" required>
                                    <label class="form-check-label" for="absent">Absent</label>
                                </div>
                            </div>
                        </div>

                        
                        <button type="submit" class="btn btn-primary w-100">Submit</button>
                       
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
    