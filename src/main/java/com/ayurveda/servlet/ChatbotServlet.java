package com.ayurveda.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.ayurveda.service.GeminiService;

/**
 * Controller for the floating Ayurveda Assistant Chatbot.
 * Scoped strictly to Ayurvedic wellness and Prakriti consultations
 * through prompt guardrails and domain filtering.
 */
@WebServlet("/chatbot")
public class ChatbotServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private final GeminiService geminiService = new GeminiService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("text/plain; charset=UTF-8");
        response.getWriter().write("Ayurveda Assistant endpoint is running. Please send a POST request with 'message'.");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/plain; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");

        String userMsg = request.getParameter("message");
        if (userMsg == null) {
            userMsg = "";
        }
        userMsg = userMsg.trim();

        // Retrieve user's dominant dosha from session if available
        HttpSession session = request.getSession(false);
        String userDosha = (session != null) ? (String) session.getAttribute("primaryDosha") : null;

        // Obtain AI reply via GeminiService with strict prompt guardrails
        String botReply = geminiService.askAyurvedaAssistant(userMsg, userDosha);

        PrintWriter out = response.getWriter();
        out.print(botReply);
        out.flush();
    }
}