# EX165 · Product name with XLOOKUP — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex165) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** XLOOKUP · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=XLOOKUP(E2,Products!$A$2:$A$40,Products!$B$2:$B$40)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

> **Version note:** this function needs **Microsoft 365 or Excel 2021+** (it also works in Excel for the web).

## How it works & expected result

- `XLOOKUP(lookup_value, lookup_array, return_array, [if_not_found], [match_mode], [search_mode])`.
- Exact match is the default, there is no column number to count, and inserting columns cannot break it.

**Verified with the INDEX/MATCH equivalent — rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `Highlighters 6-Pack` |
| Row 3 | `Sticky Notes Pack` |
| Row 4 | `Spiral Notebook 5-Pack` |

## Alternative / older Excel versions

XLOOKUP needs Microsoft 365 or Excel 2021+. Use INDEX/MATCH in older versions.

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **97** (EX165).
The checking formula used there:

```excel
=INDEX(Products!$B$2:$B$40,MATCH(Sales!E2,Products!$A$2:$A$40,0))
```
