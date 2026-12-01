# EX231 · Weighted average score — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex231) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** SUMPRODUCT weighted average · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=SUMPRODUCT(F2:J2,$F$125:$J$125)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- SUMPRODUCT multiplies pairs and adds them: Math×0.30 + Science×0.25 + …

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `77.85` |
| Row 3 | `55.00` |
| Row 4 | `55.05` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **52** (EX231).
The checking formula used there:

```excel
=SUMPRODUCT(Students!F2:J2,{0.3,0.25,0.2,0.1,0.15})
```
