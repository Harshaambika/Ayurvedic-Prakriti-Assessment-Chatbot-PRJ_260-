<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Prakriti Wellness</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #f4f7f6; display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 0; }
        .card { background: white; padding: 35px; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.1); width: 360px; }
        h2 { color: #1b4332; margin-bottom: 5px; text-align: center; }
        p.sub { text-align: center; color: #666; font-size: 13px; margin-bottom: 20px; }
        .input-group { margin-bottom: 15px; }
        label { display: block; font-size: 13px; color: #333; margin-bottom: 5px; font-weight: bold; }
        input { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 5px; box-sizing: border-box; font-size: 14px; }
        .btn { width: 100%; background: #2d6a4f; color: white; border: none; padding: 11px; border-radius: 5px; font-weight: bold; font-size: 15px; cursor: pointer; transition: background 0.2s; }
        .btn:hover { background: #1b4332; }
        .error { color: #d90429; font-size: 13px; text-align: center; margin-bottom: 15px; background: #ffe5e5; padding: 8px; border-radius: 4px; }
        .success { color: #2d6a4f; font-size: 13px; text-align: center; margin-bottom: 15px; background: #e8f5e9; padding: 8px; border-radius: 4px; }
        .link { text-align: center; font-size: 13px; margin-top: 15px; }
        .link a { color: #2d6a4f; text-decoration: none; font-weight: bold; }
    </style>
</head>
<body>

<div class="card">
    <h2>User Login</h2>
    <p class="sub">Sign in with your username and password</p>

    <% if ("true".equals(request.getParameter("registered"))) { %>
        <div class="success">Registration successful! Please log in.</div>
    <% } else if ("invalid".equals(request.getParameter("error"))) { %>
        <div class="error">Invalid username or password!</div>
    <% } else if ("empty".equals(request.getParameter("error"))) { %>
        <div class="error">Please provide both username and password.</div>
    <% } %>

    <form action="login" method="post">
        <div class="input-group">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" required autocomplete="off" placeholder="Enter username">
        </div>
        <div class="input-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required placeholder="Enter password">
        </div>
        <button type="submit" class="btn">Log In</button>
    </form>

    <div class="link">Don't have an account? <a href="register.jsp">Register Here</a></div>
</div>

</body>
</html>