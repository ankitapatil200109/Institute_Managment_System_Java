<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Student Registration Form</title>
  <!-- Bootstrap CSS -->
  <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background-color: #DFCCFB;
      font-family: 'Arial', sans-serif;
    }
    .registration-form {
      padding: 50px 0;
    }
    .registration-form form {
      background: #fff;
      padding: 40px;
      border-radius: 10px;
      box-shadow: 0px 0px 15px 0px rgba(0, 0, 0, 0.1);
    }
    .form-icon {
      text-align: center;
      background-color: #6c757d;
      color: white;
      padding: 15px;
      border-radius: 50%;
      margin-bottom: 30px;
    }
    .form-icon i {
      font-size: 60px;
    }
    .btn-custom {
      background-color: #6c757d;
      color: white;
      font-weight: bold;
    }
  </style>
  </head>
  <body>

  <div class="container registration-form">
    <div class="row justify-content-center">
      <div class="col-md-8">

        <form action="StudentRegistrationForm" method="post">
          <h2 class="text-center mb-4">Student Registration Form</h2>

          <!-- Full Name -->
          <div class="form-group">
            <label for="firstName">First Name</label>
            <input type="text" class="form-control" id="fullName" placeholder="Enter First name" name="input1" required>
            <div class="invalid-feedback">
              Please provide your full name.
            </div>
          </div>

           <div class="form-group">
            <label for="lastName">last Name</label>
            <input type="text" class="form-control" id="fullName" placeholder="Enter Last name" name="input2" required>
            <div class="invalid-feedback">
              Please provide your full name.
            </div>
          </div>



          <!-- Email -->
          <div class="form-group">
            <label for="email">Email address</label>
            <input type="email" class="form-control" id="email" placeholder="Enter email" name="input3" required>
            <div class="invalid-feedback">
              Please provide a valid email.
            </div>
          </div>

          <!-- Password -->
          <div class="form-group">
            <label for="password">Password</label>
            <input type="password" class="form-control" id="password" placeholder="Password" name="input4" required>
            <div class="invalid-feedback">
              Please enter a password.
            </div>
          </div>

          <!-- Confirm Password -->
          <div class="form-group">
            <label for="confirmPassword">Confirm Password</label>
            <input type="password" class="form-control" id="confirmPassword" placeholder="Confirm Password" name="input5" required>
            <div class="invalid-feedback">
              Passwords must match.
            </div>
          </div>

          <!-- Gender -->
          <div class="form-group">
            <label for="gender">Gender</label>
            <select class="form-control" id="gender" name="input6" required>
              <option value="" disabled selected>Select your gender</option>
              <option>Male</option>
              <option>Female</option>
              <option>Other</option>
            </select>
            <div class="invalid-feedback">
              Please select your gender.
            </div>
          </div>
          
          
          
         
          

          <!-- Date of Birth -->
          <div class="form-group">
            <label for="dob">Date of Birth</label>
            <input type="date" class="form-control" id="dob"  name="input8" required>
            <div class="invalid-feedback">
              Please select your date of birth.
            </div>
          </div>

         

         

          <!-- Submit Button -->
          <button type="submit" class="btn btn-custom btn-block">Register</button>
        </form>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS and dependencies -->
  <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
  <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

  
</body>
</html>
    