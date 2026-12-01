# EX131 · Join several cells with TEXTJOIN — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex131) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** TEXTJOIN · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=TEXTJOIN(" | ",TRUE,E2:G2)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `TEXTJOIN(delimiter, ignore_empty, text1, …)` accepts whole ranges — CONCAT does not add delimiters.

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `Chicago | North | Consumer` |
| Row 3 | `Philadelphia | East | Consumer` |
| Row 4 | `Denver | West | Corporate` |

## Alternative / older Excel versions

Excel 2016 and older: `=E2&" | "&F2&" | "&G2`.

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **63** (EX131).
The checking formula used there:

```excel
=TEXTJOIN(" | ",TRUE,Customers!E2:G2)
```
