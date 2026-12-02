package com.ayurveda.model;

import java.io.Serializable;

/**
 * Tracks the contribution of a specific question's answer
 * to the explainability breakdown of the Prakriti assessment.
 */
public class AnswerContribution implements Serializable {
    private static final long serialVersionUID = 1L;

    private String questionTitle;
    private String answerText;
    private String dosha;

    public AnswerContribution() {}

    public AnswerContribution(String questionTitle, String answerText, String dosha) {
        this.questionTitle = questionTitle;
        this.answerText = answerText;
        this.dosha = dosha;
    }

    public String getQuestionTitle() {
        return questionTitle;
    }

    public void setQuestionTitle(String questionTitle) {
        this.questionTitle = questionTitle;
    }

    public String getAnswerText() {
        return answerText;
    }

    public void setAnswerText(String answerText) {
        this.answerText = answerText;
    }

    public String getDosha() {
        return dosha;
    }

    public void setDosha(String dosha) {
        this.dosha = dosha;
    }
}