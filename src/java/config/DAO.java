package config;

import java.security.MessageDigest;
import java.sql.*;
import java.util.*;

public class DAO {

    // READ: all reports, newest first
    public static List<Map<String, String>> getReports() {
        List<Map<String, String>> reports = new ArrayList<>();
        String sql = "SELECT * FROM reports ORDER BY report_submitted_at DESC";
        try (Connection c = con.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, String> r = new HashMap<>();
                r.put("id", rs.getString("id_report"));
                r.put("studentName", rs.getString("student_name"));
                r.put("group", rs.getString("student_group"));
                r.put("grade", rs.getString("student_grade"));
                r.put("deviceNum", rs.getString("device_num"));
                r.put("issue", rs.getString("device_issue"));
                r.put("working", rs.getString("device_working"));      // "1" or "0"
                r.put("components", rs.getString("device_issue_components"));
                r.put("commentary", rs.getString("commentary"));
                r.put("submittedAt", rs.getString("report_submitted_at"));
                r.put("approvedAt", rs.getString("report_approved_at"));
                r.put("reviewedAt", rs.getString("report_reviewed_at"));
                r.put("resolvedAt", rs.getString("report_resolved_at"));

                String status = r.get("resolvedAt") != null ? "resolved"
                              : r.get("reviewedAt") != null ? "reviewed"
                              : r.get("approvedAt") != null ? "approved"
                              : "pending";
                r.put("status", status);

                reports.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reports;
    }

    // CREATE: new report (submitted date is set automatically)
    public static int addReport(String studentName, String group, int grade, int deviceNum,
                                String issue, boolean working, String components,
                                String commentary, String priority) {
        String sql = "INSERT INTO reports (student_name, student_group, student_grade, "
                   + "device_num, device_issue, device_working, "
                   + "device_issue_components, commentary, priority) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection c = con.getConnection();
             PreparedStatement ps = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, studentName);
            ps.setString(2, group);
            ps.setInt(3, grade);
            ps.setInt(4, deviceNum);
            ps.setString(5, issue);
            ps.setBoolean(6, working);
            ps.setString(7, components);
            ps.setString(8, commentary);
            ps.setString(9, priority);
            ps.executeUpdate();
            try (ResultSet keys = ps.getGeneratedKeys()) {
                if (keys.next()) {
                    return keys.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    // UPDATE: stage must be "approved", "reviewed" or "resolved"
    public static String updateReportStatus(int id, String stage) {
    String column;
    switch (stage) {
        case "approved": column = "report_approved_at"; break;
        case "reviewed": column = "report_reviewed_at"; break;
        case "resolved": column = "report_resolved_at"; break;
        default: return null;
    }
    String update = "UPDATE reports SET " + column + " = NOW() WHERE id_report = ?";
    String select = "SELECT " + column + " FROM reports WHERE id_report = ?";
    try (Connection c = con.getConnection()) {
        try (PreparedStatement ps = c.prepareStatement(update)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        }
        try (PreparedStatement ps = c.prepareStatement(select)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getString(1);
                }
            }
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return null;
}

public static boolean deleteReport(int id) {
    String sql = "DELETE FROM reports WHERE id_report = ?";
    try (Connection c = con.getConnection();
         PreparedStatement ps = c.prepareStatement(sql)) {
        ps.setInt(1, id);
        return ps.executeUpdate() > 0;
    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}

    // USERS
    public static String hashPassword(String text) {
        try {
            byte[] b = MessageDigest.getInstance("SHA-256").digest(text.getBytes("UTF-8"));
            StringBuilder sb = new StringBuilder();
            for (byte x : b) sb.append(String.format("%02x", x));
            return sb.toString();
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    public static boolean registerUser(String email, String password) {
        String sql = "INSERT INTO users (email, pass) VALUES (?, ?)";
        try (Connection c = con.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, hashPassword(password));
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            return false;   // duplicate email or other error
        }
    }

    public static boolean login(String email, String password) {
        String sql = "SELECT 1 FROM users WHERE email = ? AND pass = ?";
        try (Connection c = con.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, hashPassword(password));
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}