# EX175 · Sum a sheet chosen by name (INDIRECT) — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex175) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** INDIRECT · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=SUM(INDIRECT("'"&A1&"'!F2:F601"))
```

## How it works & expected result

- `INDIRECT(text)` turns a text string into a real reference. The quotes `'` protect sheet names with spaces.
- INDIRECT is volatile and breaks silently if a sheet is renamed.

**Result:**

| | Verified result |
|---|---|
| Result | `705,126.81` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **107** (EX175).
The checking formula used there:

```excel
=SUM(INDIRECT("Expenses!F2:F601"))
```
