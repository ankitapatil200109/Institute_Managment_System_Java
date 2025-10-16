<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
    <%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Form</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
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

    <!-- Login Form -->
    <div class="login-container">
        <h3>Login</h3>
        <form method="post" action="#">
            <div class="mb-3">
                <label for="User Name" class="form-label">Eamil</label>
                <input type="email" class="form-control" id="email" placeholder="Enter User Name" name="input1" required>
            </div>
            <div class="mb-3">
                <label for="password" class="form-label">Password</label>
                <input type="password" class="form-control" id="password" placeholder="Enter your password" name="input2" required>
            </div>
            <div class="mb-3 form-check">
                <input type="checkbox" class="form-check-input" name="input3" id="rememberMe">
                <label class="form-check-label" for="rememberMe">Remember Me</label>
            </div>
            <button type="submit" name="submit" class="btn btn-primary w-100">Login</button>
            
        </form>
        
    </div>
      
      <%
        if(request.getParameter("submit")!=null)
        {
        	String email = request.getParameter("input1");
    		String password = request.getParameter("input2");
                    		
                    		try{
                    			Class.forName("com.mysql.cj.jdbc.Driver");
            					Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject","root","root");
            					PreparedStatement ps =  conn.prepareStatement("select * from studentregistration where s_email=? and s_password=?");
            					ps.setString(1, email);
            					ps.setString(2, password);
            					ResultSet rs = ps.executeQuery();
            					
            					if(rs.next()){
            						String FName = rs.getString("s_fname");
            						String Lname = rs.getString("s_lname");
            						String Email=  rs.getString("s_email");
            						String Password=rs.getString("s_password");
            						String Gender=rs.getString("s_gender");
            						String Date=rs.getString("date");
            						int ID=rs.getInt("s_id");
            					
            						
            					    HttpSession ses = request.getSession();
            					    ses.setAttribute("id", ID);
            					    ses.setAttribute("fname", FName);
            					    ses.setAttribute("lname", Lname);
            					    ses.setAttribute("Email1", Email);
            					    ses.setAttribute("pass", Password);
            					    ses.setAttribute("gender", Gender);
            					    ses.setAttribute("date", Date);
            					   
            						response.sendRedirect("studentInfo.jsp");
            					}else{
            						out.print("<script>alert('UserName and Password didnt match !!')</script>");
            					}
                    		}catch(Exception e){
                    			 e.getMessage();
                    		}
        					
        }
    					
      
      %>
 
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>