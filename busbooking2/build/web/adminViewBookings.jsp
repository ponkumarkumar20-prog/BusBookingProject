<%-- 
    Document   : adminViewBookings
    Created on : 4 Jan 2026, 5:05:44 pm
    Author     : ponku
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
       <%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
HttpSession session1 = request.getSession(false);
if (session1 == null || !"ADMIN".equals(session1.getAttribute("role"))) {
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin - View Bookings</title>
    <style>
        table {
            width: 70%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        th, td {
            border: 1px solid #333;
            padding: 8px;
            text-align: center;
        }
        th {
            background-color: #444;
            color: white;
        }
    </style>
</head>
<body>

<h2>All Booked Tickets</h2>

<table>
    <tr>
        <th>User Name</th>
        <th>Seat Numbers</th>
        <th>No. of Passengers</th>
    </tr>

<%
try {
    Connection con = DBConnection.getConnection();

    PreparedStatement ps = con.prepareStatement(
        "SELECT u.name, b.seat_numbers, b.passengers " +
        "FROM users u JOIN bookings b ON u.id = b.user_id"
    );

    ResultSet rs = ps.executeQuery();

    boolean hasData = false;

    while (rs.next()) {
        hasData = true;
%>
    <tr>
        <td><%= rs.getString("name") %></td>
        <td><%= rs.getString("seat_numbers") %></td>
        <td><%= rs.getInt("passengers") %></td>
    </tr>
<%
    }

    if (!hasData) {
%>
    <tr>
        <td colspan="3">No bookings found</td>
    </tr>
<%
    }

    con.close();
} catch (Exception e) {
    out.println("Error: " + e.getMessage());
}
%>

</table>

</body>
</html>

    </body>
</html>
