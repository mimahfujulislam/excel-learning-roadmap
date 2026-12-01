# EX225 · Date list with SEQUENCE — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex225) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** SEQUENCE · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=SEQUENCE(52,1,DATE(2025,1,6),7)
```

> **Version note:** this function needs **Microsoft 365 or Excel 2021+** (it also works in Excel for the web).

## How it works & expected result

- `SEQUENCE(rows, [columns], [start], [step])`. 6-Jan-2025 is the first Monday; step 7 days.

**First and last values:**

| | Verified result |
|---|---|
| Value 1 | `06-Jan-2025` |
| Value 2 | `29-Dec-2025` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **46** (EX225).
The checking formula used there:

```excel
=DATE(2025,1,6)
```
