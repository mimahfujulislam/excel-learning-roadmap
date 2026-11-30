# SUMIF, SUMIFS, COUNTIF, COUNTIFS, AVERAGEIF, AVERAGEIFS, MAXIFS and MINIFS

[⬅ Previous: IFERROR & IFNA](02_iferror_ifna.md) · [Level 3 overview](README.md) · [Next: Conditional Formatting ➡](04_conditional_formatting.md)

These functions answer the most common business questions: *How much did the East region sell? How many orders were cancelled? What is the average salary in IT?*

## Single condition: SUMIF, COUNTIF, AVERAGEIF

```excel
SUMIF(range, criteria, [sum_range])
COUNTIF(range, criteria)
AVERAGEIF(range, criteria, [average_range])
```

- **range** – the cells to test.
- **criteria** – the condition (in quotes when it's text or contains an operator).
- **sum_range / average_range** – the cells to add/average (same size as `range`).

| Question | Formula | Result |
|---|---|---|
| East revenue | `=SUMIF(Sales!G2:G1001,"East",Sales!L2:L1001)` | 255,927.21 |
| Cancelled orders | `=COUNTIF(Sales!N2:N1001,"Cancelled")` | 38 |
| Orders ≥ 1,000 | `=COUNTIF(Sales!L2:L1001,">=1000")` | 304 |
| Average IT salary | `=AVERAGEIF(Employees!E2:E151,"IT",Employees!J2:J151)` | 63,204.17 |

## Multiple conditions: SUMIFS, COUNTIFS, AVERAGEIFS, MAXIFS, MINIFS

```excel
SUMIFS(sum_range, criteria_range1, criteria1, [criteria_range2, criteria2], …)
COUNTIFS(criteria_range1, criteria1, [criteria_range2, criteria2], …)
AVERAGEIFS(average_range, criteria_range1, criteria1, …)
MAXIFS(max_range, criteria_range1, criteria1, …)        Excel 2019+
MINIFS(min_range, criteria_range1, criteria1, …)        Excel 2019+
```

> ⚠️ In the **-IFS** functions the range to add comes **first**; in SUMIF it comes **last**. All conditions are combined with **AND**.

```excel
=SUMIFS(Sales!L2:L1001, Sales!G2:G1001,"West", Sales!F2:F1001,"Furniture")      → 33,621.25
=COUNTIFS(Sales!H2:H1001,"Grace Liu", Sales!N2:N1001,"Delivered")
=AVERAGEIFS(Employees!J2:J151, Employees!E2:E151,"Sales", Employees!L2:L151,"Active")
=MAXIFS(Sales!L2:L1001, Sales!G2:G1001,"South")
```

## Writing criteria

| Criteria | Matches |
|---|---|
| `"East"` | exactly East (not case-sensitive) |
| `"<>East"` | everything except East |
| `">=1000"` | numbers ≥ 1000 |
| `">="&Q1` | ≥ the value in cell Q1 (operator in quotes, joined with `&`) |
| `Q1` | equal to the value in Q1 |
| `">="&DATE(2025,1,1)` | dates on or after 1-Jan-2025 |
| `"*Hotel*"` | text containing *Hotel* (`*` = any characters) |
| `"P00?"` | P001…P009 (`?` = one character) |
| `""` | empty cells |
| `"<>"` | non-empty cells |

### Date ranges

Use the same column twice — once for the start, once for the end:

```excel
=SUMIFS(Sales!L2:L1001, Sales!B2:B1001,">="&DATE(2025,1,1), Sales!B2:B1001,"<="&DATE(2025,3,31))   Q1 revenue
```

## Step-by-step: a regional summary table

1. New sheet. In A1 type `Region`, B1 `Revenue`, C1 `Orders`, D1 `Avg order`.
2. A2:A5: North, South, East, West.
3. B2: `=SUMIF(Sales!$G$2:$G$1001,$A2,Sales!$L$2:$L$1001)`
4. C2: `=COUNTIF(Sales!$G$2:$G$1001,$A2)`
5. D2: `=B2/C2`
6. Select B2:D2 and copy down to row 5. Add a total row with SUM.

Because the ranges are absolute and the criteria cell `$A2` is relative by row, the same formulas work for every region. Expected revenue: North 226,208.37 · South 194,401.17 · East 255,927.21 · West 231,970.40.

### Monthly version with EOMONTH

With first-of-month dates in A2:A13:

```excel
=SUMIFS(Sales!$L$2:$L$1001, Sales!$B$2:$B$1001,">="&A2, Sales!$B$2:$B$1001,"<="&EOMONTH(A2,0))
```

## OR logic

SUMIFS only does AND. For OR, add two SUMIFS (or use an array constant):

```excel
=SUMIF(Sales!G2:G1001,"North",Sales!L2:L1001)+SUMIF(Sales!G2:G1001,"South",Sales!L2:L1001)
=SUM(SUMIF(Sales!G2:G1001,{"North","South"},Sales!L2:L1001))
```

## Common mistakes

| Mistake | Fix |
|---|---|
| Ranges of different sizes | All ranges must have the same number of rows |
| `">=Q1"` (cell inside the quotes) | `">="&Q1` |
| Criteria with trailing spaces in the data (`"East "`) | Clean data with TRIM |
| Swapping argument order between SUMIF and SUMIFS | SUMIFS starts with sum_range |
| Relative ranges copied down | Lock with `$` |

## Real-world uses

Sales by region/product/month, budget vs actual by department, headcount by department, average score by class, number of overdue invoices, monthly trend tables for charts.

## Practice

<!-- EXERCISES:i2 -->
Exercises for this topic — [SUMIF(S), COUNTIF(S), AVERAGEIF(S), MAXIFS/MINIFS](../../exercises/intermediate/02_conditional_aggregation.md) (20 exercises):

- [EX088 · Revenue of the East region](../../exercises/intermediate/02_conditional_aggregation.md#ex088) ⭐ — [solution](../../solutions/intermediate/EX088_revenue_of_the_east_region.md)
- [EX089 · Revenue by category from a criteria cell](../../exercises/intermediate/02_conditional_aggregation.md#ex089) ⭐ — [solution](../../solutions/intermediate/EX089_revenue_by_category_from_a_criteria_cell.md)
- [EX090 · Count cancelled orders](../../exercises/intermediate/02_conditional_aggregation.md#ex090) ⭐ — [solution](../../solutions/intermediate/EX090_count_cancelled_orders.md)
- [EX091 · Count orders of 1,000 or more](../../exercises/intermediate/02_conditional_aggregation.md#ex091) ⭐ — [solution](../../solutions/intermediate/EX091_count_orders_of_1_000_or_more.md)
- [EX092 · West furniture revenue](../../exercises/intermediate/02_conditional_aggregation.md#ex092) ⭐⭐ — [solution](../../solutions/intermediate/EX092_west_furniture_revenue.md)
- [EX093 · Q1 revenue (date range)](../../exercises/intermediate/02_conditional_aggregation.md#ex093) ⭐⭐ — [solution](../../solutions/intermediate/EX093_q1_revenue_date_range.md)
- [EX094 · Delivered orders of one rep](../../exercises/intermediate/02_conditional_aggregation.md#ex094) ⭐ — [solution](../../solutions/intermediate/EX094_delivered_orders_of_one_rep.md)
- [EX095 · Average IT salary](../../exercises/intermediate/02_conditional_aggregation.md#ex095) ⭐ — [solution](../../solutions/intermediate/EX095_average_it_salary.md)
- [EX096 · Average salary of active sales staff](../../exercises/intermediate/02_conditional_aggregation.md#ex096) ⭐⭐ — [solution](../../solutions/intermediate/EX096_average_salary_of_active_sales_staff.md)
- [EX097 · Top performers](../../exercises/intermediate/02_conditional_aggregation.md#ex097) ⭐ — [solution](../../solutions/intermediate/EX097_top_performers.md)
- [EX098 · Hotel spending (wildcards)](../../exercises/intermediate/02_conditional_aggregation.md#ex098) ⭐⭐ — [solution](../../solutions/intermediate/EX098_hotel_spending_wildcards.md)
- [EX099 · Strong math students in 10-A](../../exercises/intermediate/02_conditional_aggregation.md#ex099) ⭐ — [solution](../../solutions/intermediate/EX099_strong_math_students_in_10_a.md)
- [EX100 · Average score by gender](../../exercises/intermediate/02_conditional_aggregation.md#ex100) ⭐ — [solution](../../solutions/intermediate/EX100_average_score_by_gender.md)
- [EX101 · Approved marketing spend](../../exercises/intermediate/02_conditional_aggregation.md#ex101) ⭐ — [solution](../../solutions/intermediate/EX101_approved_marketing_spend.md)
- [EX102 · Regional revenue summary table](../../exercises/intermediate/02_conditional_aggregation.md#ex102) ⭐⭐ — [solution](../../solutions/intermediate/EX102_regional_revenue_summary_table.md)
- [EX103 · Monthly revenue trend](../../exercises/intermediate/02_conditional_aggregation.md#ex103) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX103_monthly_revenue_trend.md)
- [EX104 · Largest order in South, lowest IT salary](../../exercises/intermediate/02_conditional_aggregation.md#ex104) ⭐⭐ — [solution](../../solutions/intermediate/EX104_largest_order_in_south_lowest_it_salary.md)
- [EX105 · Non-card payments](../../exercises/intermediate/02_conditional_aggregation.md#ex105) ⭐ — [solution](../../solutions/intermediate/EX105_non_card_payments.md)
- [EX106 · Budget vs actual variance](../../exercises/intermediate/02_conditional_aggregation.md#ex106) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX106_budget_vs_actual_variance.md)
- [EX107 · Customer segment share](../../exercises/intermediate/02_conditional_aggregation.md#ex107) ⭐ — [solution](../../solutions/intermediate/EX107_customer_segment_share.md)
<!-- /EXERCISES -->

[Next: Conditional Formatting ➡](04_conditional_formatting.md)
