<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Prakriti Assessment Questionnaire - Ayurvedic Wellness</title>
    <style>
        :root {
            --primary: #1b4332;
            --secondary: #2d6a4f;
            --accent: #52b788;
            --light-bg: #e8f5e9;
            --card-bg: #ffffff;
            --text-dark: #2d3142;
            --text-muted: #5c677d;
            --border-color: #d8f3dc;
        }
        
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            background: #f0f7f4;
            color: var(--text-dark);
            padding: 24px 16px;
            display: flex;
            justify-content: center;
        }

        .container {
            background: var(--card-bg);
            max-width: 860px;
            width: 100%;
            padding: 36px 40px;
            border-radius: 14px;
            box-shadow: 0 10px 30px rgba(27, 67, 50, 0.08);
            border: 1px solid var(--border-color);
        }

        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            border-bottom: 2px solid var(--border-color);
            padding-bottom: 18px;
        }

        .brand-title {
            font-size: 24px;
            font-weight: 700;
            color: var(--primary);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .back-btn {
            text-decoration: none;
            color: var(--secondary);
            font-weight: 600;
            border: 1.5px solid var(--secondary);
            padding: 8px 16px;
            border-radius: 6px;
            transition: all 0.2s ease;
            font-size: 14px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }
        .back-btn:hover {
            background: var(--secondary);
            color: white;
            box-shadow: 0 3px 8px rgba(45, 106, 79, 0.2);
        }

        .hero-banner {
            background: linear-gradient(135deg, #1b4332 0%, #2d6a4f 100%);
            color: white;
            padding: 22px 26px;
            border-radius: 10px;
            margin-bottom: 30px;
        }
        .hero-banner h2 { font-size: 20px; margin-bottom: 6px; }
        .hero-banner p { font-size: 14px; opacity: 0.9; line-height: 1.5; }

        .domain-header {
            background: linear-gradient(to right, #2d6a4f, #40916c);
            color: white;
            padding: 12px 18px;
            font-size: 16px;
            font-weight: 700;
            border-radius: 8px;
            margin-top: 36px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
            letter-spacing: 0.3px;
        }

        .domain-badge {
            background: rgba(255, 255, 255, 0.25);
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
        }

        .question-card {
            background: #fafdfb;
            border: 1px solid #dcefe3;
            border-radius: 10px;
            padding: 20px 22px;
            margin-bottom: 22px;
            transition: box-shadow 0.2s;
        }
        .question-card:hover {
            box-shadow: 0 4px 14px rgba(45, 106, 79, 0.07);
        }

        .question-title {
            font-weight: 700;
            color: var(--primary);
            font-size: 15.5px;
            margin-bottom: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .question-num {
            background: var(--light-bg);
            color: var(--secondary);
            padding: 2px 8px;
            border-radius: 4px;
            font-size: 13px;
        }

        .option-group {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .option-label {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            background: white;
            border: 1.5px solid #e1ede5;
            padding: 12px 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.2s ease;
            font-size: 14px;
            line-height: 1.45;
            color: #333;
        }

        .option-label:hover {
            background: #f4faf6;
            border-color: var(--accent);
            transform: translateX(3px);
        }

        .option-label input[type="radio"] {
            margin-top: 3px;
            accent-color: var(--secondary);
            transform: scale(1.15);
        }

        .option-label input[type="radio"]:checked + span {
            color: var(--primary);
            font-weight: 600;
        }

        .submit-section {
            margin-top: 35px;
            padding-top: 20px;
            border-top: 2px dashed var(--border-color);
            text-align: center;
        }

        .submit-btn {
            width: 100%;
            background: linear-gradient(135deg, #2d6a4f 0%, #1b4332 100%);
            color: white;
            border: none;
            padding: 16px;
            font-size: 17px;
            font-weight: 700;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.25s ease;
            letter-spacing: 0.5px;
            box-shadow: 0 4px 15px rgba(27, 67, 50, 0.2);
        }

        .submit-btn:hover {
            background: linear-gradient(135deg, #1b4332 0%, #081c15 100%);
            box-shadow: 0 6px 20px rgba(27, 67, 50, 0.3);
            transform: translateY(-1px);
        }
    </style>
</head>
<body>

<div class="container">
    <div class="top-bar">
        <div class="brand-title">🌿 Ayurvedic Prakriti Assessment</div>
        <a href="dashboard.jsp" class="back-btn">&larr; Back to Dashboard</a>
    </div>

    <div class="hero-banner">
        <h2>Discover Your Natural Constitution (Dosha Balance)</h2>
        <p>This 15-question diagnostic analyzes your innate physical, physiological, and mental tendencies based on classical Charaka Samhita guidelines. Please select the option that best reflects your lifelong baseline traits.</p>
    </div>

    <form action="assessment" method="post">

        <!-- ==================== DOMAIN 1 ==================== -->
        <div class="domain-header">
            <span class="domain-badge">Domain 1</span>
            Physical & Anatomical Parameters (Sharirika Prakriti)
        </div>

        <!-- Q1 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q1</span> Body Frame & Bone Structure</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q1" value="vata" required><span>Lean, slender, light build; narrow shoulders/hips; prominent joints/bones.</span></label>
                <label class="option-label"><input type="radio" name="q1" value="pitta"><span>Medium, muscular, well-proportioned build; moderate frame.</span></label>
                <label class="option-label"><input type="radio" name="q1" value="kapha"><span>Broad, heavy, sturdy build; large frame; tends to gain weight easily.</span></label>
            </div>
        </div>

        <!-- Q2 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q2</span> Skin Texture & Temperature</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q2" value="vata" required><span>Dry, rough, thin, cool to touch; tans easily or gets chapped.</span></label>
                <label class="option-label"><input type="radio" name="q2" value="pitta"><span>Warm, soft, sensitive; prone to redness, freckles, moles, or acne.</span></label>
                <label class="option-label"><input type="radio" name="q2" value="kapha"><span>Thick, oily, smooth, cool, soft; pale or glowing complexion.</span></label>
            </div>
        </div>

        <!-- Q3 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q3</span> Hair Characteristics</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q3" value="vata" required><span>Dry, thin, brittle, frizzy, or coarse; dark or dull tone.</span></label>
                <label class="option-label"><input type="radio" name="q3" value="pitta"><span>Fine, soft, straight; prone to early thinning, graying, or balding.</span></label>
                <label class="option-label"><input type="radio" name="q3" value="kapha"><span>Thick, abundant, wavy/curly, dark, lustrous, and oily.</span></label>
            </div>
        </div>

        <!-- Q4 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q4</span> Teeth & Gums</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q4" value="vata" required><span>Irregular, protruding, or thin teeth; pale or receding gums.</span></label>
                <label class="option-label"><input type="radio" name="q4" value="pitta"><span>Medium-sized, yellowish or tender teeth; red gums that bleed easily.</span></label>
                <label class="option-label"><input type="radio" name="q4" value="kapha"><span>Large, strong, white, well-aligned teeth; firm, healthy gums.</span></label>
            </div>
        </div>

        <!-- Q5 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q5</span> Eyes & Vision</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q5" value="vata" required><span>Small, dry, active/frequent blinking; dark brown or grey irises.</span></label>
                <label class="option-label"><input type="radio" name="q5" value="pitta"><span>Medium, sharp/intense gaze; sensitive to light; light brown/green/blue eyes.</span></label>
                <label class="option-label"><input type="radio" name="q5" value="kapha"><span>Large, attractive, wide eyes with long lashes; bright white sclera.</span></label>
            </div>
        </div>

        <!-- ==================== DOMAIN 2 ==================== -->
        <div class="domain-header">
            <span class="domain-badge">Domain 2</span>
            Physiological & Metabolic Traits (Physiological Prakriti)
        </div>

        <!-- Q6 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q6</span> Appetite & Digestion (Agni)</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q6" value="vata" required><span>Irregular (Vishamagni) – unpredictable hunger, frequent gas or bloating.</span></label>
                <label class="option-label"><input type="radio" name="q6" value="pitta"><span>Strong/Intense (Tikshnagni) – sharp hunger, irritable if meals delayed, acidity.</span></label>
                <label class="option-label"><input type="radio" name="q6" value="kapha"><span>Slow/Steady (Mandagni) – low hunger, can skip meals easily, heavy after eating.</span></label>
            </div>
        </div>

        <!-- Q7 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q7</span> Bowel Movements & Elimination</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q7" value="vata" required><span>Hard, dry stools; prone to constipation or irregular bowel habits.</span></label>
                <label class="option-label"><input type="radio" name="q7" value="pitta"><span>Soft, loose stools; regular (1–3 times/day); sensitive to spicy food.</span></label>
                <label class="option-label"><input type="radio" name="q7" value="kapha"><span>Thick, heavy, well-formed stools; regular once daily; slow elimination.</span></label>
            </div>
        </div>

        <!-- Q8 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q8</span> Climate Tolerance & Temperature Sensitivity</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q8" value="vata" required><span>Dislikes cold, windy weather; loves warmth, hot drinks, and sunshine.</span></label>
                <label class="option-label"><input type="radio" name="q8" value="pitta"><span>Dislikes hot, humid weather; prefers cool environments, AC, and cold drinks.</span></label>
                <label class="option-label"><input type="radio" name="q8" value="kapha"><span>Dislikes damp, cold, rainy weather; comfortable in most balanced climates.</span></label>
            </div>
        </div>

        <!-- Q9 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q9</span> Sleep Quality & Pattern</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q9" value="vata" required><span>Light, interrupted sleep; difficulty falling asleep; tends to wake up early.</span></label>
                <label class="option-label"><input type="radio" name="q9" value="pitta"><span>Moderate sleep (6–7 hours); sound sleep, easily awakened if overheated.</span></label>
                <label class="option-label"><input type="radio" name="q9" value="kapha"><span>Deep, long, heavy sleep (8+ hours); difficulty waking up in the morning.</span></label>
            </div>
        </div>

        <!-- Q10 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q10</span> Physical Energy & Stamina</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q10" value="vata" required><span>High initial energy in short bursts, but tires quickly; low endurance.</span></label>
                <label class="option-label"><input type="radio" name="q10" value="pitta"><span>Moderate, goal-driven endurance; works intensely until task is complete.</span></label>
                <label class="option-label"><input type="radio" name="q10" value="kapha"><span>Steady, long-lasting stamina; slow to start, but high physical endurance.</span></label>
            </div>
        </div>

        <!-- ==================== DOMAIN 3 ==================== -->
        <div class="domain-header">
            <span class="domain-badge">Domain 3</span>
            Psychological & Behavioral Traits (Manasika Prakriti)
        </div>

        <!-- Q11 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q11</span> Mind Activity & Thought Speed</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q11" value="vata" required><span>Restless, active, constantly racing thoughts; highly creative and imaginative.</span></label>
                <label class="option-label"><input type="radio" name="q11" value="pitta"><span>Sharp, focused, analytical, organized; highly logical and decisive.</span></label>
                <label class="option-label"><input type="radio" name="q11" value="kapha"><span>Calm, steady, relaxed, slow to process but methodical and grounded.</span></label>
            </div>
        </div>

        <!-- Q12 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q12</span> Memory & Learning Style</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q12" value="vata" required><span>Grasps new ideas very quickly, but forgets them quickly.</span></label>
                <label class="option-label"><input type="radio" name="q12" value="pitta"><span>Moderate time to grasp, retain, and recall information with high accuracy.</span></label>
                <label class="option-label"><input type="radio" name="q12" value="kapha"><span>Slow to learn or grasp new concepts, but retains them forever (long-term).</span></label>
            </div>
        </div>

        <!-- Q13 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q13</span> Stress Response & Emotional Temperament</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q13" value="vata" required><span>Responds to stress with anxiety, worry, fear, or nervousness.</span></label>
                <label class="option-label"><input type="radio" name="q13" value="pitta"><span>Responds to stress with anger, frustration, irritability, or impatience.</span></label>
                <label class="option-label"><input type="radio" name="q13" value="kapha"><span>Responds to stress with calm resistance, withdrawal, or complacency/stubbornness.</span></label>
            </div>
        </div>

        <!-- Q14 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q14</span> Speech & Communication Style</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q14" value="vata" required><span>Rapid, fast-paced, chatty, talkative; voice can sound dry or high-pitched.</span></label>
                <label class="option-label"><input type="radio" name="q14" value="pitta"><span>Clear, articulate, convincing, authoritative; sharp and precise voice.</span></label>
                <label class="option-label"><input type="radio" name="q14" value="kapha"><span>Slow, melodious, soft, calm, thoughtful speech; deep resonance.</span></label>
            </div>
        </div>

        <!-- Q15 -->
        <div class="question-card">
            <div class="question-title"><span class="question-num">Q15</span> Financial & Spending Habits</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q15" value="vata" required><span>Spends money impulsively on small or random things; struggles to save.</span></label>
                <label class="option-label"><input type="radio" name="q15" value="pitta"><span>Spends methodically on quality, luxury, or purposeful items.</span></label>
                <label class="option-label"><input type="radio" name="q15" value="kapha"><span>Prefers saving, accumulation, and holding onto money; cautious spender.</span></label>
            </div>
        </div>

        <div class="submit-section">
            <button type="submit" class="submit-btn">Calculate Dominant Prakriti & Generate AI Report ➔</button>
        </div>
    </form>
</div>

</body>
</html>