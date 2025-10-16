<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Successfully Registered</title>
    <!-- Bootstrap CSS -->
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(45deg, #6a11cb, #2575fc);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: 'Poppins', sans-serif;
        }

        .success-card {
            background-color: #fff;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.1);
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .success-card::before {
            content: "";
            position: absolute;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(0, 123, 255, 0.1), rgba(255, 255, 255, 0));
            top: -250px;
            left: -250px;
            z-index: 0;
        }

        .success-icon {
            font-size: 80px;
            color: #28a745;
            margin-bottom: 20px;
            animation: bounce 1.2s ease infinite;
        }

        @keyframes bounce {
            0%, 100% {
                transform: translateY(0);
            }
            50% {
                transform: translateY(-10px);
            }
        }

        .success-card h1 {
            font-size: 36px;
            margin-bottom: 20px;
            font-weight: bold;
            color: #333;
            z-index: 1;
            position: relative;
        }

        .success-card p {
            font-size: 18px;
            margin-bottom: 30px;
            color: #666;
            z-index: 1;
            position: relative;
        }

        .success-btn {
            padding: 12px 30px;
            font-size: 16px;
            border-radius: 50px;
            color: #fff;
            background-color: #28a745;
            transition: background-color 0.3s ease;
            z-index: 1;
            position: relative;
        }

        .success-btn:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="success-card">
            <div class="success-icon">✔️</div>
            <h1>Registration Successful!</h1>
            <p>Thank you for registering. Your account has been successfully created.</p>
            <a href="studentLogin.jsp" class="btn success-btn">Login Page</a>
        </div>
    </div>

    <!-- Bootstrap JS and dependencies (optional, if needed) -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.2/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
    