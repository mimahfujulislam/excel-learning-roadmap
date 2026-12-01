# EX065 · SUBTOTAL that respects filters — Solution

[⬅ Problem statement](../../exercises/basic/04_subtotal_errors.md#ex065) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/04_subtotal_and_errors.md)

**Concept:** SUBTOTAL(9 / 109) · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=SUBTOTAL(109,Sales!L2:L1001)
```

## How it works & expected result

- `SUBTOTAL(function_num, range)`: 9 = SUM, 1 = AVERAGE, 2 = COUNT, 3 = COUNTA, 4 = MAX, 5 = MIN.
- Adding 100 (109, 101…) also ignores rows hidden **manually**; 9 ignores only rows hidden by a filter.

**Results: unfiltered total, then the value you should see with Region = East:**

| | Verified result |
|---|---|
| Value 1 | `908,507.15` |
| Value 2 | `255,927.21` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **34** (EX065).
