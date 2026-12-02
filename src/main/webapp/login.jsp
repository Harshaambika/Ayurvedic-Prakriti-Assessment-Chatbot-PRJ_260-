<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Prakriti Assessment - Login & Register</title>
    <style>
        body { 
            font-family: 'Segoe UI', Arial, sans-serif; 
            background: #f4f7f6; 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            min-height: 100vh; 
            margin: 0; 
            padding: 20px;
        }
        
        .main-wrapper {
            display: flex;
            gap: 30px;
            max-width: 850px;
            width: 100%;
            justify-content: center;
        }

        .auth-card { 
            background: white; 
            padding: 35px; 
            border-radius: 12px; 
            box-shadow: 0 4px 15px rgba(0,0,0,0.08); 
            flex: 1; 
            max-width: 380px; 
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        h2 { color: #1b4332; margin-top: 0; margin-bottom: 5px; text-align: center; font-size: 22px; }
        p.sub { text-align: center; color: #666; font-size: 13px; margin-bottom: 22px; }

        .input-group { margin-bottom: 15px; }
        label { display: block; font-size: 13px; color: #333; margin-bottom: 5px; font-weight: bold; }
        input { 
            width: 100%; 
            padding: 10px 12px; 
            border: 1px solid #ccc; 
            border-radius: 6px; 
            box-sizing: border-box; 
            font-size: 14px; 
            transition: border-color 0.2s;
        }
        input:focus { border-color: #2d6a4f; outline: none; }

        .btn { 
            width: 100%; 
            background: #2d6a4f; 
            color: white; 
            border: none; 
            padding: 12px; 
            border-radius: 6px; 
            font-weight: bold; 
            font-size: 15px; 
            cursor: pointer; 
            transition: background 0.2s; 
            margin-top: 10px;
        }
        .btn:hover { background: #1b4332; }

        .error { color: #d90429; font-size: 13px; text-align: center; margin-bottom: 15px; background: #ffe5e5; padding: 8px; border-radius: 4px; }
        .success { color: #2d6a4f; font-size: 13px; text-align: center; margin-bottom: 15px; background: #e8f5e9; padding: 8px; border-radius: 4px; }
    </style>
</head>
<body>

<div class="main-wrapper">

    <!-- DIV 1: EXISTING USER LOGIN -->
    <div class="auth-card">
        <div>
            <h2>Existing User Login</h2>
            <p class="sub">Sign in with your username & password</p>

            <% if ("invalid".equals(request.getParameter("error"))) { %>
                <div class="error">Invalid username or password!</div>
            <% } else if ("login_empty".equals(request.getParameter("error"))) { %>
                <div class="error">Please fill in both fields.</div>
            <% } else if ("true".equals(request.getParameter("registered"))) { %>
                <div class="success">Account created! You can log in now.</div>
            <% } %>

            <form action="login" method="post">
                <div class="input-group">
                    <label for="login-username">Username</label>
                    <input type="text" id="login-username" name="username" placeholder="e.g. harshambika" required autocomplete="off">
                </div>
                <div class="input-group">
                    <label for="login-password">Password</label>
                    <input type="password" id="login-password" name="password" placeholder="Enter password" required>
                </div>
                <button type="submit" class="btn">Log In</button>
            </form>
        </div>
    </div>

    <!-- DIV 2: NEW USER REGISTRATION -->
    <div class="auth-card">
        <div>
            <h2>New User Registration</h2>
            <p class="sub">Create an account to save your assessments</p>

            <% if ("mismatch".equals(request.getParameter("regError"))) { %>
                <div class="error">Passwords do not match!</div>
            <% } else if ("exists".equals(request.getParameter("regError"))) { %>
                <div class="error">Username already taken!</div>
            <% } else if ("reg_empty".equals(request.getParameter("regError"))) { %>
                <div class="error">Please fill in all registration fields.</div>
            <% } %>

            <form action="register" method="post">
                <div class="input-group">
                    <label for="reg-fullname">Full Name</label>
                    <input type="text" id="reg-fullname" name="fullName" placeholder="e.g. Harshambika S" required>
                </div>
                <div class="input-group">
                    <label for="reg-username">Choose Username</label>
                    <input type="text" id="reg-username" name="username" placeholder="Choose a username" required autocomplete="off">
                </div>
                <div class="input-group">
                    <label for="reg-password">Password</label>
                    <input type="password" id="reg-password" name="password" placeholder="Create password" required>
                </div>
                <div class="input-group">
                    <label for="reg-confirmpassword">Confirm Password</label>
                    <input type="password" id="reg-confirmpassword" name="confirmPassword" placeholder="Confirm password" required>
                </div>
                <button type="submit" class="btn" style="background: #1b4332;">Register Account</button>
            </form>
        </div>
    </div>

</div>

</body>
</html>