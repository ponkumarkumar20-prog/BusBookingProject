<%-- 
    Document   : index
    Created on : 2 Jan 2026, 3:16:26 pm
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
       <!DOCTYPE html>
<html>
<head>
    <title>Bus Ticket Booking</title>

    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #1d2671, #c33764);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .container {
            background: white;
            padding: 40px;
            width: 400px;
            text-align: center;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.3);
        }

        h1 {
            color: #1d2671;
            margin-bottom: 10px;
        }

        p {
            color: #555;
            margin-bottom: 30px;
        }

        .btn {
            display: block;
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            font-size: 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            text-decoration: none;
            color: white;
        }

        .login {
            background-color: #1d2671;
        }

        .login:hover {
            background-color: #141e5a;
        }

        .register {
            background-color: #c33764;
        }

        .register:hover {
            background-color: #a72d54;
        }

        footer {
            margin-top: 20px;
            font-size: 12px;
            color: #777;
        }
    </style>
</head>

<body>

<div class="container">
    <h1>🚌 Bus Ticket Booking</h1>
    <p>Book your bus tickets easily and safely</p>

    <a href="login.jsp" class="btn login">Login</a>
    <a href="register.jsp" class="btn register">Register</a>

    <footer>
        <p>© 2026 Bus Booking System</p>
    </footer>
</div>




    </body>
</html>
