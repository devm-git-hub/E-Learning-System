<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>E-Learning Login</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Poppins', sans-serif;
}

body {
    height: 100vh;
    background: #0f172a;
    display: flex;
    justify-content: center;
    align-items: center;
}

.container {
    width: 100%;
    max-width: 400px;
    background: #1e293b;
    padding: 35px;
    border-radius: 18px;
    box-shadow: 0 20px 45px rgba(0,0,0,0.45);
    animation: fadeIn 0.7s ease;
}

h2 {
    text-align: center;
    color: #f8fafc;
    margin-bottom: 25px;
}

.error {
    background: #7f1d1d;
    color: #fecaca;
    padding: 10px;
    border-radius: 8px;
    text-align: center;
    margin-bottom: 15px;
    font-size: 14px;
}

.input-box {
    position: relative;
    margin-bottom: 20px;
}

.input-box input {
    width: 100%;
    padding: 14px 14px 14px 40px;
    border-radius: 10px;
    border: 1px solid #334155;
    outline: none;
    font-size: 15px;
    background: #0f172a;
    color: #f8fafc;
    transition: 0.3s;
}

.input-box input::placeholder {
    color: #94a3b8;
}

.input-box input:focus {
    border-color: #22d3ee;
    box-shadow: 0 0 0 3px rgba(34,211,238,0.25);
}

.input-box span {
    position: absolute;
    left: 12px;
    top: 50%;
    transform: translateY(-50%);
    color: #22d3ee;
}

.links {
    display: flex;
    justify-content: space-between;
    font-size: 13px;
    margin-bottom: 20px;
}

.links a {
    color: #22d3ee;
    text-decoration: none;
}

.links a:hover {
    text-decoration: underline;
}

button {
    width: 100%;
    padding: 14px;
    border: none;
    border-radius: 10px;
    background: #22d3ee;
    color: #0f172a;
    font-size: 16px;
    font-weight: 700;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #06b6d4;
    transform: translateY(-2px);
    box-shadow: 0 10px 25px rgba(34,211,238,0.35);
}

.bottom {
    text-align: center;
    margin-top: 20px;
    font-size: 13px;
    color: #cbd5e1;
}

.bottom a {
    color: #22d3ee;
    font-weight: 600;
    text-decoration: none;
}

@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(18px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}
</style>
</head>

<body>

<div class="container">
    <h2>E-Learning Portal</h2>

    <%
        String error = request.getParameter("error");

        if ("invalid".equals(error)) {
    %>
        <div class="error">Invalid username or password</div>
    <%
        } else if ("server".equals(error)) {
    %>
        <div class="error">Server error. Please try again.</div>
    <%
        }
    %>

    <form action="login" method="post">

        <div class="input-box">
            <span></span>
            <input type="text" name="username" placeholder="Enter Username" required>
        </div>

        <div class="input-box">
            <span></span>
            <input type="password" name="password" placeholder="Enter Password" required>
        </div>

        <div class="links">
            <a href="#">Forgot Password?</a>
            <a href="register.jsp">Register</a>
        </div>

        <button type="submit">Login</button>
    </form>

    <div class="bottom">
        New user? <a href="register.jsp">Create Account</a>
    </div>
</div>

</body>
</html>