<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Fee Receipt</title>
    <!-- Bootstrap CSS -->
    <link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">
    <!-- Custom CSS -->
    <style>
    /* General styles */
body {
    background-color: #f0f2f5;
    font-family: 'Poppins', sans-serif;
}

/* Receipt Container */
.receipt {
    background-color: #ffffff;
    border-radius: 10px;
    padding: 40px;
    box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
}

/* Header with Gradient */
.receipt-header {
    background: linear-gradient(135deg, #4b6cb7, #182848);
    color: white;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
}

/* Total Amount Section */
.total-amount-container {
    background-color: #f8f9fa;
    border: 2px solid #e9ecef;
}

.display-3 {
    font-size: 3.5rem;
}

.text-success {
    color: #28a745 !important;
}

/* Badge Styling */
.badge-success {
    font-size: 1.2em;
    border-radius: 20px;
}

/* Signature */
.text-right {
    margin-top: 30px;
}

.text-muted {
    font-size: 0.9em;
    color: #6c757d;
}


.button {
  line-height: 1;
  background-color: transparent;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 0.35em;
  padding: 0.75em 1em;
  padding-right: 1.25em;
  color: #fff;
  border: 1px solid transparent;
  font-weight: 700;
  border-radius: 2em;
  font-size: 1rem;
  box-shadow: 0 0.7em 1.5em -0.5em hsla(249, 62%, 51%, 0.745);
  transition: transform 0.3s;

  background: linear-gradient(
    90deg,
    rgba(77, 54, 208, 1) 0%,
    rgba(132, 116, 254, 1) 100%
  );
}

.button__icon {
  width: 1.5em;
  height: 1.5em;
}

.button:hover {
  border-color: #f4f5f2;
}

.button:active {
  transform: scale(0.98);
  box-shadow: 0 0.5em 1.5em -0.5em hsla(249, 62%, 51%, 0.745);
}

    
    </style>
</head>
<body>
<%
int Id=(int)session.getAttribute("id");
String Name = (String) session.getAttribute("fname");
String lname = (String) session.getAttribute("lname");
String Email1=(String) session.getAttribute("Email1");

 
Class.forName("com.mysql.cj.jdbc.Driver");
Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/imsproject","root","root");
PreparedStatement ps =  conn.prepareStatement("select * from fee where s_id=?");
ps.setInt(1, Id);
ResultSet rs = ps.executeQuery();
if(rs.next())
{
	int r_id=rs.getInt("Receipt_id");
	String Course=rs.getString("course_name");
	int amount=rs.getInt("paid_amount");
	String date=rs.getString("date");
	
	  HttpSession ses = request.getSession();
	  ses.setAttribute("r_id", r_id);
	  ses.setAttribute("amount", amount);



%>




    <div class="container mt-5">
        <div class="receipt border rounded shadow-lg p-5">
            <!-- Header with Gradient -->
            <div class="text-center receipt-header p-4 rounded">
                <h1 class="text-white mb-0">Payment Receipt</h1>
                <p class="lead text-white-50">Official Confirmation of Payment</p>
            </div>

            <!-- Receipt Information -->
            <div class="row mt-4">
                <div class="col-md-6">
                    <h5>Student Information</h5>
                    <p><strong>Name:</strong> <%= Name %><%= lname %></p>
                    <p><strong>Student ID:</strong><%= Id %></p>
                    <p><strong>Course:</strong><%= Course %> </p>
                </div>
                <div class="col-md-6 text-right">
                    <h5>Receipt Information</h5>
                    <p><strong>Receipt #:</strong><%= r_id%> </p>
                    <p><strong>Date:</strong><%=date %> </p>
                </div>
            </div>

            <!-- Total Amount Section -->
            <div class="total-amount-container text-center py-5 my-4 bg-light rounded shadow-sm">
                <h3 class="font-weight-bold text-uppercase">Total Amount Paid</h3>
                <h1 class="display-3 text-success font-weight-bold"><%=amount %></h1>
            </div>
             

            <!-- Payment Status -->
            <div class="text-center mt-4">
                <p class="badge badge-success p-2 px-4">Payment Status: Paid</p>
            </div>

            <!-- Footer and Contact Information -->
            <div class="text-center mt-4 text-muted">
                <p>Thank you for your payment. This receipt confirms your transaction. <br> For any queries, contact us at <strong>ApniKaksha@gmail.com</strong>.</p>
            </div>
            <div class="text-right">
                <p><strong>Signature:</strong><%= Name %><%= lname %></p>
            </div>
        </div>
    </div>
    
    <form action="downloadreceipt" metho="post">
    
<button class="button mb-5 mt-5 text-center">
  <svg
    stroke-linejoin="round"
    stroke-linecap="round"
    fill="none"
    stroke="currentColor"
    stroke-width="1.5"
    viewBox="0 0 24 24"
    height="40"
    width="40"
    class="button__icon"
    xmlns="http://www.w3.org/2000/svg"
  >
    <path fill="none" d="M0 0h24v24H0z" stroke="none"></path>
    <path d="M4 17v2a2 2 0 0 0 2 2h12a2 2 0 0 0 2 -2v-2"></path>
    <path d="M7 11l5 5l5 -5"></path>
    <path d="M12 4l0 12"></path>
  </svg>
  <span class="button__text">Download</span>
</button>
    
    </form>
   
<%
}
%>
    <!-- Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.5.3/dist/umd/popper.min.js"></script>
    <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
