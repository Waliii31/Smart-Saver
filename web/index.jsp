<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Smart Saver — Free Financial Planner</title>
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

    <!-- HERO SECTION -->
    <section class="hero">
        <div class="badge">FREE FINANCIAL PLANNER</div>
        <h1>
            Your money, working<br>
            <span class="bold">SMARTER </span>
            <span class="italic">every month</span>
        </h1>
        <p>Enter your income and expenses below. We'll calculate your
           budget and suggest a personalised saving plan based on your income class.</p>
    </section>

    <!-- BUDGET CALCULATOR FORM -->
    <div class="card">
        <h2>Monthly Budget Calculator</h2>
        <p class="subtitle">Fill in your monthly figures &mdash; all fields are optional except income.</p>

        <!-- Error message if validation fails -->
        <% if (request.getAttribute("error") != null) { %>
            <div class="error-msg"><%= request.getAttribute("error") %></div>
        <% } %>

        <form action="calculate" method="post">

            <!-- Income Row -->
            <div class="form-row">
                <div class="form-group">
                    <label>Monthly Income (After Tax)</label>
                    <div class="input-wrapper">
                        <span class="input-prefix">PKR</span>
                        <input type="number" name="monthlyIncome" min="0" step="1"
                               placeholder="e.g 1500000" required>
                    </div>
                </div>
                <div class="form-group">
                    <label>Other Income (Freelance etc.)</label>
                    <div class="input-wrapper">
                        <span class="input-prefix">PKR</span>
                        <input type="number" name="otherIncome" min="0" step="1"
                               placeholder="e.g 1500000">
                    </div>
                </div>
            </div>

            <hr class="divider">
            <h3 class="section-title">Monthly Expenses</h3>

            <!-- Expenses Grid -->
            <div class="form-row">
                <div class="form-group">
                    <label>Rent / Mortgage</label>
                    <div class="input-wrapper">
                        <span class="input-prefix">PKR</span>
                        <input type="number" name="rent" min="0" step="1" placeholder="0">
                    </div>
                </div>
                <div class="form-group">
                    <label>Groceries &amp; Food</label>
                    <div class="input-wrapper">
                        <span class="input-prefix">PKR</span>
                        <input type="number" name="groceries" min="0" step="1" placeholder="0">
                    </div>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Transport</label>
                    <div class="input-wrapper">
                        <span class="input-prefix">PKR</span>
                        <input type="number" name="transport" min="0" step="1" placeholder="0">
                    </div>
                </div>
                <div class="form-group">
                    <label>Utilities (Electric, Gas, Water)</label>
                    <div class="input-wrapper">
                        <span class="input-prefix">PKR</span>
                        <input type="number" name="utilities" min="0" step="1" placeholder="0">
                    </div>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Internet &amp; Phone</label>
                    <div class="input-wrapper">
                        <span class="input-prefix">PKR</span>
                        <input type="number" name="internet" min="0" step="1" placeholder="0">
                    </div>
                </div>
                <div class="form-group">
                    <label>Health &amp; Medical</label>
                    <div class="input-wrapper">
                        <span class="input-prefix">PKR</span>
                        <input type="number" name="health" min="0" step="1" placeholder="0">
                    </div>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Education / Kids</label>
                    <div class="input-wrapper">
                        <span class="input-prefix">PKR</span>
                        <input type="number" name="education" min="0" step="1" placeholder="0">
                    </div>
                </div>
                <div class="form-group">
                    <label>Entertainment &amp; Dining</label>
                    <div class="input-wrapper">
                        <span class="input-prefix">PKR</span>
                        <input type="number" name="entertainment" min="0" step="1" placeholder="0">
                    </div>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Clothing &amp; Personal</label>
                    <div class="input-wrapper">
                        <span class="input-prefix">PKR</span>
                        <input type="number" name="clothing" min="0" step="1" placeholder="0">
                    </div>
                </div>
                <div class="form-group">
                    <label>Other Expenses</label>
                    <div class="input-wrapper">
                        <span class="input-prefix">PKR</span>
                        <input type="number" name="otherExpenses" min="0" step="1" placeholder="0">
                    </div>
                </div>
            </div>

            <!-- Submit Button -->
            <button type="submit" class="btn-primary">Generate my Saving Plan &rarr;</button>
        </form>
    </div>

    <!-- FOOTER -->
    <footer class="footer">
        <span class="logo-text">SmartSaver</span>
        &mdash; A free budget planner. Not financial advice.
        Always consult a qualified advisor for major financial decisions.
    </footer>

</body>
</html>
