<%@ page import="util.DBConnection" %>
<%@ page import="java.sql.*" %>

<%
    if (session.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = (int) session.getAttribute("userId");
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Bookings </title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #ff9a9e, #fad0c4);
            min-height: 100vh;
            margin: 0;
            padding: 30px;
        }

        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }

        table {
            width: 95%;
            margin: auto;
            border-collapse: collapse;
            background: #ffffff;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        }

        th {
            background: #ff6f61;
            color: white;
            padding: 12px;
            font-size: 15px;
        }

        td {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        tr:hover {
            background-color: #f9f9f9;
        }

        .back {
            display: block;
            width: 120px;
            margin: 25px auto;
            text-align: center;
            text-decoration: none;
            padding: 10px;
            background: #6c5ce7;
            color: white;
            border-radius: 6px;
            transition: 0.3s;
        }

        .back:hover {
            background: #4834d4;
        }
    </style>
</head>

<body>

<h2>My Booked Tickets</h2>

<table>
<tr>
    <th>Bus ID</th>
    <th>Source</th>
    <th>Destination</th>
    <th>Fare</th>
    <th>Passengers</th>
    <th>Seat Numbers</th>
    <th>Date</th>
</tr>

<%
    Connection con = DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement(
        "SELECT b.bus_id, b.source, b.destination, b.fare, " +
        "bk.passengers, bk.seat_numbers, bk.booking_date " +
        "FROM bookings bk JOIN buses b ON bk.bus_id = b.bus_id " +
        "WHERE bk.user_id = ?"
    );

    ps.setInt(1, userId);
    ResultSet rs = ps.executeQuery();

    boolean hasData = false;

    while (rs.next()) {
        hasData = true;
%>
<tr>
    <td><%= rs.getInt("bus_id") %></td>
    <td><%= rs.getString("source") %></td>
    <td><%= rs.getString("destination") %></td>
    <td><%= rs.getInt("fare") %></td>
    <td><%= rs.getInt("passengers") %></td>
    <td><%= rs.getString("seat_numbers") %></td>
    <td><%= rs.getTimestamp("booking_date") %></td>
</tr>
<%
    }

    if (!hasData) {
%>
<tr>
    <td colspan="7">No bookings found</td>
</tr>
<%
    }

    con.close();
%>

</table>

<a href="userDashboard.jsp" class="back">Back</a>

</body>
</html>

