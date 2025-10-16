package com.org;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/Faculty")
public class Faculty extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String fullname=request.getParameter("input1");
		String email=request.getParameter("input2");
		String phoneNumber=request.getParameter("input3");
		String Department=request.getParameter("input4");
		String qualification=request.getParameter("input5");
		int yearOfEx=Integer.parseInt(request.getParameter("input6"));
		String address=request.getParameter("input7");
		String password=request.getParameter("input8");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject","root","root");
			
			Statement stat=con.createStatement();
			
			stat.executeUpdate("insert into facultyregister(f_name,f_email,f_phone_number,f_department,f_qualification,f_yearofex,f_address,paasword)values('"+ fullname+"','"+email+"','"+phoneNumber+"','"+Department+"','"+ qualification+"','"+yearOfEx+"','"+address+"','"+password+"')");
			System.out.println("data inserted");
		     response.sendRedirect("updatef.jsp");
			 
			 
			
			 
			
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	}

}
