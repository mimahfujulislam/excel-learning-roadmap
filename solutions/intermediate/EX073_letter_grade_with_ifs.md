# EX073 · Letter grade with IFS — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex073) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** IFS · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IFS(M2>=90,"A+",M2>=80,"A",M2>=70,"B",M2>=60,"C",M2>=50,"D",TRUE,"F")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `IFS(test1, value1, test2, value2, …)` — no nesting needed.
- The last pair `TRUE,"F"` acts as the *else* — IFS has no default otherwise and would return #N/A.

**Grades:**

| | Verified result |
|---|---|
| Row 2 | `B` |
| Row 3 | `D` |
| Row 4 | `D` |
| Row 5 | `B` |
| Row 6 | `B` |

## Alternative / older Excel versions

Excel 2016 and older do not have IFS — use the nested IF from the previous exercise, or a VLOOKUP on the GradeScale table (Level 6).

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **5** (EX073).
The checking formula used there:

```excel
=IFS(AVERAGE(Students!F2:J2)>=90,"A+",AVERAGE(Students!F2:J2)>=80,"A",AVERAGE(Students!F2:J2)>=70,"B",AVERAGE(Students!F2:J2)>=60,"C",AVERAGE(Students!F2:J2)>=50,"D",TRUE,"F")
```
