# EX246 · User-defined function — Solution

[⬅ Problem statement](../../exercises/advanced/07_vba_macros.md#ex246) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/08_vba_macros.md)

**Concept:** Function procedures · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. See `Grade` in [Module1.bas](../../advanced-excel/vba/Module1.bas). Put it in a standard module (Insert → Module).
2. UDFs appear in the function list under *User Defined*.

## How it works & expected result

**Grade for the student in row 2:**

| | Verified result |
|---|---|
| Result | `B` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **67** (EX246).
The checking formula used there:

```excel
=VLOOKUP(AVERAGE(Students!F2:J2),GradeScale!$A$2:$B$7,2,TRUE)
```
