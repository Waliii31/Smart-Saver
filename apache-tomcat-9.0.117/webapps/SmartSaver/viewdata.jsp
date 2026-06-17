<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.smartsaver.model.BudgetData" %>
<%@ page import="java.util.List" %>
<%
    @SuppressWarnings("unchecked")
    List<BudgetData> allData = (List<BudgetData>) request.getAttribute("allData");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart Saver — Collected User Data</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <!-- NAVIGATION -->
    <nav class="navbar">
        <a href="index.jsp" class="logo">Smart <span>Saver</span></a>
        <ul class="nav-links">
            <li><a href="index.jsp">Calculator</a></li>
            <li><a href="plans.jsp">Plans</a></li>
            <li><a href="tips.jsp">Tips</a></li>
        </ul>
    </nav>

    <div style="max-width: 1000px; margin: 0 auto; padding: 40px 20px;">
        <h2 class="page-title">Collected User Data</h2>
        <p class="page-subtitle">All budget submissions &mdash; <%= (allData != null ? allData.size() : 0) %> records</p>

        <div class="card">
            <% if (allData == null || allData.isEmpty()) { %>
                <p style="color: #8395a7; text-align: center; padding: 40px 0;">
                    No data collected yet. Go to the
                    <a href="index.jsp" style="color: #7ec8e3;">Calculator</a>
                    and generate a saving plan to create a record.
                </p>
            <% } else { %>
                <div style="overflow-x: auto;">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>#</th>
                                <th>Date</th>
                                <th>Total Income</th>
                                <th>Total Expenses</th>
                                <th>Remaining</th>
                                <th>Savings %</th>
                                <th>Tier</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (int i = 0; i < allData.size(); i++) {
                                BudgetData d = allData.get(i);
                            %>
                            <tr>
                                <td><%= d.getId() %></td>
                                <td><%= d.getDate() %></td>
                                <td><%= BudgetData.formatPKR(d.getTotalIncome()) %></td>
                                <td><%= BudgetData.formatPKR(d.getTotalExpenses()) %></td>
                                <td style="color: <%= d.getRemaining() < 0 ? "#e74c3c" : "#2ecc71" %>;">
                                    <%= BudgetData.formatPKR(d.getRemaining()) %>
                                </td>
                                <td><%= String.format("%.1f", d.getSavingsRate()) %>%</td>
                                <td>
                                    <span class="tier-badge"
                                          style="background: <%= d.getTierColor() %>20;
                                                 color: <%= d.getTierColor() %>;">
                                        <%= d.getTierLabel() %>
                                    </span>
                                </td>
                            </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } %>

            <div style="margin-top: 24px;">
                <a href="index.jsp" class="btn-secondary">&larr; Back to Calculator</a>
            </div>
        </div>
    </div>

    <!-- FOOTER -->
    <footer class="footer">
        <span class="logo-text">SmartSaver</span>
        &mdash; A free budget planner. Not financial advice.
        Always consult a qualified advisor for major financial decisions.
    </footer>

</body>
</html>
