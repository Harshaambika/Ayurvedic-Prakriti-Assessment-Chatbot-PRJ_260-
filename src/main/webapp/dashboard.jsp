<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.ayurveda.model.AnswerContribution" %>
<%
    String username = (String) session.getAttribute("username");
    if (username == null || username.trim().isEmpty()) {
        response.sendRedirect("login.jsp");
        return;
    }

    String primaryDosha = (String) session.getAttribute("primaryDosha");
    String breakdown = (String) session.getAttribute("breakdown");
    String bodyQualities = (String) session.getAttribute("bodyQualities");
    String whyResult = (String) session.getAttribute("whyResult");
    String lifestyle = (String) session.getAttribute("lifestyle");
    
    Integer vataPct = (Integer) session.getAttribute("vataPct");
    Integer pittaPct = (Integer) session.getAttribute("pittaPct");
    Integer kaphaPct = (Integer) session.getAttribute("kaphaPct");
    if (vataPct == null) vataPct = 0;
    if (pittaPct == null) pittaPct = 0;
    if (kaphaPct == null) kaphaPct = 0;

    @SuppressWarnings("unchecked")
    List<AnswerContribution> contributions = (List<AnswerContribution>) session.getAttribute("contributions");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Prakriti Assessment Dashboard - Ayurvedic Wellness</title>
    <style>
        :root {
            --primary: #1b4332;
            --secondary: #2d6a4f;
            --accent: #52b788;
            --light-bg: #e8f5e9;
            --vata-color: #4a6fa5;
            --pitta-color: #d90429;
            --kapha-color: #2a9d8f;
            --text-dark: #212529;
            --text-muted: #6c757d;
        }

        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            background: #f4f7f6;
            color: var(--text-dark);
            padding: 20px;
        }

        /* Top Navigation Bar */
        .navbar {
            background: var(--primary);
            color: white;
            padding: 14px 28px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-radius: 10px;
            margin-bottom: 24px;
            box-shadow: 0 4px 12px rgba(27, 67, 50, 0.15);
        }

        .navbar-brand {
            font-size: 20px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            background: rgba(255, 255, 255, 0.15);
            padding: 8px 14px;
            border-radius: 6px;
            font-weight: 600;
            font-size: 13.5px;
            transition: all 0.2s ease;
        }

        .nav-links a:hover, .nav-links a.active {
            background: var(--accent);
            color: #081c15;
        }

        .nav-links a.logout-btn {
            background: #e63946;
        }
        .nav-links a.logout-btn:hover {
            background: #c1121f;
            color: white;
        }

        /* Container */
        .container {
            max-width: 960px;
            margin: 0 auto;
        }

        /* Welcome Card */
        .welcome-card {
            background: white;
            border-left: 6px solid var(--secondary);
            padding: 22px 26px;
            border-radius: 10px;
            margin-bottom: 24px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.04);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }

        .welcome-card h2 {
            font-size: 22px;
            color: var(--primary);
            margin-bottom: 4px;
        }

        .welcome-card p {
            color: var(--text-muted);
            font-size: 14.5px;
        }

        .btn-retake {
            background: var(--secondary);
            color: white;
            text-decoration: none;
            padding: 10px 18px;
            border-radius: 6px;
            font-weight: 600;
            font-size: 13.5px;
            transition: 0.2s;
        }
        .btn-retake:hover {
            background: var(--primary);
        }

        /* Result Overview Card */
        .result-card {
            background: white;
            padding: 28px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            margin-bottom: 24px;
        }

        .result-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid #eef2f0;
            padding-bottom: 16px;
            margin-bottom: 20px;
            flex-wrap: wrap;
            gap: 12px;
        }

        .result-header h3 {
            font-size: 19px;
            color: var(--primary);
        }

        .dosha-badge {
            display: inline-block;
            background: linear-gradient(135deg, #1b4332 0%, #2d6a4f 100%);
            color: white;
            font-size: 20px;
            padding: 8px 22px;
            border-radius: 25px;
            font-weight: 700;
            box-shadow: 0 4px 10px rgba(27, 67, 50, 0.25);
            letter-spacing: 0.5px;
        }

        /* Percentage Progress Bars */
        .ratio-section {
            background: #fafcfb;
            border: 1px solid #e1eee6;
            border-radius: 8px;
            padding: 18px 20px;
            margin-bottom: 25px;
        }

        .ratio-title {
            font-size: 14.5px;
            font-weight: 700;
            color: var(--secondary);
            margin-bottom: 12px;
            display: flex;
            justify-content: space-between;
        }

        .progress-group {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .progress-item {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 13.5px;
            font-weight: 600;
        }

        .progress-label {
            width: 70px;
        }

        .progress-bar-bg {
            flex-grow: 1;
            height: 14px;
            background: #e9ecef;
            border-radius: 10px;
            overflow: hidden;
        }

        .progress-bar-fill {
            height: 100%;
            border-radius: 10px;
            transition: width 0.6s ease;
        }

        .fill-vata { background: linear-gradient(90deg, #4a6fa5, #6c8fc7); }
        .fill-pitta { background: linear-gradient(90deg, #e63946, #f3722c); }
        .fill-kapha { background: linear-gradient(90deg, #2a9d8f, #48cae4); }

        .progress-val {
            width: 45px;
            text-align: right;
            color: #495057;
        }

        /* Content Sections */
        .section-box {
            background: #ffffff;
            border: 1px solid #e0e9e4;
            border-radius: 8px;
            padding: 20px;
            margin-bottom: 20px;
        }

        .section-box h4 {
            color: var(--primary);
            font-size: 16px;
            font-weight: 700;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .section-content {
            color: #333;
            font-size: 14.5px;
            line-height: 1.6;
            white-space: pre-wrap;
        }

        .quick-diet-callout {
            background: #eaf4ed;
            border: 1px solid #c2e2cc;
            padding: 16px 20px;
            border-radius: 8px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 20px;
            flex-wrap: wrap;
            gap: 10px;
        }

        .btn-diet {
            background: var(--secondary);
            color: white;
            text-decoration: none;
            padding: 10px 18px;
            border-radius: 6px;
            font-weight: 700;
            font-size: 14px;
            transition: 0.2s;
        }
        .btn-diet:hover {
            background: var(--primary);
        }

        /* Itemized Breakdown Table */
        .table-container {
            margin-top: 30px;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        .table-title {
            color: var(--primary);
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }

        th, td {
            padding: 12px 14px;
            text-align: left;
            border-bottom: 1px solid #e9ecef;
        }

        th {
            background-color: #2d6a4f;
            color: white;
            font-weight: 600;
        }

        tr:nth-child(even) { background-color: #f8fbf9; }
        tr:hover { background-color: #eef7f2; }

        .tag-dosha {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 14px;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
        }
        .tag-vata { background: #e0e9f5; color: #204070; }
        .tag-pitta { background: #fde8e8; color: #9b1c1c; }
        .tag-kapha { background: #def7ec; color: #03543f; }

        /* Empty State */
        .empty-card {
            text-align: center;
            padding: 50px 30px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }
        .empty-card h3 { font-size: 22px; color: var(--primary); margin-bottom: 10px; }
        .empty-card p { color: var(--text-muted); font-size: 15px; margin-bottom: 25px; }

        /* ================= Floating Ayurveda Assistant Chatbot ================= */
        .chat-widget-btn {
            position: fixed;
            bottom: 25px;
            right: 25px;
            background: linear-gradient(135deg, #1b4332 0%, #2d6a4f 100%);
            color: white;
            border: none;
            padding: 14px 20px;
            border-radius: 30px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            box-shadow: 0 6px 20px rgba(27, 67, 50, 0.35);
            display: flex;
            align-items: center;
            gap: 8px;
            z-index: 1000;
            transition: all 0.25s ease;
        }
        .chat-widget-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(27, 67, 50, 0.45);
        }

        .chat-window {
            position: fixed;
            bottom: 85px;
            right: 25px;
            width: 370px;
            max-width: calc(100vw - 40px);
            height: 520px;
            background: white;
            border-radius: 14px;
            box-shadow: 0 10px 35px rgba(0, 0, 0, 0.18);
            display: none;
            flex-direction: column;
            overflow: hidden;
            z-index: 1000;
            border: 1px solid #d8f3dc;
        }

        .chat-header {
            background: linear-gradient(135deg, #1b4332 0%, #2d6a4f 100%);
            color: white;
            padding: 14px 18px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .chat-header h4 { font-size: 15px; font-weight: 700; }
        .chat-header span { font-size: 11.5px; opacity: 0.85; }
        .chat-close-btn {
            background: transparent;
            border: none;
            color: white;
            font-size: 20px;
            cursor: pointer;
            line-height: 1;
        }

        .chat-body {
            flex-grow: 1;
            padding: 16px;
            overflow-y: auto;
            background: #fbfdfc;
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .chat-msg {
            max-width: 82%;
            padding: 10px 14px;
            border-radius: 10px;
            font-size: 13.5px;
            line-height: 1.45;
            word-wrap: break-word;
        }

        .chat-msg.bot {
            align-self: flex-start;
            background: #e8f5e9;
            color: #1b4332;
            border-bottom-left-radius: 2px;
            border: 1px solid #c8e6c9;
        }

        .chat-msg.user {
            align-self: flex-end;
            background: #2d6a4f;
            color: white;
            border-bottom-right-radius: 2px;
        }

        .quick-chips {
            display: flex;
            flex-wrap: wrap;
            gap: 6px;
            margin-top: 4px;
        }
        .chip {
            background: #ffffff;
            border: 1px solid #b7e4c7;
            color: #2d6a4f;
            font-size: 11.5px;
            padding: 4px 8px;
            border-radius: 12px;
            cursor: pointer;
            transition: 0.15s;
        }
        .chip:hover {
            background: #2d6a4f;
            color: white;
        }

        .chat-footer {
            padding: 12px;
            background: white;
            border-top: 1px solid #eee;
            display: flex;
            gap: 8px;
        }

        .chat-input {
            flex-grow: 1;
            padding: 10px 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 13.5px;
            outline: none;
        }
        .chat-input:focus { border-color: var(--secondary); }

        .chat-send-btn {
            background: var(--secondary);
            color: white;
            border: none;
            padding: 10px 14px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 700;
            font-size: 13.5px;
            transition: 0.2s;
        }
        .chat-send-btn:hover { background: var(--primary); }
    </style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <div class="navbar-brand">🌿 Prakriti Wellness Portal</div>
    <div class="nav-links">
        <a href="dashboard.jsp" class="active">Dashboard Home</a>
        <a href="quiz.jsp">Take / Retake Quiz</a>
        <a href="dietPlan.jsp">View Diet Plan</a>
        <a href="history.jsp">History</a>
        <a href="logout.jsp" class="logout-btn">Logout</a>
    </div>
</div>

<div class="container">

    <!-- Welcome Card -->
    <div class="welcome-card">
        <div>
            <h2>Welcome back, <%= username %>!</h2>
            <p>Your holistic constitution profile & personalized Ayurvedic recommendations.</p>
        </div>
        <a href="quiz.jsp" class="btn-retake">↻ Retake 15-Question Quiz</a>
    </div>

    <% if (primaryDosha != null) { %>

        <!-- Dominant Dosha & Ratios -->
        <div class="result-card">
            <div class="result-header">
                <div>
                    <h3>Dominant Prakriti Constitution</h3>
                    <div style="font-size: 13px; color: #666; margin-top: 4px;">Based on classical 3-domain diagnostic</div>
                </div>
                <div class="dosha-badge"><%= primaryDosha %></div>
            </div>

            <!-- Score Visualizer -->
            <div class="ratio-section">
                <div class="ratio-title">
                    <span>Constitutional Ratio Breakdown</span>
                    <span><%= breakdown %></span>
                </div>
                <div class="progress-group">
                    <div class="progress-item">
                        <span class="progress-label">Vata</span>
                        <div class="progress-bar-bg">
                            <div class="progress-bar-fill fill-vata" style="width: <%= vataPct %>%;"></div>
                        </div>
                        <span class="progress-val"><%= vataPct %>%</span>
                    </div>
                    <div class="progress-item">
                        <span class="progress-label">Pitta</span>
                        <div class="progress-bar-bg">
                            <div class="progress-bar-fill fill-pitta" style="width: <%= pittaPct %>%;"></div>
                        </div>
                        <span class="progress-val"><%= pittaPct %>%</span>
                    </div>
                    <div class="progress-item">
                        <span class="progress-label">Kapha</span>
                        <div class="progress-bar-bg">
                            <div class="progress-bar-fill fill-kapha" style="width: <%= kaphaPct %>%;"></div>
                        </div>
                        <span class="progress-val"><%= kaphaPct %>%</span>
                    </div>
                </div>
            </div>

            <!-- AI Qualities -->
            <div class="section-box">
                <h4>🌿 Body Constitution & Elemental Traits</h4>
                <div class="section-content"><%= bodyQualities %></div>
            </div>

            <!-- AI Analysis -->
            <div class="section-box">
                <h4>🔍 Why You Received This Result (AI Explanation)</h4>
                <div class="section-content"><%= whyResult %></div>
            </div>

            <!-- Lifestyle Tips -->
            <% if (lifestyle != null && !lifestyle.trim().isEmpty()) { %>
                <div class="section-box">
                    <h4>🧘 Treatment & Lifestyle Routine (Dinacharya)</h4>
                    <div class="section-content"><%= lifestyle %></div>
                </div>
            <% } %>

            <!-- Quick Diet Callout -->
            <div class="quick-diet-callout">
                <div>
                    <strong>Ready to balance your <%= primaryDosha %> dosha?</strong>
                    <div style="font-size: 13.5px; color: #495057; margin-top: 2px;">Explore your customized breakfast, lunch, and dinner meal plan.</div>
                </div>
                <a href="dietPlan.jsp" class="btn-diet">View Full Diet Plan ➔</a>
            </div>
        </div>

        <!-- Itemized Answer Breakdown Table -->
        <% if (contributions != null && !contributions.isEmpty()) { %>
            <div class="table-container">
                <div class="table-title">📊 Why This Result? (Itemized Answer Breakdown)</div>
                <table>
                    <thead>
                        <tr>
                            <th style="width: 32%;">Parameter / Question</th>
                            <th style="width: 48%;">Your Selected Answer</th>
                            <th style="width: 20%;">Contribution</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (AnswerContribution c : contributions) { 
                            String d = c.getDosha();
                            String tagClass = "tag-vata";
                            if ("Pitta".equalsIgnoreCase(d)) tagClass = "tag-pitta";
                            else if ("Kapha".equalsIgnoreCase(d)) tagClass = "tag-kapha";
                        %>
                            <tr>
                                <td><strong><%= c.getQuestionTitle() %></strong></td>
                                <td><%= c.getAnswerText() %></td>
                                <td><span class="tag-dosha <%= tagClass %>">+1 <%= d %></span></td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } %>

    <% } else { %>

        <!-- Empty State -->
        <div class="empty-card">
            <h3>No Prakriti Assessment Found</h3>
            <p>Take our comprehensive 15-question assessment to discover your lifelong Vata, Pitta, and Kapha constitution, with AI-driven explainability and personalized diet guidance.</p>
            <a href="quiz.jsp" class="btn-retake" style="font-size: 15px; padding: 12px 24px;">Start 15-Question Assessment Now ➔</a>
        </div>

    <% } %>

</div>

<!-- Floating Ayurveda Assistant Chatbot Button -->
<button class="chat-widget-btn" id="chatToggleBtn" onclick="toggleChat()">
    💬 Ayurveda Assistant
</button>

<!-- Floating Chatbot Window -->
<div class="chat-window" id="chatWindow">
    <div class="chat-header">
        <div>
            <h4>🌿 Charaka AI Assistant</h4>
            <span>Scoped to Ayurvedic Wellness</span>
        </div>
        <button class="chat-close-btn" onclick="toggleChat()">&times;</button>
    </div>

    <div class="chat-body" id="chatBody">
        <div class="chat-msg bot">
            Namaste <%= username %>! I am Charaka, your personal Ayurvedic assistant. Ask me about your <%= primaryDosha != null ? primaryDosha : "" %> constitution, tailored diet recipes, digestion, or herbal remedies.
            <div class="quick-chips">
                <span class="chip" onclick="askQuick('How do I balance my dominant dosha?')">Balance Dosha</span>
                <span class="chip" onclick="askQuick('What should I eat for breakfast?')">Breakfast Diet</span>
                <span class="chip" onclick="askQuick('Best herbal tea for digestion?')">Herbal Teas</span>
            </div>
        </div>
    </div>

    <div class="chat-footer">
        <input type="text" id="chatInput" class="chat-input" placeholder="Ask about doshas, diet, remedies..." onkeydown="if(event.key==='Enter') sendChat()">
        <button class="chat-send-btn" id="sendBtn" onclick="sendChat()">Send</button>
    </div>
</div>

<script>
    function toggleChat() {
        const win = document.getElementById('chatWindow');
        win.style.display = (win.style.display === 'flex') ? 'none' : 'flex';
        if (win.style.display === 'flex') {
            document.getElementById('chatInput').focus();
        }
    }

    function askQuick(text) {
        document.getElementById('chatInput').value = text;
        sendChat();
    }

    function sendChat() {
        const input = document.getElementById('chatInput');
        const msg = input.value.trim();
        if (!msg) return;

        const body = document.getElementById('chatBody');

        // Append user message
        const userDiv = document.createElement('div');
        userDiv.className = 'chat-msg user';
        userDiv.textContent = msg;
        body.appendChild(userDiv);
        input.value = '';

        // Add loading placeholder
        const botDiv = document.createElement('div');
        botDiv.className = 'chat-msg bot';
        botDiv.textContent = 'Consulting classical Ayurveda wisdom...';
        body.appendChild(botDiv);
        body.scrollTop = body.scrollHeight;

        // Fetch from ChatbotServlet
        fetch('chatbot', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded; charset=UTF-8' },
            body: 'message=' + encodeURIComponent(msg)
        })
        .then(res => res.text())
        .then(reply => {
            botDiv.textContent = reply;
            body.scrollTop = body.scrollHeight;
        })
        .catch(err => {
            botDiv.textContent = 'Apologies, I am temporarily unable to consult the archives. Please try again.';
            body.scrollTop = body.scrollHeight;
        });
    }
</script>

</body>
</html>