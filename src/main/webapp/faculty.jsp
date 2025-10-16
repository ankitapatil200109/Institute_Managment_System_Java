<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <title>Faculty Registration Form</title>
    
    <style>
    body
    {
    background-color:#D0BFFF;
    }
    </style>
</head>
<body>
   <section class="mt-5 mb-5">
    <div class="container mt-5">
        <h2 class="text-center">Faculty Registration Form</h2>
        <form method="post" action="Faculty">
            <!-- Full Name -->
            <div class="form-group">
                <label for="fullName">Full Name</label>
                <input type="text" class="form-control" id="fullName" placeholder="Enter your full name" name="input1" required>
            </div>

            <!-- Email -->
            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" class="form-control" id="email" placeholder="Enter your email" name="input2"  required>
            </div>

            <!-- Phone Number -->
            <div class="form-group">
                <label for="phone">Phone Number</label>
                <input type="text" class="form-control" id="phone" placeholder="Enter your phone number" name="input3"  required>
            </div>

            <!-- Department -->
            <div class="form-group">
                <label for="department"  >Department</label>
                <select class="form-control" id="department" name="input4"  required>
                    <option value="" disabled selected>Select your department</option>
                    <option value="web-development">Web development</option>
                    <option value="Data Science">Data Science</option>
                    <option value="Java full Stack development">Java full Stack development</option>
                    
                </select>
            </div>

            <!-- Qualification -->
            <div class="form-group">
                <label for="qualification">Qualification</label>
                <input type="text" class="form-control" id="qualification" placeholder="Enter your qualification" name="input5"  required>
            </div>

            <!-- Years of Experience -->
            <div class="form-group">
                <label for="experience">Years of Experience</label>
                <input type="number" class="form-control" id="experience" placeholder="Enter years of experience" name="input6"  required>
            </div>

            <!-- Address -->
            <div class="form-group">
                <label for="address">Address</label>
                <textarea class="form-control" id="address" rows="3" placeholder="Enter your address" name="input7"  required></textarea>
            </div>
             <div class="form-group">
                <label for="password">Password</label>
                <input type="password" class="form-control" id="address" rows="3" placeholder="Enter your address" name="input8"  required>
            </div>


            <!-- Submit Button -->
            <a href="updatef.jsp"><button type="submit" class="btn btn-primary btn-block">Register</button></a>
            
            
        </form>
    </div>
     
   </section>
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.2/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>

