# EX119 · City code — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex119) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** LEFT + UPPER · **Difficulty:** ⭐ Easy

## Formula

```excel
=UPPER(LEFT(E2,3))
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `CHI` |
| Row 3 | `PHI` |
| Row 4 | `DEN` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **51** (EX119).
The checking formula used there:

```excel
=UPPER(LEFT(Customers!E2,3))
```
