package com.ayurveda.servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.ayurveda.dao.UserHistoryDAO;
import com.ayurveda.dao.UserHistoryDAO.UserLatestResult;
import com.ayurveda.model.Assessment;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null || username.trim().isEmpty() || password.trim().isEmpty()) {
            response.sendRedirect("login.jsp?error=empty");
            return;
        }

        username = username.trim();
        password = password.trim();

        // Check password against MySQL database via DAO
        boolean isValid = UserHistoryDAO.validateUser(username, password);

        if (isValid) {
            // Invalidate old session from previous user
            HttpSession oldSession = request.getSession(false);
            if (oldSession != null) {
                oldSession.invalidate();
            }

            // Create a fresh session for the authenticated user
            HttpSession session = request.getSession(true);
            session.setAttribute("username", username);

            // Restore user's specific assessment history from MySQL
            List<Assessment> history = UserHistoryDAO.getUserHistory(username);
            session.setAttribute("assessmentHistory", history);

            // Restore user's latest quiz results for Dashboard
            UserLatestResult latest = UserHistoryDAO.getLatestResult(username);
            if (latest != null) {
                session.setAttribute("primaryDosha", latest.primaryDosha);
                session.setAttribute("breakdown", latest.breakdown);
                session.setAttribute("bodyQualities", latest.bodyQualities);
                session.setAttribute("whyResult", latest.whyResult);
                session.setAttribute("userDietPlan", latest.dietPlan);
                session.setAttribute("lifestyle", latest.lifestyle);
                session.setAttribute("vataPct", latest.vataPct);
                session.setAttribute("pittaPct", latest.pittaPct);
                session.setAttribute("kaphaPct", latest.kaphaPct);
                session.setAttribute("contributions", latest.contributions);
            }

            response.sendRedirect("dashboard.jsp");
        } else {
            response.sendRedirect("login.jsp?error=invalid");
        }
    }
}