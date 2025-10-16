<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Institute Management System</title>
<link rel="stylesheet" href="index.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/css/bootstrap.min.css"
        integrity="sha384-Gn5384xqQ1aoWXA+058RXPxPg6fy4IWvTNh0E263XmFcJlSAwiGgFAW/dAiS6JXm" crossorigin="anonymous">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css"
        integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg=="
        crossorigin="anonymous" referrerpolicy="no-referrer" />
       </head>
       <style>
       .navbar {
        background: linear-gradient(45deg, #f06, #aaf);
        box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
    }

    /* Navbar brand styling */
    .navbar-brand {
        font-family: 'Poppins', sans-serif;
        font-size: 1.5rem;
        font-weight: bold;
        color: #fff !important;
        text-transform: uppercase;
        
    }

    /* Navbar link hover effects */
    .nav-link {
        font-family: 'Roboto', sans-serif;
        font-size: 1.2rem;
        color: #fff !important;
        transition: color 0.3s ease;
    }

    .nav-link:hover {
        color: #ffeb3b !important;
        text-shadow: 0px 0px 10px rgba(255, 235, 59, 0.8);
    }

    /* Navbar toggle button */
    .navbar-toggler {
        border: 2px solid #fff;
    }

    .navbar-toggler-icon {
        background-color: #fff;
    }

#navbarNav
{
margin-left:720px;

}

    /* Mobile view styling */
    @media (max-width: 767px) {
        .navbar-nav {
            background-color: rgba(0, 0, 0, 0.8);
            padding: 1rem;
        }

        .nav-item {
            margin-bottom: 10px;
        }
    }
    
    .logo
    {
    width:200px;
    }
       </style>

<body>

 <nav class="navbar navbar-expand-lg navbar-light display-1">
    <a class="navbar-brand" href="#"></a>
    <img src="imges/logo.PNG" class="logo" alt="Course Image">
      
   
    
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto ">
                    <li class="nav-item">
                        <a class="nav-link active text-dark" aria-current="page" href="index.jsp">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-dark" href="about.jsp">About</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-dark" href="courses.jsp">Courses</a>
                    </li>
					
                    <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle text-dark" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
            Login
          </a>
          <ul class="dropdown-menu">
            <li><a class="dropdown-item Text-white" href="login.jsp">Admin Login</a></li>
            <li><a class="dropdown-item" href="facultyLogin.jsp">Faculty Login</a></li>
            
            <li><a class="dropdown-item" href="studentLogin.jsp">Student Login</a></li>
          </ul>
          </li>
          </ul>
    </div>
  </nav>





    <section class="hero-section pt-5">

        <div class="container">
            <div class="row">
                <div class="text-box col-12 text-center text-white pt-5 ">
                    <h1 class="pt-5">"Unlock the Joy of Education"</h1>
                    <p>Using advanced quality Scoring algorithm and machine learning .We Ensure
                        that you receives more ideas from our top-qualities creatives.</p>
                    <a href="about.jsp"><button type="button"
                            class="btn btn-rounded p-2 bg-transparent border border-1 text-white">Explore
                            More</button></a>

                </div>
            </div>
        </div>

    </section>

    <section class="section-two pt-5 pb-5">
        <div class="container">
            <div class="row ">
                <div class="col-12 text-center">
                    <h1>Explore How can I help you</h1>
                    <p>the ultimate planning solution for
                        students who want to reach their personal goals</p>
                </div>
                <div class=" col-12 col-md-6 col-lg-4  pt-3">
                    <div class="card">
                        <img src="imges/education3.jpg">
                        <div class="card-body text-center">
                            <h3>Recruitment</h3>
                            <p class="card-text">Connecting top talent with leading employers globally..</p>
                        </div>
                    </div>
                </div>
                <div class=" col-12 col-md-6 col-lg-4  pt-3">
                    <div class="card">
                         <img src="imges/education1 (1).jpg">
                        <div class="card-body text-center">
                            <h3>Career Development</h3>
                            <p class="card-text">Providing resources and guidance for professional growth.</p>
                        </div>
                    </div>
                </div>
                <div class=" col-12 col-md-6 col-lg-4  pt-3">
                    <div class="card">
                        <img src="imges/education2 (1).jpg">
                        <div class="card-body text-center">
                            <h3>HR Solutions</h3>
                            <p class="card-text">Offering end-to-end HR management services</p>
                        </div>
                    </div>
                </div>


            </div>
        </div>
    </section>

    <section class="section-three pt-5 pb-5">
        <div class="container">
            <div class="row">
                <div class="col-12 col-md-12 col-lg-12 text-center pt-5">
                    <h1 class="text-white">Connect With Us to Grow more Grow High</h1>
                    <p class="text-white pb-3">We bridge the gap between education and industry, empowering students
                        with the
                        skills and
                        opportunities they need for
                        success. We are the leading partner for academic institutions, providing innovative solutions
                        for recruitment,
                        assessment, and training. Our expertise connects students, colleges, and businesses, ensuring
                        everyone finds the perfect
                        fit.</p>

                    <a href="studentregistrationForm.jsp"><button type="button"
                            class="btn btn-rounded p-2 bg-transparent border border-1 text-white ">Enroll
                            Now</button></a>
                </div>
            </div>
        </div>


    </section>


    <section class="footer bg-secondary pt-5">
        <div class="container">
            <div class="row">
                <div class="col-12 col-md-4 col-lg-4 pt-3">

                    <h1 class="text-white">E-learning</h1>
                    <p class="text-white">We bridge the gap between education and industry, empowering students with the
                        skills and
                        opportunities they need for
                        success</p>
                    <span>
                        <i class="fa-brands fa-instagram text-white "></i>
                    </span>
                    <span>
                        <i class="fa-brands fa-twitter text-white"></i>

                    </span>
                    <span>
                        <i class="fa-brands fa-facebook text-white"></i>
                    </span>
                    <span>
                        <i class="fa-brands fa-whatsapp text-white fs-1"></i>
                    </span>

                </div>

                <div class="col-12 col-md-6 col-lg-4 pt-3">

                    <h1 class="text-white">Quick links</h1>

                    <ul>
                        <li class="text-white text-decoration-none">For Candidates</li>
                        <li class="text-white">For Companies</li>
                        <li class="text-white">For Colleges </li>
                        <li class="text-white">Contact Us</li>
                    </ul>
                </div>

                <div class="col-12 col-md-6 col-lg-4 pt-3">
                    <h1 class="text-white">Contact Us</h1>

                    <div>
                        <span>
                            <i class="fa-solid fa-location-dot text-white"></i>
                        </span>
                        <span class="text-white">ABC Apartment colony no-1</span>

                    </div>
                    <div>
                        <span><i class="fa-solid fa-phone text-white"></i></span>
                        <span class="text-white">9175325519</span>
                    </div>

                    <div>
                        <span><i class="fa-regular fa-envelope text-white"></i></span>
                        <span class="text-white">ankupatil0901@gmail.com</span>
                    </div>



                </div>


            </div>
        </div>

    </section>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.2.1.slim.min.js"
        integrity="sha384-KJ3o2DKtIkvYIK3UENzmM7KCkRr/rE9/Qpg6aAZGJwFDMVNA/GpGFF93hXpG5KkN"
        crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/popper.js@1.12.9/dist/umd/popper.min.js"
        integrity="sha384-ApNbgh9B+Y1QKtv3Rn7W3mgPxhU9K/ScQsAP7hUibX39j7fakFPskvXusvfa0b4Q"
        crossorigin="anonymous"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.0.0/dist/js/bootstrap.min.js"
        integrity="sha384-JZR6Spejh4U02d8jOt6vLEHfe/JQGiRRSQQxSfFWpi1MquVdAyjUar5+76PVCmYl"
        crossorigin="anonymous"></script>

</body>
</html>