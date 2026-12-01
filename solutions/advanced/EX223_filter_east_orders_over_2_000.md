# EX223 · FILTER East orders over 2,000 — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex223) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** FILTER · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=FILTER(Sales!A2:N1001,(Sales!G2:G1001="East")*(Sales!L2:L1001>2000),"None")
```

> **Version note:** this function needs **Microsoft 365 or Excel 2021+** (it also works in Excel for the web).

## How it works & expected result

- Multiply conditions for **AND**, add them for **OR**: `(A)+(B)`.

**Number of rows FILTER returns:**

| | Verified result |
|---|---|
| Result | `34` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **44** (EX223).
The checking formula used there:

```excel
=COUNTIFS(Sales!G2:G1001,"East",Sales!L2:L1001,">2000")
```
