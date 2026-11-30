# Project 10: Business Performance Dashboard

[⬅ All projects](../README.md) · 📥 **Final workbook:** [`business_performance_dashboard.xlsx`](business_performance_dashboard.xlsx)

**Level:** Capstone (Levels 2–10) · **Estimated time:** 6–8 hours · **Skills:** multi-source modelling, INDEX/MATCH cost lookup, SUMIFS with wildcard filter, SUMPRODUCT with date logic, reconciliation checks, dashboard design

## Project overview

The capstone project. Leadership wants one screen that shows how the business is doing across **sales, finance and people**: revenue and gross margin (filterable by region), returns, operating expenses against budget, headcount and productivity, plus proof that the numbers reconcile. You combine five datasets into a small, checked management model.

## Objectives

- Combine sales, product, expense, budget and employee data in one workbook
- Compute cost of goods at order level with a lookup
- Count monthly headcount from hire and exit dates
- Build a monthly company scorecard and a filterable sales view
- Add reconciliation checks and an executive dashboard

## Dataset

- [`sales_data.csv`](../../datasets/sales_data.csv)
- [`product_data.csv`](../../datasets/product_data.csv)
- [`finance_data.csv`](../../datasets/finance_data.csv)
- [`department_budget.csv`](../../datasets/department_budget.csv)
- [`employee_data.csv`](../../datasets/employee_data.csv)

## Requirements

Your finished workbook must:

1. Settings: region filter (All/regions), employer on-cost 20 %, excluded expense status
2. Sales helper columns: MonthStart, Cost (Quantity × UnitCost lookup), GrossProfit
3. Monthly scorecard: revenue, COGS, gross profit and %, opex actual vs monthly budget and variance, headcount; people block (active staff, salary cost, employer cost, exits, revenue per employee)
4. Sales View for the selected region: monthly revenue, gross profit, GP %, orders; category table; return rate; active customers
5. Checks sheet with five reconciliations showing OK
6. Dashboard: status line, 6 KPIs, 4 charts

## Step-by-step implementation

### Step 1 — Settings & helper columns

Region list validation; criterion `=IF(B3="All","*",B3)`. Sales: MonthStart, Cost `=I2*INDEX(Products!$F$2:$F$40,MATCH(E2,Products!$A$2:$A$40,0))`, GrossProfit `=L2-P2`. Expenses: MonthStart.

### Step 2 — Revenue and gross profit

Per month: SUMIFS of Revenue and Cost on MonthStart; GP = revenue − cost; GP % with IFERROR.

### Step 3 — Operating expenses vs budget

Actual `=SUMIFS(Expenses!$F$2:$F$601,Expenses!$J$2:$J$601,A5,Expenses!$I$2:$I$601,"<>"&Settings!$B$6)`; monthly budget = annual budget ÷ 12; variance = budget − actual (red when negative).

### Step 4 — Headcount by month

An employee counts in a month if hired on/before month end **and** (no exit **or** exit on/after month start):

`=SUMPRODUCT((Employees!$G$2:$G$151<=EOMONTH(A5,0))*(((Employees!$M$2:$M$151="")+(Employees!$M$2:$M$151>=A5))>0))`

The `(a)+(b)>0` pattern is an **OR** inside SUMPRODUCT.

### Step 5 — People block

Active employees, annual salary cost of active staff, employer cost with on-cost, exits in 2025, revenue per employee.

### Step 6 — Sales view

Same SUMIFS with the extra criterion `Sales!$G$2:$G$1001,Settings!$B$4`. Distinct active customers in the view: `=SUMPRODUCT((((G=B3)+(B3="All"))>0)/COUNTIF(D,D))`.

### Step 7 — Checks

Reconcile scorecard revenue, opex and gross profit to the source data, December headcount to active employees, and the Sales View (All) to the scorecard. Each check shows OK when the difference is below 0.01.

### Step 8 — Dashboard

Six KPI cards, revenue & gross-profit columns, GP % line, gross profit by category, opex actual vs budget. Status line: `="Sales view: "&Settings!B3&" | Model checks: "&IF(COUNTIF(Checks!C4:C8,"OK")=5,"all OK","ATTENTION")`.

## Excel formulas and functions used

| Function / feature | Where it is used |
|---|---|
| INDEX + MATCH | cost of goods |
| SUMIFS, COUNTIFS with wildcard | scorecard and sales view |
| SUMPRODUCT with Boolean AND/OR | headcount, distinct customers |
| EOMONTH, DATE | month boundaries |
| IF, IFERROR, ABS, ROUND | checks and ratios |
| Data validation | region filter |
| Conditional formatting | variances and checks |
| Column, line, bar charts | dashboard |

## Expected output

When your workbook is complete, these key results should match (all values are verified by recalculating the final workbook):

| Result | Expected value |
|---|---|
| Revenue 2025 | **908,507.15** |
| Cost of goods sold | **615,872.68** |
| Gross profit | **292,634.47** |
| Gross margin | **32.2%** |
| Operating expenses (excl. rejected) | **682,203.65** |
| Opex vs annual budget | **89.7%** |
| Opex variance (budget − actual) | **78,296.35** |
| Headcount December | **126** |
| Revenue per employee | **7,210.37** |
| Return rate (All) | **6.5%** |
| Active B2B customers (All) | **200** |
| Reconciliation status | **OK** |

The datasets are independent teaching samples (the order book is small compared with a 150-person payroll), so the scorecard deliberately reports sales, finance and people side by side instead of netting them into one profit figure.

## Final project file

Open [`business_performance_dashboard.xlsx`](business_performance_dashboard.xlsx). Start with the **Start Here** sheet. The workbook uses only functions available in Excel 2010+ (a few use `IFS`/`MAXIFS`/`RANK.EQ`, noted in the sheet) and works in Excel for Windows, Mac and the web. Pivot tables and slicers cannot be generated automatically, so the formula-based summaries play their role. The extension tasks below show how to add them.

## Extension challenges

- Rebuild the model with Power Query + Data Model and DAX measures (`Gross Profit := SUMX(Sales, Sales[Revenue] - Sales[Quantity]*RELATED(Products[UnitCost]))`)
- Add a month selector and month-vs-budget KPIs
- Add slicers by connecting pivot tables built on the Data Model
- Add a what-if panel: +x % price, −y % unit cost, and show the effect on gross margin
