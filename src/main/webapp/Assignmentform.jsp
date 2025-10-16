<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Assignment Submission</title>
    
    <!-- Bootstrap CSS for responsiveness -->
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">

    <!-- Custom CSS -->
    <style>
        body {
            background-color: #f2f2f2;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }

        .form-container {
            background-color: #ffffff;
            padding: 30px;
            margin-left:300px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 500px;
        }

        .form-header {
            text-align: center;
            margin-bottom: 20px;
            font-weight: bold;
            color: #333;
        }

        .form-group label {
            font-weight: bold;
        }

        .btn-submit {
            background-color: #007bff;
            color: white;
            border-radius: 5px;
            transition: background-color 0.3s;
        }

        .btn-submit:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

	<%

	  String Name = (String) session.getAttribute("fname");
	  String lname = (String) session.getAttribute("lname");
	  String url = "jdbc:mysql://localhost:3306/imsproject";
	  String username = "root";
	  String password = "root";
	  Connection conn = null;
	try {
		Class.forName("com.mysql.cj.jdbc.Driver");
		conn=DriverManager.getConnection(url , username , password);
		 
		if (request.getParameter("submit") != null) {

			String name = request.getParameter("input1");
			String course = request.getParameter("input2");
			String date = request.getParameter("input3");
			String file = request.getParameter("input4");
			

			Statement stat = conn.createStatement();
			stat.executeUpdate("insert into assignment (name , course , date , assfile) value ('" + name + "','"
			+ course + "','" + date + "','" + file + "')");
			out.println("<script>alert('success !!')</script>");
		}
		%>

<div class="container ">
    <div class="form-container">
        <h1 class="form-header">Submit Your Assignment</h1>

        <form action="#" method="post" >
            <!-- Assignment Title -->
            <div class="form-group">
                <label for="title">Student Name</label>
                <input type="text" class="form-control" value="<%=Name %> <%=lname %>" name="input1" placeholder="<%=Name %> <%= lname %>" required>
            </div>

            <!-- Assignment Description -->
            <div class="form-group">
                <label for="description">Assignment Name</label>
                <input type="text "class="form-control"  name="input2" placeholder="Provide a brief description" required></textarea>
            </div>

            <!-- Due Date -->
            <div class="form-group">
                <label for="dueDate">Submission Date</label>
                <input type="date" class="form-control" id="dueDate" name="input3" required>
            </div>

            <!-- File Upload -->
            <div class="form-group">
                <label for="file">Upload Assignment File</label>
                <input type="file" class="form-control-file" id="file" name="input4" required>
            </div>

            <!-- Submit Button -->
            <button type="submit" name="submit" class="btn btn-submit btn-block">Submit Assignment</button>
        </form>
    </div>
    <%
	} catch (Exception e) {
		e.getMessage();
	}
	%>
</div>

<!-- Bootstrap JS and dependencies -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.1/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>

</body>
</html>
