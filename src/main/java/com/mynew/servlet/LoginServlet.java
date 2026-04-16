package com.mynew.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

 protected void doPost(HttpServletRequest request, HttpServletResponse response)
 throws ServletException, IOException {

  String email = request.getParameter("email");
  String password = request.getParameter("password");

  HttpSession session = request.getSession();
  session.setAttribute("userEmail", email);

  response.sendRedirect("dashboard.html");
 }
}