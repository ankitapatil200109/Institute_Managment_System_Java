package com.org;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/Data1")
public class Data1 extends HttpServlet {
	private static final long serialVersionUID = 1L;
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		 String fname = request.getParameter("input1");
		 int age=Integer.parseInt(request.getParameter("input2"));
	        String address = request.getParameter("input3");
	        
	        // Database connection details
	        String url = "jdbc:mysql://localhost:3306/data";
	        String user = "root";
	        String password = "root";
	        
	        // SQL Query
	        String sql = "INSERT INTO info(name,age, address) VALUES (?,?, ?)";
	        
	        try {
	            // Load JDBC Driver
	            Class.forName("com.mysql.cj.jdbc.Driver");
	            
	            // Establish connection and use PreparedStatement
	            try (Connection conn = DriverManager.getConnection(url, user, password);
	                 PreparedStatement stat = conn.prepareStatement(sql)) {
	                
	                // Set query parameters
	                stat.setString(1, fname);
	                stat.setInt(2, age);
	                stat.setString(3, address);
	                
	                // Execute the query
	                int rowsInserted = stat.executeUpdate();
	                if (rowsInserted > 0) {
	                    System.out.println("Data inserted successfully!");
	                    
	                    response.sendRedirect("deatils1.jsp");
	                }
	            }
	        } catch (ClassNotFoundException e) {
	            System.out.println("JDBC Driver not found: " + e.getMessage());
	        } catch (SQLException e) {
	            System.out.println("Database error: " + e.getMessage());
	        } catch (Exception e) {
	            System.out.println("Unexpected error: " + e.getMessage());
	        }
		}

}
