# Project 1: Personal Expense Tracker

[⬅ All projects](../README.md) · 📥 **Final workbook:** [`personal_expense_tracker.xlsx`](personal_expense_tracker.xlsx)

**Level:** Beginner → Intermediate (Levels 1–3, 5, 8) · **Estimated time:** 3–4 hours · **Skills:** data entry, Tables, SUMIFS, IF, conditional formatting, data validation, charts

## Project overview

Build a personal budget workbook for one year of income and spending. You record every transaction, set a monthly budget per category, and get a monthly cash-flow summary and a dashboard showing where the money goes and how much is saved.

## Objectives

- Store transactions in an Excel Table with drop-down lists for consistent categories
- Summarise income, spending and savings by month with SUMIFS and date ranges
- Compare actual spending with a budget and flag overspending automatically
- Present the results on a one-screen dashboard with KPI cards and charts

## Dataset

- [`personal_expenses.csv`](../../datasets/personal_expenses.csv) — 276 rows: Date, Description, Category, Type (Income/Expense), Amount, PaymentMethod

## Requirements

Your finished workbook must:

1. A **Transactions** sheet formatted as a Table with helper columns Month and MonthName
2. Drop-down validation for Category and Type on new rows
3. A **Budget** sheet: monthly budget inputs, annual budget, actual, variance, % used and a status (*On track / Watch / Over budget*) with colour coding
4. A **Monthly Summary**: income, spending (excluding transfers to savings), savings transfers, money left and savings rate per month, plus totals and a check cell
5. A **Dashboard** with at least four KPIs and two charts

## Step-by-step implementation

### Step 1 — Import and structure the data

Open the CSV (or copy the `PersonalExpenses` sheet from `excel_practice_data.xlsx`). Press `Ctrl+T` and name the table `tblTransactions`. Add `Month` = `=MONTH(A2)` and `MonthName` = `=TEXT(A2,"mmm")`.

### Step 2 — Create the budget table

On a new sheet list the nine expense categories in A5:A13 and type monthly budgets in B (yellow input cells). Annual budget `=B5*12`.

Actual: `=SUMIFS(Transactions!$E$2:$E$277,Transactions!$C$2:$C$277,A5,Transactions!$D$2:$D$277,"Expense")`

Variance `=C5-D5`, Used % `=IFERROR(D5/C5,0)`, Status `=IF(F5>1,"Over budget",IF(F5>0.9,"Watch","On track"))`.

### Step 3 — Add conditional formatting

Status column: three *Equal To* rules (red/amber/green). Used %: data bars with a maximum of 1.2 so 100 % is clearly visible.

### Step 4 — Add drop-down lists

Select C278:C477 → Data Validation → List → `=Budget!$A$5:$A$13`. Type column: list `Income,Expense`. New entries are now consistent.

### Step 5 — Build the monthly summary

Months as real dates (`=DATE(2025,1,1)` …) formatted `mmm-yyyy`.

Income: `=SUMIFS(E,D,"Income",A,">="&A5,A,"<="&EOMONTH(A5,0))` (with full ranges).

Spending excludes the transfer to savings: `=SUMIFS(…"Expense"…)-D5`. Net left `=B5-C5-D5`; Savings rate `=(D5+E5)/B5`.

Add a check cell: total income − spending − savings − net must be 0.

### Step 6 — Design the dashboard

KPI cards (merged label + large value) linked to the summary totals. Largest category: `=INDEX(Budget!A5:A12,MATCH(MAX(Budget!D5:D12),Budget!D5:D12,0))` (savings excluded). Insert a line chart (income vs spending by month) and a bar chart (budget vs actual). Hide gridlines.

## Excel formulas and functions used

| Function / feature | Where it is used |
|---|---|
| SUMIFS + EOMONTH | monthly income/spending |
| IF, nested IF | status flags |
| IFERROR | % used |
| INDEX + MATCH + MAX | largest category |
| COUNTIF | categories over budget |
| TEXT, MONTH | helper columns |
| Data Validation | category and type lists |
| Conditional Formatting | status colours, data bars |
| Line & bar charts | dashboard |

## Expected output

When your workbook is complete, these key results should match (all values are verified by recalculating the final workbook):

| Result | Expected value |
|---|---|
| Total income 2025 | **60,507.81** |
| Total spending (excl. savings transfers) | **36,572.80** |
| Total saved (transfers + money left) | **23,935.01** |
| Savings rate | **39.6%** |
| Largest spending category | **Housing** |
| Dining Out actual spending | **2,918.49** |
| Categories over budget | **2** |
| Check cell (must be 0) | **0.00** |



## Final project file

Open [`personal_expense_tracker.xlsx`](personal_expense_tracker.xlsx). Start with the **Start Here** sheet. The workbook uses only functions available in Excel 2010+ (a few use `IFS`/`MAXIFS`/`RANK.EQ`, noted in the sheet) and works in Excel for Windows, Mac and the web. Pivot tables and slicers cannot be generated automatically, so the formula-based summaries play their role. The extension tasks below show how to add them.

## Extension challenges

- Add a PivotTable of spending by Category × MonthName with a slicer on PaymentMethod
- Add a *running balance* column to the transactions
- Forecast December spending from the January–November average
- Turn the Transactions range into a form with Data → Form (add the Form command to the Quick Access Toolbar)
