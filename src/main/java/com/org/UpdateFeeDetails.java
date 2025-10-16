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


@WebServlet("/UpdateFeeDetails")
public class UpdateFeeDetails extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		int Id=Integer.parseInt(request.getParameter("input1"));
		int rid=Integer.parseInt(request.getParameter("input"));
		String Fname=request.getParameter("input2");
		String Lname=request.getParameter("input3");
		String Email=request.getParameter("input4");
		String Course=request.getParameter("input5");
		int Amount=Integer.parseInt(request.getParameter("input7"));
		String Date=request.getParameter("input8");
		
		try
		{
			Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject","root","root");
			Statement stat=con.createStatement();
			stat.executeUpdate("insert into secondfeeinstallation(Recipt_id,s_id,s_name,s_lname,s_email,course_name,paid_amount,date)values("+rid+","+Id+",'"+Fname+"','"+Lname+"','"+Email+"','"+ Course+"','"+Amount+"','"+Date+"')");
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
