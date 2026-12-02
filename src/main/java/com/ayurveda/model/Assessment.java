package com.ayurveda.model;

import java.io.Serializable;
import java.text.SimpleDateFormat;
import java.util.Date;

public class Assessment implements Serializable {
    private static final long serialVersionUID = 1L;

    private String username;
    private String primaryDosha;
    private String breakdown;
    private String whyResult;
    private String dietPlan;
    private Date date;

    public Assessment() {}

    public Assessment(String username, String primaryDosha, String breakdown, 
                      String whyResult, String dietPlan, Date date) {
        this.username = username;
        this.primaryDosha = primaryDosha;
        this.breakdown = breakdown;
        this.whyResult = whyResult;
        this.dietPlan = dietPlan;
        this.date = date;
    }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPrimaryDosha() { return primaryDosha; }
    public void setPrimaryDosha(String primaryDosha) { this.primaryDosha = primaryDosha; }

    public String getBreakdown() { return breakdown; }
    public void setBreakdown(String breakdown) { this.breakdown = breakdown; }

    public String getWhyResult() { return whyResult; }
    public void setWhyResult(String whyResult) { this.whyResult = whyResult; }

    public String getDietPlan() { return dietPlan; }
    public void setDietPlan(String dietPlan) { this.dietPlan = dietPlan; }

    public Date getDate() { return date; }
    public void setDate(Date date) { this.date = date; }

    // Helper getter for formatted date in JSP
    public String getFormattedDate() {
        if (date == null) return "N/A";
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
        return sdf.format(date);
    }
}