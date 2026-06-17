package com.smartsaver.servlet;

import com.smartsaver.model.BudgetData;
import com.smartsaver.util.SavingPlanGenerator;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/calculate")
public class BudgetServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // In-memory storage for collected user data (shared across all sessions)
    private static final List<BudgetData> collectedData = new ArrayList<>();
    private static int idCounter = 0;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Parse form fields (default to 0 if blank)
        BudgetData data = new BudgetData();
        data.setMonthlyIncome(parseDouble(request.getParameter("monthlyIncome")));
        data.setOtherIncome(parseDouble(request.getParameter("otherIncome")));
        data.setRent(parseDouble(request.getParameter("rent")));
        data.setGroceries(parseDouble(request.getParameter("groceries")));
        data.setTransport(parseDouble(request.getParameter("transport")));
        data.setUtilities(parseDouble(request.getParameter("utilities")));
        data.setInternet(parseDouble(request.getParameter("internet")));
        data.setHealth(parseDouble(request.getParameter("health")));
        data.setEducation(parseDouble(request.getParameter("education")));
        data.setEntertainment(parseDouble(request.getParameter("entertainment")));
        data.setClothing(parseDouble(request.getParameter("clothing")));
        data.setOtherExpenses(parseDouble(request.getParameter("otherExpenses")));

        // Validate: income is required
        if (data.getTotalIncome() <= 0) {
            request.setAttribute("error", "Please enter a valid monthly income.");
            request.getRequestDispatcher("/index.jsp").forward(request, response);
            return;
        }

        // Store the record
        synchronized (collectedData) {
            data.setId(++idCounter);
            collectedData.add(data);
        }

        // Generate tips
        List<String> tips = SavingPlanGenerator.getTips(data.getTier());

        // Set attributes for result page
        request.setAttribute("budget", data);
        request.setAttribute("tips", tips);

        // Store in session for history
        HttpSession session = request.getSession();
        @SuppressWarnings("unchecked")
        List<BudgetData> sessionHistory = (List<BudgetData>) session.getAttribute("history");
        if (sessionHistory == null) {
            sessionHistory = new ArrayList<>();
        }
        sessionHistory.add(0, data);
        session.setAttribute("history", sessionHistory);

        request.getRequestDispatcher("/result.jsp").forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect GET requests to the home page
        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }

    // Utility: get all collected data (for the data viewer servlet)
    public static List<BudgetData> getCollectedData() {
        synchronized (collectedData) {
            return new ArrayList<>(collectedData);
        }
    }

    private double parseDouble(String value) {
        if (value == null || value.trim().isEmpty()) return 0;
        try {
            return Double.parseDouble(value.trim());
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}


