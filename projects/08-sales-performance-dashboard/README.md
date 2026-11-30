# Project 8: Sales Performance Dashboard

[⬅ All projects](../README.md) · 📥 **Final workbook:** [`sales_performance_dashboard.xlsx`](sales_performance_dashboard.xlsx)

**Level:** Advanced (Levels 3–8) · **Estimated time:** 4–6 hours · **Skills:** selector-driven SUMIFS (wildcards), SUMPRODUCT, RANK.EQ, approximate VLOOKUP, combo charts, conditional formatting & icon sets

## Project overview

Sales management wants one interactive screen showing revenue against target for the company or any region, which months hit target, how each sales rep performs against their annual target, their ranking and the commission they earned.

## Objectives

- Drive a whole dashboard from one drop-down using wildcard criteria
- Compare actuals with targets stored in a wide table
- Rank reps and calculate tiered commission with an approximate lookup
- Build combo and cumulative charts
- Apply professional dashboard formatting

## Dataset

- [`sales_data.csv`](../../datasets/sales_data.csv)
- [`sales_targets.csv`](../../datasets/sales_targets.csv) — monthly targets per rep
- [`commission_rates.csv`](../../datasets/commission_rates.csv) — commission bands

## Requirements

Your finished workbook must:

1. Region selector (All/North/South/East/West) with data validation
2. Calc sheet: criterion `=IF(B3="All","*",B3)` used by every SUMIFS/COUNTIFS
3. Monthly revenue, target, attainment, orders and cumulative figures for the selected region
4. Rep table: revenue, annual target, attainment, rank, commission rate (approximate lookup), commission, *in view* flag
5. Dashboard: 6 KPIs, combo chart (revenue columns + target line), rep attainment bar chart, category chart, cumulative line chart, rep table with icon set; reps outside the selected region greyed out

## Step-by-step implementation

### Step 1 — Selector

Dashboard!B3 with a list `All,North,South,East,West`. Calc!B3 `=IF(Dashboard!B3="All","*",Dashboard!B3)` — the wildcard `*` matches every region in SUMIFS.

### Step 2 — Monthly table

Add `MonthNum` `=MONTH(B2)` to Sales. Revenue `=SUMIFS(Sales!$L$2:$L$1001,Sales!$O$2:$O$1001,1,Sales!$G$2:$G$1001,$B$3)` (month number 1–12). Target `=SUMIF(Targets!$B$2:$B$9,$B$3,Targets!C$2:C$9)` — SUMIF also accepts the wildcard. Cumulative with an expanding range `=SUM($B$6:B6)`.

### Step 3 — Rep table

Annual target from the wide table: `=SUMPRODUCT((Targets!$A$2:$A$9=A21)*Targets!$C$2:$N$9)`. Attainment, `=RANK.EQ(E21,$E$21:$E$28,0)`, commission rate `=VLOOKUP(C21,Commission!$A$2:$B$6,2,TRUE)`, commission = revenue × rate.

### Step 4 — KPIs

Link to the Calc totals; months on target `=COUNTIF(Calc!D6:D17,">=1")`. Conditional format the attainment KPI red when below 100 %.

### Step 5 — Charts

Combo: insert a column chart of Revenue, then add the Target series as a line (Change Series Chart Type). Bar chart of attainment, column chart of categories, line chart of cumulative revenue vs target.

### Step 6 — Rep table on the dashboard

Link to Calc, add a 3-arrows icon set (≥100 % up, ≥90 % side) and a formula rule that greys out reps not in the selected region.

## Excel formulas and functions used

| Function / feature | Where it is used |
|---|---|
| SUMIFS / COUNTIFS / SUMIF with wildcard | region selector |
| SUMPRODUCT | annual target from a 2-D range |
| RANK.EQ | rep ranking |
| VLOOKUP (TRUE) | commission band |
| IF, OR, IFERROR | flags, ratios |
| Expanding ranges | cumulative totals |
| Data validation | selector |
| Icon sets & formula-based CF | rep table |
| Combo & line charts | target tracking |

## Expected output

When your workbook is complete, these key results should match (all values are verified by recalculating the final workbook):

| Result | Expected value |
|---|---|
| Revenue (All regions) | **908,507.15** |
| Target (All regions) | **980,000.00** |
| Attainment (All regions) | **92.7%** |
| Orders | **1,000** |
| Average order | **908.51** |
| Months on target | **3** |
| Commission – Alice Morgan | **8,208.42** |
| Electronics revenue (All) | **438,449.36** |

Values shown are for the selector set to **All**. Switch to a region to see the targets and revenue of that region only.

## Final project file

Open [`sales_performance_dashboard.xlsx`](sales_performance_dashboard.xlsx). Start with the **Start Here** sheet. The workbook uses only functions available in Excel 2010+ (a few use `IFS`/`MAXIFS`/`RANK.EQ`, noted in the sheet) and works in Excel for Windows, Mac and the web. Pivot tables and slicers cannot be generated automatically, so the formula-based summaries play their role. The extension tasks below show how to add them.

## Extension challenges

- Add a month selector and show month-to-date vs target
- Rebuild the dashboard with PivotTables, a Region slicer and GETPIVOTDATA KPI cards
- Add a forecast line using the average monthly growth
- Show a bullet-style chart per rep
