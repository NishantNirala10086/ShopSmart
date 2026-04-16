package com.mynew.servlet;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import org.bson.Document;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;

import static com.mongodb.client.model.Filters.eq;

@WebServlet("/AuthServlet")
public class AuthServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("signup".equals(action)) {
            signup(request, response);
        } else if ("login".equals(action)) {
            login(request, response);
        }
    }

    private void signup(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirm = request.getParameter("confirm");

        if (!password.equals(confirm)) {
            out.println("<h3>Password and Confirm Password do not match</h3>");
            out.println("<a href='s.html'>Go Back</a>");
            return;
        }

        MongoDatabase db = MongoUtil.getDatabase();
        MongoCollection<Document> users = db.getCollection("users");

        Document existingUser = users.find(eq("email", email)).first();

        if (existingUser != null) {
            out.println("<h3>User already exists</h3>");
            out.println("<a href='l.html'>Login</a>");
            return;
        }

        Document user = new Document("name", name)
                .append("email", email)
                .append("password", password);

        users.insertOne(user);

        out.println("<h3>Signup Successful</h3>");
        out.println("<a href='l.html'>Go to Login</a>");
    }

    private void login(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        MongoDatabase db = MongoUtil.getDatabase();
        MongoCollection<Document> users = db.getCollection("users");

        Document user = users.find(eq("email", email)).first();

        if (user != null && password.equals(user.getString("password"))) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user.getString("name"));
            session.setAttribute("email", user.getString("email"));

            response.sendRedirect("session");
        } else {
            out.println("<h3>Invalid Email or Password</h3>");
            out.println("<a href='l.html'>Try Again</a>");
        }
    }
}