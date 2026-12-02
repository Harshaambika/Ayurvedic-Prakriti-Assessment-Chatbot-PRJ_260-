package com.ayurveda.servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.ayurveda.dao.UserHistoryDAO;
import com.ayurveda.model.AnswerContribution;
import com.ayurveda.model.Assessment;
import com.ayurveda.service.GeminiService;

@WebServlet("/assessment")
public class AssessmentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private GeminiService geminiService = new GeminiService();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        String username = (String) session.getAttribute("username");

        if (username == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int vata = 0, pitta = 0, kapha = 0;
        List<AnswerContribution> contributions = new ArrayList<>();

        // Process all 15 questions across the 3 domains
        for (int i = 1; i <= 15; i++) {
            String val = request.getParameter("q" + i);
            if (val == null) continue;

            String questionTitle = "";
            String answerText = "";
            String doshaName = val.substring(0, 1).toUpperCase() + val.substring(1);

            if ("vata".equals(val)) vata++;
            else if ("pitta".equals(val)) pitta++;
            else if ("kapha".equals(val)) kapha++;

            switch (i) {
                // DOMAIN 1: PHYSICAL & ANATOMICAL
                case 1:
                    questionTitle = "Body Frame & Bone Structure";
                    if ("vata".equals(val)) answerText = "Lean, slender, light build; narrow frame";
                    else if ("pitta".equals(val)) answerText = "Medium, muscular, well-proportioned build";
                    else if ("kapha".equals(val)) answerText = "Broad, heavy, sturdy build; large frame";
                    break;
                case 2:
                    questionTitle = "Skin Texture & Temperature";
                    if ("vata".equals(val)) answerText = "Dry, rough, thin, cool to touch";
                    else if ("pitta".equals(val)) answerText = "Warm, soft, sensitive; prone to redness";
                    else if ("kapha".equals(val)) answerText = "Thick, oily, smooth, cool, soft";
                    break;
                case 3:
                    questionTitle = "Hair Characteristics";
                    if ("vata".equals(val)) answerText = "Dry, thin, brittle, frizzy, or coarse";
                    else if ("pitta".equals(val)) answerText = "Fine, soft, straight; prone to early graying/thinning";
                    else if ("kapha".equals(val)) answerText = "Thick, abundant, wavy, dark, lustrous";
                    break;
                case 4:
                    questionTitle = "Teeth & Gums";
                    if ("vata".equals(val)) answerText = "Irregular, protruding, thin teeth; pale gums";
                    else if ("pitta".equals(val)) answerText = "Medium, yellowish teeth; red bleeding gums";
                    else if ("kapha".equals(val)) answerText = "Large, strong, white teeth; firm gums";
                    break;
                case 5:
                    questionTitle = "Eyes & Vision";
                    if ("vata".equals(val)) answerText = "Small, dry, active/frequent blinking";
                    else if ("pitta".equals(val)) answerText = "Medium, sharp/intense gaze; light sensitive";
                    else if ("kapha".equals(val)) answerText = "Large, attractive, wide eyes; white sclera";
                    break;

                // DOMAIN 2: PHYSIOLOGICAL & METABOLIC
                case 6:
                    questionTitle = "Appetite & Digestion";
                    if ("vata".equals(val)) answerText = "Irregular hunger, prone to gas/bloating";
                    else if ("pitta".equals(val)) answerText = "Strong/Intense hunger, acid tendency";
                    else if ("kapha".equals(val)) answerText = "Slow/Steady hunger, heavy after eating";
                    break;
                case 7:
                    questionTitle = "Bowel Movements";
                    if ("vata".equals(val)) answerText = "Hard, dry stools; prone to constipation";
                    else if ("pitta".equals(val)) answerText = "Soft, loose stools; regular 1-3 times/day";
                    else if ("kapha".equals(val)) answerText = "Thick, heavy, well-formed stools; once daily";
                    break;
                case 8:
                    questionTitle = "Climate Tolerance";
                    if ("vata".equals(val)) answerText = "Dislikes cold & wind; loves warmth";
                    else if ("pitta".equals(val)) answerText = "Dislikes heat; prefers cool environment";
                    else if ("kapha".equals(val)) answerText = "Dislikes damp cold; adaptable to balanced climate";
                    break;
                case 9:
                    questionTitle = "Sleep Quality & Pattern";
                    if ("vata".equals(val)) answerText = "Light, interrupted sleep; wakes up early";
                    else if ("pitta".equals(val)) answerText = "Moderate sound sleep (6-7 hours)";
                    else if ("kapha".equals(val)) answerText = "Deep, long, heavy sleep (8+ hours)";
                    break;
                case 10:
                    questionTitle = "Physical Energy & Stamina";
                    if ("vata".equals(val)) answerText = "High initial bursts, tires quickly";
                    else if ("pitta".equals(val)) answerText = "Moderate, goal-driven intense endurance";
                    else if ("kapha".equals(val)) answerText = "Steady, long-lasting high stamina";
                    break;

                // DOMAIN 3: PSYCHOLOGICAL & BEHAVIORAL
                case 11:
                    questionTitle = "Mind Activity & Thoughts";
                    if ("vata".equals(val)) answerText = "Restless, racing thoughts; creative";
                    else if ("pitta".equals(val)) answerText = "Sharp, focused, analytical, organized";
                    else if ("kapha".equals(val)) answerText = "Calm, steady, relaxed, methodical";
                    break;
                case 12:
                    questionTitle = "Memory & Learning Style";
                    if ("vata".equals(val)) answerText = "Grasps quickly, forgets quickly";
                    else if ("pitta".equals(val)) answerText = "Moderate speed, accurate recall";
                    else if ("kapha".equals(val)) answerText = "Slow to learn, retains long-term";
                    break;
                case 13:
                    questionTitle = "Stress Response";
                    if ("vata".equals(val)) answerText = "Anxiety, worry, fear, nervousness";
                    else if ("pitta".equals(val)) answerText = "Anger, frustration, irritability";
                    else if ("kapha".equals(val)) answerText = "Calm resistance, withdrawal, complacency";
                    break;
                case 14:
                    questionTitle = "Speech & Communication";
                    if ("vata".equals(val)) answerText = "Rapid, fast-paced, chatty, talkative";
                    else if ("pitta".equals(val)) answerText = "Clear, articulate, convincing, precise";
                    else if ("kapha".equals(val)) answerText = "Slow, melodious, soft, calm speech";
                    break;
                case 15:
                    questionTitle = "Financial & Spending Habits";
                    if ("vata".equals(val)) answerText = "Impulsive spender; struggles to save";
                    else if ("pitta".equals(val)) answerText = "Methodical spender on quality/luxury";
                    else if ("kapha".equals(val)) answerText = "Cautious spender; prefers saving";
                    break;
            }

            contributions.add(new AnswerContribution(questionTitle, answerText, doshaName));
        }

        // Calculate score percentages out of 15 questions
        int vataPct = (int) Math.round((vata / 15.0) * 100);
        int pittaPct = (int) Math.round((pitta / 15.0) * 100);
        int kaphaPct = (int) Math.round((kapha / 15.0) * 100);

        // Rule-Based Primary Calculation
        String primaryDosha = (vata >= pitta && vata >= kapha) ? "Vata" :
                              (pitta >= vata && pitta >= kapha) ? "Pitta" : "Kapha";

        // Gemini AI Analysis
        String[] results = geminiService.analyzePrakritiAndDiet(vata, pitta, kapha);
        String bodyQualities = results[0];
        String whyResult = results[1];
        String dietPlan = results[2];
        String lifestyle = results[3];
        String breakdown = results[4];

        // Create Assessment Record and Result objects
        Assessment record = new Assessment(username, primaryDosha, breakdown, whyResult, dietPlan, new Date());
        
        UserHistoryDAO.UserLatestResult latestResult = new UserHistoryDAO.UserLatestResult(
            primaryDosha, breakdown, bodyQualities, whyResult, dietPlan, lifestyle,
            vataPct, pittaPct, kaphaPct, contributions
        );

        // Save Assessment into MySQL Database
        UserHistoryDAO.saveAssessment(username, record, latestResult);

        // Update Session for Dashboard Display
        session.setAttribute("primaryDosha", primaryDosha);
        session.setAttribute("breakdown", breakdown);
        session.setAttribute("contributions", contributions);
        session.setAttribute("bodyQualities", bodyQualities);
        session.setAttribute("whyResult", whyResult);
        session.setAttribute("userDietPlan", dietPlan);
        session.setAttribute("lifestyle", lifestyle);
        session.setAttribute("vataPct", vataPct);
        session.setAttribute("pittaPct", pittaPct);
        session.setAttribute("kaphaPct", kaphaPct);
        session.setAttribute("assessmentHistory", UserHistoryDAO.getUserHistory(username));

        // Redirect to Dashboard
        response.sendRedirect("dashboard.jsp");
    }
}