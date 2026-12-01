# EX062 · Round prices to .99 endings — Solution

[⬅ Problem statement](../../exercises/basic/03_rounding_math.md#ex062) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/03_rounding_and_math.md)

**Concept:** INT for price points · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=INT(E2)+0.99
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `INT(24.37)` = 24, plus 0.99 = 24.99.

**First three products:**

| | Verified result |
|---|---|
| Row 2 | `1,179.99` |
| Row 3 | `1,154.99` |
| Row 4 | `869.99` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **31** (EX062).
The checking formula used there:

```excel
=INT(Products!E2)+0.99
```
