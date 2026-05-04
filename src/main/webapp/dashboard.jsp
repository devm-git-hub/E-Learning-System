<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String username = (String) session.getAttribute("username");

    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int totalMaterials = 0;
    int totalPDF = 0;
    int totalVideos = 0;
    int totalStudents = 0;   // ✅ correct variable

    try {
        Connection con = com.elearning.DBConnection.getConnection();
        Statement st = con.createStatement();

        ResultSet rs1 = st.executeQuery("SELECT COUNT(*) FROM materials");
        if (rs1.next()) totalMaterials = rs1.getInt(1);

        ResultSet rs2 = st.executeQuery("SELECT COUNT(*) FROM materials WHERE LOWER(type)='pdf'");
        if (rs2.next()) totalPDF = rs2.getInt(1);

        ResultSet rs3 = st.executeQuery("SELECT COUNT(*) FROM materials WHERE LOWER(type)='video'");
        if (rs3.next()) totalVideos = rs3.getInt(1);

        // ✅ FIXED QUERY
        ResultSet rs4 = st.executeQuery("SELECT COUNT(*) FROM users");
        if (rs4.next()) totalStudents = rs4.getInt(1);

        con.close();

    } catch(Exception e) {
        out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>E-Learning Dashboard</title>

<style>
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #0f172a;
    color: white;
}

.hover-area {
    position: fixed;
    top: 0;
    left: 0;
    width: 25px;
    height: 100vh;
    z-index: 999;
}

.sidebar {
    position: fixed;
    top: 0;
    left: -280px;
    width: 240px;
    height: 100vh;
    background: #020617;
    padding: 25px 20px;
    transition: left 0.3s ease;
    z-index: 1000;
}

.hover-area:hover + .sidebar,
.sidebar:hover {
    left: 0;
}

.logo {
    color: #22d3ee;
    font-size: 24px;
    font-weight: bold;
    margin-bottom: 40px;
}

.menu a {
    display: block;
    color: #cbd5e1;
    text-decoration: none;
    padding: 13px 15px;
    border-radius: 12px;
    margin-bottom: 12px;
}

.menu a:hover,
.menu .active {
    background: #22d3ee;
    color: #020617;
}

.main {
    margin-left: 30px;
    padding: 30px;
    transition: margin-left 0.3s ease;
}

.hover-area:hover ~ .main,
.sidebar:hover ~ .main {
    margin-left: 300px;
}

.topbar {
    background: #1e293b;
    padding: 20px 25px;
    border-radius: 18px;
    display: flex;
    justify-content: space-between;
}

.logout {
    background: #22d3ee;
    color: #020617;
    padding: 10px 18px;
    border-radius: 10px;
    text-decoration: none;
    font-weight: bold;
}

.welcome {
    margin-top: 30px;
    padding: 35px;
    border-radius: 22px;
    background: #1e293b;
}

.welcome h1 {
    color: #22d3ee;
}

.stats {
    margin-top: 30px;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
    gap: 20px;
}

.stat-box {
    background: #1e293b;
    padding: 22px;
    border-radius: 18px;
}

.stat-box h2 {
    color: #22d3ee;
    font-size: 32px;
}

.cards {
    margin-top: 30px;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
    gap: 22px;
}

.card {
    background: #1e293b;
    border-radius: 20px;
    padding: 25px;
}

.card a {
    color: #22d3ee;
    text-decoration: none;
    font-weight: bold;
}

table {
    width: 100%;
    border-collapse: collapse;
    color: white;
}

th, td {
    padding: 12px;
    text-align: center;
}

th {
    background: #334155;
    color: #22d3ee;
}

tr {
    border-bottom: 1px solid #334155;
}

@media(max-width: 768px) {
    .main {
        margin-left: 20px;
        padding: 20px;
    }

    .hover-area:hover ~ .main,
    .sidebar:hover ~ .main {
        margin-left: 20px;
    }

    .sidebar {
        width: 220px;
    }

    .topbar {
        flex-direction: column;
        gap: 10px;
    }
    
 /* ensure page stretches nicely */
html, body {
    height: 100%;
}

.main {
    margin-left: 30px;
    padding: 30px;
    min-height: calc(100vh - 120px); /* keeps footer balanced */
    display: flex;
    flex-direction: column;
}

/* push footer to bottom */
.content {
    flex: 1;
}

/* footer */
.footer {
    margin-top: 60px;
    padding: 25px 0;
    text-align: center;
    border-top: 1px solid #1e293b;
    color: #94a3b8;
    font-size: 14px;
}

.footer strong {
    color: #22d3ee;
}

.footer .line {
    margin-top: 6px;
    font-size: 13px;
    color: #64748b;
}
}
</style>
</head>

