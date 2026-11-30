# Level 11 — Practical Excel Projects

[⬅ Main README](../README.md) · [⬅ Level 10](../advanced-excel/README.md)

Ten end-to-end projects that combine everything from Levels 1–10 into realistic deliverables. Each project folder contains:

- **README.md** — overview, objectives, dataset, requirements, step-by-step implementation, formulas used, expected output and extension challenges
- **a finished `.xlsx` workbook** — open the *Start Here* sheet first; inputs are yellow with blue text, everything else is formula-driven and recalculates from the data

All expected results in the READMEs were verified by recalculating the finished workbooks.

## Recommended approach

1. Read the project README and look at the expected output.
2. Build the project **yourself** from the datasets, following the steps. Each step links to concepts you have already learned.
3. Compare your numbers with the *Expected output* table.
4. Only then open the finished workbook to compare your approach.
5. Try the extension challenges.

## Projects

| # | Project | Level | Datasets | Key skills | Workbook |
|---|---|---|---|---|---|
| 1 | [Personal Expense Tracker](01-personal-expense-tracker/README.md) | Beginner → Intermediate | personal_expenses | Tables, SUMIFS, IF, data validation, conditional formatting, charts | [xlsx](01-personal-expense-tracker/personal_expense_tracker.xlsx) |
| 2 | [Monthly Sales Analysis](02-monthly-sales-analysis/README.md) | Intermediate | sales, products | SUMIFS/COUNTIFS, dates, INDEX/MATCH, RANK, LARGE, charts | [xlsx](02-monthly-sales-analysis/monthly_sales_analysis.xlsx) |
| 3 | [Employee Management System](03-employee-management-system/README.md) | Intermediate | employees | DATEDIF, YEARFRAC, EDATE, approximate VLOOKUP, lookup card | [xlsx](03-employee-management-system/employee_management_system.xlsx) |
| 4 | [Student Result Management System](04-student-result-management/README.md) | Intermediate | students, grade scale | grades, GPA, RANK.EQ, class rank, MAXIFS, report card | [xlsx](04-student-result-management/student_result_management.xlsx) |
| 5 | [Inventory Management System](05-inventory-management/README.md) | Intermediate → Advanced | inventory, products, holidays | reorder logic, CEILING, WORKDAY, AGGREGATE reorder list | [xlsx](05-inventory-management/inventory_management_system.xlsx) |
| 6 | [Monthly Financial Report](06-monthly-financial-report/README.md) | Intermediate → Advanced | expenses, budget | budget vs actual, YTD, month selector, top vendors | [xlsx](06-monthly-financial-report/monthly_financial_report.xlsx) |
| 7 | [HR Analytics Dashboard](07-hr-analytics-dashboard/README.md) | Advanced | employees, payroll | headcount, attrition, demographics, payroll KPIs | [xlsx](07-hr-analytics-dashboard/hr_analytics_dashboard.xlsx) |
| 8 | [Sales Performance Dashboard](08-sales-performance-dashboard/README.md) | Advanced | sales, targets, commission | region selector, target attainment, commission, combo charts | [xlsx](08-sales-performance-dashboard/sales_performance_dashboard.xlsx) |
| 9 | [Customer Analysis Report](09-customer-analysis-report/README.md) | Advanced | customers, transactions, sales | per-customer metrics, RFM scoring & segments, top-10 | [xlsx](09-customer-analysis-report/customer_analysis_report.xlsx) |
| 10 | [Business Performance Dashboard](10-business-performance-dashboard/README.md) | Capstone | sales, products, expenses, budget, employees | multi-source model, scorecard, reconciliation checks | [xlsx](10-business-performance-dashboard/business_performance_dashboard.xlsx) |

## Project structure (every workbook)

```text
Start Here        → purpose of each sheet + colour legend
Dashboard/Report  → what the reader sees (KPIs, charts, selectors)
Calculation sheets→ summaries built with formulas
Settings          → assumptions and selectors (yellow input cells)
Data sheets       → raw data as Excel Tables + helper columns (light-blue headers)
```

## Compatibility

The workbooks use functions available in Excel 2010 and later. A few cells use `IFS`, `MAXIFS`/`MINIFS` or `RANK.EQ`; Excel 2016 users can replace MAXIFS with an array formula, as described in the relevant lesson. Everything works in Excel for Windows, Mac and the web. Pivot tables, slicers and Power Query can't be generated automatically in these files, so formula-based summaries take their place. Every project's *Extension challenges* show how to add them.

## Portfolio tip

Projects 2, 7, 8, 9 and 10 make good portfolio pieces for data-analyst job applications. Rebuild one with your own data, add a short write-up of the insights, and share it on GitHub or LinkedIn.
