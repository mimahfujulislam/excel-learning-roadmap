# EX232 · Count unique customers who bought — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex232) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** Distinct count · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=SUMPRODUCT(1/COUNTIF(Sales!D2:D1001,Sales!D2:D1001))   |   365: =COUNTA(UNIQUE(Sales!D2:D1001))
```

## How it works & expected result

- Each customer appears n times, so each occurrence counts 1/n; the fractions add up to 1 per customer.

**Result:**

| | Verified result |
|---|---|
| Result | `200` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **53** (EX232).
The checking formula used there:

```excel
=SUMPRODUCT(1/COUNTIF(Sales!D2:D1001,Sales!D2:D1001))
```
