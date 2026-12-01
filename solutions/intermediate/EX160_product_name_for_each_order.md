# EX160 · Product name for each order — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex160) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** VLOOKUP exact match · **Difficulty:** ⭐ Easy

## Formula

```excel
=VLOOKUP(E2,Products!$A$2:$H$40,2,FALSE)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `VLOOKUP(lookup_value, table, col_index, FALSE)`: find E2 in the **first** column of the table and return column 2.
- `FALSE` = exact match. The table is absolute so it does not move when copied.

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `Highlighters 6-Pack` |
| Row 3 | `Sticky Notes Pack` |
| Row 4 | `Spiral Notebook 5-Pack` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **92** (EX160).
The checking formula used there:

```excel
=VLOOKUP(Sales!E2,Products!$A$2:$H$40,2,FALSE)
```
