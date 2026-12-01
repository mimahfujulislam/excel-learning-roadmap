# EX038 · Share of total revenue (absolute reference) — Solution

[⬅ Problem statement](../../exercises/basic/01_formulas_references.md#ex038) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/01_understanding_formulas.md)

**Concept:** Absolute references ($) · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=L2/SUM($L$2:$L$1001)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `L2` is relative — it moves to L3, L4… as you copy down.
- `$L$2:$L$1001` is **absolute** — the `$` signs lock both column and row, so every row divides by the same grand total.
- Press **F4** while the cursor is on a reference to toggle `$` signs.

**Shares for the first three orders:**

| | Verified result |
|---|---|
| Row 2 | `0.04%` |
| Row 3 | `0.01%` |
| Row 4 | `0.10%` |

## Common mistake

Writing `=L2/SUM(L2:L1001)` — when copied down the range shrinks (L3:L1002…) and the percentages become wrong.

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **7** (EX038).
The checking formula used there:

```excel
=Sales!L2/SUM(Sales!$L$2:$L$1001)
```
