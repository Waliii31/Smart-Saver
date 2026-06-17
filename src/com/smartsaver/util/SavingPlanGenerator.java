package com.smartsaver.util;

import java.util.ArrayList;
import java.util.List;

public class SavingPlanGenerator {

    public static List<String> getTips(String tier) {
        List<String> tips = new ArrayList<>();

        switch (tier) {
            case "low":
                tips.add("Track every rupee — use a notebook or free app to log daily expenses.");
                tips.add("Cut entertainment spending by 50% and redirect to an emergency fund.");
                tips.add("Switch to a prepaid phone plan to reduce Internet & Phone costs.");
                tips.add("Cook all meals at home; meal-prep on weekends to save on groceries.");
                tips.add("Negotiate rent or consider shared housing to reduce your biggest expense.");
                break;

            case "medium":
                tips.add("Follow the 50/30/20 rule: 50% needs, 30% wants, 20% savings.");
                tips.add("Automate a fixed savings transfer on payday — pay yourself first.");
                tips.add("Review subscriptions monthly; cancel anything unused for 30+ days.");
                tips.add("Build a 3-month emergency fund before investing elsewhere.");
                tips.add("Compare utility providers quarterly for better rates.");
                break;

            case "high":
                tips.add("Maximize savings to 30-40% of income while you can.");
                tips.add("Start a diversified investment portfolio (mutual funds, stocks, bonds).");
                tips.add("Consider additional income streams: freelancing, rental property, or side business.");
                tips.add("Set up separate accounts for goals: emergency, travel, retirement.");
                tips.add("Increase charitable giving — it's tax-deductible and meaningful.");
                break;
        }

        return tips;
    }
}
