# Project 5: Inventory Management System

[⬅ All projects](../README.md) · 📥 **Final workbook:** [`inventory_management_system.xlsx`](inventory_management_system.xlsx)

**Level:** Intermediate → Advanced (Levels 3–7) · **Estimated time:** 3–4 hours · **Skills:** INDEX/MATCH, IF, CEILING, WORKDAY, COUNTIF/SUMIF, AGGREGATE, conditional formatting, charts

## Project overview

The warehouse manager needs to know what is in stock, what it is worth, and what to reorder today. You combine stock movements with the product master, apply reorder rules, calculate order quantities and arrival dates, and build a dashboard that lists the products to reorder automatically.

## Objectives

- Enrich stock data with product details using lookups
- Calculate closing stock, stock value, days of cover and status
- Suggest order quantities in pack multiples and expected arrival dates (working days)
- Summarise stock by warehouse and category
- Generate a dynamic reorder list without filters or macros

## Dataset

- [`inventory_data.csv`](../../datasets/inventory_data.csv) — 39 products: opening stock, in, out, reorder level, lead time, last restock
- [`product_data.csv`](../../datasets/product_data.csv) — names, categories, unit cost
- [`holidays_2025.csv`](../../datasets/holidays_2025.csv)

## Requirements

Your finished workbook must:

1. Settings: stock date, target-stock multiplier, low-stock multiplier, order multiple, selling days
2. Calculated columns: ProductName, Category, UnitCost, ClosingStock, StockValue, Status (Reorder/Low/OK), DaysSinceRestock, SuggestedOrder, ExpectedArrival, DaysOfCover, OrderCost
3. Status colours and data bars on closing stock
4. Dashboard: 5 KPI cards, warehouse table, category table, automatic top-10 reorder list, 2 charts

## Step-by-step implementation

### Step 1 — Settings

Stock date `=DATE(2025,12,31)`, target stock = reorder level × 2, *Low* warning = reorder level × 1.5, order in multiples of 10, 365 selling days.

### Step 2 — Look up product details

`=INDEX(Products!$B$2:$B$40,MATCH(A2,Products!$A$2:$A$40,0))` for name; same pattern for Category (C) and UnitCost (F).

### Step 3 — Stock calculations

ClosingStock `=C2+D2-E2`; StockValue `=L2*K2`; Status `=IF(L2<=F2,"Reorder",IF(L2<=F2*Settings!$B$5,"Low","OK"))`; DaysSinceRestock `=Settings!$B$3-H2`.

### Step 4 — Order proposal

SuggestedOrder `=IF(N2="Reorder",CEILING(F2*Settings!$B$4-L2,Settings!$B$6),0)` — tops stock up to twice the reorder level, rounded up to packs of 10. ExpectedArrival `=IF(N2="Reorder",WORKDAY(Settings!$B$3,G2,Holidays!$A$2:$A$12),"")`. DaysOfCover `=IFERROR(ROUND(L2/(E2/365),0),"n/a")`.

### Step 5 — Dashboard tables

KPIs with SUM/COUNTIF. Warehouse and category tables with COUNTIF/SUMIF/COUNTIFS.

### Step 6 — Automatic reorder list

The k-th product to reorder: `=IFERROR(INDEX(Inventory!$A$2:$A$40,AGGREGATE(15,6,(ROW(Inventory!$A$2:$A$40)-1)/(Inventory!$N$2:$N$40="Reorder"),A16)),"")`. Dividing by the TRUE/FALSE test creates #DIV/0! for non-matching rows; AGGREGATE option 6 ignores those errors and SMALL (15) returns the k-th matching row. Microsoft 365 alternative: `=FILTER(Inventory!A2:A40,Inventory!N2:N40="Reorder")`.

### Step 7 — Charts

Column chart of stock value by category and a doughnut by warehouse.

## Excel formulas and functions used

| Function / feature | Where it is used |
|---|---|
| INDEX + MATCH | product details, reorder list details |
| IF (nested), IFERROR | status, cover |
| CEILING | pack-size rounding |
| WORKDAY | arrival date |
| SUM, COUNTIF, SUMIF, COUNTIFS | dashboard |
| AGGREGATE(15,6,…) | dynamic reorder list |
| Conditional formatting | status colours, data bars |
| Column & doughnut charts | dashboard |

## Expected output

When your workbook is complete, these key results should match (all values are verified by recalculating the final workbook):

| Result | Expected value |
|---|---|
| Total stock value at cost | **935,431.72** |
| Units in stock | **5,574** |
| Products to reorder | **5** |
| Low-stock warnings | **2** |
| Cost of suggested orders | **24,254.00** |
| First product on the reorder list | **Wireless Mouse** |
| Its suggested order quantity | **40** |
| Its expected arrival date | **05-Jan-2026** |
| Electronics stock value | **578,745.63** |



## Final project file

Open [`inventory_management_system.xlsx`](inventory_management_system.xlsx). Start with the **Start Here** sheet. The workbook uses only functions available in Excel 2010+ (a few use `IFS`/`MAXIFS`/`RANK.EQ`, noted in the sheet) and works in Excel for Windows, Mac and the web. Pivot tables and slicers cannot be generated automatically, so the formula-based summaries play their role. The extension tasks below show how to add them.

## Extension challenges

- Change the order multiple to 25 and the target multiplier to 3 and compare the order cost
- Add ABC analysis: rank products by StockOut × UnitCost and label the top 20 % as A
- Use the `HighlightLowStock` macro from [Module1.bas](../../advanced-excel/vba/Module1.bas)
- Rebuild the reorder list with FILTER and SORTBY in Microsoft 365
