package com.mynew.servlet;

import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.net.URLDecoder;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.bson.Document;

import com.mongodb.client.MongoCollection;
import com.mongodb.client.MongoDatabase;

@WebServlet("/CategoryServlet")
public class CategoryServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("l.html");
            return;
        }

        String user = (String) session.getAttribute("user");
        String email = (String) session.getAttribute("email");

        String categoryName = request.getParameter("name");
        String categoryLink = request.getParameter("link");

        if (categoryName != null) {
            categoryName = URLDecoder.decode(categoryName, "UTF-8");
        }

        if (categoryLink != null) {
            categoryLink = URLDecoder.decode(categoryLink, "UTF-8");
        }

        MongoDatabase db = MongoUtil.getDatabase();
        MongoCollection<Document> clicks = db.getCollection("clicks");

        String time = LocalDateTime.now()
                .format(DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss"));

        Document doc = new Document("userName", user)
                .append("userEmail", email)
                .append("categoryName", categoryName)
                .append("categoryLink", categoryLink)
                .append("clickedAt", time);

        clicks.insertOne(doc);

        response.sendRedirect(categoryLink);
    }
}