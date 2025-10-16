package com.org;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@MultipartConfig(maxFileSize = 16177215)  // 16MB file size limit
public class FileUploadServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String name = request.getParameter("input1");
        String course = request.getParameter("input2");
        String date = request.getParameter("input3");

        Part filePart;
        InputStream inputStream = null;

        try {
            filePart = request.getPart("input4");  // Retrieves the file part
            if (filePart != null) {
                // Retrieves the input stream of the uploaded file
                inputStream = filePart.getInputStream();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        // JDBC connection
        String dbURL = "jdbc:mysql://localhost:3306/imsproject";
        String dbUser = "root";
        String dbPass = "root";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");  // Load MySQL driver
            Connection con = DriverManager.getConnection(dbURL, dbUser, dbPass);

            // SQL query using PreparedStatement
            String sql = "INSERT INTO assignment (s_name, course_name, date, assignment_file) VALUES (?, ?, ?, ?)";
            PreparedStatement statement = con.prepareStatement(sql);

            // Set the parameters
            statement.setString(1, name);
            statement.setString(2, course);
            statement.setString(3, date);

            if (inputStream != null) {
                // Store the file as a BLOB in the database
                statement.setBlob(4, inputStream);
            } else {
                statement.setNull(4, java.sql.Types.BLOB);  // In case no file is uploaded
            }

            // Execute the query
            int row = statement.executeUpdate();

            if (row > 0) {
                response.getWriter().println("File uploaded and saved successfully.");
            } else {
                response.getWriter().println("Failed to upload the file.");
            }

            // Close connections
            statement.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("An error occurred: " + e.getMessage());
        }
    }
}
