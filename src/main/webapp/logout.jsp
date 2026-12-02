<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Destroy the current active session completely
    if (session != null) {
        session.invalidate();
    }
    // Redirect back to the login page for new users
    response.sendRedirect("login.jsp");
%>