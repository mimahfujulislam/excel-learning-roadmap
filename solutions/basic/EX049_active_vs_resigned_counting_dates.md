# EX049 · Active vs. resigned (counting dates) — Solution

[⬅ Problem statement](../../exercises/basic/02_aggregate_functions.md#ex049) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/02_sum_average_min_max_count.md)

**Concept:** COUNT & COUNTBLANK on dates · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=COUNT(Employees!M2:M151)   /   =COUNTBLANK(Employees!M2:M151)
```

## How it works & expected result

- Dates are stored as numbers, so `COUNT` counts them.

**Results (resigned, still employed):**

| | Verified result |
|---|---|
| Value 1 | `24` |
| Value 2 | `126` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **18** (EX049).
The checking formula used there:

```excel
=COUNT(Employees!M2:M151)
```
