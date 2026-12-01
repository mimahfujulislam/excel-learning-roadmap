# EX072 · Letter grade with nested IF — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex072) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** Nested IF · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IF(M2>=90,"A+",IF(M2>=80,"A",IF(M2>=70,"B",IF(M2>=60,"C",IF(M2>=50,"D","F")))))
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- M2 holds the average (`=AVERAGE(F2:J2)`, from Level 2).
- Excel checks the conditions **in order** and stops at the first TRUE one — so test the highest threshold first.
- Every `IF(` needs a matching `)` at the end: 5 IFs → 5 closing brackets.

**Grades for students in rows 2–6:**

| | Verified result |
|---|---|
| Row 2 | `B` |
| Row 3 | `D` |
| Row 4 | `D` |
| Row 5 | `B` |
| Row 6 | `B` |

## Common mistake

Testing `>=50` first: every student with 95 would get D because that test is already TRUE.

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **4** (EX072).
The checking formula used there:

```excel
=IF(AVERAGE(Students!F2:J2)>=90,"A+",IF(AVERAGE(Students!F2:J2)>=80,"A",IF(AVERAGE(Students!F2:J2)>=70,"B",IF(AVERAGE(Students!F2:J2)>=60,"C",IF(AVERAGE(Students!F2:J2)>=50,"D","F")))))
```
