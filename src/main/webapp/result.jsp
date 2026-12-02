<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    if (session.getAttribute("username") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Prakriti Assessment Questionnaire</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; background: #f4f7f6; padding: 20px; display: flex; justify-content: center; }
        .container { background: white; max-width: 800px; width: 100%; padding: 35px; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); }
        h1 { color: #1b4332; margin-bottom: 5px; text-align: center; font-size: 26px; }
        p.subtitle { text-align: center; color: #666; margin-bottom: 30px; font-size: 14px; }
        
        .domain-header { background: #2d6a4f; color: white; padding: 10px 16px; font-size: 16px; font-weight: bold; border-radius: 6px; margin-top: 30px; margin-bottom: 20px; }
        
        .question-card { background: #fafafa; border: 1px solid #e0e0e0; border-radius: 8px; padding: 18px; margin-bottom: 20px; }
        .question-title { font-weight: bold; color: #1b4332; font-size: 15px; margin-bottom: 12px; }
        
        .option-group { display: flex; flex-direction: column; gap: 8px; }
        .option-label { display: flex; align-items: flex-start; gap: 10px; background: white; border: 1px solid #ddd; padding: 10px 14px; border-radius: 6px; cursor: pointer; transition: background 0.2s; font-size: 13.5px; color: #333; }
        .option-label:hover { background: #e8f5e9; border-color: #2d6a4f; }
        .option-label input[type="radio"] { margin-top: 3px; accent-color: #2d6a4f; }

        .submit-btn { width: 100%; background: #2d6a4f; color: white; border: none; padding: 14px; font-size: 16px; font-weight: bold; border-radius: 6px; cursor: pointer; margin-top: 25px; transition: background 0.2s; }
        .submit-btn:hover { background: #1b4332; }
    </style>
</head>
<body>

<div class="container">
    <h1>Ayurvedic Prakriti Assessment</h1>
    <p class="subtitle">Select the option that best describes your lifelong tendencies and traits.</p>

    <form action="assessment" method="post">

        <!-- DOMAIN 1 -->
        <div class="domain-header">Domain 1: Physical & Anatomical Parameters (Sharirika)</div>

        <!-- Q1 -->
        <div class="question-card">
            <div class="question-title">Q1. Body Frame & Bone Structure</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q1" value="vata" required> Lean, slender, light build; narrow shoulders/hips; prominent joints/bones.</label>
                <label class="option-label"><input type="radio" name="q1" value="pitta"> Medium, muscular, well-proportioned build; moderate frame.</label>
                <label class="option-label"><input type="radio" name="q1" value="kapha"> Broad, heavy, sturdy build; large frame; tends to gain weight easily.</label>
            </div>
        </div>

        <!-- Q2 -->
        <div class="question-card">
            <div class="question-title">Q2. Skin Texture & Temperature</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q2" value="vata" required> Dry, rough, thin, cool to touch; tans easily or gets chapped.</label>
                <label class="option-label"><input type="radio" name="q2" value="pitta"> Warm, soft, sensitive; prone to redness, freckles, moles, or acne.</label>
                <label class="option-label"><input type="radio" name="q2" value="kapha"> Thick, oily, smooth, cool, soft; pale or glowing complexions.</label>
            </div>
        </div>

        <!-- Q3 -->
        <div class="question-card">
            <div class="question-title">Q3. Hair Characteristics</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q3" value="vata" required> Dry, thin, brittle, frizzy, or coarse; dark or dull tone.</label>
                <label class="option-label"><input type="radio" name="q3" value="pitta"> Fine, soft, straight; prone to early thinning, graying, or balding.</label>
                <label class="option-label"><input type="radio" name="q3" value="kapha"> Thick, abundant, wavy/curly, dark, lustrous, and oily.</label>
            </div>
        </div>

        <!-- Q4 -->
        <div class="question-card">
            <div class="question-title">Q4. Teeth & Gums</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q4" value="vata" required> Irregular, protruding, or thin teeth; pale or receding gums.</label>
                <label class="option-label"><input type="radio" name="q4" value="pitta"> Medium-sized, yellowish or tender teeth; red gums that bleed easily.</label>
                <label class="option-label"><input type="radio" name="q4" value="kapha"> Large, strong, white, well-aligned teeth; firm, healthy gums.</label>
            </div>
        </div>

        <!-- Q5 -->
        <div class="question-card">
            <div class="question-title">Q5. Eyes & Vision</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q5" value="vata" required> Small, dry, active/frequent blinking; dark brown or grey irises.</label>
                <label class="option-label"><input type="radio" name="q5" value="pitta"> Medium, sharp/intense gaze; sensitive to light/redness; light brown/green/blue eyes.</label>
                <label class="option-label"><input type="radio" name="q5" value="kapha"> Large, attractive, wide eyes with long lashes; bright white sclera.</label>
            </div>
        </div>

        <!-- DOMAIN 2 -->
        <div class="domain-header">Domain 2: Physiological & Metabolic Traits (Physiological)</div>

        <!-- Q6 -->
        <div class="question-card">
            <div class="question-title">Q6. Appetite & Digestion (Agni)</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q6" value="vata" required> Irregular (Vishamagni) – unpredictable hunger, frequent gas or bloating.</label>
                <label class="option-label"><input type="radio" name="q6" value="pitta"> Strong/Intense (Tikshnagni) – sharp hunger, irritable if meals are delayed, acidity.</label>
                <label class="option-label"><input type="radio" name="q6" value="kapha"> Slow/Steady (Mandagni) – low hunger, can skip meals easily, heavy after eating.</label>
            </div>
        </div>

        <!-- Q7 -->
        <div class="question-card">
            <div class="question-title">Q7. Bowel Movements & Elimination</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q7" value="vata" required> Hard, dry stools; prone to constipation or irregular bowel habits.</label>
                <label class="option-label"><input type="radio" name="q7" value="pitta"> Soft, loose stools; regular (1–3 times/day); sensitive to spicy food.</label>
                <label class="option-label"><input type="radio" name="q7" value="kapha"> Thick, heavy, well-formed stools; regular once a day; slow elimination.</label>
            </div>
        </div>

        <!-- Q8 -->
        <div class="question-card">
            <div class="question-title">Q8. Climate Tolerance & Temperature Sensitivity</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q8" value="vata" required> Dislikes cold, windy weather; loves warmth, hot drinks, and sunshine.</label>
                <label class="option-label"><input type="radio" name="q8" value="pitta"> Dislikes hot, humid weather; prefers cool environments, AC, and cold drinks.</label>
                <label class="option-label"><input type="radio" name="q8" value="kapha"> Dislikes damp, cold, rainy weather; comfortable in most balanced climates.</label>
            </div>
        </div>

        <!-- Q9 -->
        <div class="question-card">
            <div class="question-title">Q9. Sleep Quality & Pattern</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q9" value="vata" required> Light, interrupted sleep; difficulty falling asleep; tendency to wake up early.</label>
                <label class="option-label"><input type="radio" name="q9" value="pitta"> Moderate sleep (6–7 hours); sound sleep, but easily awakened if overheated.</label>
                <label class="option-label"><input type="radio" name="q9" value="kapha"> Deep, long, heavy sleep (8+ hours); difficulty waking up in the morning.</label>
            </div>
        </div>

        <!-- Q10 -->
        <div class="question-card">
            <div class="question-title">Q10. Physical Energy & Stamina</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q10" value="vata" required> High initial energy in short bursts, but tires quickly; low endurance.</label>
                <label class="option-label"><input type="radio" name="q10" value="pitta"> Moderate, goal-driven endurance; works intensely until task is complete.</label>
                <label class="option-label"><input type="radio" name="q10" value="kapha"> Steady, long-lasting stamina; slow to start, but high physical endurance.</label>
            </div>
        </div>

        <!-- DOMAIN 3 -->
        <div class="domain-header">Domain 3: Psychological & Behavioral Traits (Manasika)</div>

        <!-- Q11 -->
        <div class="question-card">
            <div class="question-title">Q11. Mind Activity & Thought Speed</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q11" value="vata" required> Restless, active, constantly racing thoughts; highly creative and imaginative.</label>
                <label class="option-label"><input type="radio" name="q11" value="pitta"> Sharp, focused, analytical, organized; highly logical and decisive.</label>
                <label class="option-label"><input type="radio" name="q11" value="kapha"> Calm, steady, relaxed, slow to process but methodical and grounded.</label>
            </div>
        </div>

        <!-- Q12 -->
        <div class="question-card">
            <div class="question-title">Q12. Memory & Learning Style</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q12" value="vata" required> Grasps new ideas very quickly, but forgets them quickly.</label>
                <label class="option-label"><input type="radio" name="q12" value="pitta"> Moderate time to grasp, retain, and recall information with high accuracy.</label>
                <label class="option-label"><input type="radio" name="q12" value="kapha"> Slow to learn or grasp new concepts, but retains them forever (long-term memory).</label>
            </div>
        </div>

        <!-- Q13 -->
        <div class="question-card">
            <div class="question-title">Q13. Stress Response & Emotional Temperament</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q13" value="vata" required> Responds to stress with anxiety, worry, fear, or nervousness.</label>
                <label class="option-label"><input type="radio" name="q13" value="pitta"> Responds to stress with anger, frustration, irritability, or impatience.</label>
                <label class="option-label"><input type="radio" name="q13" value="kapha"> Responds to stress with calm resistance, withdrawal, or complacency/stubbornness.</label>
            </div>
        </div>

        <!-- Q14 -->
        <div class="question-card">
            <div class="question-title">Q14. Speech & Communication Style</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q14" value="vata" required> Rapid, fast-paced, chatty, talkative; voice can sound dry or high-pitched.</label>
                <label class="option-label"><input type="radio" name="q14" value="pitta"> Clear, articulate, convincing, authoritative; sharp and precise voice.</label>
                <label class="option-label"><input type="radio" name="q14" value="kapha"> Slow, melodious, soft, calm, thoughtful speech; deep resonance.</label>
            </div>
        </div>

        <!-- Q15 -->
        <div class="question-card">
            <div class="question-title">Q15. Financial & Spending Habits</div>
            <div class="option-group">
                <label class="option-label"><input type="radio" name="q15" value="vata" required> Spends money impulsively on small or random things; struggles to save.</label>
                <label class="option-label"><input type="radio" name="q15" value="pitta"> Spends methodically on quality, luxury, or purposeful items.</label>
                <label class="option-label"><input type="radio" name="q15" value="kapha"> Prefers saving, accumulation, and holding onto money; cautious spender.</label>
            </div>
        </div>

        <button type="submit" class="submit-btn">Submit Assessment</button>
    </form>
</div>

</body>
</html>