# EX022 · Format salaries with conditional colours using custom formats — Solution

[⬅ Problem statement](../../exercises/beginner/04_formatting.md#ex022) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/09_formatting_cells.md)

**Concept:** Custom number formats with conditions · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. Select J2:J151 → `Ctrl+1` → Custom.
2. Type `[Blue][>=100000]$#,##0;$#,##0` → OK.
3. The first section applies when the condition is true, the second to all other numbers.
4. (Level 3 shows the more flexible way: Conditional Formatting.)

## How it works & expected result

**Number of salaries that will appear in blue:**

| | Verified result |
|---|---|
| Result | `13` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **23** (EX022).
The checking formula used there:

```excel
=COUNTIF(Employees!J2:J151,">=100000")
```
