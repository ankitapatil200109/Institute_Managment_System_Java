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

/**
 * Servlet implementation class UpdateFacultyDeatils
 */
@WebServlet("/UpdateFacultyDeatils")
public class UpdateFacultyDeatils extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		int id=Integer.parseInt(request.getParameter("input1"));
		
		String Id=request.getParameter("input1");
		String fullname=request.getParameter("input2");
		String department=request.getParameter("input3");
		String email=request.getParameter("input4");
		String phonenumber=request.getParameter("input5");
		String qulification=request.getParameter("input6");
//		int yearOfEx=Integer.parseInt(request.getParameter("input7"));
	
		String Address=request.getParameter("input8");
		
		
		
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject","root","root");
			
			Statement stat=con.createStatement();
			
			stat.executeUpdate("UPDATE TABLE facultyregister SET f_name="+fullname+",f_email= "+email+",f_phone_number="+phonenumber+" ,f_department="+department+", f_qualification="+qulification+",f_address="+ Address+" WHERE f_id="+Id);
			
			PrintWriter out=response.getWriter();
			out.println("Updated Succesfully");
			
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
