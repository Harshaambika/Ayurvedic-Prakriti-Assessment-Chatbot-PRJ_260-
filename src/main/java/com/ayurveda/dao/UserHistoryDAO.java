package com.ayurveda.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

import com.ayurveda.model.AnswerContribution;
import com.ayurveda.model.Assessment;
import com.ayurveda.util.DBConnection;

public class UserHistoryDAO {

    public static class UserLatestResult {
        public String primaryDosha;
        public String breakdown;
        public String bodyQualities;
        public String whyResult;
        public String dietPlan;
        public String lifestyle;
        public int vataPct;
        public int pittaPct;
        public int kaphaPct;
        public List<AnswerContribution> contributions;

        public UserLatestResult(String primaryDosha, String breakdown, String bodyQualities, 
                                String whyResult, String dietPlan, String lifestyle, 
                                int vataPct, int pittaPct, int kaphaPct,
                                List<AnswerContribution> contributions) {
            this.primaryDosha = primaryDosha;
            this.breakdown = breakdown;
            this.bodyQualities = bodyQualities;
            this.whyResult = whyResult;
            this.dietPlan = dietPlan;
            this.lifestyle = lifestyle;
            this.vataPct = vataPct;
            this.pittaPct = pittaPct;
            this.kaphaPct = kaphaPct;
            this.contributions = contributions;
        }
    }

    // 1. Authenticate against 'users' table
    public static boolean validateUser(String username, String password) {
        String sql = "SELECT id FROM users WHERE LOWER(username) = LOWER(?) AND password = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username.trim());
            ps.setString(2, password.trim());
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (Exception e) {
            System.err.println("[UserHistoryDAO ERROR] validateUser failed:");
            e.printStackTrace();
            return false;
        }
    }

    // 2. Register new user
    public static boolean registerUser(String username, String password, String fullName) {
        String sql = "INSERT INTO users (username, password, full_name) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username.trim());
            ps.setString(2, password.trim());
            ps.setString(3, fullName.trim());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("[UserHistoryDAO ERROR] registerUser failed:");
            e.printStackTrace();
            return false;
        }
    }

    // Helper: Lookup user_id dynamically from username
    private static int getUserId(Connection conn, String username) {
        String sql = "SELECT id FROM users WHERE LOWER(username) = LOWER(?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt("id");
            }
        } catch (Exception e) {
            System.err.println("[UserHistoryDAO ERROR] getUserId failed:");
            e.printStackTrace();
        }
        return -1;
    }

    // 3. Save assessment directly into the updated prakriti_history table
    public static void saveAssessment(String username, Assessment record, UserLatestResult latestResult) {
        String sql = "INSERT INTO prakriti_history " +
                     "(user_id, username, primary_dosha, breakdown, vata_pct, pitta_pct, kapha_pct, body_qualities, why_result, diet_plan, lifestyle) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection()) {
            int userId = getUserId(conn, username);
            
            if (userId == -1) {
                System.err.println("[UserHistoryDAO WARNING] Could not find user_id for: " + username);
                return;
            }

            try (PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setInt(1, userId);
                ps.setString(2, username);
                ps.setString(3, record.getPrimaryDosha());
                ps.setString(4, record.getBreakdown());
                ps.setInt(5, latestResult.vataPct);
                ps.setInt(6, latestResult.pittaPct);
                ps.setInt(7, latestResult.kaphaPct);
                ps.setString(8, latestResult.bodyQualities);
                ps.setString(9, latestResult.whyResult);
                ps.setString(10, latestResult.dietPlan);
                ps.setString(11, latestResult.lifestyle);
                
                int rowsInserted = ps.executeUpdate();
                System.out.println("[UserHistoryDAO SUCCESS] Inserted " + rowsInserted + " assessment record for " + username);
            }
        } catch (Exception e) {
            System.err.println("[UserHistoryDAO ERROR] saveAssessment failed:");
            e.printStackTrace();
        }
    }

    // 4. Fetch full Assessment History
    public static List<Assessment> getUserHistory(String username) {
        List<Assessment> list = new ArrayList<>();
        String sql = "SELECT * FROM prakriti_history WHERE LOWER(username) = LOWER(?) ORDER BY created_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username.trim());
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String dosha = rs.getString("primary_dosha");
                    String breakdown = rs.getString("breakdown");
                    String why = rs.getString("why_result");
                    String diet = rs.getString("diet_plan");
                    Date date = rs.getTimestamp("created_at");

                    list.add(new Assessment(username, dosha, breakdown, why, diet, date));
                }
            }
        } catch (Exception e) {
            System.err.println("[UserHistoryDAO ERROR] getUserHistory failed:");
            e.printStackTrace();
        }
        return list;
    }

    // 5. Fetch Latest Assessment Result
    public static UserLatestResult getLatestResult(String username) {
        String sql = "SELECT * FROM prakriti_history WHERE LOWER(username) = LOWER(?) ORDER BY created_at DESC LIMIT 1";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username.trim());
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new UserLatestResult(
                        rs.getString("primary_dosha"),
                        rs.getString("breakdown"),
                        rs.getString("body_qualities"),
                        rs.getString("why_result"),
                        rs.getString("diet_plan"),
                        rs.getString("lifestyle"),
                        rs.getInt("vata_pct"),
                        rs.getInt("pitta_pct"),
                        rs.getInt("kapha_pct"),
                        new ArrayList<>()
                    );
                }
            }
        } catch (Exception e) {
            System.err.println("[UserHistoryDAO ERROR] getLatestResult failed:");
            e.printStackTrace();
        }
        return null;
    }
}