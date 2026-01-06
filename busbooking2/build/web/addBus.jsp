<%-- 
    Document   : addBus
    Created on : 2 Jan 2026, 3:39:30?pm
    Author     : ponku
--%>

<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    HttpSession session1 = request.getSession(false);
    if (session1 == null || session1.getAttribute("role") == null ||
        !session1.getAttribute("role").equals("ADMIN")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Bus</title>

<style>
body {
    font-family: Arial;
    background: #eef2f3;
}
.container {
    width: 400px;
    margin: 100px auto;
    background: white;
    padding: 20px;
    box-shadow: 0px 0px 10px gray;
}
input, button {
    width: 100%;
    padding: 10px;
    margin-top: 10px;
}
button {
    background: green;
    color: white;
    border: none;
    cursor: pointer;
}
</style>

</head>
<body>

<div class="container">
    <h2>Admin ? Add Bus</h2>

    <form action="AddBusServlet" method="post">
        <input type="text" name="busName" placeholder="Bus Name" required>
        <input type="text" name="source" placeholder="Source" required>
        <input type="text" name="destination" placeholder="Destination" required>
        <input type="number" name="fare" placeholder="Fare" required>

        <button type="submit">Add Bus</button>
    </form>

    <br>
    <a href="adminDashboard.jsp">Back</a>
</div>

</body>
</html>
