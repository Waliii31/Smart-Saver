package com.smartsaver.model;

import java.io.Serializable;
import java.text.NumberFormat;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.Locale;

public class BudgetData implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private String date;
    private double monthlyIncome;
    private double otherIncome;
    private double rent;
    private double groceries;
    private double transport;
    private double utilities;
    private double internet;
    private double health;
    private double education;
    private double entertainment;
    private double clothing;
    private double otherExpenses;

    public BudgetData() {
        this.date = LocalDateTime.now().format(DateTimeFormatter.ofPattern("dd MMM yyyy, hh:mm a"));
    }

    // ---- Computed Fields ----

    public double getTotalIncome() {
        return monthlyIncome + otherIncome;
    }

    public double getTotalExpenses() {
        return rent + groceries + transport + utilities + internet
             + health + education + entertainment + clothing + otherExpenses;
    }

    public double getRemaining() {
        return getTotalIncome() - getTotalExpenses();
    }

    public double getSavingsRate() {
        if (getTotalIncome() == 0) return 0;
        return (getRemaining() / getTotalIncome()) * 100;
    }

    public String getTier() {
        double ratio = getTotalIncome() > 0 ? getRemaining() / getTotalIncome() : 0;
        if (ratio < 0.15) return "low";
        if (ratio < 0.30) return "medium";
        return "high";
    }

    public String getTierLabel() {
        switch (getTier()) {
            case "low":    return "Tight Budget";
            case "medium": return "Balanced Budget";
            case "high":   return "Strong Saver";
            default:       return "Unknown";
        }
    }

    public String getTierColor() {
        switch (getTier()) {
            case "low":    return "#e74c3c";
            case "medium": return "#f39c12";
            case "high":   return "#2ecc71";
            default:       return "#8395a7";
        }
    }

    public String getTargetRange() {
        switch (getTier()) {
            case "low":    return "5 - 10%";
            case "medium": return "15 - 20%";
            case "high":   return "25 - 40%";
            default:       return "N/A";
        }
    }

    public static String formatPKR(double amount) {
        NumberFormat nf = NumberFormat.getNumberInstance(Locale.US);
        nf.setMaximumFractionDigits(0);
        return "PKR " + nf.format(amount);
    }

    // ---- Getters and Setters ----

    public int getId()                    { return id; }
    public void setId(int id)             { this.id = id; }

    public String getDate()               { return date; }
    public void setDate(String date)      { this.date = date; }

    public double getMonthlyIncome()             { return monthlyIncome; }
    public void setMonthlyIncome(double v)       { this.monthlyIncome = v; }

    public double getOtherIncome()               { return otherIncome; }
    public void setOtherIncome(double v)         { this.otherIncome = v; }

    public double getRent()                      { return rent; }
    public void setRent(double v)                { this.rent = v; }

    public double getGroceries()                 { return groceries; }
    public void setGroceries(double v)           { this.groceries = v; }

    public double getTransport()                 { return transport; }
    public void setTransport(double v)           { this.transport = v; }

    public double getUtilities()                 { return utilities; }
    public void setUtilities(double v)           { this.utilities = v; }

    public double getInternet()                  { return internet; }
    public void setInternet(double v)            { this.internet = v; }

    public double getHealth()                    { return health; }
    public void setHealth(double v)              { this.health = v; }

    public double getEducation()                 { return education; }
    public void setEducation(double v)           { this.education = v; }

    public double getEntertainment()             { return entertainment; }
    public void setEntertainment(double v)       { this.entertainment = v; }

    public double getClothing()                  { return clothing; }
    public void setClothing(double v)            { this.clothing = v; }

    public double getOtherExpenses()             { return otherExpenses; }
    public void setOtherExpenses(double v)       { this.otherExpenses = v; }
}
