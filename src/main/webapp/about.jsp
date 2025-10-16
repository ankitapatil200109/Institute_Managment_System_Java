<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">
    <link rel="stylesheet" href="about.css">
    <style>
        body {
            background-color: #f8f9fa; /* Light background color */
            font-family: 'Poppins', sans-serif;
        }
        h1 {
            color: #6f42c1; /* Dark purple for headings */
        }
        .hero-section {
            background-color: #E0BBE4; /* Light purple background */
            padding: 50px 0;
            border-radius: 10px;
            margin-bottom: 30px;
        }
        .hero-section img {
            border-radius: 10px;
        }
        .card {
            transition: transform 0.3s; /* Smooth card hover effect */
        }
        .card:hover {
            transform: scale(1.05); /* Scale card on hover */
        }
        .placement-partners img {
            max-width: 100%; /* Ensure responsive images */
            height: auto;
        }
        footer {
            background-color: #343a40; /* Dark footer background */
            color: white;
            padding: 20px 0;
        }
        .logo
        {
        width:200px;
        }
    </style>
</head>

<body>

    <section class="hero-section text-center">
        <div class="container">
            <h1 class="pt-5">About Us</h1>
            <div class="row">
                <div class="col-12 col-md-6 pt-5">
                    <p>We believe in empowering individuals to achieve their career aspirations. Whether you are a fresh
                        graduate or a seasoned professional, our platform offers numerous opportunities to match your
                        skills and ambitions. Our comprehensive services ensure that you find the right job, with the
                        right company, at the right time. Our tailored recruitment solutions are designed to meet your
                        unique needs, ensuring a seamless hiring process and a great fit for your company culture.
                        Partner with us to access a pool of highly qualified candidates who are ready to contribute
                        to your organization’s growth.</p>
                </div>
                <div class="col-12 col-md-6 pt-5">
                    <img src="imges/7712.jpg" class="img-fluid rounded">
                </div>
            </div>
        </div>
    </section>

    <section class="our-staff pt-5">
        <h1 class="text-center pt-5">Our Team</h1>
        <div class="container">
            <div class="row">
                <div class="col-12 col-md-3 pt-5">
                    <div class="card">
                        <img class="card-img-top" src="imges/team2.jpg" alt="Team Member">
                        <div class="card-body">
                            <p class="card-text">Team Member Description</p>
                        </div>
                    </div>
                </div>
                <div class="col-12 col-md-3 pt-5">
                    <div class="card">
                        <img class="card-img-top" src="imges/team3.jpg" alt="Team Member">
                        <div class="card-body">
                            <p class="card-text">Team Member Description</p>
                        </div>
                    </div>
                </div>
                <div class="col-12 col-md-3 pt-5">
                    <div class="card">
                        <img class="card-img-top" src="imges/team2.jpg" alt="Team Member">
                        <div class="card-body">
                            <p class="card-text">Team Member Description</p>
                        </div>
                    </div>
                </div>
                <div class="col-12 col-md-3 pt-5">
                    <div class="card">
                        <img class="card-img-top" src="imges/team5.jpg" alt="Team Member">
                        <div class="card-body">
                            <p class="card-text">Team Member Description</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="placement-partners text-center bg-light pb-5">
        <h1 class="pt-5 pb-5">Our Placement Partners</h1>
        <div class="container">
            <div class="row">
                <div class="col-6 col-md-4 col-lg-3">
                    <img src="imges/5-150x150.jpg" class="img-fluid">
                </div>
                <div class="col-6 col-md-4 col-lg-3">
                    <img src="imges/6-150x150.jpg" class="img-fluid">
                </div>
                <div class="col-6 col-md-4 col-lg-3">
                    <img src="imges/7-150x150.jpg" class="img-fluid">
                </div>
                <div class="col-6 col-md-4 col-lg-3">
                    <img src="imges/10-150x150.jpg" class="img-fluid">
                </div>
                <div class="col-6 col-md-4 col-lg-3 pt-3">
                    <img src="imges/11-150x150.jpg" class="img-fluid">
                </div>
                <div class="col-6 col-md-4 col-lg-3 pt-3">
                    <img src="imges/12-150x150.jpg" class="img-fluid">
                </div>
                <div class="col-6 col-md-4 col-lg-3 pt-3">
                    <img src="imges/13-150x150.jpg" class="img-fluid">
                </div>
                <div class="col-6 col-md-4 col-lg-3 pt-3">
                    <img src="imges/14-150x150.jpg" class="img-fluid">
                </div>
            </div>
        </div>
    </section>

    <footer>
        <div class="text-center">
            <p class="fs-2">&copy; 2024 <img src="imges/logo.PNG" class="logo" alt="Course Image">
      </p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>
