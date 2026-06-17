<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart Saver — Saving Plans</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

    <!-- NAVIGATION -->
    <nav class="navbar">
        <a href="index.jsp" class="logo">Smart <span>Saver</span></a>
        <ul class="nav-links">
            <li><a href="index.jsp">Calculator</a></li>
            <li><a href="plans.jsp" class="active">Plans</a></li>
            <li><a href="tips.jsp">Tips</a></li>
        </ul>
    </nav>

    <div style="max-width: 900px; margin: 0 auto; padding: 40px 20px;">
        <h2 class="page-title">Saving Plans</h2>
        <p class="page-subtitle">Choose a strategy that fits your income level</p>

        <div class="plans-grid">

            <!-- Tight Budget -->
            <div class="plan-card" style="border: 1px solid rgba(231,76,60,0.2);">
                <div class="plan-icon" style="background: rgba(231,76,60,0.15);">
                    <div class="dot" style="background: #e74c3c;"></div>
                </div>
                <h3>Tight Budget</h3>
                <div class="target" style="color: #e74c3c;">5 - 10%</div>
                <p style="color: #8395a7; font-size: 13px; line-height: 1.6; margin-bottom: 12px;">savings target per month</p>
                <div class="plan-tip">Track every rupee using a notebook or free app.</div>
                <div class="plan-tip">Cut entertainment by 50% and build an emergency fund.</div>
                <div class="plan-tip">Cook at home and meal-prep on weekends.</div>
            </div>

            <!-- Balanced Budget -->
            <div class="plan-card" style="border: 1px solid rgba(243,156,18,0.2);">
                <div class="plan-icon" style="background: rgba(243,156,18,0.15);">
                    <div class="dot" style="background: #f39c12;"></div>
                </div>
                <h3>Balanced Budget</h3>
                <div class="target" style="color: #f39c12;">15 - 20%</div>
                <p style="color: #8395a7; font-size: 13px; line-height: 1.6; margin-bottom: 12px;">savings target per month</p>
                <div class="plan-tip">Follow the 50/30/20 rule for budgeting.</div>
                <div class="plan-tip">Automate savings transfers on payday.</div>
                <div class="plan-tip">Build a 3-month emergency fund first.</div>
            </div>

            <!-- Strong Saver -->
            <div class="plan-card" style="border: 1px solid rgba(46,204,113,0.2);">
                <div class="plan-icon" style="background: rgba(46,204,113,0.15);">
                    <div class="dot" style="background: #2ecc71;"></div>
                </div>
                <h3>Strong Saver</h3>
                <div class="target" style="color: #2ecc71;">25 - 40%</div>
                <p style="color: #8395a7; font-size: 13px; line-height: 1.6; margin-bottom: 12px;">savings target per month</p>
                <div class="plan-tip">Maximize savings to 30-40% of income.</div>
                <div class="plan-tip">Start a diversified investment portfolio.</div>
                <div class="plan-tip">Set up separate goal-based accounts.</div>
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
