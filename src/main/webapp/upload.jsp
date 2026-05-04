<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Upload Material</title>

<style>
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #0f172a;
    color: white;
}

.container {
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.upload-box {
    width: 420px;
    background: #1e293b;
    padding: 35px;
    border-radius: 20px;
}

h2 {
    color: #22d3ee;
    text-align: center;
}

input, select {
    width: 100%;
    padding: 13px;
    margin: 12px 0;
    border: none;
    border-radius: 10px;
    background: #334155;
    color: white;
    box-sizing: border-box;
}

button {
    width: 100%;
    padding: 13px;
    background: #22d3ee;
    color: #020617;
    border: none;
    border-radius: 10px;
    font-weight: bold;
    cursor: pointer;
}

button:hover {
    background: #06b6d4;
}

.back {
    display: block;
    margin-top: 18px;
    text-align: center;
    color: #22d3ee;
    text-decoration: none;
}
</style>
</head>

<body>

<div class="container">
    <div class="upload-box">
        <h2>Upload Material</h2>

        <form action="UploadServlet" method="post" enctype="multipart/form-data">
            <input type="text" name="title" placeholder="Enter Material Title" required>

            <select name="type" required>
                <option value="">Select Material Type</option>
                <option value="pdf">PDF</option>
                <option value="video">Video</option>
            </select>

            <input type="file" name="file" required>

            <button type="submit">Upload Material</button>
        </form>

        <a class="back" href="dashboard.jsp">← Back to Dashboard</a>
    </div>
</div>

</body>
