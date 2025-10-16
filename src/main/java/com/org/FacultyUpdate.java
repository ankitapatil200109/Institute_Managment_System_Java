package com.org;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/FacultyUpdate")
public class FacultyUpdate extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 PrintWriter out = response.getWriter();
	     String userId = request.getParameter("input");
		String fullname=request.getParameter("input1");
		String Department=request.getParameter("input2");
		String email=request.getParameter("input3");
		String phone_number=request.getParameter("input4");
		String qualification=request.getParameter("input5");
		int yearOfEx=Integer.parseInt(request.getParameter("input6"));
		String Address=request.getParameter("input7");
		String password=request.getParameter("input8");
		
		 if (userId != null && !userId.isEmpty() && fullname != null && !Department.isEmpty() && email != null && !phone_number.isEmpty()) {
	            try {
	                Class.forName("com.mysql.cj.jdbc.Driver");
	                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");

	                
	                String query = "UPDATE facultyregister SET f_name= ?, f_email=?, f_phone_number=?, f_department=?, f_qualification=?, f_yearofex=?, f_address=? ,paasword=? where f_id=?";
	                PreparedStatement ps = con.prepareStatement(query);

	               
	                ps.setString(1, fullname);
	                ps.setString(2, Department);
	                ps.setString(3, email);
	                ps.setString(4, phone_number);
	                ps.setString(5, qualification);
	                ps.setInt(6, yearOfEx);
	                ps.setString(7, Address);
	                ps.setString(8, password);
	                
	           
	                ps.setInt(9, Integer.parseInt(userId));  // User ID should be set as the last parameter

	                // Execute update
	                int result = ps.executeUpdate();

	                if (result > 0) {
	                    out.println("<script>alert('User updated successfully');window.location='updatef.jsp';</script>");
	                } else {
	                    out.println("<script>alert('Error updating user');window.location='updatef.jsp';</script>");
	                }

	                con.close();
	            } catch (Exception e) {
	                e.printStackTrace();
	                out.println("<script>alert('An error occurred');window.location='updatef.jsp';</script>");
	            }
	        } else {
	            out.println("<script>alert('Invalid input data');window.location='updatef.jsp';</script>");
	        }

	}

}
