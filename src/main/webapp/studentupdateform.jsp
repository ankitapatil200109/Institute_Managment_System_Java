
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Student Update Form</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
body
{
background-color:#DFCCFB;
}
</style>
</head>
<body>
  <section class="mt-5 mb-5">
  <form action="StudentUpdate" method="post">
  <div class="container mt-5">
    <h2 class="text-center">Update Student Information</h2>
      <%
      String userId = request.getParameter("userId");

      if (userId != null && !userId.isEmpty())
      {
    Class.forName("com.mysql.cj.jdbc.Driver");
	Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");
	String query = "SELECT * FROM studentregistration WHERE s_id = ?";
    PreparedStatement ps = conn.prepareStatement(query);
    ps.setInt(1, Integer.parseInt(userId));
    ResultSet rs = ps.executeQuery();

	if (rs.next()) {
		
    %>
    <form>
      <!-- Student Name -->
      
       <div class="mb-3">
        <label for="studentName" class="form-label">Student ID</label>
        <input type="text" class="form-control" value="<%=rs.getString("s_id") %>" name="input1" placeholder="<%=rs.getString("s_id") %>" required>
      </div>
      
      
      <div class="mb-3">
        <label for="studentName" class="form-label">Student First Name</label>
        <input type="text" class="form-control" value="<%=rs.getString("s_fname") %>" name="input2" placeholder="<%=rs.getString("s_fname") %>" required>
      </div>
     <div class="mb-3">
        <label for="studentName" class="form-label">Student Last Name</label>
        <input type="text" class="form-control" value="<%=rs.getString("s_lname") %>" name="input3" placeholder="<%=rs.getString("s_lname") %>" required>
      </div>
      <!-- Student Email -->
      <div class="mb-3">
        <label for="studentEmail" class="form-label">Email address</label>
        <input type="email" class="form-control" value="<%=rs.getString("s_email") %>" name="input4" placeholder="<%=rs.getString("s_email") %>" required>
      </div>

     
     


      <!-- Gender -->
        <div class="mb-3 form-group">
            <label for="gender">Gender</label>
            <select class="form-select" id="gender" name="input5" required>
                <option selected disabled>Choose...</option>
                <option value="male">Male</option>
                <option value="female">Female</option>
                <option value="other">Other</option>
            </select>
        </div>

    
        <div class="mb-3 form-group">
            <label for="dob">Date of Birth</label>
            <input type="date" class="form-control" id="dob" name="input7" required>
        </div>

      <!-- Submit Button -->
      <button type="submit" class="btn btn-primary text-center">Update Information</button>
 
  </div>
  </form>
  <%} 
  }
   else {
        out.println("<script>alert('Invalid User ID');window.location='studentUpdate.jsp';</script>");
        }
  %>
  
  </section>
  <!-- Bootstrap JS (Optional for some functionalities like tooltips) -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
    