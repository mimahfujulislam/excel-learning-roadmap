# SUM, AVERAGE, MIN, MAX, COUNT, COUNTA and COUNTBLANK

[⬅ Previous: Understanding formulas](01_understanding_formulas.md) · [Level 2 overview](README.md) · [Next: Rounding & math ➡](03_rounding_and_math.md)

## What is a function?

A **function** is a pre-built formula with a name. Instead of `=L2+L3+L4+…+L1001` you write `=SUM(L2:L1001)`.

## Syntax and examples

| Function | Syntax | What it does | Example (Sales sheet) | Result |
|---|---|---|---|---|
| **SUM** | `SUM(number1, [number2], …)` | Adds numbers | `=SUM(L2:L1001)` | 908,507.15 |
| **AVERAGE** | `AVERAGE(number1, …)` | Arithmetic mean | `=AVERAGE(L2:L1001)` | 908.51 |
| **MIN** | `MIN(number1, …)` | Smallest number | `=MIN(L2:L1001)` | 16.89 |
| **MAX** | `MAX(number1, …)` | Largest number | `=MAX(L2:L1001)` | 4,719.96 |
| **COUNT** | `COUNT(value1, …)` | Counts cells with **numbers** (incl. dates) | `=COUNT(I2:I1001)` | 1,000 |
| **COUNTA** | `COUNTA(value1, …)` | Counts **non-empty** cells (any type) | `=COUNTA(A2:A1001)` | 1,000 |
| **COUNTBLANK** | `COUNTBLANK(range)` | Counts **empty** cells | `=COUNTBLANK(Employees!N2:N151)` | 9 |

Arguments can be single cells, ranges, numbers, or several of them: `=SUM(L2:L10, L20, 100)`.

## How they treat different values

| Cell contains | SUM / AVERAGE / MIN / MAX | COUNT | COUNTA | COUNTBLANK |
|---|---|---|---|---|
| Number `25` | used | counted | counted | – |
| Date | used (as a number) | counted | counted | – |
| Text `"abc"` | ignored | – | counted | – |
| Number stored as text `"25"` | **ignored** ⚠️ | – | counted | – |
| Empty | ignored | – | – | counted |
| Formula returning `""` | ignored | – | **counted** | **counted** |
| `0` | used (affects AVERAGE!) | counted | counted | – |
| Error `#N/A` | **result is an error** | – | counted | – |

> ⚠️ **Zeros vs blanks in AVERAGE**: a blank cell is skipped, a 0 is included. `AVERAGE(10, 0, 20)` = 10, but `AVERAGE(10, blank, 20)` = 15.

## AutoSum — the fastest way

1. Click the cell **below** a column of numbers (e.g. L1002).
2. Press `Alt+=` (Home → **AutoSum Σ**). Excel guesses the range: `=SUM(L2:L1001)`.
3. Press Enter. The AutoSum dropdown also offers Average, Count Numbers, Max, Min.

## Step-by-step: a KPI block for the Sales sheet

Create a new sheet `KPIs` and enter:

| | A | B |
|---|---|---|
| 1 | Total revenue | `=SUM(Sales!L2:L1001)` |
| 2 | Number of orders | `=COUNTA(Sales!A2:A1001)` |
| 3 | Average order value | `=AVERAGE(Sales!L2:L1001)` |
| 4 | Largest order | `=MAX(Sales!L2:L1001)` |
| 5 | Smallest order | `=MIN(Sales!L2:L1001)` |
| 6 | Units sold | `=SUM(Sales!I2:I1001)` |
| 7 | Check: average = total ÷ orders | `=B1/B2` |

B7 equals B3 — a good habit is to build small **checks** like this into every model.

## Working across rows

Functions work just as well horizontally. On the Students sheet the total score of the first student is `=SUM(F2:J2)` and the average `=AVERAGE(F2:J2)`.

## Combining functions

```excel
=MAX(Employees!J2:J151)-MIN(Employees!J2:J151)     salary range
=SUM(Sales!L2:L1001)/SUM(Sales!I2:I1001)           average revenue per unit
```

