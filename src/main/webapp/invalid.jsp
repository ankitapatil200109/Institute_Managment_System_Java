<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Invalid Login</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f0f2f5;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }
        .login-container {
            background-color: #fff;
            padding: 2rem;
            border-radius: 10px;
            box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px;
            text-align: center;
        }
        .error-message {
            color: #dc3545;
            font-size: 1.1rem;
            margin-bottom: 1rem;
        }
    </style>
</head>
<body>
<%
String userName=request.getParameter("input1");
String password=request.getParameter("input2");

String user="Ankita@123";
String pass="12345";
%>

    <div class="login-container">
        <h3>Login</h3>
        <!-- Invalid Login Message -->
        <div class="error-message">
            <p><strong>Invalid Username or Password.</strong></p>
            <p>Please try again.</p>
        </div>
        
        <div>
        <a href="login.jsp">
        <button type="submit" class="btn btn-primary w-100">Back To Login Page</button>
        </a>
        </div>
       

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
    