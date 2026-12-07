<%-- 
    Document   : manageReports
    Created on : 4 dic 2026, 19:46:29
    Author     : Pvzbf
--%>

<%@page import="java.util.*, config.DAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%!
    String d(String s) {
        if (s == null) return "-";
        return s.length() > 16 ? s.substring(0, 16) : s;
    }
%>
<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Map<String, String>> reports = DAO.getReports();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="../css/base.css">
        <link rel="stylesheet" href="../css/manage.css">
        <script src="../js/reports.js" defer></script>
        <title>Reports</title>
    </head>
    <body>

        <header>
            <h1>Reports</h1>
        </header>

        <main>
        <% if (reports.isEmpty()) { %>
            <p class="empty">No reports yet.</p>
        <% } else {
               for (Map<String, String> r : reports) {
                   String id = r.get("id");
                   String status = r.get("status");
                   String next = null;
                   String label = null;
                   if ("pending".equals(status)) { next = "approved"; label = "Approve"; }
                   else if ("approved".equals(status)) { next = "reviewed"; label = "Mark as reviewed"; }
                   else if ("reviewed".equals(status)) { next = "resolved"; label = "Mark as resolved"; }
        %>
            <div class="report" id="report-<%= id %>">

                <div class="report-head">
                    <h3><%= r.get("folio") %> - <span id="status-<%= id %>"><%= status %></span></h3>
                    <span>Priority: <%= r.get("priority") %></span>
                    <span>Student: <%= r.get("studentName") %></span>
                    <span>Device: <%= r.get("deviceNum") %></span>
                    <span>Issue: <%= r.get("issue") %></span>
                </div>

                <div class="details">
                    <p>Grade and group: <%= r.get("grade") %> <%= r.get("group") %></p>
                    <p>Working: <%= "1".equals(r.get("working")) ? "Yes" : "No" %></p>
                    <p>Components: <%= r.get("components") == null ? "-" : r.get("components") %></p>
                    <p>Commentary: <%= r.get("commentary") == null ? "-" : r.get("commentary") %></p>

                    <p>Submitted: <span><%= d(r.get("submittedAt")) %></span></p>
                    <p>Approved: <span id="approved-<%= id %>"><%= d(r.get("approvedAt")) %></span></p>
                    <p>Reviewed: <span id="reviewed-<%= id %>"><%= d(r.get("reviewedAt")) %></span></p>
                    <p>Resolved: <span id="resolved-<%= id %>"><%= d(r.get("resolvedAt")) %></span></p>

                    <% if (next != null) { %>
                        <button type="button" class="status-btn"
                                data-id="<%= id %>"
                                data-stage="<%= next %>"><%= label %></button>
                    <% } %>
                    <button type="button" class="delete-btn" data-id="<%= id %>">Delete</button>
                </div>

            </div>
        <%     }
           } %>
        </main>

        <footer>
            <div class="login">
                <a href="../index.jsp">Cerrar Sesion</a>
            </div>
        </footer>

    </body>
</html>