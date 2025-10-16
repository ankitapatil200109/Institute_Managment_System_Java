package com.org;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/Enroll")
public class Enroll extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int id=Integer.parseInt(request.getParameter("input1"));
		String fname=request.getParameter("input2");
		String lname=request.getParameter("input3");
		String email=request.getParameter("input4");
		String course=request.getParameter("input5");
		int amount=Integer.parseInt(request.getParameter("input7"));
		String date=request.getParameter("input8");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject","root","root");
			
			Statement stat=con.createStatement();
			
			stat.executeUpdate("insert into fee(s_id,s_fname,s_lname,e_emil,course_name,paid_amount,date)values("+id+",'"+fname+"','"+lname+"','"+email+"','"+ course+"','"+amount+"','"+date+"')");
			System.out.println("data inserted");
		    response.sendRedirect("GenerateReceipt.jsp");
		    con.close();
		}
		catch(Exception e)
		{
			System.out.println(e);
		}
	}

}
