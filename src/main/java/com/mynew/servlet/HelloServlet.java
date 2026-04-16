package com.mynew.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/session")
public class HelloServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("l.html");
            return;
        }

        String user = (String) session.getAttribute("user");

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        out.println("<html>");
        out.println("<head>");
        out.println("<title>Dashboard</title>");
        out.println("<style>");
        out.println("body{font-family:Arial;background:linear-gradient(135deg,#667eea,#764ba2);color:white;text-align:center;padding-top:120px;}");
        out.println(".card{background:white;color:black;width:400px;margin:auto;padding:40px;border-radius:10px;box-shadow:0 10px 20px rgba(0,0,0,0.2);}");
        out.println("button{padding:10px 20px;border:none;background:#667eea;color:white;border-radius:5px;cursor:pointer;margin:8px;}");
        out.println("a{text-decoration:none;}");
        out.println("</style>");
        out.println("</head>");
        out.println("<body>");

        out.println("<div class='card'>");
        out.println("<h2>Welcome " + user + "</h2>");
        out.println("<p>You have successfully logged in.</p>");
        out.println("<br><a href='h.jsp'><button>Home</button></a>");
        out.println("<br><br><a href='LogoutServlet'><button>Logout</button></a>");
        out.println("</div>");

        out.println("</body>");
        out.println("</html>");
    }
}