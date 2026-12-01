# EX229 · Conditional sum with SUMPRODUCT — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex229) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** SUMPRODUCT with conditions · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=SUMPRODUCT((Sales!N2:N1001="Delivered")*(Sales!F2:F1001="Electronics")*(Sales!M2:M1001="PayPal")*Sales!L2:L1001)
```

## How it works & expected result

- Each comparison returns an array of TRUE/FALSE, multiplying turns them into 1/0, and the last array supplies the values to add.

**Result:**

| | Verified result |
|---|---|
| Result | `96,785.36` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **50** (EX229).
