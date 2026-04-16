<%@ page import="javax.servlet.http.*" %>
<%@ page import="com.mongodb.client.*" %>
<%@ page import="org.bson.Document" %>
<%@ page import="static com.mongodb.client.model.Filters.eq" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<%@ page import="com.mynew.servlet.MongoUtil" %>

<%
    if(session == null || session.getAttribute("user") == null){
        response.sendRedirect("l.html");
        return;
    }

    String email = (String) session.getAttribute("email");
    String userName = (String) session.getAttribute("user");

    MongoDatabase db = MongoUtil.getDatabase();
    MongoCollection<Document> clicks = db.getCollection("clicks");
    FindIterable<Document> userClicks = clicks.find(eq("userEmail", email));

    List<Document> clickList = new ArrayList<Document>();
    for(Document doc : userClicks){
        clickList.add(doc);
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Click History</title>
<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial,sans-serif;
}
body{
    background:linear-gradient(135deg,#eef2ff,#f8fbff);
    min-height:100vh;
}
header{
    background:linear-gradient(120deg,#4facfe,#6a11cb);
    color:white;
    padding:25px 20px;
    text-align:center;
    box-shadow:0 4px 15px rgba(0,0,0,0.15);
}
header h1{
    font-size:34px;
    margin-bottom:8px;
}
header p{
    font-size:16px;
}
nav{
    display:flex;
    justify-content:center;
    gap:18px;
    flex-wrap:wrap;
    padding:16px;
    background:white;
    position:sticky;
    top:0;
    z-index:999;
    box-shadow:0 3px 10px rgba(0,0,0,0.08);
}
nav a{
    text-decoration:none;
    color:#333;
    font-weight:bold;
    padding:10px 18px;
    border-radius:30px;
    transition:0.3s;
    background:#f3f6ff;
}
nav a:hover{
    background:linear-gradient(120deg,#4facfe,#6a11cb);
    color:white;
}
.container{
    width:95%;
    max-width:1200px;
    margin:30px auto;
}
.top-card{
    background:white;
    padding:25px;
    border-radius:18px;
    box-shadow:0 8px 22px rgba(0,0,0,0.12);
    margin-bottom:25px;
    text-align:center;
}
.top-card h2{
    font-size:28px;
    color:#222;
    margin-bottom:10px;
}
.top-card p{
    color:#666;
    font-size:15px;
}
.summary{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(220px,1fr));
    gap:20px;
    margin-bottom:25px;
}
.summary-box{
    background:white;
    padding:22px;
    border-radius:18px;
    box-shadow:0 8px 22px rgba(0,0,0,0.12);
    text-align:center;
}
.summary-box h3{
    color:#6a11cb;
    font-size:30px;
    margin-bottom:6px;
}
.summary-box p{
    color:#666;
    font-size:14px;
}
.table-card{
    background:white;
    border-radius:18px;
    box-shadow:0 8px 22px rgba(0,0,0,0.12);
    overflow:hidden;
}
.table-wrap{
    overflow-x:auto;
}
table{
    width:100%;
    border-collapse:collapse;
}
th{
    background:linear-gradient(120deg,#4facfe,#6a11cb);
    color:white;
    padding:16px;
    font-size:15px;
    text-align:center;
}
td{
    padding:14px;
    border-bottom:1px solid #eee;
    text-align:center;
    color:#333;
    font-size:14px;
}
tr:hover{
    background:#f8fbff;
}
.open-btn{
    display:inline-block;
    padding:9px 16px;
    border-radius:25px;
    background:linear-gradient(120deg,#4facfe,#6a11cb);
    color:white;
    text-decoration:none;
    font-weight:bold;
    transition:0.3s;
}
.open-btn:hover{
    opacity:0.9;
    transform:scale(1.05);
}
.empty-box{
    background:white;
    padding:40px;
    border-radius:18px;
    box-shadow:0 8px 22px rgba(0,0,0,0.12);
    text-align:center;
    color:#555;
}
footer{
    margin-top:40px;
    background:#111827;
    color:white;
    text-align:center;
    padding:25px 15px;
}
@media(max-width:600px){
    header h1{
        font-size:27px;
    }
    .top-card h2{
        font-size:22px;
    }
}
</style>
</head>
<body>

<header>
    <h1>My Click History</h1>
    <p>Welcome <%= userName %> | Your saved category visits</p>
</header>

<nav>
    <a href="h.jsp">Home</a>
    <a href="viewClicks.jsp">My Clicks</a>
    <a href="LogoutServlet">Logout</a>
</nav>

<div class="container">

    <div class="top-card">
        <h2>Shopping Activity Dashboard</h2>
        <p>Here you can see all the categories you opened and saved in MongoDB.</p>
    </div>

    <div class="summary">
        <div class="summary-box">
            <h3><%= clickList.size() %></h3>
            <p>Total Clicks</p>
        </div>
        <div class="summary-box">
            <h3><%= userName %></h3>
            <p>Logged In User</p>
        </div>
        <div class="summary-box">
            <h3><%= email %></h3>
            <p>Email Address</p>
        </div>
    </div>

    <%
        if(clickList.size() == 0){
    %>
        <div class="empty-box">
            <h2>No clicks found</h2>
            <p>You have not opened any category yet.</p>
            <br>
            <a class="open-btn" href="h.jsp">Go to Home</a>
        </div>
    <%
        } else {
    %>
        <div class="table-card">
            <div class="table-wrap">
                <table>
                    <tr>
                        <th>#</th>
                        <th>User Name</th>
                        <th>Email</th>
                        <th>Category</th>
                        <th>Link</th>
                        <th>Clicked At</th>
                    </tr>

                    <%
                        for(int i = 0; i < clickList.size(); i++){
                            Document doc = clickList.get(i);
                    %>
                    <tr>
                        <td><%= i + 1 %></td>
                        <td><%= doc.getString("userName") %></td>
                        <td><%= doc.getString("userEmail") %></td>
                        <td><%= doc.getString("categoryName") %></td>
                        <td>
                            <a class="open-btn" href="<%= doc.getString("categoryLink") %>" target="_blank">Open</a>
                        </td>
                        <td><%= doc.getString("clickedAt") %></td>
                    </tr>
                    <%
                        }
                    %>
                </table>
            </div>
        </div>
    <%
        }
    %>

</div>

<footer>
    <p>&copy; 2026 Shop Smart | Click History Page</p>
</footer>

</body>
</html>