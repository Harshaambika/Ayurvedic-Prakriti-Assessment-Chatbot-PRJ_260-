<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String username = (String) session.getAttribute("username");
    String primaryDosha = (String) session.getAttribute("primaryDosha");
    String dietPlan = (String) session.getAttribute("userDietPlan");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Personalized Diet Plan - Ayurvedic Wellness</title>
    <style>
        :root {
            --primary: #1b4332;
            --secondary: #2d6a4f;
            --accent: #52b788;
            --light-bg: #e8f5e9;
            --text-dark: #212529;
            --border-color: #d8f3dc;
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            background: #f4f7f6;
            color: var(--text-dark);
            padding: 24px 20px;
            display: flex;
            justify-content: center;
        }

        .container {
            max-width: 820px;
            width: 100%;
        }

        .navbar {
            background: var(--primary);
            color: white;
            padding: 14px 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-radius: 10px;
            margin-bottom: 24px;
            box-shadow: 0 4px 12px rgba(27, 67, 50, 0.15);
        }

        .navbar-brand { font-size: 18px; font-weight: 700; }
        .nav-links a {
            color: white;
            text-decoration: none;
            background: rgba(255, 255, 255, 0.15);
            padding: 8px 14px;
            border-radius: 6px;
            font-weight: 600;
            font-size: 13.5px;
            margin-left: 8px;
            transition: 0.2s;
        }
        .nav-links a:hover { background: var(--accent); color: #081c15; }

        .card {
            background: white;
            padding: 34px 38px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.06);
            border: 1px solid var(--border-color);
        }

        .header-section {
            border-bottom: 2px solid var(--border-color);
            padding-bottom: 18px;
            margin-bottom: 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
        }

        h2 { color: var(--primary); font-size: 22px; }

        .dosha-tag {
            background: var(--light-bg);
            color: var(--secondary);
            font-weight: 700;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 13px;
            border: 1px solid #b7e4c7;
        }

        .diet-box {
            background: #fafcfb;
            padding: 24px;
            border-left: 5px solid var(--secondary);
            border-radius: 8px;
            white-space: pre-wrap;
            font-size: 15px;
            line-height: 1.7;
            color: #333;
            border: 1px solid #e1eee6;
            margin-bottom: 25px;
        }

        .action-links {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-top: 20px;
        }

        .btn-link {
            color: var(--secondary);
            text-decoration: none;
            font-weight: 700;
            font-size: 14.5px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .btn-link:hover { color: var(--primary); text-decoration: underline; }

        .btn-action {
            background: var(--secondary);
            color: white;
            text-decoration: none;
            padding: 10px 18px;
            border-radius: 6px;
            font-weight: 600;
            font-size: 13.5px;
            transition: 0.2s;
        }
        .btn-action:hover { background: var(--primary); }
    </style>
</head>
<body>

<div class="container">

    <div class="navbar">
        <div class="navbar-brand">🌿 Prakriti Wellness Portal</div>
        <div class="nav-links">
            <a href="dashboard.jsp">Dashboard Home</a>
            <a href="quiz.jsp">Retake Quiz</a>
            <a href="history.jsp">History</a>
            <a href="logout.jsp" style="background: #e63946;">Logout</a>
        </div>
    </div>

    <div class="card">
        <div class="header-section">
            <div>
                <h2>Personalized Ayurvedic Diet Plan</h2>
                <div style="font-size: 14px; color: #666; margin-top: 4px;">Tailored for <%= username %>'s constitutional balance</div>
            </div>
            <% if (primaryDosha != null) { %>
                <div class="dosha-tag">Target: <%= primaryDosha %> Harmony</div>
            <% } %>
        </div>

        <% if (dietPlan != null && !dietPlan.trim().isEmpty()) { %>
            <div class="diet-box"><%= dietPlan %></div>
        <% } else { %>
            <div style="text-align: center; padding: 30px 15px;">
                <p style="color: #666; margin-bottom: 20px; font-size: 15px;">No personalized diet plan found in your current session. Please complete the assessment first.</p>
                <a href="quiz.jsp" class="btn-action">Take 15-Question Quiz Now ➔</a>
            </div>
        <% } %>

        <div class="action-links">
            <a href="dashboard.jsp" class="btn-link">&larr; Return to Dashboard</a>
            <a href="history.jsp" class="btn-link">View Assessment History &rarr;</a>
        </div>
    </div>

</div>

</body>
</html>