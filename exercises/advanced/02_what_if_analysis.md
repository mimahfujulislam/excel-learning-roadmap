# What-If Analysis: Goal Seek, Scenarios, Data Tables — Exercises

Level: **Advanced (Levels 7–10 – Data Management, Visualization, Pivot Tables & Advanced Excel)** · 5 exercises · [⬅ Back to advanced exercises](README.md) · [📘 Learn this topic first](../../data-analysis/06_what_if_analysis.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX195](#ex195) | Goal Seek a sales price | ⭐⭐ Medium | Goal Seek |
| [EX196](#ex196) | Goal Seek a loan payment | ⭐⭐⭐ Challenging | Goal Seek + PMT |
| [EX197](#ex197) | One-variable data table | ⭐⭐⭐ Challenging | Data Table (one variable) |
| [EX198](#ex198) | Two-variable data table | ⭐⭐⭐ Challenging | Data Table (two variables) |
| [EX199](#ex199) | Scenario Manager for a sales forecast | ⭐⭐⭐ Challenging | Scenario Manager |

---

<a id="ex195"></a>
### EX195 · Goal Seek a sales price

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | Goal Seek |

**Problem**

A product costs 140 and you need a **35 % margin**. In B1 put cost 140, in B2 a trial price 180, in B3 `=(B2-B1)/B2`. Use Goal Seek to find the price that makes B3 = 35 %.

**Expected output:** The required price.

➡️ **Solution:** [EX195 solution](../../solutions/advanced/EX195_goal_seek_a_sales_price.md)

---

<a id="ex196"></a>
### EX196 · Goal Seek a loan payment

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | Goal Seek + PMT |

**Problem**

You can afford a monthly repayment of **$450** over **60 months** at **7 % per year**. Use `=PMT(B2/12,B3,-B1)` and Goal Seek to find the largest loan amount (B1).

**Expected output:** A loan amount.

➡️ **Solution:** [EX196 solution](../../solutions/advanced/EX196_goal_seek_a_loan_payment.md)

---

<a id="ex197"></a>
### EX197 · One-variable data table

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | Data Table (one variable) |

**Problem**

Build a table showing the monthly payment of a 25,000 loan over 60 months for interest rates 4 %, 5 % … 10 %.

**Expected output:** Seven monthly payments.

➡️ **Solution:** [EX197 solution](../../solutions/advanced/EX197_one_variable_data_table.md)

---

<a id="ex198"></a>
### EX198 · Two-variable data table

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | Data Table (two variables) |

**Problem**

Extend the previous model: rates 4–10 % down the side, terms 36/48/60/72 months across the top.

**Expected output:** A 7 × 4 grid of payments.

➡️ **Solution:** [EX198 solution](../../solutions/advanced/EX198_two_variable_data_table.md)

---

<a id="ex199"></a>
### EX199 · Scenario Manager for a sales forecast

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Scenario Manager |

**Problem**

Model next-year revenue = 2025 revenue × (1 + growth) × (1 − returns rate). Create scenarios **Pessimistic** (2 %, 8 %), **Base** (6 %, 5 %), **Optimistic** (12 %, 3 %) and a Scenario Summary.

**Expected output:** A summary sheet comparing the three scenarios.

➡️ **Solution:** [EX199 solution](../../solutions/advanced/EX199_scenario_manager_for_a_sales_forecast.md)
