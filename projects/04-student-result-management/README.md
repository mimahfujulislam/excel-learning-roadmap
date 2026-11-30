# Project 4: Student Result Management System

[⬅ All projects](../README.md) · 📥 **Final workbook:** [`student_result_management.xlsx`](student_result_management.xlsx)

**Level:** Intermediate (Levels 2–6) · **Estimated time:** 3–4 hours · **Skills:** SUM/AVERAGE, approximate VLOOKUP, IF/AND/MIN, RANK.EQ, COUNTIFS, MAXIFS, INDEX/MATCH, conditional formatting

## Project overview

A school needs to publish end-of-year results for 120 grade-10 students in three classes. You calculate every student's results, rank them, award scholarships, analyse classes and subjects, and create a printable report card that changes with a drop-down.

## Objectives

- Calculate totals, averages, grades and GPA from a grading table
- Apply rules (pass mark, scholarship) stored as editable settings
- Rank students overall and within their class
- Compare classes and subjects with conditional statistics
- Build a lookup-driven report card

## Dataset

- [`student_data.csv`](../../datasets/student_data.csv) — 120 students, 5 subject scores, attendance
- [`grade_scale.csv`](../../datasets/grade_scale.csv) — score bands, grades, GPA

## Requirements

Your finished workbook must:

1. Settings: pass mark 50, scholarship average ≥ 80 and attendance ≥ 90 %, low-attendance threshold 75 %
2. Results columns: Total, Average, Grade, GPA, Result (pass only if **every** subject ≥ pass mark), Rank, ClassRank, Scholarship, Attendance flag
3. Failing scores and failed students highlighted in red; scholarships in green
4. Class summary: students, average, passed, pass rate, top student and total, scholarships
5. Subject analysis: average, highest, lowest, standard deviation, failures, pass rate; grade distribution; two charts
6. Report card with validated StudentID drop-down

## Step-by-step implementation

### Step 1 — Settings and grading table

Put the rules in yellow input cells on Settings. Copy GradeScale (MinScore must be sorted ascending).

### Step 2 — Student results

Total `=SUM(F2:J2)`, Average `=AVERAGE(F2:J2)`, Grade `=VLOOKUP(M2,GradeScale!$A$2:$D$7,2,TRUE)`, GPA (column 3), Result `=IF(MIN(F2:J2)>=Settings!$B$3,"Pass","Fail")`, Rank `=RANK.EQ(L2,$L$2:$L$121,0)`, ClassRank `=COUNTIFS($D$2:$D$121,D2,$L$2:$L$121,">"&L2)+1`, Scholarship with IF(AND()), attendance flag with IF.

### Step 3 — Highlight results

Scores: *Less Than* `=Settings!$B$3` → red. Result = Fail → red; Scholarship = Yes → green.

### Step 4 — Class summary

COUNTIF/AVERAGEIF/COUNTIFS per class. Top total `=MAXIFS(Results!$L$2:$L$121,Results!$D$2:$D$121,A5)`; top student with a two-condition INDEX/MATCH: `=INDEX(Results!$B$2:$B$121,MATCH(1,INDEX((Results!$D$2:$D$121=A5)*(Results!$L$2:$L$121=G5),0),0))` (the inner INDEX avoids Ctrl+Shift+Enter).

### Step 5 — Subject analysis

AVERAGE, MAX, MIN, STDEV.S, `COUNTIF(range,"<"&Settings!$B$3)` and pass rate `=1-F5/COUNT(range)`. Grade distribution with COUNTIF per grade; column charts for both tables.

### Step 6 — Report card

B4 drop-down of StudentIDs. Every field: `=IFERROR(INDEX(Results!$X$2:$X$121,MATCH($B$4,Results!$A$2:$A$121,0)),"")` with the right column. Set a print area A1:C24, portrait, fit to one page.

## Excel formulas and functions used

| Function / feature | Where it is used |
|---|---|
| SUM, AVERAGE, MIN, MAX, STDEV.S | results & statistics |
| VLOOKUP (TRUE) | grade, GPA |
| IF, AND | pass/fail, scholarship |
| RANK.EQ, COUNTIFS | overall and class rank |
| COUNTIF, AVERAGEIF, MAXIFS | class/subject summaries |
| INDEX + MATCH (2 criteria) | top student, report card |
| Data validation, conditional formatting, column charts | interface |

## Expected output

When your workbook is complete, these key results should match (all values are verified by recalculating the final workbook):

| Result | Expected value |
|---|---|
| Average score (all students) | **68.84** |
| Students passing every subject | **88** |
| Overall pass rate | **73.3%** |
| Top student | **Mei Singh** |
| Top total (out of 500) | **489** |
| Scholarships awarded | **12** |
| Math average | **67.72** |
| Students failing Math | **12** |
| Students with grade A+ | **5** |
| Report card S2025001 – total | **386** |
| Report card S2025001 – grade | **B** |
| Report card S2025001 – rank in grade | **30** |



## Final project file

Open [`student_result_management.xlsx`](student_result_management.xlsx). Start with the **Start Here** sheet. The workbook uses only functions available in Excel 2010+ (a few use `IFS`/`MAXIFS`/`RANK.EQ`, noted in the sheet) and works in Excel for Windows, Mac and the web. Pivot tables and slicers cannot be generated automatically, so the formula-based summaries play their role. The extension tasks below show how to add them.

## Extension challenges

- Change the pass mark to 40 on Settings and watch every sheet update
- Add a PivotTable: average score by Class × Gender
- Add weighted averages (Math 30 %, Science 25 %…) with SUMPRODUCT
- Mail-merge the report card for all students with a VBA loop that changes B4 and exports PDFs
