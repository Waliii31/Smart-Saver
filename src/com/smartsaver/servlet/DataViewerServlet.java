package com.smartsaver.servlet;

import com.smartsaver.model.BudgetData;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/viewdata")
public class DataViewerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<BudgetData> allData = BudgetServlet.getCollectedData();
        request.setAttribute("allData", allData);
        request.getRequestDispatcher("/viewdata.jsp").forward(request, response);
    }
}
