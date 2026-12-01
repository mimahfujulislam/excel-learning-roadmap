# EX226 · Dynamic revenue summary — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex226) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** Spill references (#) · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=SUMIFS(Sales!L2:L1001,Sales!G2:G1001,A2#)
```

> **Version note:** this function needs **Microsoft 365 or Excel 2021+** (it also works in Excel for the web).

## How it works & expected result

- `A2#` refers to the **whole spilled range** starting in A2.

**UNIQUE lists regions in order of first appearance (North, East, West, South); B2# then shows:**

| | Verified result |
|---|---|
| Value 1 | `226,208.37` |
| Value 2 | `255,927.21` |
| Value 3 | `231,970.40` |
| Value 4 | `194,401.17` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **47** (EX226).
The checking formula used there:

```excel
=SUMIF(Sales!G2:G1001,"North",Sales!L2:L1001)
```
