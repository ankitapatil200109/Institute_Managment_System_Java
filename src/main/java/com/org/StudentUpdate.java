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

@WebServlet("/StudentUpdate")
public class StudentUpdate extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        PrintWriter out = response.getWriter();
        String userId = request.getParameter("input1");
        String fname = request.getParameter("input2");
        String lname = request.getParameter("input3");
        String email = request.getParameter("input4");
        String gender = request.getParameter("input5");
        String DOB = request.getParameter("input7");

        if (userId != null && !userId.isEmpty() && fname != null && !fname.isEmpty() && email != null && !email.isEmpty()) {
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject", "root", "root");

                // Use a parameterized query to prevent SQL injection
                String query = "UPDATE studentregistration SET s_fname = ?, s_lname = ?, s_email = ?, s_gender = ?, date = ? WHERE s_id = ?";
                PreparedStatement ps = con.prepareStatement(query);

                // Set the parameters
                ps.setString(1, fname);
                ps.setString(2, lname);
                ps.setString(3, email);
                ps.setString(4, gender);
                ps.setString(5, DOB);
                ps.setInt(6, Integer.parseInt(userId));  // User ID should be set as the last parameter

                // Execute update
                int result = ps.executeUpdate();

                if (result > 0) {
                    out.println("<script>alert('User updated successfully');window.location='studentUpdate.jsp';</script>");
                } else {
                    out.println("<script>alert('Error updating user');window.location='studentUpdate.jsp';</script>");
                }

                con.close();
            } catch (Exception e) {
                e.printStackTrace();
                out.println("<script>alert('An error occurred');window.location='studentUpdate.jsp';</script>");
            }
        } else {
            out.println("<script>alert('Invalid input data');window.location='studentUpdate.jsp';</script>");
        }
    }
}
