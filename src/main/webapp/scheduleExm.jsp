<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <title>Schedule Exam</title>
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <!-- Custom CSS for further styling -->
    <style>
        body {
            background-color: #f8f9fa;
        }
        .container {
            margin-top: 50px;
            max-width: 600px;
        }
        .form-control {
            margin-bottom: 20px;
        }
        .form-heading {
            text-align: center;
            margin-bottom: 30px;
        }
        .btn-submit {
            width: 100%;
        }
    </style>
</head>
<body>

    <div class="container shadow p-5 bg-white rounded">
        <h1 class="form-heading">Schedule a New Exam</h1>
        <form action="ScheduleExamServlet" method="post">
            <div class="mb-3">
                <label for="courseId" class="form-label">Course ID:</label>
                <input type="text" class="form-control" name="courseId" id="courseId" placeholder="Enter course ID" required>
            </div>
            
            <div class="mb-3">
                <label for="examDate" class="form-label">Exam Date:</label>
                <input type="date" class="form-control" name="examDate" id="examDate" required>
            </div>
            
            <div class="mb-3">
                <label for="examTime" class="form-label">Exam Time:</label>
                <input type="time" class="form-control" name="examTime" id="examTime" required>
            </div>
            
            <div class="mb-3">
                <label for="examDuration" class="form-label">Duration (hours):</label>
                <input type="text" class="form-control" name="examDuration" id="examDuration" placeholder="Enter duration in hours" required>
            </div>
            
            <div class="mb-3">
                <label for="examVenue" class="form-label">Venue:</label>
                <input type="text" class="form-control" name="examVenue" id="examVenue" placeholder="Enter venue" required>
            </div>
            
            <button type="submit" class="btn btn-primary btn-submit">Submit</button>
        </form>
    </div>

    <!-- Bootstrap JS and dependencies (Popper and JavaScript) -->
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.min.js"></script>
</body>
</html>
    