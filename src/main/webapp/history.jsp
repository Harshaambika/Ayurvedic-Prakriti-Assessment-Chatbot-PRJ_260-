<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.ayurveda.model.Assessment, java.text.SimpleDateFormat" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    @SuppressWarnings("unchecked")
    List<Assessment> history = (List<Assessment>) session.getAttribute("assessmentHistory");
    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Assessment History</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #f4f7f6; padding: 20px; }
        .container { max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); }
        .navbar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; border-bottom: 2px solid #2d6a4f; padding-bottom: 10px; }
        .btn { text-decoration: none; background: #2d6a4f; color: white; padding: 8px 14px; border-radius: 5px; font-weight: bold; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: left; font-size: 14px; }
        th { background: #2d6a4f; color: white; }
        tr:nth-child(even) { background: #f9f9f9; }
    </style>
</head>
<body>

<div class="container">
    <div class="navbar">
        <h2>Assessment History for <%= username %></h2>
        <a href="dashboard.jsp" class="btn">&larr; Back to Dashboard</a>
    </div>

    <% if (history != null && !history.isEmpty()) { %>
        <table>
            <thead>
                <tr>
                    <th>Date & Time</th>
                    <th>Primary Dosha</th>
                    <th>Score Breakdown</th>
                </tr>
            </thead>
            <tbody>
                <% for (Assessment a : history) { %>
                    <tr>
                        <td><%= a.getDate() != null ? sdf.format(a.getDate()) : "N/A" %></td>
                        <td><strong><%= a.getPrimaryDosha() %></strong></td>
                        <td><%= a.getBreakdown() %></td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    <% } else { %>
        <p>No assessment history found for your account. Take the quiz to generate a record!</p>
    <% } %>
</div>

</body>
</html>