# Project 7: HR Analytics Dashboard

[⬅ All projects](../README.md) · 📥 **Final workbook:** [`hr_analytics_dashboard.xlsx`](hr_analytics_dashboard.xlsx)

**Level:** Advanced (Levels 3–8) · **Estimated time:** 4–5 hours · **Skills:** date functions, COUNTIFS with date ranges, AVERAGEIFS, INDEX/MATCH, KPI design, charts

## Project overview

The HR director wants a monthly people dashboard: how many people we have, how many joined and left this year, attrition by department, the age and tenure profile, performance ratings and the cost of the last payroll quarter.

## Objectives

- Derive analytical fields (age, tenure, bands, hire year) from HR master data
- Calculate standard HR metrics correctly, including attrition based on average headcount
- Combine payroll and employee data with a lookup
- Visualise workforce structure on a dashboard

## Dataset

- [`employee_data.csv`](../../datasets/employee_data.csv) — 150 employees
- [`payroll_data.csv`](../../datasets/payroll_data.csv) — 378 payroll lines, Oct–Dec 2025

## Requirements

Your finished workbook must:

1. Report date on a Settings sheet; year start derived from it
2. Employee helper columns: Age (DATEDIF), TenureYears (YEARFRAC to exit date or report date), AgeBand, HireYear, TenureBand
3. Payroll helper columns: GrossPay, NetPay, OvertimeCost and Department (lookup)
4. Metrics: headcount at start and end, hires, exits, attrition = exits ÷ average headcount, average age/tenure/salary/rating, female share, Q4 payroll
5. Department table, hires per year, age bands, rating distribution, payroll by month
6. Dashboard with 6 KPI cards and 5 charts

## Step-by-step implementation

### Step 1 — Helper columns

Age `=DATEDIF(H2,Settings!$B$3,"y")`; TenureYears `=YEARFRAC(G2,IF(M2="",Settings!$B$3,M2),1)`; AgeBand nested IF; HireYear `=YEAR(G2)`; TenureBand nested IF.

### Step 2 — Payroll enrichment

GrossPay `=D2+E2+F2+G2*H2+I2`, NetPay `=L2-J2-K2`, OvertimeCost `=G2*H2`, Department `=INDEX(Employees!$E$2:$E$151,MATCH(B2,Employees!$A$2:$A$151,0))`.

### Step 3 — Headcount and movement

Start-of-year headcount = hired before 1-Jan **and** (no exit **or** exit on/after 1-Jan): two COUNTIFS added together. Hires and exits: COUNTIFS with `">="&start` and `"<="&end` on HireDate/ExitDate.

### Step 4 — Attrition

Industry definition: exits ÷ average headcount `=B8/AVERAGE(B5:B6)`. Department attrition uses exits ÷ (active + exits).

### Step 5 — Distribution tables

Hires per year with COUNTIF on HireYear; age bands and ratings with COUNTIFS on active staff; payroll by pay month with SUMIF.

### Step 6 — Dashboard

Six KPI cards; column chart headcount by department; clustered column hires vs still active per hire year; bar chart attrition by department; doughnut by age band; column chart of ratings. Subtitle `="As of "&TEXT(Settings!B3,"dd mmm yyyy")`.

## Excel formulas and functions used

| Function / feature | Where it is used |
|---|---|
| DATEDIF, YEARFRAC, YEAR, DATE | age, tenure, periods |
| COUNTIFS with date ranges | hires, exits, start headcount |
| AVERAGEIFS, SUMIF | averages, payroll |
| INDEX + MATCH | department on payroll |
| Nested IF | bands |
| IFERROR | ratios |
| TEXT | dynamic subtitle |
| Column, bar, doughnut charts | dashboard |

## Expected output

When your workbook is complete, these key results should match (all values are verified by recalculating the final workbook):

| Result | Expected value |
|---|---|
| Active headcount at report date | **126** |
| Headcount at 1-Jan-2025 | **123** |
| New hires in 2025 | **14** |
| Exits in 2025 | **11** |
| Attrition rate 2025 | **8.8%** |
| Average age (active) | **44.49** |
| Average tenure in years (active) | **6.84** |
| Female share (active) | **48.4%** |
| Average salary (active) | **65,070.63** |
| Q4 gross payroll | **2,456,462.17** |
| Q4 net payroll | **2,052,977.67** |
| Q4 overtime cost | **87,437.19** |



## Final project file

Open [`hr_analytics_dashboard.xlsx`](hr_analytics_dashboard.xlsx). Start with the **Start Here** sheet. The workbook uses only functions available in Excel 2010+ (a few use `IFS`/`MAXIFS`/`RANK.EQ`, noted in the sheet) and works in Excel for Windows, Mac and the web. Pivot tables and slicers cannot be generated automatically, so the formula-based summaries play their role. The extension tasks below show how to add them.

## Extension challenges

- Load the two files with Power Query and relate them in the Data Model; create a DAX measure `Attrition % := DIVIDE([Exits],[Avg Headcount])`
- Add slicers for Location and Gender via pivot tables
- Calculate the gender pay gap per job level
- Add a 12-month headcount trend using SUMPRODUCT with hire/exit dates
