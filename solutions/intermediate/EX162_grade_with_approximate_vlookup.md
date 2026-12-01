# EX162 · Grade with approximate VLOOKUP — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex162) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** VLOOKUP approximate match · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=VLOOKUP(M2,GradeScale!$A$2:$D$7,2,TRUE)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- With `TRUE`, VLOOKUP finds the **largest MinScore ≤ the average** — ideal for bands. The first column must be sorted ascending.

**Grades rows 2–6:**

| | Verified result |
|---|---|
| Row 2 | `B` |
| Row 3 | `D` |
| Row 4 | `D` |
| Row 5 | `B` |
| Row 6 | `B` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **94** (EX162).
The checking formula used there:

```excel
=VLOOKUP(AVERAGE(Students!F2:J2),GradeScale!$A$2:$D$7,2,TRUE)
```
