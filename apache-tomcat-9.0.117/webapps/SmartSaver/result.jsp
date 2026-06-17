<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.smartsaver.model.BudgetData" %>
<%@ page import="java.util.List" %>
<%
    BudgetData budget = (BudgetData) request.getAttribute("budget");
    @SuppressWarnings("unchecked")
    List<String> tips = (List<String>) request.getAttribute("tips");

    if (budget == null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart Saver — Your Saving Plan</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <!-- NAVIGATION -->
    <nav class="navbar">
        <a href="index.jsp" class="logo">Smart <span>Saver</span></a>
        <ul class="nav-links">
            <li><a href="index.jsp" class="active">Calculator</a></li>
            <li><a href="plans.jsp">Plans</a></li>
            <li><a href="tips.jsp">Tips</a></li>
        </ul>
    </nav>

    <!-- SUMMARY BAR -->
    <div class="card">
        <div class="summary-bar" style="margin-top: 0;">
            <div class="summary-item">
                <div class="label">Total Income</div>
                <div class="value"><%= BudgetData.formatPKR(budget.getTotalIncome()) %></div>
            </div>
            <div class="summary-item">
                <div class="label">Total Expenses</div>
                <div class="value"><%= BudgetData.formatPKR(budget.getTotalExpenses()) %></div>
            </div>
            <div class="summary-item">
                <div class="label">Remaining</div>
                <div class="value <%= budget.getRemaining() < 0 ? "negative" : "highlight" %>">
                    <%= BudgetData.formatPKR(budget.getRemaining()) %>
                </div>
            </div>
        </div>
    </div>

    <!-- SAVING PLAN RESULT -->
    <div class="card">
        <div class="result-header">
            <span class="tier-dot" style="background: <%= budget.getTierColor() %>;
                  box-shadow: 0 0 12px <%= budget.getTierColor() %>60;"></span>
            <h2>Your Saving Plan &mdash;
                <span style="color: <%= budget.getTierColor() %>;"><%= budget.getTierLabel() %></span>
            </h2>
        </div>

        <!-- Key Stats -->
        <div class="stats-row">
            <div class="stat-box">
                <div class="stat-label">Savings Rate</div>
                <div class="stat-value" style="color: <%= budget.getTierColor() %>;">
                    <%= String.format("%.1f", Math.max(0, budget.getSavingsRate())) %>%
                </div>
            </div>
            <div class="stat-box">
                <div class="stat-label">Monthly Savings</div>
                <div class="stat-value">
                    <%= BudgetData.formatPKR(Math.max(0, budget.getRemaining())) %>
                </div>
            </div>
            <div class="stat-box">
                <div class="stat-label">Target Range</div>
                <div class="stat-value" style="color: #7ec8e3;">
                    <%= budget.getTargetRange() %>
                </div>
            </div>
        </div>

        <!-- Expense Breakdown (if any expenses) -->
        <% if (budget.getTotalExpenses() > 0) { %>
        <h3 class="section-title">Expense Breakdown</h3>
        <table class="data-table" style="margin-bottom: 28px;">
            <tr><th>Category</th><th>Amount</th><th>% of Expenses</th></tr>
            <% if (budget.getRent() > 0) { %>
            <tr><td>Rent / Mortgage</td>
                <td><%= BudgetData.formatPKR(budget.getRent()) %></td>
                <td><%= String.format("%.1f", (budget.getRent() / budget.getTotalExpenses()) * 100) %>%</td></tr>
            <% } %>
            <% if (budget.getGroceries() > 0) { %>
            <tr><td>Groceries &amp; Food</td>
                <td><%= BudgetData.formatPKR(budget.getGroceries()) %></td>
                <td><%= String.format("%.1f", (budget.getGroceries() / budget.getTotalExpenses()) * 100) %>%</td></tr>
            <% } %>
            <% if (budget.getTransport() > 0) { %>
            <tr><td>Transport</td>
                <td><%= BudgetData.formatPKR(budget.getTransport()) %></td>
                <td><%= String.format("%.1f", (budget.getTransport() / budget.getTotalExpenses()) * 100) %>%</td></tr>
            <% } %>
            <% if (budget.getUtilities() > 0) { %>
            <tr><td>Utilities</td>
                <td><%= BudgetData.formatPKR(budget.getUtilities()) %></td>
                <td><%= String.format("%.1f", (budget.getUtilities() / budget.getTotalExpenses()) * 100) %>%</td></tr>
            <% } %>
            <% if (budget.getInternet() > 0) { %>
            <tr><td>Internet &amp; Phone</td>
                <td><%= BudgetData.formatPKR(budget.getInternet()) %></td>
                <td><%= String.format("%.1f", (budget.getInternet() / budget.getTotalExpenses()) * 100) %>%</td></tr>
            <% } %>
            <% if (budget.getHealth() > 0) { %>
            <tr><td>Health &amp; Medical</td>
                <td><%= BudgetData.formatPKR(budget.getHealth()) %></td>
                <td><%= String.format("%.1f", (budget.getHealth() / budget.getTotalExpenses()) * 100) %>%</td></tr>
            <% } %>
            <% if (budget.getEducation() > 0) { %>
            <tr><td>Education / Kids</td>
                <td><%= BudgetData.formatPKR(budget.getEducation()) %></td>
                <td><%= String.format("%.1f", (budget.getEducation() / budget.getTotalExpenses()) * 100) %>%</td></tr>
            <% } %>
            <% if (budget.getEntertainment() > 0) { %>
            <tr><td>Entertainment &amp; Dining</td>
                <td><%= BudgetData.formatPKR(budget.getEntertainment()) %></td>
                <td><%= String.format("%.1f", (budget.getEntertainment() / budget.getTotalExpenses()) * 100) %>%</td></tr>
            <% } %>
            <% if (budget.getClothing() > 0) { %>
            <tr><td>Clothing &amp; Personal</td>
                <td><%= BudgetData.formatPKR(budget.getClothing()) %></td>
                <td><%= String.format("%.1f", (budget.getClothing() / budget.getTotalExpenses()) * 100) %>%</td></tr>
            <% } %>
            <% if (budget.getOtherExpenses() > 0) { %>
            <tr><td>Other Expenses</td>
                <td><%= BudgetData.formatPKR(budget.getOtherExpenses()) %></td>
                <td><%= String.format("%.1f", (budget.getOtherExpenses() / budget.getTotalExpenses()) * 100) %>%</td></tr>
            <% } %>
        </table>
        <% } %>

        <!-- Personalised Tips -->
        <h3 class="section-title">Personalised Tips</h3>
        <% for (int i = 0; i < tips.size(); i++) { %>
        <div class="tip-item">
            <span class="tip-number" style="color: <%= budget.getTierColor() %>;">
                0<%= (i + 1) %>
            </span>
            <span class="tip-text"><%= tips.get(i) %></span>
        </div>
        <% } %>

        <!-- Action Buttons -->
        <div style="display: flex; gap: 16px; flex-wrap: wrap; margin-top: 24px;">
            <a href="index.jsp" class="btn-secondary">&larr; Start Over</a>
            <a href="viewdata" class="btn-secondary">View Collected Data</a>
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
