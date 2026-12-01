# EX081 · Priority shipping (AND + OR) — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex081) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** Combining AND & OR · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=IF(AND(G2="West",OR(F2="Electronics",F2="Furniture")),"Priority","")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- The OR is nested **inside** the AND: West must be TRUE, and at least one of the two categories.

**Number of Priority orders:**

| | Verified result |
|---|---|
| Result | `134` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **13** (EX081).
The checking formula used there:

```excel
=COUNTIFS(Sales!G2:G1001,"West",Sales!F2:F1001,"Electronics")+COUNTIFS(Sales!G2:G1001,"West",Sales!F2:F1001,"Furniture")
```
