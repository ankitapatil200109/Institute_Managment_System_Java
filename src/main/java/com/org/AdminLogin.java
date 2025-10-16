package com.org;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		PrintWriter out=response.getWriter();
		
		
		String userName=request.getParameter("input1");
		String password=request.getParameter("input2");
		
		String user="Ankita@123";
		String pass="12345";
		
		if(userName.equals(user)&& password.equals(pass))
		{
			response.sendRedirect("dashboard.jsp");
		}
		
		else
		{
			response.sendRedirect("invalid.jsp");
		}
		
		
	}

}
