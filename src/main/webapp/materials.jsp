<%@ page import="java.sql.*" %>

<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Materials</title>

<style>
body {
    margin: 0;
    font-family: Arial;
    background: #0f172a;
    color: white;
}

.main {
    max-width: 1000px;
    margin: auto;
    padding: 40px 20px;
}

h2 {
    text-align: center;
    color: #22d3ee;
    margin-bottom: 25px;
}

.table-box {
    background: #1e293b;
    padding: 20px;
    border-radius: 15px;
}

table {
    width: 100%;
    border-collapse: collapse;
    text-align: center;
}

th {
    background: #334155;
    padding: 14px;
    color: #22d3ee;
}

td {
    padding: 14px;
    border-bottom: 1px solid #334155;
}

tr:hover {
    background: #273449;
}

.open-btn {
    color: #020617;
    background: #22d3ee;
    padding: 6px 12px;
    border-radius: 6px;
    text-decoration: none;
    font-weight: bold;
}

.back {
    display: block;
    text-align: center;
    margin-top: 25px;
    color: #22d3ee;
    text-decoration: none;
}
</style>
</head>

<body>

<div class="main">
    <h2> All Materials</h2>

    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Type</th>
            <th>Date</th>
            <th>Open</th>
        </tr>

        <%
        try {
            Connection con = com.elearning.DBConnection.getConnection();

            String sql = "SELECT * FROM materials ORDER BY uploaded_at DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while(rs.next()) {
        %>

        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("type") %></td>
            <td><%= rs.getString("uploaded_at") %></td>
            <td>
                <a href="<%= rs.getString("file_path") %>" target="_blank">Open</a>
            </td>
        </tr>

        <%
            }

            con.close();
        } catch(Exception e) {
            out.println("<tr><td colspan='5'>Error: " + e.getMessage() + "</td></tr>");
        }
        %>

    </table>

    <br>
    <a href="dashboard.jsp">Back to Dashboard</a>

</div>

</body>
</html>