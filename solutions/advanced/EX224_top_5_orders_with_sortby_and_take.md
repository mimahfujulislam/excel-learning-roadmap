# EX224 · Top 5 orders with SORTBY and TAKE — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex224) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** SORTBY / TAKE / CHOOSECOLS · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=TAKE(SORTBY(CHOOSECOLS(Sales!A2:N1001,1,12),Sales!L2:L1001,-1),5)
```

> **Version note:** this function needs **Microsoft 365 or Excel 2021+** (it also works in Excel for the web).

## How it works & expected result

- SORTBY sorts one array by another; `-1` = descending. TAKE keeps the first n rows; CHOOSECOLS picks columns 1 and 12.
- Several orders tie at exactly the same value (same laptop, same quantity, no discount) — that is normal in real data.

**Revenues of the top 5 (verified with LARGE):**

| | Verified result |
|---|---|
| Value 1 | `4,719.96` |
| Value 2 | `4,719.96` |
| Value 3 | `4,719.96` |
| Value 4 | `4,719.96` |
| Value 5 | `4,719.96` |

## Alternative / older Excel versions

Older Excel: `=LARGE(L2:L1001,ROW(A1))` copied down 5 rows, with INDEX/MATCH for the IDs.

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **45** (EX224).
The checking formula used there:

```excel
=LARGE(Sales!L2:L1001,1)
```
