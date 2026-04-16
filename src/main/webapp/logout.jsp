<%@ page import="javax.servlet.http.*" %>
<%
    if(session != null){
        session.invalidate(); // destroy session
    }
    response.sendRedirect("l.html"); // redirect to login
%>