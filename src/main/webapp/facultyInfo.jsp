<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Faculty Information</title>

    <!-- Bootstrap CSS (CDN) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Custom CSS for Fancy Vertical Table -->
    <style>
        body {
            background-color: #f3f4f6;
            font-family: 'Arial', sans-serif;
            margin: 0;
            padding: 20px;
        }

        .container {
            max-width: 800px;
            margin: auto;
        }

        .vertical-table {
            width: 100%;
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease;
        }

        .vertical-table:hover {
            transform: scale(1.02);
        }

        .vertical-table th,
        .vertical-table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .vertical-table th {
            background-color: #007bff;
            color: white;
            text-transform: uppercase;
            font-size: 16px;
        }

        .vertical-table td {
            font-size: 15px;
            color: #333;
        }

        .vertical-table td:hover {
            background-color: #f1f1f1;
            transition: background-color 0.3s ease;
        }

        .table-container {
            margin-top: 40px;
            padding: 20px;
            border-radius: 10px;
            background: linear-gradient(135deg, #eef2f3, #8e9eab);
            animation: fadeIn 0.5s ease-in-out;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        }

        /* Keyframe Animation for fadeIn */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Responsive Styles */
        @media (max-width: 768px) {
            .vertical-table th,
            .vertical-table td {
                display: block;
                width: 100%;
                text-align: left;
                padding: 10px;
            }

            .vertical-table th {
                background-color: #007bff;
            }

            .vertical-table td {
                background-color: #fff;
                padding-left: 30px;
                position: relative;
            }

            .vertical-table td:before {
                content: attr(data-label);
                position: absolute;
                left: 0;
                padding-left: 10px;
                font-weight: bold;
                text-transform: uppercase;
                color: #007bff;
            }
        }

        .fancy-button {
            background: linear-gradient(135deg, #ff7e5f, #feb47b);
            color: white;
            padding: 12px 24px;
            font-size: 18px;
            border: none;
            border-radius: 30px;
            box-shadow: 0 8px 15px rgba(0, 0, 0, 0.2);
            transition: all 0.3s ease;
            display: inline-block;
            margin-top: 20px;
        }

        .fancy-button:hover {
            background: linear-gradient(135deg, #feb47b, #ff7e5f);
            box-shadow: 0 15px 20px rgba(0, 0, 0, 0.4);
            transform: translateY(-5px);
        }

        .fancy-button:focus {
            outline: none;
        }

        .header {
            text-align: center;
            margin-bottom: 20px;
            animation: fadeInDown 0.5s ease-in-out;
        }

        /* Keyframe Animation for fadeInDown */
        @keyframes fadeInDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>

<body>

    <%
        int Id = (int) session.getAttribute("fid");
        String name = (String) session.getAttribute("fname");
        String Email = (String) session.getAttribute("Email");
        String phoneNumber = (String) session.getAttribute("phoneNumber");
        String department = (String) session.getAttribute("department");
        String qualification = (String) session.getAttribute("qualification");
        int exp = (int) session.getAttribute("exp");
        String Address = (String) session.getAttribute("address");
        String Password = (String) session.getAttribute("Password");
    %>

    <div class="container">
        <h2 class="header">Welcome <%=name %></h2>

        <div class="table-container">
            <table class="table vertical-table">
                <thead>
                    <tr>
                        <th>Field</th>
                        <th>Details</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td data-label="Field">ID</td>
                        <td data-label="Details"><%= Id %></td>
                    </tr>
                    <tr>
                        <td data-label="Field">Name</td>
                        <td data-label="Details"><%= name %></td>
                    </tr>
                    <tr>
                        <td data-label="Field">Email</td>
                        <td data-label="Details"><%= Email %></td>
                    </tr>
                    <tr>
                        <td data-label="Field">Phone</td>
                        <td data-label="Details"><%= phoneNumber %></td>
                    </tr>
                    <tr>
                        <td data-label="Field">Department</td>
                        <td data-label="Details"><%= department %></td>
                    </tr>
                    <tr>
                        <td data-label="Field">Qualification</td>
                        <td data-label="Details"><%= qualification %></td>
                    </tr>
                    <tr>
                        <td data-label="Field">Years of Experience</td>
                        <td data-label="Details"><%= exp %></td>
                    </tr>
                    <tr>
                        <td data-label="Field">Address</td>
                        <td data-label="Details"><%= Address %></td>
                    </tr>
                </tbody>
            </table>
            <a href="#" class="fancy-button text-decoration-none m-3">Edit Profile</a>
        </div>
    </div>

    <!-- Bootstrap JavaScript Bundle (for Bootstrap functionality) -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
    