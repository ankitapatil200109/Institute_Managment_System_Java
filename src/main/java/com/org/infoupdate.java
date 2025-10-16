package com.org;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class infoupdate
 */
@WebServlet("/infoupdate")
public class infoupdate extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 response.setContentType("text/html");
	        PrintWriter out = response.getWriter();

	        // Retrieve parameters from the request
	        String sr = request.getParameter("sr");
	        String name = request.getParameter("input1");
	        String ageParam = request.getParameter("input2");
	        String address = request.getParameter("input3");

	        // Input validation
	        if (sr == null || sr.trim().isEmpty()) {
	            out.println("<script>alert('Invalid Record ID. Please provide a valid ID.'); window.location='deatils1.jsp';</script>");
	            return;
	        }
	        if (name == null || name.trim().isEmpty()) {
	            out.println("<script>alert('Name field cannot be empty.'); window.location='deatils1.jsp';</script>");
	            return;
	        }
	        if (address == null || address.trim().isEmpty()) {
	            out.println("<script>alert('Address field cannot be empty.'); window.location='deatils1.jsp';</script>");
	            return;
	        }

	        int age = 0;
	        try {
	            if (ageParam == null || ageParam.trim().isEmpty()) {
	                throw new NumberFormatException("Age is empty.");
	            }
	            age = Integer.parseInt(ageParam);
	        } catch (NumberFormatException e) {
	            out.println("<script>alert('Invalid age format. Age must be a number.'); window.location='deatils1.jsp';</script>");
	            return;
	        }

	        // Database operation
	        try {
	            // Load MySQL JDBC Driver
	            Class.forName("com.mysql.cj.jdbc.Driver");

	            // Establish connection to the database
	            try (Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/data", "root", "root");
	                 PreparedStatement ps = conn.prepareStatement("UPDATE info SET name = ?, age = ?, address = ? WHERE sr = ?")) {

	                // Set PreparedStatement parameters
	                ps.setString(1, name);
	                ps.setInt(2, age);
	                ps.setString(3, address);
	                ps.setInt(4, Integer.parseInt(sr));

	                // Execute update query
	                int rowsUpdated = ps.executeUpdate();

	                if (rowsUpdated > 0) {
	                    out.println("<script>alert('Record updated successfully.'); window.location='deatils1.jsp';</script>");
	                } else {
	                    out.println("<script>alert('No matching record found for the provided ID.'); window.location='deatils1.jsp';</script>");
	                }
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	            out.println("<script>alert('An error occurred while updating the record. Please try again later.'); window.location='deatils1.jsp';</script>");
	        }
	}

}
