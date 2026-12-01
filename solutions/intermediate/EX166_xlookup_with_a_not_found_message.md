# EX166 · XLOOKUP with a not-found message — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex166) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** XLOOKUP if_not_found · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=XLOOKUP("P050",Products!A2:A40,Products!E2:E40,"Unknown product")
```

> **Version note:** this function needs **Microsoft 365 or Excel 2021+** (it also works in Excel for the web).

## How it works & expected result

**The 4th argument replaces IFERROR. Verified result:**

| | Verified result |
|---|---|
| Result | `Unknown product` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **98** (EX166).
The checking formula used there:

```excel
=IFERROR(INDEX(Products!E2:E40,MATCH("P050",Products!A2:A40,0)),"Unknown product")
```
