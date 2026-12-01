# EX233 · AGGREGATE ignoring errors — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex233) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** AGGREGATE · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=AGGREGATE(14,6,Inventory!E2:E40/Inventory!C2:C40,1)
```

## How it works & expected result

- Function 14 = LARGE, option 6 = ignore error values; the last argument is k (1 = largest).

**Result:**

| | Verified result |
|---|---|
| Result | `13.29` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **54** (EX233).
