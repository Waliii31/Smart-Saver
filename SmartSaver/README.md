# Smart Saver — Java Web Application

A free financial planner and budget calculator built with **Java Servlets** and **JSP**.

---

## Project Structure

```
SmartSaver/
├── src/
│   └── com/smartsaver/
│       ├── model/
│       │   └── BudgetData.java          # Data model (income, expenses, computed fields)
│       ├── servlet/
│       │   ├── BudgetServlet.java        # Handles form submission (/calculate)
│       │   └── DataViewerServlet.java    # Displays collected data (/viewdata)
│       └── util/
│           └── SavingPlanGenerator.java  # Generates tier-based saving tips
├── web/
│   ├── WEB-INF/
│   │   └── web.xml                      # Deployment descriptor
│   ├── css/
│   │   └── style.css                    # Full stylesheet
│   ├── index.jsp                        # Home page — budget calculator form
│   ├── result.jsp                       # Saving plan results
│   ├── plans.jsp                        # Saving plan tiers overview
│   ├── tips.jsp                         # Financial tips page
│   └── viewdata.jsp                     # Collected user data viewer
└── README.md
```

---

## Requirements

- **Java JDK** 8 or higher
- **Apache Tomcat** 9+ (or any Servlet 4.0 compatible container)
- **javax.servlet-api** (included with Tomcat)

---

## Setup Instructions

### Option A: Using Apache Tomcat directly

1. **Copy the project** into Tomcat's `webapps` directory:
   ```
   webapps/SmartSaver/
   ├── WEB-INF/
   │   ├── web.xml
   │   ├── classes/
   │   │   └── com/smartsaver/...    (compiled .class files)
   │   └── lib/
   ├── css/
   │   └── style.css
   ├── index.jsp
   ├── result.jsp
   ├── plans.jsp
   ├── tips.jsp
   └── viewdata.jsp
   ```

2. **Compile the Java files**:
   ```bash
   # From the project root
   mkdir -p web/WEB-INF/classes

   javac -cp "/path/to/tomcat/lib/servlet-api.jar" \
         -d web/WEB-INF/classes \
         src/com/smartsaver/model/BudgetData.java \
         src/com/smartsaver/util/SavingPlanGenerator.java \
         src/com/smartsaver/servlet/BudgetServlet.java \
         src/com/smartsaver/servlet/DataViewerServlet.java
   ```

3. **Deploy**: Copy the `web/` folder contents into `webapps/SmartSaver/`

4. **Start Tomcat** and visit: `http://localhost:8080/SmartSaver/`

### Option B: Using an IDE (Eclipse / IntelliJ)

1. **Eclipse**: File → New → Dynamic Web Project → name it `SmartSaver`
   - Copy `src/` contents into `Java Resources/src/`
   - Copy `web/` contents into `WebContent/` (or `webapp/`)
   - Add Tomcat server runtime to build path
   - Run on Server

2. **IntelliJ**: File → New → Project → Java Enterprise → Web Application
   - Copy `src/` into `src/main/java/`
   - Copy `web/` into `src/main/webapp/`
   - Configure Tomcat artifact and run

---

## How It Works

1. User fills in income and expense fields on `index.jsp`
2. Form submits to `BudgetServlet` (`/calculate`) via POST
3. Servlet creates a `BudgetData` object, stores it in memory, generates tips
4. User is forwarded to `result.jsp` with their personalized saving plan
5. All submissions are viewable at `/viewdata` (collected user data)

---

## Pages

| URL              | Description                          |
|------------------|--------------------------------------|
| `/`              | Budget calculator (home page)        |
| `/calculate`     | POST endpoint — processes the form   |
| `/plans.jsp`     | Saving plan tiers overview           |
| `/tips.jsp`      | Financial saving tips                |
| `/viewdata`      | View all collected user submissions  |

---

## Currency

All amounts are in **PKR** (Pakistani Rupee). To change the currency, update:
- `BudgetData.formatPKR()` method
- Input prefixes in JSP files
- CSS placeholder text
