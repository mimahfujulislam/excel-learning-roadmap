# EX214 · Group numbers into bands — Solution

[⬅ Problem statement](../../exercises/advanced/04_pivot_tables.md#ex214) · [Solutions index](README.md) · [📘 Topic guide](../../pivot-tables/README.md)

**Concept:** Grouping numbers · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Salary → Rows, EmployeeID → Values (it becomes *Count*).
2. Right-click a salary → Group → Starting at 40000, Ending at 140000, By 20000.

## How it works & expected result

**Count in the 40,000–59,999 band:**

| | Verified result |
|---|---|
| Result | `80` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **35** (EX214).
The checking formula used there:

```excel
=COUNTIFS(Employees!J2:J151,">=40000",Employees!J2:J151,"<60000")
```
