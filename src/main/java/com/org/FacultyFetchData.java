package com.org;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/FacultyFetchData")
public class FacultyFetchData extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject","root","root");
			Statement stat=con.createStatement();
			ResultSet rs=stat.executeQuery("Select * from facultyregister");

			PrintWriter out=response.getWriter();
			
			out.println("<section class='container mt-3'><table class='table table-success table-striped table-hover'><tbody><tr><th>ID</th><th>First Name</th><th>Last Name</th><th>Salary</th><th>Age</th><th>City</th></tr></tbody></table></section>");
			while(rs.next()){
				int id = rs.getInt(1);
				String fname = rs.getString(2);
				String email = rs.getString(3);
				int phoneNumber=rs.getInt(4);
				String department=rs.getString(5);
				String qualification=rs.getString(6);
				int numofex=rs.getInt(7);
				String address=rs.getString(8);
				
				
				
				out.println("<section class='container mt-3'><table class='table table-success table-striped table-hover'><tbody><tr><td>"+id+"</td><td>"+fname+"</td><td>"+email+"</td><td>"+phoneNumber+"</td><td>"+department+"</td><td>"+qualification+"</td><td>"+numofex+"</td><td>"+address+"</td></tr></tbody></table></section>");
				
			}
			
			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	}

}
