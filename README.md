# 💰 Smart Saver — Free Financial Planner & Budget Calculator

> A full-featured, server-rendered web application that helps users take control of their personal finances. Enter your monthly income and expenses, and Smart Saver instantly calculates your budget, classifies you into a savings tier, and generates a **personalised saving plan** with actionable tips — all within a beautiful, responsive dark-themed UI.

---

## 📑 Table of Contents

1. [Overview](#-overview)
2. [Live Demo & Screenshots](#-live-demo--screenshots)
3. [Key Features](#-key-features)
4. [Technology Stack](#-technology-stack)
5. [System Requirements](#-system-requirements)
6. [Project Structure — Complete File Tree](#-project-structure--complete-file-tree)
7. [Architecture & Design Patterns](#-architecture--design-patterns)
8. [Application Flow — Step by Step](#-application-flow--step-by-step)
9. [Tier Classification System](#-tier-classification-system)
10. [Detailed File Reference](#-detailed-file-reference)
    - [Java Source Files](#java-source-files-src)
    - [JSP View Files](#jsp-view-files-web)
    - [Stylesheet](#stylesheet-webcss)
    - [Configuration Files](#configuration-files)
    - [Scripts](#scripts)
11. [Pages & Routes](#-pages--routes)
12. [Setup & Installation](#-setup--installation)
    - [Option A — One-Click (Recommended)](#option-a--one-click-recommended)
    - [Option B — Manual Tomcat Deployment](#option-b--manual-tomcat-deployment)
    - [Option C — IDE (Eclipse / IntelliJ)](#option-c--ide-eclipse--intellij)
13. [Compilation Guide](#-compilation-guide)
14. [Running the Application](#-running-the-application)
15. [Stopping the Server](#-stopping-the-server)
16. [Configuration & Customisation](#-configuration--customisation)
17. [Responsive Design & Browser Support](#-responsive-design--browser-support)
18. [Data Storage & Privacy](#-data-storage--privacy)
19. [Troubleshooting](#-troubleshooting)
20. [Contributing](#-contributing)
21. [License](#-license)
22. [Disclaimer](#-disclaimer)

---

## 🔭 Overview

**Smart Saver** is a Java-based web application built using the classic **Servlet + JSP (Model-View-Controller)** architecture. It runs on **Apache Tomcat 9** and requires no database — all data is stored in-memory for the lifetime of the server session.

The application is purpose-built for users in Pakistan (currency defaults to **PKR — Pakistani Rupee**), but can easily be adapted to any currency with minimal changes (see [Configuration & Customisation](#-configuration--customisation)).

### What It Does

1. **Collects** your monthly income (salary + other sources) and up to 10 categories of expenses.
2. **Calculates** your total income, total expenses, remaining balance, and savings rate.
3. **Classifies** you into one of three savings tiers: _Tight Budget_, _Balanced Budget_, or _Strong Saver_.
4. **Generates** 5 personalised, tier-specific saving tips.
5. **Stores** every submission in-memory so you (or an admin) can review all collected data at `/viewdata`.

---

## 🖥️ Live Demo & Screenshots

Once the server is running, visit:

```
http://localhost:8080/SmartSaver/
```

The application consists of **5 pages**:

| Page | URL | Description |
|------|-----|-------------|
| Home / Calculator | `/` or `/index.jsp` | Budget calculator form with income & expense inputs |
| Results | `/result.jsp` | Personalised saving plan with breakdown & tips |
| Saving Plans | `/plans.jsp` | Overview of all three saving plan tiers |
| Tips | `/tips.jsp` | 8 universal financial saving tips |
| Collected Data | `/viewdata` | Table of all user submissions |

---

## ✨ Key Features

- **📊 Budget Calculator** — Input your monthly income (after tax) and up to 10 expense categories: Rent/Mortgage, Groceries & Food, Transport, Utilities, Internet & Phone, Health & Medical, Education/Kids, Entertainment & Dining, Clothing & Personal, and Other Expenses.

- **🏷️ Tier-Based Classification** — Automatically classifies your financial health into one of three tiers based on your savings-to-income ratio (see [Tier Classification System](#-tier-classification-system) for exact thresholds).

- **💡 Personalised Tips** — Generates 5 actionable, tier-specific saving tips tailored to your budget level.

- **📋 Expense Breakdown Table** — Shows every expense category as a percentage of total expenses for easy analysis.

- **📈 Key Statistics Dashboard** — Displays your Savings Rate (%), Monthly Savings (PKR), and Target Range at a glance.

- **📁 Data Collection & Viewer** — Every form submission is stored in-memory with a unique ID, timestamp, and all computed fields. View all records at `/viewdata`.

- **📱 Fully Responsive** — Mobile-first responsive design that works on phones, tablets, and desktops.

- **🎨 Premium Dark UI** — Glassmorphism card design, smooth gradients, hover animations, and Google Fonts typography (DM Sans + Playfair Display).

- **🔒 Server-Side Validation** — Income validation on the backend; graceful error messages for invalid input.

- **⚡ Zero Dependencies** — No database, no build tools, no npm. Pure Java + JSP + CSS.

---

## 🛠️ Technology Stack

| Layer | Technology | Version / Details |
|-------|-----------|-------------------|
| **Language** | Java | JDK 8 or higher (tested with JDK 25) |
| **Server** | Apache Tomcat | 9.0.117 (Servlet 4.0 / JSP 2.3) |
| **Backend** | Java Servlets | `javax.servlet` (provided by Tomcat) |
| **Views** | JavaServer Pages (JSP) | With embedded Java scriptlets |
| **Styling** | Vanilla CSS | Custom stylesheet with CSS variables |
| **Fonts** | Google Fonts | DM Sans (body) + Playfair Display (headings) |
| **Build** | Manual `javac` | No Maven/Gradle required |
| **Database** | None | In-memory `ArrayList<BudgetData>` |
| **Deployment Descriptor** | `web.xml` | Servlet 4.0 specification |
| **Servlet Registration** | `@WebServlet` annotations | Annotation-based (no XML mapping needed) |

---

## 📋 System Requirements

| Requirement | Minimum | Recommended |
|-------------|---------|-------------|
| **Java JDK** | 8+ | 17+ or 25 LTS |
| **Apache Tomcat** | 9.0+ | 9.0.117 (bundled) |
| **RAM** | 256 MB | 512 MB |
| **Disk Space** | ~50 MB | ~50 MB |
| **Operating System** | Windows 10/11 | Windows 10/11 |
| **Browser** | Any modern browser | Chrome, Firefox, Edge |
| **Network** | Localhost only | Localhost only |

> **Note:** Tomcat 9.0.117 is **bundled** with the project — you do not need to download or install it separately.

---

## 📁 Project Structure — Complete File Tree

```
SmartSaver/
│
├── .vscode/
│   └── settings.json                          # VS Code Java project config (references Tomcat's servlet-api.jar)
│
├── src/                                       # ── JAVA SOURCE CODE ──
│   └── com/
│       └── smartsaver/
│           ├── model/
│           │   └── BudgetData.java             # Data model — income, expenses, computed fields, formatting
│           ├── servlet/
│           │   ├── BudgetServlet.java           # POST /calculate — form processing, validation, data storage
│           │   └── DataViewerServlet.java        # GET /viewdata — displays all collected submissions
│           └── util/
│               └── SavingPlanGenerator.java     # Tier-based tip generator (low/medium/high)
│
├── web/                                       # ── WEB APPLICATION ROOT ──
│   ├── WEB-INF/
│   │   ├── classes/                            # Compiled .class files (auto-generated during build)
│   │   │   └── com/smartsaver/...
│   │   └── web.xml                             # Deployment descriptor (Servlet 4.0)
│   ├── css/
│   │   └── style.css                           # Complete application stylesheet (541 lines)
│   ├── index.jsp                               # Home page — budget calculator form (169 lines)
│   ├── result.jsp                              # Results page — saving plan + breakdown (171 lines)
│   ├── plans.jsp                               # Plans page — tier overview cards (79 lines)
│   ├── tips.jsp                                # Tips page — 8 universal financial tips (100 lines)
│   └── viewdata.jsp                            # Data viewer — table of all submissions (95 lines)
│
├── apache-tomcat-9.0.117/                     # ── BUNDLED TOMCAT SERVER ──
│   ├── bin/                                    # Tomcat executables (catalina.bat, startup.bat, etc.)
│   ├── conf/                                   # Server config (server.xml, web.xml, etc.)
│   ├── lib/                                    # Server libraries (servlet-api.jar, jasper.jar, etc.)
│   ├── logs/                                   # Runtime logs (catalina.out, localhost.log)
│   ├── temp/                                   # Tomcat temporary files
│   ├── webapps/                                # Deployed web applications
│   │   ├── SmartSaver/                         # ← Deployed copy of web/ (ready to run)
│   │   │   ├── WEB-INF/
│   │   │   │   ├── classes/com/smartsaver/...  # Pre-compiled .class files
│   │   │   │   └── web.xml
│   │   │   ├── css/style.css
│   │   │   ├── index.jsp
│   │   │   ├── result.jsp
│   │   │   ├── plans.jsp
│   │   │   ├── tips.jsp
│   │   │   └── viewdata.jsp
│   │   ├── ROOT/                               # Tomcat default root app
│   │   ├── docs/                               # Tomcat documentation
│   │   ├── examples/                           # Tomcat example servlets/JSPs
│   │   ├── host-manager/                       # Tomcat host manager
│   │   └── manager/                            # Tomcat web manager
│   └── work/                                   # Compiled JSP cache
│
├── SmartSaver/                                # ── ALTERNATIVE COPY (self-contained) ──
│   ├── apache-tomcat-9.0.117/                  # Another Tomcat instance
│   ├── start-tomcat.bat                        # Start script for this copy
│   ├── stop-tomcat.bat                         # Stop script for this copy
│   └── README.md                               # Copy of this README
│
├── apache-tomcat-9.0.117-windows-x64.zip      # Original Tomcat download archive (~14.8 MB)
├── start-tomcat.bat                           # 🚀 START the server (double-click to run)
├── stop-tomcat.bat                            # 🛑 STOP the server
└── README.md                                  # 📖 This file
```

---

## 🏗️ Architecture & Design Patterns

Smart Saver follows the **MVC (Model-View-Controller)** pattern adapted for Java Servlets and JSP:

```
┌─────────────────────────────────────────────────────────────────┐
│                        USER (Browser)                           │
│                                                                 │
│   Fills form on index.jsp  ──POST──▶  /calculate                │
│                                                                 │
└──────────────────────────────┬──────────────────────────────────┘
                               │
                               ▼
┌──────────────────────────────────────────────────────────────────┐
│                     CONTROLLER LAYER                             │
│                                                                  │
│  BudgetServlet.java (@WebServlet("/calculate"))                  │
│  ├── Parses 12 form parameters (income + expenses)               │
│  ├── Creates BudgetData object (Model)                           │
│  ├── Validates: totalIncome > 0                                  │
│  ├── Assigns unique ID, stores in static List<BudgetData>        │
│  ├── Calls SavingPlanGenerator.getTips(tier) for tips            │
│  ├── Sets request attributes: "budget", "tips"                   │
│  ├── Stores in HttpSession for per-user history                  │
│  └── Forwards to result.jsp (View)                               │
│                                                                  │
│  DataViewerServlet.java (@WebServlet("/viewdata"))                │
│  ├── Reads all collected data from BudgetServlet                 │
│  ├── Sets request attribute: "allData"                           │
│  └── Forwards to viewdata.jsp (View)                             │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
                               │
                               ▼
┌──────────────────────────────────────────────────────────────────┐
│                        MODEL LAYER                               │
│                                                                  │
│  BudgetData.java (implements Serializable)                       │
│  ├── Fields: id, date, monthlyIncome, otherIncome,               │
│  │           rent, groceries, transport, utilities,               │
│  │           internet, health, education, entertainment,         │
│  │           clothing, otherExpenses                              │
│  ├── Computed: getTotalIncome(), getTotalExpenses(),              │
│  │            getRemaining(), getSavingsRate()                   │
│  ├── Tier logic: getTier(), getTierLabel(),                      │
│  │              getTierColor(), getTargetRange()                 │
│  └── Formatting: formatPKR(double) → "PKR 1,500,000"            │
│                                                                  │
│  SavingPlanGenerator.java (Utility)                              │
│  └── getTips(String tier) → List<String> (5 tips per tier)       │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
                               │
                               ▼
┌──────────────────────────────────────────────────────────────────┐
│                        VIEW LAYER (JSP)                          │
│                                                                  │
│  index.jsp     → Budget calculator form                          │
│  result.jsp    → Summary bar + tier badge + expense table + tips │
│  plans.jsp     → Three plan cards (Tight / Balanced / Strong)    │
│  tips.jsp      → Eight universal tip cards with emoji icons      │
│  viewdata.jsp  → Scrollable data table of all submissions        │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

### Key Design Decisions

| Decision | Rationale |
|----------|-----------|
| **No database** | Simplicity — the app is a learning/demo project; in-memory storage avoids DB setup overhead. |
| **Static `List<BudgetData>`** | Thread-safe with `synchronized` blocks; shared across all user sessions. |
| **`@WebServlet` annotations** | Avoids cluttering `web.xml` with servlet mappings; modern Servlet 3.0+ standard. |
| **No JavaScript** | The entire app is server-rendered. No client-side frameworks or AJAX — keeps it pure MVC. |
| **Google Fonts via CDN** | DM Sans + Playfair Display loaded from Google's CDN for premium typography without bundling font files. |
| **Session history** | Each user's session stores their own submission history (List of BudgetData) in `HttpSession`. |

---

## 🔄 Application Flow — Step by Step

Here is the exact sequence of events from the moment a user opens the application to viewing their results:

### 1. User Opens the Application
- Browser navigates to `http://localhost:8080/SmartSaver/`
- Tomcat's `web.xml` welcome-file-list routes to `index.jsp`
- The home page renders with a hero section and budget calculator form

### 2. User Fills the Form
- **Required field:** Monthly Income (After Tax) — must be > 0
- **Optional fields (10):** Other Income, Rent/Mortgage, Groceries & Food, Transport, Utilities, Internet & Phone, Health & Medical, Education/Kids, Entertainment & Dining, Clothing & Personal, Other Expenses
- All fields accept numeric values; empty fields default to `0`

### 3. Form Submission
- The form submits via `POST` to `/calculate`
- `BudgetServlet.doPost()` is invoked

### 4. Server-Side Processing (BudgetServlet)
```
Step 4a: Parse all 12 form parameters → parseDouble() with fallback to 0
Step 4b: Create a new BudgetData object
Step 4c: Validate totalIncome > 0
         ├── If FAIL → set "error" attribute, forward back to index.jsp
         └── If PASS → continue
Step 4d: Assign unique auto-increment ID (synchronized)
Step 4e: Add to static collectedData list (synchronized)
Step 4f: Call SavingPlanGenerator.getTips(budget.getTier())
Step 4g: Set request attributes: "budget" and "tips"
Step 4h: Add to session history (List<BudgetData> in HttpSession)
Step 4i: Forward to result.jsp
```

### 5. Results Page Renders
- Summary bar: Total Income | Total Expenses | Remaining
- Tier badge with colour-coded label (Tight Budget / Balanced Budget / Strong Saver)
- Stats row: Savings Rate % | Monthly Savings | Target Range
- Expense breakdown table (only categories with amount > 0)
- 5 personalised tips numbered 01–05
- Action buttons: "Start Over" and "View Collected Data"

### 6. Data Viewer (Optional)
- Navigate to `/viewdata` or click "View Collected Data"
- `DataViewerServlet.doGet()` retrieves all records from `BudgetServlet.getCollectedData()`
- Renders a scrollable table with: ID, Date, Total Income, Total Expenses, Remaining, Savings %, Tier

---

## 🎯 Tier Classification System

Smart Saver classifies users into one of **three savings tiers** based on the ratio of remaining income to total income:

```
savingsRatio = remaining / totalIncome
             = (totalIncome − totalExpenses) / totalIncome
```

| Tier | Internal Key | Label | Savings Ratio | Colour | Target Range | Description |
|------|-------------|-------|---------------|--------|--------------|-------------|
| 🔴 **Low** | `"low"` | Tight Budget | < 15% | `#e74c3c` (Red) | 5 – 10% | User is spending most of their income; needs aggressive cost-cutting |
| 🟡 **Medium** | `"medium"` | Balanced Budget | 15% – 29.9% | `#f39c12` (Orange) | 15 – 20% | User has moderate savings; can optimise with budgeting rules |
| 🟢 **High** | `"high"` | Strong Saver | ≥ 30% | `#2ecc71` (Green) | 25 – 40% | User is in a strong financial position; should invest and grow |

### Tips Per Tier

Each tier generates **5 specific tips** via `SavingPlanGenerator.getTips(tier)`:

**🔴 Tight Budget (Low):**
1. Track every rupee — use a notebook or free app to log daily expenses.
2. Cut entertainment spending by 50% and redirect to an emergency fund.
3. Switch to a prepaid phone plan to reduce Internet & Phone costs.
4. Cook all meals at home; meal-prep on weekends to save on groceries.
5. Negotiate rent or consider shared housing to reduce your biggest expense.

**🟡 Balanced Budget (Medium):**
1. Follow the 50/30/20 rule: 50% needs, 30% wants, 20% savings.
2. Automate a fixed savings transfer on payday — pay yourself first.
3. Review subscriptions monthly; cancel anything unused for 30+ days.
4. Build a 3-month emergency fund before investing elsewhere.
5. Compare utility providers quarterly for better rates.

**🟢 Strong Saver (High):**
1. Maximize savings to 30-40% of income while you can.
2. Start a diversified investment portfolio (mutual funds, stocks, bonds).
3. Consider additional income streams: freelancing, rental property, or side business.
4. Set up separate accounts for goals: emergency, travel, retirement.
5. Increase charitable giving — it's tax-deductible and meaningful.

---

## 📄 Detailed File Reference

### Java Source Files (`src/`)

---

#### `com.smartsaver.model.BudgetData`

**File:** `src/com/smartsaver/model/BudgetData.java` (136 lines)
**Purpose:** Core data model representing a single budget submission.

| Category | Member | Type | Description |
|----------|--------|------|-------------|
| **Identity** | `id` | `int` | Auto-increment unique identifier |
| **Identity** | `date` | `String` | Timestamp formatted as `"dd MMM yyyy, hh:mm a"` |
| **Income** | `monthlyIncome` | `double` | Primary income after tax |
| **Income** | `otherIncome` | `double` | Freelance, side income, etc. |
| **Expense** | `rent` | `double` | Rent or mortgage payment |
| **Expense** | `groceries` | `double` | Groceries & food |
| **Expense** | `transport` | `double` | Transportation costs |
| **Expense** | `utilities` | `double` | Electric, gas, water bills |
| **Expense** | `internet` | `double` | Internet & phone bills |
| **Expense** | `health` | `double` | Health & medical expenses |
| **Expense** | `education` | `double` | Education / kids expenses |
| **Expense** | `entertainment` | `double` | Entertainment & dining |
| **Expense** | `clothing` | `double` | Clothing & personal items |
| **Expense** | `otherExpenses` | `double` | Miscellaneous expenses |

**Computed Methods:**

| Method | Return Type | Formula / Logic |
|--------|------------|-----------------|
| `getTotalIncome()` | `double` | `monthlyIncome + otherIncome` |
| `getTotalExpenses()` | `double` | Sum of all 10 expense fields |
| `getRemaining()` | `double` | `totalIncome − totalExpenses` |
| `getSavingsRate()` | `double` | `(remaining / totalIncome) × 100` (0 if no income) |
| `getTier()` | `String` | `"low"` (< 15%), `"medium"` (15–30%), `"high"` (≥ 30%) |
| `getTierLabel()` | `String` | `"Tight Budget"` / `"Balanced Budget"` / `"Strong Saver"` |
| `getTierColor()` | `String` | `"#e74c3c"` / `"#f39c12"` / `"#2ecc71"` |
| `getTargetRange()` | `String` | `"5 - 10%"` / `"15 - 20%"` / `"25 - 40%"` |
| `formatPKR(double)` | `String` | Static helper → `"PKR 1,500,000"` (US locale number formatting) |

**Key Implementation Details:**
- Implements `Serializable` with `serialVersionUID = 1L` for session storage compatibility.
- Constructor auto-generates the `date` field using `LocalDateTime.now()`.
- The `formatPKR()` method uses `NumberFormat.getNumberInstance(Locale.US)` for comma-separated formatting with zero decimal places.

---

#### `com.smartsaver.servlet.BudgetServlet`

**File:** `src/com/smartsaver/servlet/BudgetServlet.java` (100 lines)
**Mapped to:** `@WebServlet("/calculate")`
**Purpose:** The main controller — processes the budget form, validates input, stores data, and forwards to the results page.

**Internal State:**
- `static final List<BudgetData> collectedData` — Thread-safe in-memory storage for all submissions (shared across all sessions).
- `static int idCounter` — Auto-increment ID counter.

**Methods:**

| Method | HTTP | Description |
|--------|------|-------------|
| `doPost(request, response)` | POST | Parses form → validates → stores → generates tips → forwards to `result.jsp` |
| `doGet(request, response)` | GET | Redirects to `index.jsp` (prevents direct URL access to `/calculate`) |
| `getCollectedData()` | — | Static utility; returns a copy of all collected records (used by `DataViewerServlet`) |
| `parseDouble(String)` | — | Private helper; safely parses a string to double, returns `0` on null/empty/invalid |

**Thread Safety:**
All access to `collectedData` and `idCounter` is wrapped in `synchronized (collectedData)` blocks to prevent race conditions in multi-user environments.

**Session Management:**
After processing, the servlet stores the `BudgetData` object in `HttpSession` under the key `"history"` (a `List<BudgetData>` prepended with the latest entry).

---

#### `com.smartsaver.servlet.DataViewerServlet`

**File:** `src/com/smartsaver/servlet/DataViewerServlet.java` (27 lines)
**Mapped to:** `@WebServlet("/viewdata")`
**Purpose:** Retrieves all collected budget submissions and forwards them to the data viewer page.

| Method | HTTP | Description |
|--------|------|-------------|
| `doGet(request, response)` | GET | Calls `BudgetServlet.getCollectedData()`, sets `"allData"` attribute, forwards to `viewdata.jsp` |

---

#### `com.smartsaver.util.SavingPlanGenerator`

**File:** `src/com/smartsaver/util/SavingPlanGenerator.java` (40 lines)
**Purpose:** A stateless utility class that returns a list of 5 financial tips based on the user's savings tier.

| Method | Parameters | Returns | Description |
|--------|-----------|---------|-------------|
| `getTips(String tier)` | `"low"`, `"medium"`, or `"high"` | `List<String>` (5 items) | Returns hardcoded, curated tips for the given tier |

---

### JSP View Files (`web/`)

---

#### `index.jsp` — Home Page / Budget Calculator

**File:** `web/index.jsp` (169 lines)
**Title:** "Smart Saver — Free Financial Planner"

**Sections:**
1. **Navigation Bar** — Logo + links to Calculator (active), Plans, Tips
2. **Hero Section** — Badge ("FREE FINANCIAL PLANNER"), heading, description
3. **Budget Calculator Form** — `<form action="calculate" method="post">`
   - **Income Row:** Monthly Income (required) + Other Income
   - **Expenses Grid (5 rows × 2 columns):**
     - Rent/Mortgage | Groceries & Food
     - Transport | Utilities (Electric, Gas, Water)
     - Internet & Phone | Health & Medical
     - Education/Kids | Entertainment & Dining
     - Clothing & Personal | Other Expenses
   - **Submit Button:** "Generate my Saving Plan →"
4. **Error Display** — Conditionally shows validation errors from `request.getAttribute("error")`
5. **Footer** — SmartSaver branding + disclaimer

**Form Field Names (HTML `name` attributes):**
`monthlyIncome`, `otherIncome`, `rent`, `groceries`, `transport`, `utilities`, `internet`, `health`, `education`, `entertainment`, `clothing`, `otherExpenses`

---

#### `result.jsp` — Saving Plan Results

**File:** `web/result.jsp` (171 lines)
**Title:** "Smart Saver — Your Saving Plan"

**Server-Side Logic:**
- Retrieves `BudgetData` from `request.getAttribute("budget")`
- Retrieves `List<String>` tips from `request.getAttribute("tips")`
- Redirects to `index.jsp` if no budget data is present (prevents direct access)

**Sections:**
1. **Navigation Bar**
2. **Summary Bar** — Three key figures: Total Income | Total Expenses | Remaining (colour-coded)
3. **Saving Plan Header** — Colour-coded tier dot + tier label (e.g., "Your Saving Plan — Strong Saver")
4. **Key Stats Row** — Three stat boxes:
   - Savings Rate (percentage, tier-coloured)
   - Monthly Savings (PKR formatted)
   - Target Range (blue-coloured)
5. **Expense Breakdown Table** — Dynamically renders only categories with amount > 0
   - Columns: Category | Amount (PKR) | % of Expenses
   - Shows up to 10 rows depending on user input
6. **Personalised Tips** — Numbered 01–05 with tier-coloured numbers
7. **Action Buttons** — "← Start Over" | "View Collected Data"
8. **Footer**

---

#### `plans.jsp` — Saving Plan Tiers Overview

**File:** `web/plans.jsp` (79 lines)
**Title:** "Smart Saver — Saving Plans"

**Content:**
Three side-by-side plan cards in a responsive grid:

| Card | Colour | Target | Sample Tips |
|------|--------|--------|-------------|
| Tight Budget | Red (`#e74c3c`) | 5 – 10% | Track every rupee; Cut entertainment by 50%; Cook at home |
| Balanced Budget | Orange (`#f39c12`) | 15 – 20% | Follow the 50/30/20 rule; Automate savings; Build emergency fund |
| Strong Saver | Green (`#2ecc71`) | 25 – 40% | Maximize savings to 30-40%; Diversified investments; Goal-based accounts |

Each card has a hover animation (`translateY(-4px)`).

---

#### `tips.jsp` — Universal Financial Tips

**File:** `web/tips.jsp` (100 lines)
**Title:** "Smart Saver — Smart Saving Tips"

**Content:** Eight tip cards, each with an emoji icon, title, and description:

| # | Icon | Title | Key Message |
|---|------|-------|-------------|
| 1 | 📊 | Track Every Expense | Awareness reduces spending by 10-15% |
| 2 | 🏦 | Pay Yourself First | Automate savings on payday |
| 3 | 🛒 | The 48-Hour Rule | Wait before purchases over PKR 5,000 |
| 4 | 📱 | Review Subscriptions | Most people waste 20% of subscription spend |
| 5 | 🍳 | Meal Planning | Buy in bulk; saves up to 30% on groceries |
| 6 | ⚡ | Reduce Utility Bills | LED bulbs, unplug chargers; saves 10-20% |
| 7 | 🎯 | Set Clear Goals | Specific goals are 2x more motivating |
| 8 | 💳 | Avoid Debt Cycles | Minimum payments cost 3x long-term |

---

#### `viewdata.jsp` — Collected User Data Viewer

**File:** `web/viewdata.jsp` (95 lines)
**Title:** "Smart Saver — Collected User Data"

**Server-Side Logic:**
- Reads `List<BudgetData>` from `request.getAttribute("allData")`
- Shows record count in subtitle

**Sections:**
- **Empty State:** If no data, shows a message with a link to the Calculator
- **Data Table** (scrollable on mobile):
  - Columns: # (ID) | Date | Total Income | Total Expenses | Remaining (colour-coded) | Savings % | Tier (badge)
  - Tier badges use semi-transparent tier colour backgrounds

---

### Stylesheet (`web/css/`)

---

#### `style.css` — Complete Application Stylesheet

**File:** `web/css/style.css` (541 lines, 9.5 KB)

**Fonts:** Imported from Google Fonts CDN:
- **DM Sans** (400, 500, 600, 700) — Body text, labels, buttons
- **Playfair Display** (400, 700, italic) — Logo, headings, page titles

**Colour Palette:**

| Role | Hex Code | Usage |
|------|----------|-------|
| Background Start | `#1a2a3a` | Body gradient start (dark navy) |
| Background Mid | `#1e3a5f` | Body gradient middle |
| Background End | `#2a5478` | Body gradient end |
| Primary Text | `#ecf0f1` | Headings, values, body text |
| Secondary Text | `#8395a7` | Labels, subtitles, descriptions |
| Tertiary Text | `#a0b4c8` | Nav links, tip text |
| Muted Text | `#5a6c7e` | Placeholders, footer |
| Accent (Sky Blue) | `#7ec8e3` | Logo highlight, links, active states, buttons |
| Input Background | `#3a4a5c` | Form input fields |
| Input Prefix BG | `#2c3e50` | "PKR" prefix background |
| Tier Red | `#e74c3c` | Tight Budget tier |
| Tier Orange | `#f39c12` | Balanced Budget tier |
| Tier Green | `#2ecc71` | Strong Saver tier |
| Card Background | `rgba(236, 240, 241, 0.06)` | Glassmorphism card fill |
| Card Border | `rgba(255, 255, 255, 0.08)` | Subtle card border |

**Design System Components:**

| Component | CSS Class(es) | Key Properties |
|-----------|--------------|----------------|
| Navigation | `.navbar`, `.logo`, `.nav-links` | Flexbox, 32px gap, border-bottom active indicator |
| Hero | `.hero`, `.badge` | Centred, clamp font-size (32–56px), pill badge |
| Card | `.card` | 16px radius, 10px backdrop blur, 40px padding |
| Form | `.form-row`, `.form-group`, `.input-wrapper` | 2-column grid, "PKR" prefix, 6px radius |
| Buttons | `.btn-primary`, `.btn-secondary` | Full-width primary, inline secondary, hover transitions |
| Summary Bar | `.summary-bar`, `.summary-item` | Flexbox, centred, 12px radius, semi-transparent BG |
| Stats Row | `.stats-row`, `.stat-box` | Dark BG, 28px stat values, 10px radius |
| Plan Cards | `.plans-grid`, `.plan-card` | 3-column flex, hover translateY, icon dots |
| Tip Cards | `.tip-card` | Flex row, emoji icon, description |
| Data Table | `.data-table`, `.tier-badge` | Full-width, collapsed borders, pill badges |
| Error | `.error-msg` | Red-tinted transparent BG |
| Footer | `.footer`, `.logo-text` | Centred, subtle top border |
| Page Titles | `.page-title`, `.page-subtitle` | Playfair Display, 36px, centred |

**Responsive Breakpoint:** `@media (max-width: 600px)`
- Navbar stacks vertically
- Card padding reduces
- Form groups go full-width
- Summary/stats/plans stack vertically

---

### Configuration Files

---

#### `web.xml` — Deployment Descriptor

**File:** `web/WEB-INF/web.xml` (18 lines)
**Servlet Version:** 4.0
**Namespace:** `http://xmlns.jcp.org/xml/ns/javaee`

```xml
<display-name>Smart Saver</display-name>
<description>A free financial planner and budget calculator</description>

<welcome-file-list>
    <welcome-file>index.jsp</welcome-file>
</welcome-file-list>

<!-- Servlets are auto-registered via @WebServlet annotations -->
```

> **Note:** Servlet mappings (`/calculate`, `/viewdata`) are handled entirely by `@WebServlet` annotations in the Java source code — no additional XML configuration is needed.

---

#### `.vscode/settings.json` — VS Code Configuration

```json
{
    "java.project.referencedLibraries": [
        "lib/**/*.jar",
        "apache-tomcat-9.0.117/lib/servlet-api.jar"
    ]
}
```

This tells VS Code's Java extension where to find the `servlet-api.jar` for IntelliSense and compilation.

---

### Scripts

---

#### `start-tomcat.bat` — Start the Server

**File:** `start-tomcat.bat` (28 lines)

**What it does:**
1. Sets `TOMCAT` to the bundled Tomcat directory
2. Verifies `catalina.bat` exists
3. Sets `JAVA_HOME` to `C:\Program Files\Java\jdk-25.0.2` (if not already set)
4. Verifies `java.exe` exists at that path
5. Forces `CATALINA_HOME` and `CATALINA_BASE` to prevent system-level conflicts
6. Runs Tomcat in the **foreground** (`catalina.bat run`) so you can see logs

**Usage:** Double-click the file, or run from Command Prompt:
```cmd
start-tomcat.bat
```

---

#### `stop-tomcat.bat` — Stop the Server

**File:** `stop-tomcat.bat` (7 lines)

**What it does:**
1. Sets the same `TOMCAT`, `JAVA_HOME`, `CATALINA_HOME`, `CATALINA_BASE` variables
2. Calls `shutdown.bat` to gracefully stop the server

**Usage:**
```cmd
stop-tomcat.bat
```
Or simply press `Ctrl+C` in the terminal window where Tomcat is running.

---

## 🌐 Pages & Routes

| HTTP Method | URL Pattern | Handler | View | Description |
|-------------|-------------|---------|------|-------------|
| GET | `/` | — | `index.jsp` | Home page (welcome-file) |
| GET | `/index.jsp` | — | `index.jsp` | Budget calculator form |
| POST | `/calculate` | `BudgetServlet.doPost()` | → `result.jsp` | Process form & show results |
| GET | `/calculate` | `BudgetServlet.doGet()` | → redirect to `/index.jsp` | Prevents direct GET access |
| GET | `/plans.jsp` | — | `plans.jsp` | Saving plan tiers overview |
| GET | `/tips.jsp` | — | `tips.jsp` | Financial tips page |
| GET | `/viewdata` | `DataViewerServlet.doGet()` | → `viewdata.jsp` | View all collected data |
| GET | `/result.jsp` (direct) | — | → redirect to `index.jsp` | Guard: redirects if no data |

---

## 🚀 Setup & Installation

### Option A — One-Click (Recommended)

The project comes **fully pre-built** with compiled classes already deployed in Tomcat's `webapps/SmartSaver/` directory.

1. **Ensure Java JDK is installed** (version 8 or higher):
   ```cmd
   java -version
   ```
   If not installed, download from [Oracle JDK](https://www.oracle.com/java/technologies/downloads/) or [Adoptium](https://adoptium.net/).

2. **Double-click `start-tomcat.bat`** in the project root.

3. **Wait** until you see in the console:
   ```
   INFO [main] org.apache.catalina.startup.Catalina.start Server startup in [XXXX] milliseconds
   ```

4. **Open your browser** and navigate to:
   ```
   http://localhost:8080/SmartSaver/
   ```

5. **Done!** 🎉

---

### Option B — Manual Tomcat Deployment

If you already have your own Tomcat installation:

1. **Compile** the Java source files (see [Compilation Guide](#-compilation-guide)).

2. **Copy** the contents of the `web/` directory into your Tomcat's `webapps/SmartSaver/`:
   ```
   webapps/SmartSaver/
   ├── WEB-INF/
   │   ├── classes/com/smartsaver/...   (compiled .class files)
   │   └── web.xml
   ├── css/style.css
   ├── index.jsp
   ├── result.jsp
   ├── plans.jsp
   ├── tips.jsp
   └── viewdata.jsp
   ```

3. **Start your Tomcat** and visit `http://localhost:8080/SmartSaver/`

---

### Option C — IDE (Eclipse / IntelliJ)

#### Eclipse

1. **File → New → Dynamic Web Project** → name it `SmartSaver`
2. Set **Target Runtime** to Apache Tomcat 9.0
3. Copy `src/` contents into **Java Resources/src/**
4. Copy `web/` contents into **WebContent/** (or `webapp/`)
5. Add Tomcat server runtime to build path
6. **Right-click project → Run As → Run on Server**

#### IntelliJ IDEA

1. **File → New → Project → Java Enterprise → Web Application**
2. Copy `src/` into `src/main/java/`
3. Copy `web/` into `src/main/webapp/`
4. Configure **Tomcat** as a run configuration
5. Set the artifact deployment to the `SmartSaver` context path
6. **Run**

---

## 🔨 Compilation Guide

If you need to recompile the Java source files (e.g., after modifying them):

### Windows (Command Prompt)

```cmd
REM Navigate to the project root
cd "SmartSaver"

REM Create the output directory
mkdir web\WEB-INF\classes

REM Compile all Java files
javac -cp "apache-tomcat-9.0.117\lib\servlet-api.jar" ^
      -d web\WEB-INF\classes ^
      src\com\smartsaver\model\BudgetData.java ^
      src\com\smartsaver\util\SavingPlanGenerator.java ^
      src\com\smartsaver\servlet\BudgetServlet.java ^
      src\com\smartsaver\servlet\DataViewerServlet.java
```

### Windows (PowerShell)

```powershell
# Navigate to the project root
cd "SmartSaver"

# Create the output directory
New-Item -ItemType Directory -Force -Path "web\WEB-INF\classes"

# Compile all Java files
javac -cp "apache-tomcat-9.0.117\lib\servlet-api.jar" `
      -d "web\WEB-INF\classes" `
      src\com\smartsaver\model\BudgetData.java `
      src\com\smartsaver\util\SavingPlanGenerator.java `
      src\com\smartsaver\servlet\BudgetServlet.java `
      src\com\smartsaver\servlet\DataViewerServlet.java
```

### Linux / macOS (Bash)

```bash
mkdir -p web/WEB-INF/classes

javac -cp "apache-tomcat-9.0.117/lib/servlet-api.jar" \
      -d web/WEB-INF/classes \
      src/com/smartsaver/model/BudgetData.java \
      src/com/smartsaver/util/SavingPlanGenerator.java \
      src/com/smartsaver/servlet/BudgetServlet.java \
      src/com/smartsaver/servlet/DataViewerServlet.java
```

### After Compiling

Copy the compiled classes to the deployed webapp:

```cmd
xcopy /E /Y web\WEB-INF\classes apache-tomcat-9.0.117\webapps\SmartSaver\WEB-INF\classes\
```

> **Tip:** If Tomcat is running, you may need to restart it for changes to take effect.

---

## ▶️ Running the Application

### Method 1: Double-click Script
Simply **double-click** `start-tomcat.bat`. A terminal window will open showing the Tomcat startup logs.

### Method 2: Command Line
```cmd
cd "SmartSaver"
start-tomcat.bat
```

### Method 3: Direct Catalina Command
```cmd
set JAVA_HOME=C:\Program Files\Java\jdk-25.0.2
set CATALINA_HOME=path\to\apache-tomcat-9.0.117
set CATALINA_BASE=%CATALINA_HOME%
"%CATALINA_HOME%\bin\catalina.bat" run
```

### Verifying It Works

Once Tomcat starts, you should see:
```
INFO [main] org.apache.catalina.startup.HostConfig.deployDirectory Deployment of web application
directory [...\webapps\SmartSaver] has finished in [XXX] ms
...
INFO [main] org.apache.catalina.startup.Catalina.start Server startup in [XXXX] milliseconds
```

Then open: **http://localhost:8080/SmartSaver/**

---

## ⏹️ Stopping the Server

**Option 1:** Press `Ctrl+C` in the terminal window where Tomcat is running.

**Option 2:** Run the stop script:
```cmd
stop-tomcat.bat
```

**Option 3:** Direct shutdown command:
```cmd
"%CATALINA_HOME%\bin\shutdown.bat"
```

---

## ⚙️ Configuration & Customisation

### Changing the Currency

The default currency is **PKR (Pakistani Rupee)**. To change it:

1. **`BudgetData.java`** — Update the `formatPKR()` method:
   ```java
   // Change "PKR " to your currency symbol
   public static String formatPKR(double amount) {
       NumberFormat nf = NumberFormat.getNumberInstance(Locale.US);
       nf.setMaximumFractionDigits(0);
       return "USD " + nf.format(amount);  // or "$", "€", "£", "₹", etc.
   }
   ```

2. **All JSP files** — Find and replace the input prefix:
   ```html
   <!-- Change PKR to your currency -->
   <span class="input-prefix">USD</span>
   ```
   Files to update: `index.jsp`

3. **`tips.jsp`** — Update any PKR-specific amounts in tip descriptions.

4. **Recompile** the Java files after changing `BudgetData.java`.

### Changing the JAVA_HOME Path

Edit `start-tomcat.bat` (line 10) and `stop-tomcat.bat` (line 3):
```batch
set "JAVA_HOME=C:\path\to\your\jdk"
```

### Changing the Port

Edit `apache-tomcat-9.0.117/conf/server.xml`, find:
```xml
<Connector port="8080" ... />
```
Change `8080` to your desired port (e.g., `3000`, `9090`).

### Adjusting Tier Thresholds

Edit `BudgetData.java`, method `getTier()`:
```java
public String getTier() {
    double ratio = getTotalIncome() > 0 ? getRemaining() / getTotalIncome() : 0;
    if (ratio < 0.15) return "low";     // Change 0.15 to adjust Low/Medium boundary
    if (ratio < 0.30) return "medium";  // Change 0.30 to adjust Medium/High boundary
    return "high";
}
```

### Adding New Expense Categories

1. Add a new field in `BudgetData.java` (with getter/setter)
2. Add it to `getTotalExpenses()` calculation
3. Add a new `<div class="form-group">` in `index.jsp`
4. Add the parsing line in `BudgetServlet.java`
5. Add the display row in `result.jsp`
6. Recompile

---

## 📱 Responsive Design & Browser Support

### Responsive Breakpoints

| Viewport Width | Layout Behavior |
|---------------|-----------------|
| > 600px | Desktop: 2-column form grid, horizontal nav, 3-column plan cards |
| ≤ 600px | Mobile: Single-column form, stacked nav, stacked cards, full-width inputs |

### Responsive Adaptations (at ≤ 600px)

- Navbar switches from horizontal to **vertical** layout with 16px gap
- Card padding reduces from 36px/40px to **24px/20px**
- Form groups expand to **100% width** (single column)
- Summary bar stacks **vertically**
- Stats row stacks **vertically**
- Plans grid becomes **single column**, cards go full-width

### Browser Compatibility

| Browser | Status | Notes |
|---------|--------|-------|
| Chrome 90+ | ✅ Full support | Recommended |
| Firefox 88+ | ✅ Full support | — |
| Edge 90+ | ✅ Full support | — |
| Safari 14+ | ✅ Full support | Backdrop-filter may need `-webkit-` prefix |
| Opera 76+ | ✅ Full support | — |
| IE 11 | ❌ Not supported | No CSS grid/flexbox/backdrop-filter support |

---

## 🔒 Data Storage & Privacy

### How Data Is Stored

- **Storage Type:** In-memory (`java.util.ArrayList`)
- **Persistence:** Data exists **only** while the Tomcat server is running
- **On Server Restart:** All collected data is **permanently lost**
- **No Database:** No SQL, no files, no external storage
- **No Cookies:** The app does not use cookies for tracking (only standard `JSESSIONID` for session management)

### What Is Stored Per Submission

| Field | Example |
|-------|---------|
| ID | `1`, `2`, `3`, ... (auto-increment) |
| Date | `"17 Jun 2026, 06:05 PM"` |
| Monthly Income | `150000.0` |
| Other Income | `25000.0` |
| Rent | `40000.0` |
| Groceries | `20000.0` |
| Transport | `8000.0` |
| Utilities | `5000.0` |
| Internet | `3000.0` |
| Health | `2000.0` |
| Education | `0.0` |
| Entertainment | `5000.0` |
| Clothing | `3000.0` |
| Other Expenses | `2000.0` |

### Session Data

- Each user's `HttpSession` stores their submission history under the key `"history"`
- Sessions expire based on Tomcat's default session timeout (typically 30 minutes of inactivity)

---

## 🔧 Troubleshooting

### Common Issues

| Problem | Cause | Solution |
|---------|-------|----------|
| **"Tomcat not found"** when running `start-tomcat.bat` | Tomcat directory is missing or renamed | Ensure `apache-tomcat-9.0.117/` exists in the project root |
| **"JAVA_HOME is wrong"** | JDK not installed or path mismatch | Install JDK and update `JAVA_HOME` in `start-tomcat.bat` |
| **Port 8080 already in use** | Another process is using port 8080 | Kill the process: `netstat -aon | findstr :8080` then `taskkill /PID <pid> /F`, or change the port in `server.xml` |
| **404 Not Found at `/SmartSaver/`** | App not deployed correctly | Verify `apache-tomcat-9.0.117/webapps/SmartSaver/` contains `index.jsp` and `WEB-INF/classes/` |
| **500 Internal Server Error** | Java classes not compiled or corrupt | Recompile the source files (see [Compilation Guide](#-compilation-guide)) |
| **Blank page on `result.jsp`** | Directly accessing result.jsp without submitting form | Use the calculator form at `/index.jsp` first; direct access redirects automatically |
| **Styles not loading** | CSS path mismatch | Ensure `css/style.css` exists in the webapp root alongside `index.jsp` |
| **"Please enter a valid monthly income"** | Income field left empty or set to 0 | Enter a value greater than 0 in the "Monthly Income (After Tax)" field |
| **Data disappears after restart** | In-memory storage is volatile | This is by design; data only persists while the server is running |
| **Google Fonts not loading** | No internet connection | The app needs internet access to load DM Sans and Playfair Display fonts from Google's CDN; without it, the browser falls back to system fonts |

### Checking Tomcat Logs

Tomcat logs are stored in:
```
apache-tomcat-9.0.117/logs/
├── catalina.YYYY-MM-DD.log    # Main server log
├── localhost.YYYY-MM-DD.log   # Application-level log
└── localhost_access_log.YYYY-MM-DD.txt  # HTTP access log
```

To view real-time logs:
```cmd
type apache-tomcat-9.0.117\logs\catalina.2026-06-17.log
```

---

## 🤝 Contributing

Contributions are welcome! Here's how to get started:

1. **Fork** the repository
2. **Create a feature branch:** `git checkout -b feature/my-new-feature`
3. **Make your changes** and test locally
4. **Commit:** `git commit -m "Add: my new feature"`
5. **Push:** `git push origin feature/my-new-feature`
6. **Open a Pull Request**

### Suggested Improvements

- [ ] Add a database (MySQL / SQLite) for persistent data storage
- [ ] Add user authentication and personal dashboards
- [ ] Add charts/graphs for expense visualisation (Chart.js or similar)
- [ ] Add export to PDF / CSV functionality
- [ ] Add multi-currency support with live exchange rates
- [ ] Add dark/light theme toggle
- [ ] Migrate to Spring Boot for modern Java development
- [ ] Add unit tests with JUnit
- [ ] Add input sanitisation to prevent XSS
- [ ] Deploy to a cloud platform (Heroku, AWS, Railway)

---

## 📜 License

This project is open-source and available for personal and educational use. No specific license has been declared — please contact the author for commercial use inquiries.

---

## ⚠️ Disclaimer

> **Smart Saver is NOT financial advice.** It is a free educational tool and budget calculator. All saving tips are general suggestions and may not apply to your specific financial situation. Always consult a qualified financial advisor before making major financial decisions.

---

<div align="center">

**Built with ❤️ using Java Servlets, JSP, and Vanilla CSS**

*Smart Saver — Your money, working SMARTER every month.*

</div>
