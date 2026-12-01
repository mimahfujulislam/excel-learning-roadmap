# EX079 · Region code with SWITCH — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex079) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** SWITCH · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=SWITCH(G2,"North","N","South","S","East","E","West","W","?")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `SWITCH(expression, value1, result1, …, default)` compares one value against a list — cleaner than nested IFs for exact matches.

**Codes rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `N` |
| Row 3 | `E` |
| Row 4 | `W` |

## Alternative / older Excel versions

SWITCH needs Excel 2019/365. Older: `=IF(G2="North","N",IF(G2="South","S",IF(G2="East","E",IF(G2="West","W","?"))))` or `=LEFT(G2,1)`.

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **11** (EX079).
The checking formula used there:

```excel
=SWITCH(Sales!G2,"North","N","South","S","East","E","West","W","?")
```
