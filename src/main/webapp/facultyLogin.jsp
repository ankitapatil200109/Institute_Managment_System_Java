<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Faculty Login</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
 <style>
        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: #f8f9fa;
        }

        .login-container {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px;
        }

        .login-container h3 {
            text-align: center;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
<div class="login-container">
        <h3>Login</h3>
        <form method="post" action="#">
            <div class="mb-3">
                <label for="User Name" class="form-label">User Name</label>
                <input type="text" class="form-control" id="email" placeholder="Enter User Name" name="input1" required>
            </div>
            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" id="password" placeholder="Enter your password" name="input2" required>
            </div>
            <div class="mb-3 form-check">
                <input type="checkbox" class="form-check-input" name="input3" id="rememberMe">
                <label class="form-check-label" for="rememberMe">Remember Me</label>
            </div>
            <button type="submit" class="btn btn-primary w-100" name="submit">Login</button>
        </form>
        
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

<%

if(request.getParameter("submit")!=null)
{
	String email = request.getParameter("input1");
	String password = request.getParameter("input2");
            		
            		try{
            			Class.forName("com.mysql.cj.jdbc.Driver");
    					Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject","root","root");
    					PreparedStatement ps =  conn.prepareStatement("select * from facultyregister where f_email=? and paasword=?");
    					ps.setString(1, email);
    					ps.setString(2, password);
    					ResultSet rs = ps.executeQuery();
    					if(rs.next()){
    						
    					  int fid=rs.getInt("f_id");
    					  String fname=rs.getString("f_name");
    					  String Email=rs.getString("f_email");
    					  String phoneNumber=rs.getString("f_phone_number");
    					  String department=rs.getString("f_department");
    					  String qualification=rs.getString("f_qualification");
    					  int exp=rs.getInt("f_yearofex");
    					  String Address=rs.getString("f_address");
    					  String Password=rs.getString("paasword");
    					  
    					  
    					  HttpSession ses = request.getSession();
    					  ses.setAttribute("fid", fid);
    					  ses.setAttribute("fname", fname);
    					  ses.setAttribute("Email", Email);
    					  ses.setAttribute("phoneNumber", phoneNumber);
    					  ses.setAttribute("department", department);
    					  ses.setAttribute("qualification", qualification);
    					  ses.setAttribute("exp", exp);
    					  ses.setAttribute("address", Address);
    					  ses.setAttribute("password", Password);
    					  
    						
    						response.sendRedirect("facultydashboard.jsp");
    					}
    					else
    					{
    						out.print("<script>alert('UserName and Password didnt match !!')</script>");
    					}
    					
    					
    			}
    					
    					   
    						
            		catch(Exception e){
            			 e.getMessage();
            		}
					
}
				

%>



</body>
</html>