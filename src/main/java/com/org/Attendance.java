package com.org;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Attendance")
public class Attendance extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		int studentID=Integer.parseInt(request.getParameter("input1"));
		String name=request.getParameter("input2");
		String date=request.getParameter("input3");
		String status=request.getParameter("input4");
		try
		{
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject","root","root");
			Statement stat=conn.createStatement();
			stat.executeUpdate("insert into attendance (s_id,s_name,date,status)values( "+studentID+" ,'"+name+"','"+date+"','"+status+"')");
			PrintWriter out=response.getWriter();
			response.sendRedirect("AttendanceSucessfully.jsp");
			
		}
		catch(Exception e)
		{
			e.getMessage();
		}
		
	}

}
