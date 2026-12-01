# EX048 · Missing employee emails — Solution

[⬅ Problem statement](../../exercises/basic/02_aggregate_functions.md#ex048) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/02_sum_average_min_max_count.md)

**Concept:** COUNTBLANK · **Difficulty:** ⭐ Easy

## Formula

```excel
=COUNTBLANK(Employees!N2:N151)
```

## How it works & expected result

- `COUNTBLANK` counts empty cells — useful for data-quality checks.

**Result:**

| | Verified result |
|---|---|
| Result | `9` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **17** (EX048).
