# Project 3: Employee Management System

[⬅ All projects](../README.md) · 📥 **Final workbook:** [`employee_management_system.xlsx`](employee_management_system.xlsx)

**Level:** Intermediate (Levels 3–6) · **Estimated time:** 3–4 hours · **Skills:** text & date functions, DATEDIF/YEARFRAC/EDATE, approximate VLOOKUP, INDEX/MATCH, COUNTIFS/AVERAGEIFS, data validation

## Project overview

HR keeps a list of 150 employees. You turn it into a mini HR system: calculated fields for every employee, a searchable profile card and a department summary that management can read at a glance. All rules (report date, bonus rules, salary bands) live on a Settings sheet so they can be changed without touching formulas.

## Objectives

- Derive new fields from raw HR data with text, date and logical functions
- Use an approximate-match lookup table for salary bands
- Build an interactive lookup card driven by a drop-down
- Summarise headcount, attrition, pay and diversity by department
- Keep assumptions in one Settings sheet

## Dataset

- [`employee_data.csv`](../../datasets/employee_data.csv) — 150 employees, 14 columns

## Requirements

Your finished workbook must:

1. Settings sheet: report date 31-Dec-2025, bonus minimum rating 4, bonus 10 % of salary, salary-band table
2. Calculated columns: FullName, Age, TenureYears (to exit date for leavers), AgeBand, SalaryBand, ProbationEnd, Bonus, EmailStatus
3. Employee Card with a validated EmployeeID drop-down and 13 looked-up fields that never show errors
4. Department Summary with active headcount, resigned, attrition %, average salary, payroll cost, average rating, average tenure, female %, bonus pool and a company total row
5. Salary-band distribution, data-quality counts and two charts

## Step-by-step implementation

### Step 1 — Settings sheet

Create input cells (yellow, blue text): report date `=DATE(2025,12,31)`, minimum rating 4, bonus 10 %. Salary bands: `0 | Band 1 (<50K)`, `50000 | Band 2 (50-75K)`, `75000 | Band 3 (75-100K)`, `100000 | Band 4 (100K+)` — sorted ascending for approximate match.

### Step 2 — Calculated columns

FullName `=B2&" "&C2` · Age `=DATEDIF(H2,Settings!$B$3,"y")` · Tenure `=ROUND(YEARFRAC(G2,IF(M2="",Settings!$B$3,M2),1),1)` (leavers: tenure until exit) · AgeBand with nested IF · SalaryBand `=VLOOKUP(J2,Settings!$A$8:$B$11,2,TRUE)` · ProbationEnd `=EDATE(G2,6)` · Bonus `=IF(AND(L2="Active",K2>=Settings!$B$4),J2*Settings!$B$5,0)` · EmailStatus `=IF(N2="","Missing","OK")`.

### Step 3 — Formatting rules

Red fill for *Missing* emails; grey italic IDs for resigned employees with the formula rule `=$L2="Resigned"`.

### Step 4 — Employee card

B4: Data Validation list `=Employees!$A$2:$A$151`. Each field: `=IFERROR(INDEX(Employees!$O$2:$O$151,MATCH($B$4,Employees!$A$2:$A$151,0)),"")` — change only the return column.

### Step 5 — Department summary

Active `=COUNTIFS(Employees!$E$2:$E$151,A5,Employees!$L$2:$L$151,"Active")`; Attrition `=C5/(B5+C5)`; Avg salary/rating/tenure with AVERAGEIFS on active staff; Female % with a three-condition COUNTIFS divided by headcount. Company row uses the same formulas without the department condition.

### Step 6 — Charts & checks

Bar chart of headcount, bar chart of average salary. Check that Active + Resigned = 150 and that the salary-band counts add up to the active headcount.

## Excel formulas and functions used

| Function / feature | Where it is used |
|---|---|
| & (concatenate) | FullName |
| DATEDIF, YEARFRAC, EDATE, DATE | age, tenure, probation |
| Nested IF, AND | age band, bonus |
| VLOOKUP (approximate) | salary band |
| INDEX + MATCH + IFERROR | employee card |
| COUNTIFS, SUMIFS, AVERAGEIFS | department summary |
| COUNTIF | data quality |
| Data validation, conditional formatting, charts | interface |

## Expected output

When your workbook is complete, these key results should match (all values are verified by recalculating the final workbook):

| Result | Expected value |
|---|---|
| Active employees | **126** |
| Resigned employees | **24** |
| Attrition rate (resigned ÷ all) | **16.0%** |
| Average salary (active) | **65,070.63** |
| Annual payroll cost (active) | **8,198,900.00** |
| Total bonus pool | **387,890.00** |
| Female share of active staff | **48.4%** |
| Average IT salary (active) | **63,910.53** |
| Employees with missing email | **9** |
| Employee card for E1005 – name | **Emma Young** |
| Employee card for E1005 – tenure (years) | **11.90** |



## Final project file

Open [`employee_management_system.xlsx`](employee_management_system.xlsx). Start with the **Start Here** sheet. The workbook uses only functions available in Excel 2010+ (a few use `IFS`/`MAXIFS`/`RANK.EQ`, noted in the sheet) and works in Excel for Windows, Mac and the web. Pivot tables and slicers cannot be generated automatically, so the formula-based summaries play their role. The extension tasks below show how to add them.

## Extension challenges

- Add a PivotTable of active headcount by Department × Location with a slicer on SalaryBand
- Add hires per year (COUNTIFS on YEAR of HireDate) and plot a hiring trend
- Protect the Employees sheet so only HR can edit raw columns
- Add a photo/notes area to the card using a comment or linked picture
