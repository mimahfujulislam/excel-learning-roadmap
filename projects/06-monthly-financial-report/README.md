# Project 6: Monthly Financial Report

[⬅ All projects](../README.md) · 📥 **Final workbook:** [`monthly_financial_report.xlsx`](monthly_financial_report.xlsx)

**Level:** Intermediate → Advanced (Levels 3, 5–8) · **Estimated time:** 3–5 hours · **Skills:** SUMIFS with several criteria, date logic (EOMONTH, YTD), budget vs actual, LARGE/INDEX/MATCH, conditional formatting, data validation

## Project overview

Finance closes the books every month and needs a standard report: how much was spent this month and year-to-date, how that compares with budget, which claims are still pending, and who the largest vendors are. You build a reusable report where changing one drop-down produces the report for any month.

## Objectives

- Separate settings (report month, excluded status) from calculations
- Calculate month and year-to-date actuals with date criteria
- Compare actuals with annual and pro-rata budgets
- Build department × month and department × category analyses
- Rank vendors and present a one-page monthly report

## Dataset

- [`finance_data.csv`](../../datasets/finance_data.csv) — 600 expense claims (Approved / Pending / Rejected)
- [`department_budget.csv`](../../datasets/department_budget.csv) — annual budget per department × category

## Requirements

Your finished workbook must:

1. Settings: report month chosen from a drop-down; month end and months elapsed calculated; *Rejected* claims excluded from actuals via an input cell
2. Dept × Month matrix (12 × 6) with totals and a heat-map
3. Budget vs Actual for all 36 department/category combinations with variance, % used and status, plus a department roll-up
4. Vendor table and top-5 vendors
5. Monthly Report: 5 KPIs, category table (month actual vs 1/12 budget), claim-status table, two charts — all driven by the selected month

## Step-by-step implementation

### Step 1 — Settings

B3 = report month with a list validation over 12 first-of-month dates. B4 `=EOMONTH(B3,0)`, B5 `=MONTH(B3)`, B6 = `Rejected` (status to exclude).

### Step 2 — Prepare the data

Add `MonthStart` = `=DATE(YEAR(B2),MONTH(B2),1)` to Expenses.

### Step 3 — Dept × Month

`=SUMIFS(Expenses!$F$2:$F$601,Expenses!$J$2:$J$601,$A5,Expenses!$C$2:$C$601,B$4,Expenses!$I$2:$I$601,"<>"&Settings!$B$6)` copied across the grid. The `"<>"&cell` criterion excludes the status typed in Settings.

### Step 4 — Budget vs Actual

Budget with SUMIFS on the Budget sheet (department + category), actual with SUMIFS on Expenses, variance = budget − actual (negative = overspent), % used, status *Over/Watch/OK*. Department roll-up with SUMIF over the detail table.

### Step 5 — Vendors

One row per vendor with SUMIFS. Because two vendors could tie, add `+ROW()/10^9` before ranking with LARGE and INDEX/MATCH.

### Step 6 — Monthly report

Month spend `=SUMIFS(F,J,Settings!B3,I,"<>"&Settings!B6)`; YTD `=SUMIFS(F,B,"<="&Settings!B4,…)`; pro-rata budget = annual budget × months elapsed ÷ 12; category table compares the month with 1/12 of the annual category budget. Change the month in Settings and check that everything updates.

## Excel formulas and functions used

| Function / feature | Where it is used |
|---|---|
| SUMIFS, COUNTIFS (3–4 criteria) | all actuals |
| "<>"&cell criteria | exclude a status |
| DATE, EOMONTH, MONTH, TEXT | periods and labels |
| SUMIF | roll-ups |
| LARGE + INDEX/MATCH with tie-breaker | top vendors |
| IF, IFERROR | status, ratios |
| Data validation | month selector |
| Conditional formatting | heat-map, overspend |
| Line & column charts | report |

## Expected output

When your workbook is complete, these key results should match (all values are verified by recalculating the final workbook):

| Result | Expected value |
|---|---|
| Spending in December 2025 | **45,034.08** |
| Spending year-to-date (Dec) | **682,203.65** |
| Budget year-to-date (Dec = full year) | **760,500.00** |
| YTD budget used | **89.7%** |
| Pending claims in December | **3** |
| Total annual budget | **760,500.00** |
| Total actual (excl. rejected) | **682,203.65** |
| Total variance (budget − actual) | **78,296.35** |
| December variance vs monthly budget | **18,340.92** |
| Marketing department actual | **123,956.07** |
| Largest vendor | **PrintWorks** |
| Largest vendor spend | **120,662.25** |

Values are for the default report month **December 2025**. Choose another month on the Settings sheet to see that month's report.

## Final project file

Open [`monthly_financial_report.xlsx`](monthly_financial_report.xlsx). Start with the **Start Here** sheet. The workbook uses only functions available in Excel 2010+ (a few use `IFS`/`MAXIFS`/`RANK.EQ`, noted in the sheet) and works in Excel for Windows, Mac and the web. Pivot tables and slicers cannot be generated automatically, so the formula-based summaries play their role. The extension tasks below show how to add them.

## Extension challenges

- Add a column chart of the month's category variance (positive green, negative red with *Invert if negative*)
- Build the same report with a PivotTable and a Timeline
- Add a forecast for the full year based on the YTD run-rate
- Export the report sheet as PDF with the `ExportActiveSheetToPDF` macro