<body>

<div class="hover-area"></div>

<div class="sidebar">
    <div class="logo">E-Learning</div>

    <div class="menu">
        <a href="dashboard.jsp" class="active">🏠 E-Learn</a>
        <a href="materials.jsp">📚 Learning Materials</a>
        <a href="upload.jsp">⬆️ Upload Material</a>
        <a href="#">👨‍🎓 Students</a>
        <a href="#">⚙️ Settings</a>
    </div>
</div>

<div class="main">

    <div class="topbar">
        <h2>E-Learn</h2>
        <a href="logout" class="logout">Logout</a>
    </div>

    <div class="welcome">
        <h1>Welcome, <%= username %> 👋</h1>
        <p>Manage and access your learning materials from one place.</p>
    </div>

    <div class="stats">
        <div class="stat-box">
            <h2><%= totalStudents %></h2>
<p>Total User</p>
            
        </div>

        <div class="stat-box">
            <h2><%= totalMaterials %></h2>
            <p>Materials Uploaded</p>
        </div>

        <div class="stat-box">
            <h2><%= totalVideos %></h2>
            <p>Videos Uploaded</p>
        </div>

        <div class="stat-box">
            <h2><%= totalPDF %></h2>
            <p>PDFs Uploaded</p>
        </div>
    </div>

    <div class="cards">
        <div class="card">
            <h3>📚 View Materials</h3>
            <p>Access notes, PDFs, videos, and learning resources anytime.</p>
            <a href="materials.jsp">Open Materials →</a>
        </div>

        <div class="card">
            <h3>⬆️ Upload Materials</h3>
            <p>Upload notes, PDFs, videos, and study content.</p>
            <a href="upload.jsp">Upload Material →</a>
        </div>

        <div class="card">
            <h3>👨‍🎓 Students</h3>
            <p>View registered students.</p>
            <a href="#">View Students →</a>
        </div>

        <div class="card">
            <h3>⚙️ Settings</h3>
            <p>Update profile and account settings.</p>
            <a href="#">Manage Settings →</a>
        </div>
    </div>

    <div class="card" style="margin-top:30px;">
        <h3>📚 Recent Uploaded Materials</h3>

        <table>
            <tr>
                <th>Title</th>
                <th>Type</th>
                <th>Date</th>
                <th>View</th>
            </tr>

            <%
                Connection con2 = null;
                PreparedStatement ps2 = null;
                ResultSet rsRecent = null;

                try {
                    con2 = com.elearning.DBConnection.getConnection();

                    ps2 = con2.prepareStatement(
                        "SELECT title, type, file_path, uploaded_at FROM materials ORDER BY uploaded_at DESC LIMIT 5"
                    );

                    rsRecent = ps2.executeQuery();

                    while(rsRecent.next()) {
            %>

            <tr>
                <td><%= rsRecent.getString("title") %></td>
                <td><%= rsRecent.getString("type") %></td>
                <td><%= rsRecent.getString("uploaded_at") %></td>
                <td>
                    <a href="<%= rsRecent.getString("file_path") %>" target="_blank">Open</a>
                </td>
            </tr>

            <%
                    }
                } catch(Exception e) {
                    out.println("<tr><td colspan='4' style='color:red;'>Error: " + e.getMessage() + "</td></tr>");
                } finally {
                    try {
                        if(rsRecent != null) rsRecent.close();
                        if(ps2 != null) ps2.close();
                        if(con2 != null) con2.close();
                    } catch(Exception ex) {
                        ex.printStackTrace();
                    }
                }
            %>
        </table>
    </div>
    
  <div class="main">

    <div class="content">
        <!-- ALL your existing dashboard content -->
        <!-- topbar, welcome, stats, cards, recent materials -->
    </div>

    <!-- Footer -->
    <div class="footer">
        <div>
            © 2026 <strong>E-Learning System</strong>
        </div>
        <div class="line">
            Built by Dev Mandal • All rights reserved
        </div>
    </div>

</div>

</div>

</body>
</html>