# Project 9: Customer Analysis Report

[⬅ All projects](../README.md) · 📥 **Final workbook:** [`customer_analysis_report.xlsx`](customer_analysis_report.xlsx)

**Level:** Advanced (Levels 3–7, 10) · **Estimated time:** 4–5 hours · **Skills:** SUMIFS/COUNTIFS/MAXIFS per customer, approximate VLOOKUP scoring, RFM segmentation, LARGE + INDEX/MATCH with tie-breakers, charts

## Project overview

Marketing wants to know who the best customers are, who is drifting away and through which channels customers buy. You compute per-customer metrics from transaction history, score each customer on **R**ecency, **F**requency and **M**onetary value (RFM), assign segments and summarise the results.

## Objectives

- Aggregate transaction-level data to customer level
- Score customers with configurable approximate-match lookup tables
- Assign RFM segments with nested logic
- Analyse customers by segment, region and channel
- Produce a robust top-10 list even when values tie

## Dataset

- [`customer_data.csv`](../../datasets/customer_data.csv) — 200 customers
- [`customer_transactions.csv`](../../datasets/customer_transactions.csv) — 800 retail transactions incl. refunds
- [`sales_data.csv`](../../datasets/sales_data.csv) — B2B orders

## Requirements

Your finished workbook must:

1. Settings: analysis date 31-Dec-2025 and three ascending threshold tables (R, F, M)
2. Per customer: Purchases, Refunds, NetSpend, Visits, LastPurchase, RecencyDays, AvgTicket, R, F, M, RFM code, RFM segment, B2B orders and revenue
3. Customers without purchases handled without errors (score 0, segment *No activity*)
4. Analysis: by customer segment, region, channel, RFM segment; top 10 customers; repeat-customer rate; refund rate
5. Report with 5 KPIs and 4 charts

## Step-by-step implementation

### Step 1 — Customer metrics

Purchases `=SUMIFS(Transactions!$E$2:$E$801,Transactions!$B$2:$B$801,A2,Transactions!$G$2:$G$801,"Purchase")`; Refunds similarly (negative amounts); Visits with COUNTIFS; LastPurchase `=IF(N2=0,"",MAXIFS(…))`; RecencyDays = analysis date − last purchase.

### Step 2 — Score tables

On Settings create three sorted tables, e.g. recency `0→5, 26→4, 51→3, 96→2, 161→1`: a customer who bought 40 days ago falls in the 26-day band → score 4.

### Step 3 — RFM scores

`=IF(P2="",0,VLOOKUP(P2,Settings!$A$6:$B$10,2,TRUE))` and similar for F and M; RFM code `=R2&S2&T2` (e.g. `545`).

### Step 4 — Segments

Nested IF: no purchases → *No activity*; R≥4 and F≥4 → *Champions*; R≥3 and F≥3 → *Loyal*; R≥4 → *Recent*; R≤2 and F≥3 → *At risk*; R≤2 → *Lapsed*; otherwise *Needs attention*.

### Step 5 — Summaries

COUNTIF/SUMIF/AVERAGEIF tables by segment, region, channel and RFM segment. Check that the RFM-segment counts add up to 200.

### Step 6 — Top 10 without duplicates

Ties would make MATCH return the same customer twice. Add `RankKey = NetSpend + ROW()/10^9`, then `=INDEX(Customers!$B$2:$B$201,MATCH(LARGE(Customers!$Y$2:$Y$201,A22),Customers!$Y$2:$Y$201,0))`.

### Step 7 — Report

KPIs and charts: RFM bar chart, channel doughnut, top-10 bar, spend by segment.

## Excel formulas and functions used

| Function / feature | Where it is used |
|---|---|
| SUMIFS, COUNTIFS, MAXIFS | customer metrics |
| VLOOKUP (TRUE) | RFM scoring |
| Nested IF, AND | segments |
| & (join) | RFM code |
| COUNTIF, SUMIF, AVERAGEIF(S) | summaries |
| LARGE + INDEX/MATCH + tie-breaker | top 10 |
| IFERROR | average ticket |
| Bar & doughnut charts | report |

## Expected output

When your workbook is complete, these key results should match (all values are verified by recalculating the final workbook):

| Result | Expected value |
|---|---|
| Customers with at least one purchase | **184** |
| Net retail spend (after refunds) | **70,103.66** |
| Average purchase ticket | **98.67** |
| Repeat-customer rate | **87.5%** |
| Champions | **37** |
| At-risk customers | **27** |
| Customers with no activity | **16** |
| #1 customer | **Kenji Walker** |
| #1 customer net spend | **1,641.65** |
| Top-10 share of net spend | **16.8%** |
| Refund rate (by value) | **3.6%** |
| Online channel amount | **22,395.36** |



## Final project file

Open [`customer_analysis_report.xlsx`](customer_analysis_report.xlsx). Start with the **Start Here** sheet. The workbook uses only functions available in Excel 2010+ (a few use `IFS`/`MAXIFS`/`RANK.EQ`, noted in the sheet) and works in Excel for Windows, Mac and the web. Pivot tables and slicers cannot be generated automatically, so the formula-based summaries play their role. The extension tasks below show how to add them.

## Extension challenges

- Load the files into the Data Model and calculate the same metrics with DAX (`DISTINCTCOUNT`, `CALCULATE`)
- Use Power Query *Group By* to build the customer table without formulas
- Add a cohort table: customers by JoinDate year vs 2025 spend
- Build a FILTER-based list of all *At risk* customers for a win-back campaign (365)
