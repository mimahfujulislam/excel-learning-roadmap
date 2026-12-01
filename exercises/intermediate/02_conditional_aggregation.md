# SUMIF(S), COUNTIF(S), AVERAGEIF(S), MAXIFS/MINIFS — Exercises

Level: **Intermediate (Levels 3–6 – Logical, Text, Date & Lookup Functions)** · 20 exercises · [⬅ Back to intermediate exercises](README.md) · [📘 Learn this topic first](../../formulas-and-functions/logical-functions/03_conditional_aggregation.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX088](#ex088) | Revenue of the East region | ⭐ Easy | SUMIF |
| [EX089](#ex089) | Revenue by category from a criteria cell | ⭐ Easy | SUMIF with cell criteria |
| [EX090](#ex090) | Count cancelled orders | ⭐ Easy | COUNTIF |
| [EX091](#ex091) | Count orders of 1,000 or more | ⭐ Easy | COUNTIF with operators |
| [EX092](#ex092) | West furniture revenue | ⭐⭐ Medium | SUMIFS |
| [EX093](#ex093) | Q1 revenue (date range) | ⭐⭐ Medium | SUMIFS with dates |
| [EX094](#ex094) | Delivered orders of one rep | ⭐ Easy | COUNTIFS |
| [EX095](#ex095) | Average IT salary | ⭐ Easy | AVERAGEIF |
| [EX096](#ex096) | Average salary of active sales staff | ⭐⭐ Medium | AVERAGEIFS |
| [EX097](#ex097) | Top performers | ⭐ Easy | COUNTIF |
| [EX098](#ex098) | Hotel spending (wildcards) | ⭐⭐ Medium | SUMIF with wildcards |
| [EX099](#ex099) | Strong math students in 10-A | ⭐ Easy | COUNTIFS |
| [EX100](#ex100) | Average score by gender | ⭐ Easy | AVERAGEIF |
| [EX101](#ex101) | Approved marketing spend | ⭐ Easy | SUMIFS |
| [EX102](#ex102) | Regional revenue summary table | ⭐⭐ Medium | SUMIF with absolute ranges |
| [EX103](#ex103) | Monthly revenue trend | ⭐⭐⭐ Challenging | SUMIFS + EOMONTH |
| [EX104](#ex104) | Largest order in South, lowest IT salary | ⭐⭐ Medium | MAXIFS & MINIFS |
| [EX105](#ex105) | Non-card payments | ⭐ Easy | COUNTIF with <> |
| [EX106](#ex106) | Budget vs actual variance | ⭐⭐⭐ Challenging | SUMIFS across two sheets |
| [EX107](#ex107) | Customer segment share | ⭐ Easy | COUNTIF ÷ COUNTA |

---

<a id="ex088"></a>
### EX088 · Revenue of the East region

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUMIF |

**Problem**

Total revenue for Region = `East`.

**Expected output:** One currency value.

➡️ **Solution:** [EX088 solution](../../solutions/intermediate/EX088_revenue_of_the_east_region.md)

---

<a id="ex089"></a>
### EX089 · Revenue by category from a criteria cell

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUMIF with cell criteria |

**Problem**

Type `Electronics` in a cell (e.g. Q2) and write a SUMIF that uses that cell as the criteria.

**Expected output:** Electronics revenue; changes when Q2 changes.

➡️ **Solution:** [EX089 solution](../../solutions/intermediate/EX089_revenue_by_category_from_a_criteria_cell.md)

---

<a id="ex090"></a>
### EX090 · Count cancelled orders

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | COUNTIF |

**Problem**

How many orders have OrderStatus = `Cancelled`?

**Expected output:** Whole number.

➡️ **Solution:** [EX090 solution](../../solutions/intermediate/EX090_count_cancelled_orders.md)

---

<a id="ex091"></a>
### EX091 · Count orders of 1,000 or more

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | COUNTIF with operators |

**Problem**

Count orders whose Revenue is **≥ 1,000**.

**Expected output:** Whole number.

➡️ **Solution:** [EX091 solution](../../solutions/intermediate/EX091_count_orders_of_1_000_or_more.md)

---

<a id="ex092"></a>
### EX092 · West furniture revenue

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUMIFS |

**Problem**

Total revenue where Region = `West` **and** Category = `Furniture`.

**Expected output:** Currency value.

➡️ **Solution:** [EX092 solution](../../solutions/intermediate/EX092_west_furniture_revenue.md)

---

<a id="ex093"></a>
### EX093 · Q1 revenue (date range)

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUMIFS with dates |

**Problem**

Total revenue for orders dated **1-Jan-2025 to 31-Mar-2025**.

**Expected output:** Currency value.

➡️ **Solution:** [EX093 solution](../../solutions/intermediate/EX093_q1_revenue_date_range.md)

---

<a id="ex094"></a>
### EX094 · Delivered orders of one rep

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | COUNTIFS |

**Problem**

How many **Delivered** orders did **Grace Liu** handle?

**Expected output:** Whole number.

➡️ **Solution:** [EX094 solution](../../solutions/intermediate/EX094_delivered_orders_of_one_rep.md)

---

<a id="ex095"></a>
### EX095 · Average IT salary

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | AVERAGEIF |

**Problem**

Average salary of employees in the **IT** department.

**Expected output:** Currency value.

➡️ **Solution:** [EX095 solution](../../solutions/intermediate/EX095_average_it_salary.md)

---

<a id="ex096"></a>
### EX096 · Average salary of active sales staff

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | AVERAGEIFS |

**Problem**

Average salary of **Active** employees in **Sales**.

**Expected output:** Currency value.

➡️ **Solution:** [EX096 solution](../../solutions/intermediate/EX096_average_salary_of_active_sales_staff.md)

---

<a id="ex097"></a>
### EX097 · Top performers

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | COUNTIF |

**Problem**

How many employees have PerformanceRating = 5, and how many have 4 or higher?

**Expected output:** Two whole numbers.

➡️ **Solution:** [EX097 solution](../../solutions/intermediate/EX097_top_performers.md)

---

<a id="ex098"></a>
### EX098 · Hotel spending (wildcards)

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Expenses`](../../datasets/finance_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUMIF with wildcards |

**Problem**

Total expense Amount where the Vendor name contains `Hotel`.

**Expected output:** Currency value.

➡️ **Solution:** [EX098 solution](../../solutions/intermediate/EX098_hotel_spending_wildcards.md)

---

<a id="ex099"></a>
### EX099 · Strong math students in 10-A

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | COUNTIFS |

**Problem**

Count students in class **10-A** with a Math score of **80 or more**.

**Expected output:** Whole number.

➡️ **Solution:** [EX099 solution](../../solutions/intermediate/EX099_strong_math_students_in_10_a.md)

---

<a id="ex100"></a>
### EX100 · Average score by gender

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | AVERAGEIF |

**Problem**

Average **English** score for Female and for Male students.

**Expected output:** Two numbers.

➡️ **Solution:** [EX100 solution](../../solutions/intermediate/EX100_average_score_by_gender.md)

---

<a id="ex101"></a>
### EX101 · Approved marketing spend

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Expenses`](../../datasets/finance_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUMIFS |

**Problem**

Total **Approved** expenses for the **Marketing** department.

**Expected output:** Currency value.

➡️ **Solution:** [EX101 solution](../../solutions/intermediate/EX101_approved_marketing_spend.md)

---

<a id="ex102"></a>
### EX102 · Regional revenue summary table

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUMIF with absolute ranges |

**Problem**

On a new sheet list North, South, East, West in A2:A5 and write **one** SUMIF in B2 that can be copied down to give each region's revenue.

**Expected output:** A 4-row summary whose total equals total revenue.

➡️ **Solution:** [EX102 solution](../../solutions/intermediate/EX102_regional_revenue_summary_table.md)

---

<a id="ex103"></a>
### EX103 · Monthly revenue trend

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUMIFS + EOMONTH |

**Problem**

Build a month table: first-of-month dates `1-Jan-2025 … 1-Dec-2025` in A2:A13. In B2 sum the revenue for each month using SUMIFS with `A2` and `EOMONTH(A2,0)`.

**Expected output:** 12 monthly totals.

➡️ **Solution:** [EX103 solution](../../solutions/intermediate/EX103_monthly_revenue_trend.md)

---

<a id="ex104"></a>
### EX104 · Largest order in South, lowest IT salary

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv), [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | MAXIFS & MINIFS |

**Problem**

Use MAXIFS to find the largest single revenue in the **South**, and MINIFS for the lowest salary in **IT**.

**Expected output:** Two currency values.

➡️ **Solution:** [EX104 solution](../../solutions/intermediate/EX104_largest_order_in_south_lowest_it_salary.md)

---

<a id="ex105"></a>
### EX105 · Non-card payments

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | COUNTIF with <> |

**Problem**

Count orders **not** paid by Credit Card.

**Expected output:** Whole number.

➡️ **Solution:** [EX105 solution](../../solutions/intermediate/EX105_non_card_payments.md)

---

<a id="ex106"></a>
### EX106 · Budget vs actual variance

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Expenses`](../../datasets/finance_data.csv), [`Budget`](../../datasets/department_budget.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUMIFS across two sheets |

**Problem**

For **Finance + Travel**: Actual (all expense claims) − Budget. A positive result means over budget.

**Expected output:** A currency value (positive or negative).

➡️ **Solution:** [EX106 solution](../../solutions/intermediate/EX106_budget_vs_actual_variance.md)

---

<a id="ex107"></a>
### EX107 · Customer segment share

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | COUNTIF ÷ COUNTA |

**Problem**

What percentage of customers are in the **Corporate** segment?

**Expected output:** A percentage.

➡️ **Solution:** [EX107 solution](../../solutions/intermediate/EX107_customer_segment_share.md)
