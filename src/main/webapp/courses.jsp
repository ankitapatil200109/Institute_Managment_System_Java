<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Courses - Institute Management System</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f8f9fa;
        }
        .course-card {
            transition: transform 0.2s ease-in-out;
        }

        .course-card:hover {
            transform: scale(1.05);
        }

        .card-img-top {
            height: 200px;
            object-fit: cover;
        }

        .header-section {
            text-align: center;
            margin: 40px 0;
        }

        .header-section h1 {
            font-weight: 700;
        }
        .logo
        {
        width:200px;
        }
    </style>
</head>

<body>



    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid">
            <img src="imges/logo.PNG" class="logo" alt="Course Image">
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link" href="index.jsp">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#">Courses</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="about.jsp">About</a>
                    </li>
                   
                </ul>
            </div>
        </div>
    </nav>

    <!-- Header Section -->
    <section class="header-section">
        <h1>Our Courses</h1>
        <p>Explore our wide range of professional courses designed to help you excel.</p>
    </section>

    <!-- Courses Section -->
    <div class="container">
        <div class="row">
            <!-- Course Card 1 -->
            <div class="col-md-4">
                <div class="card course-card shadow-sm mb-4">
                    <img src="imges/webdevlopment.jpeg" class="card-img-top" alt="Course Image">
                    <div class="card-body">
                        <h5 class="card-title">Web Development</h5>
                        <p class="card-text">Learn the fundamentals of modern web development with HTML, CSS, JavaScript, and more.</p>
                         <a href="studentLogin.jsp" class="btn btn-primary">Login</a>
                        <a href="fancyRegistrationform.jsp" class="btn btn-primary">Registration</a>
                    </div>
                </div>
            </div>

            <!-- Course Card 2 -->
            <div class="col-md-4">
                <div class="card course-card shadow-sm mb-4">
                    <img src="imges/backenddevelopemnt.jpeg" class="card-img-top" alt="Course Image">
                    <div class="card-body">
                        <h5 class="card-title">Backend Developer</h5>
                        <p class="card-text">focusing on databases, back-end logic, application programming interface (APIs), architecture, and servers </p>
                      <a href="studentLogin.jsp" class="btn btn-primary">Login</a>
                        <a href="fancyRegistrationform.jsp" class="btn btn-primary">Registration</a>
                    </div>
                </div>
            </div>

            <!-- Course Card 3 -->
            <div class="col-md-4">
                <div class="card course-card shadow-sm mb-4">
                    <img src="imges/fuulstack.jpeg" class="card-img-top" alt="Course Image">
                    <div class="card-body">
                        <h5 class="card-title">Java Full Stack Developer</h5>
                        <p class="card-text">Develop and maintain web services and interfaces. Contribute to front-end and back-end development processes.</p>
                        <a href="studentLogin.jsp" class="btn btn-primary">Login</a>
                        <a href="fancyRegistrationform.jsp" class="btn btn-primary">Registration</a>
                    </div>
                </div>
            </div>
        </div>

     

           

            