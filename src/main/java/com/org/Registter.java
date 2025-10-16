package com.org;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.Date;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/Registter")
public class Registter extends HttpServlet {
	

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String fname=request.getParameter("input1");
		String lname=request.getParameter("input2");
		String email=request.getParameter("input3");
		String password=request.getParameter("input4");
		String cpassword=request.getParameter("input5");
		String gender=request.getParameter("input6");
		String dob=request.getParameter("input8");
		
		
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			
			
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject","root","root");
			
			Statement stat=con.createStatement();
			stat.executeUpdate("insert into studentregistration(s_fname,s_lname,s_email,s_password,s_cpassword,s_gender,date) values('"+fname+"','"+lname+"','"+email+"','"+password+"','"+cpassword+"','"+gender+"','"+dob+"')");
			System.out.println("data inserted");
			
			 response.sendRedirect("studentUpdate.jsp");
			
			con.close();
			
			
			
			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
