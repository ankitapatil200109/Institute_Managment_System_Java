<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Submit Assignment</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet" href="css/styles.css">
<!-- Custom CSS -->
</head>
<body>

	<%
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
			String image = request.getParameter("input5");

			Statement stat = conn.createStatement();
			stat.executeUpdate("insert into assignment (name , course , date , assfile,image) value ('" + name + "','"
			+ course + "','" + date + "','" + file + "','" + image + "')");
			out.println("<script>alert('success !!')</script>");
		}
		if(request.getParameter("delete")!=null){
			int id = Integer.parseInt(request.getParameter("id"));
			PreparedStatement ps = conn.prepareStatement("delete from assignment where a_id=?");
			ps.setInt(1, id);
			ps.executeUpdate();
			out.println("<script>alert('delete data successfully done !!')</script>");
		}
		
		PreparedStatement ps = conn.prepareStatement("select * from assignment");
		ResultSet rs = ps.executeQuery();
		
	%>


	
	<table border="1">
		<tr>
			<th>Name</th>
			<th>Course</th>
			<th>Date</th>
			<th>file</th>
			<th>Image</th>
			<th>Records Updates </th>
			
		</tr>
		<%
		while (rs.next()) {
		%>
		<tr>
		    <td><%=rs.getInt("a_id") %></td>
			<td><%=rs.getString("name") %></td>
			<td><%=rs.getString("course") %></td>
			<td><%=rs.getString("date") %></td>
			<td><%=rs.getString("assfile") %></td>
			<td><img width="100" src="<%=rs.getString("image")%>" /></td>
			<td>
			   <form action="#" method="get" >
			      <input name="id" type="hidden" value="<%=rs.getInt("a_id") %>"  />
			      <button type="submit" name="delete" >Delete</button>
			   </form>
			     
			</td>
			
		</tr>
		<%
		}
		
		%>

	</table>
	
	<div class="container mt-5">
		<h2 class="text-center">Assignment Submission Form</h2>
		<form action="#" method="get">
			<div class="form-group">
				<label for="title">Student Name</label> <input type="text"
					class="form-control" id="title" name="input1" required>
			</div>
			<div class="form-group">
				<label for="title">Course Name</label> <input type="text"
					class="form-control" id="" name="input2" required>
			</div>
			<div class="form-group">
				<label for="deadline">Deadline:</label> <input type="date"
					class="form-control" id="deadline" name="input3" required>
			</div>
			<div class="form-group">
				<label for="file">Upload File:</label>
				
				 <input type="file"
					class="form-control-file" id="file" name="input4">
			</div>
			<div class="form-group">
				<label for="file">Upload Image:</label> <input type="url"
					class="form-control-file" id="file" name="input5" >
			</div>

			<button type="submit" name="submit" class="btn btn-success">Submit
				Assignment</button>
		</form>
	</div>
	<%
	} catch (Exception e) {
		e.getMessage();
	}
	%>
</body>
</html>
