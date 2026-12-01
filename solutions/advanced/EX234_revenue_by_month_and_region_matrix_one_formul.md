# EX234 · Revenue by month and region matrix (one formula) — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex234) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** SUMIFS + mixed refs · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=SUMIFS(Sales!$L$2:$L$1001,Sales!$G$2:$G$1001,B$1,Sales!$B$2:$B$1001,">="&$A2,Sales!$B$2:$B$1001,"<="&EOMONTH($A2,0))
```

## How it works & expected result

- Months as first-of-month dates in A2:A13, regions in B1:E1.

**Check value — West, December:**

| | Verified result |
|---|---|
| Result | `21,966.83` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **55** (EX234).
The checking formula used there:

```excel
=SUMIFS(Sales!L2:L1001,Sales!G2:G1001,"West",Sales!B2:B1001,">="&DATE(2025,12,1),Sales!B2:B1001,"<="&DATE(2025,12,31))
```