## Related functions you'll meet later

- Conditional versions: [SUMIF/SUMIFS, COUNTIF/COUNTIFS, AVERAGEIF/AVERAGEIFS, MAXIFS/MINIFS](../logical-functions/03_conditional_aggregation.md) (Level 3)
- `LARGE(range, k)` / `SMALL(range, k)` — the k-th largest/smallest value
- `MEDIAN`, `MODE.SNGL`, `STDEV.S` — statistics

## Common mistakes

- **Including the header or the total row in the range** — `=SUM(L1:L1002)` where L1002 already holds a total doubles the result.
- **Numbers stored as text** are silently skipped by SUM. Look for left-aligned numbers or a green triangle.
- **COUNT on text IDs returns 0** — use COUNTA for text.
- **COUNTBLANK counts formula results of `""`** as blank, but COUNTA counts them as filled.

## Real-world uses

Monthly totals, average order value, headcount, number of missing values in a data-quality check, highest and lowest scores in a class.

## Practice

<!-- EXERCISES:k2 -->
Exercises for this topic — [SUM, AVERAGE, MIN, MAX, COUNT, COUNTA, COUNTBLANK](../../exercises/basic/02_aggregate_functions.md) (13 exercises):

- [EX043 · Total revenue](../../exercises/basic/02_aggregate_functions.md#ex043) ⭐ — [solution](../../solutions/basic/EX043_total_revenue.md)
- [EX044 · Total units sold](../../exercises/basic/02_aggregate_functions.md#ex044) ⭐ — [solution](../../solutions/basic/EX044_total_units_sold.md)
- [EX045 · Average order value](../../exercises/basic/02_aggregate_functions.md#ex045) ⭐ — [solution](../../solutions/basic/EX045_average_order_value.md)
- [EX046 · Largest and smallest order](../../exercises/basic/02_aggregate_functions.md#ex046) ⭐ — [solution](../../solutions/basic/EX046_largest_and_smallest_order.md)
- [EX047 · Count orders with COUNT vs COUNTA](../../exercises/basic/02_aggregate_functions.md#ex047) ⭐ — [solution](../../solutions/basic/EX047_count_orders_with_count_vs_counta.md)
- [EX048 · Missing employee emails](../../exercises/basic/02_aggregate_functions.md#ex048) ⭐ — [solution](../../solutions/basic/EX048_missing_employee_emails.md)
- [EX049 · Active vs. resigned (counting dates)](../../exercises/basic/02_aggregate_functions.md#ex049) ⭐⭐ — [solution](../../solutions/basic/EX049_active_vs_resigned_counting_dates.md)
- [EX050 · Student total and average score](../../exercises/basic/02_aggregate_functions.md#ex050) ⭐ — [solution](../../solutions/basic/EX050_student_total_and_average_score.md)
- [EX051 · Highest score in Math and the class average](../../exercises/basic/02_aggregate_functions.md#ex051) ⭐ — [solution](../../solutions/basic/EX051_highest_score_in_math_and_the_class_average.md)
- [EX052 · Salary range of the company](../../exercises/basic/02_aggregate_functions.md#ex052) ⭐⭐ — [solution](../../solutions/basic/EX052_salary_range_of_the_company.md)
- [EX053 · Total annual payroll cost](../../exercises/basic/02_aggregate_functions.md#ex053) ⭐ — [solution](../../solutions/basic/EX053_total_annual_payroll_cost.md)
- [EX054 · Total and average expense](../../exercises/basic/02_aggregate_functions.md#ex054) ⭐ — [solution](../../solutions/basic/EX054_total_and_average_expense.md)
- [EX055 · Count customers and recorded ages](../../exercises/basic/02_aggregate_functions.md#ex055) ⭐ — [solution](../../solutions/basic/EX055_count_customers_and_recorded_ages.md)
<!-- /EXERCISES -->

[Next: Rounding & math ➡](03_rounding_and_math.md)
