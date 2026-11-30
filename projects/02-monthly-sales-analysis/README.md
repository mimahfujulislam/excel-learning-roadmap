# Project 2: Monthly Sales Analysis

[⬅ All projects](../README.md) · 📥 **Final workbook:** [`monthly_sales_analysis.xlsx`](monthly_sales_analysis.xlsx)

**Level:** Intermediate (Levels 2–6, 8) · **Estimated time:** 3–5 hours · **Skills:** SUMIFS/COUNTIFS, date functions, INDEX/MATCH, RANK, LARGE, conditional formatting, charts

## Project overview

The sales director wants a monthly view of 2025: how revenue developed, which months, regions, categories and sales reps drove it, and how many orders were returned. You build the analysis from the raw order list and finish with a one-page report.

## Objectives

- Add helper columns to raw data (month key, product name via lookup)
- Build a monthly KPI table with growth rates
- Create a region × month cross-tab and a category mix
- Rank sales reps and extract a top-5 list with formulas
- Summarise everything on a report page with KPI cards and charts

## Dataset

- [`sales_data.csv`](../../datasets/sales_data.csv) — 1,000 orders
- [`product_data.csv`](../../datasets/product_data.csv) — 39 products (for product names)

## Requirements

Your finished workbook must:

1. `MonthStart` helper column `=DATE(YEAR(B2),MONTH(B2),1)` and `ProductName` via INDEX/MATCH
2. Monthly table: revenue, orders, units, average order, MoM growth, returned orders, return rate, totals and a check against the raw data
3. Region × month matrix with totals, shares and a colour scale
4. Category table with share, orders, average order and average discount
5. Sales-rep ranking with RANK.EQ and a top-5 list using LARGE + INDEX/MATCH
6. Report page: 5 KPI cards and 4 charts

## Step-by-step implementation

### Step 1 — Prepare the data

Copy the Sales and Products sheets. In `Sales!O2`: `=DATE(YEAR(B2),MONTH(B2),1)` (format `mmm-yyyy`). In P2: `=INDEX(Products!$B$2:$B$40,MATCH(E2,Products!$A$2:$A$40,0))`. Convert to a Table.

### Step 2 — Monthly KPI table

Months in A5:A16 as `=DATE(2025,m,1)`. Revenue `=SUMIFS(Sales!$L$2:$L$1001,Sales!$O$2:$O$1001,A5)`, Orders `=COUNTIFS(Sales!$O$2:$O$1001,A5)`, Units with SUMIFS on Quantity, Avg order `=IFERROR(B5/C5,0)`, MoM growth `=B6/B5-1` (from the second month), Returned with COUNTIFS on OrderStatus, Return rate `=G5/C5`. Add totals and the check `=ROUND(B17-SUM(Sales!L2:L1001),2)` → 0.

### Step 3 — Region × month cross-tab

Regions as headers in B4:E4. One formula copied to the whole grid: `=SUMIFS(Sales!$L$2:$L$1001,Sales!$O$2:$O$1001,$A5,Sales!$G$2:$G$1001,B$4)` — note the mixed references. Add totals, shares and a white→blue colour scale.

### Step 4 — Category mix

SUMIFS/COUNTIFS per category; share `=B5/SUM($B$5:$B$8)`; average discount `=AVERAGEIFS(Sales!$K$2:$K$1001,Sales!$F$2:$F$1001,A5)`.

### Step 5 — Rank the sales reps

Revenue per rep with SUMIFS, rank with `=RANK.EQ(C5,$C$5:$C$12,0)`. Top 5: `=LARGE($C$5:$C$12,G5)` and `=INDEX($A$5:$A$12,MATCH(I5,$C$5:$C$12,0))`.

### Step 6 — Report page

KPI cards linked to the totals; best month `=TEXT(INDEX(Monthly!A5:A16,MATCH(MAX(Monthly!B5:B16),Monthly!B5:B16,0)),"mmmm")`. Charts: line (monthly revenue), stacked column (region × month), doughnut (category share), bar (reps). Hide gridlines; set print area and landscape.

## Excel formulas and functions used

| Function / feature | Where it is used |
|---|---|
| SUMIFS, COUNTIFS, AVERAGEIFS | all summaries |
| DATE, YEAR, MONTH, TEXT | month key, labels |
| INDEX + MATCH | product names, best month, top region, top-5 names |
| RANK.EQ, LARGE | rep ranking |
| IFERROR | ratios |
| Mixed references | cross-tab |
| Conditional formatting | data bars, colour scale, growth colours |
| Line, stacked column, doughnut, bar charts | report |

## Expected output

When your workbook is complete, these key results should match (all values are verified by recalculating the final workbook):

| Result | Expected value |
|---|---|
| Total revenue | **908,507.15** |
| Orders | **1,000** |
| Average order value | **908.51** |
| Best month | **August** |
| December revenue | **96,446.02** |
| November growth vs October | **-4.3%** |
| Q4 share of annual revenue | **30.1%** |
| Return rate (returned ÷ orders) | **6.5%** |
| Top region | **East** |
| #1 sales rep | **Farhan Ali** |
| #1 sales rep revenue | **132,183.53** |
| Check cell (must be 0) | **0.00** |



## Final project file

Open [`monthly_sales_analysis.xlsx`](monthly_sales_analysis.xlsx). Start with the **Start Here** sheet. The workbook uses only functions available in Excel 2010+ (a few use `IFS`/`MAXIFS`/`RANK.EQ`, noted in the sheet) and works in Excel for Windows, Mac and the web. Pivot tables and slicers cannot be generated automatically, so the formula-based summaries play their role. The extension tasks below show how to add them.

## Extension challenges

- Recreate the Monthly table as a PivotTable grouped by months and compare the numbers
- Add a slicer-driven PivotChart for Region × Category
- Add a 3-month moving average line to the revenue chart
- Highlight the best and worst month automatically with conditional formatting
