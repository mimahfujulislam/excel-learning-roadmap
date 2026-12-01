# EX177 · XLOOKUP with multiple criteria — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex177) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** XLOOKUP Boolean logic · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=XLOOKUP(1,(Budget!A2:A37="Finance")*(Budget!B2:B37="Marketing"),Budget!C2:C37)
```

> **Version note:** this function needs **Microsoft 365 or Excel 2021+** (it also works in Excel for the web).

## How it works & expected result

**Verified with SUMIFS (works because the combination is unique):**

| | Verified result |
|---|---|
| Result | `62,000.00` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **109** (EX177).
The checking formula used there:

```excel
=SUMIFS(Budget!C2:C37,Budget!A2:A37,"Finance",Budget!B2:B37,"Marketing")
```
