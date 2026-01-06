<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
body {
    font-family: Arial;
    background: linear-gradient(to right, #4facfe, #00f2fe);
}
.login-box {
    width: 350px;
    margin: 120px auto;
    background: white;
    padding: 25px;
    box-shadow: 0px 0px 10px gray;
    border-radius: 5px;
}
.login-box h2 {
    text-align: center;
}
input, button {
    width: 100%;
    padding: 10px;
    margin-top: 12px;
}
button {
    background: #4facfe;
    color: white;
    border: none;
    cursor: pointer;
}
.error {
    color: red;
    text-align: center;
}
</style>
</head>

<body>

<div class="login-box">
    <h2>Bus Booking Login</h2>

    <form action="LoginServlet" method="post">
        <input type="email" name="email" placeholder="Email" required>
        <input type="password" name="password" placeholder="Password" required>

        <button type="submit">Login</button>
    </form>

    <br>
    <p style="text-align:center;">
        New user? <a href="register.jsp">Register</a>
    </p>
</div>

</body>
</html>
