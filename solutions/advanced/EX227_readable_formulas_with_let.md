# EX227 · Readable formulas with LET — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex227) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** LET · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=LET(total,SUM(Sales!L2:L1001),west,SUMIF(Sales!G2:G1001,"West",Sales!L2:L1001),west/total)
```

> **Version note:** this function needs **Microsoft 365 or Excel 2021+** (it also works in Excel for the web).

## How it works & expected result

- `LET(name1, value1, name2, value2, …, calculation)` stores intermediate results — faster and easier to read.

**Result:**

| | Verified result |
|---|---|
| Result | `25.5%` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **48** (EX227).
The checking formula used there:

```excel
=SUMIF(Sales!G2:G1001,"West",Sales!L2:L1001)/SUM(Sales!L2:L1001)
```
