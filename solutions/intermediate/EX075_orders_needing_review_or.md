# EX075 · Orders needing review (OR) — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex075) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** IF + OR · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IF(OR(N2="Cancelled",N2="Returned"),"Review","")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `OR(...)` returns TRUE if **at least one** condition is TRUE.
- Text comparisons are not case-sensitive.

**Number of orders that will be flagged `Review`:**

| | Verified result |
|---|---|
| Result | `103` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **7** (EX075).
The checking formula used there:

```excel
=SUMPRODUCT((Sales!N2:N1001="Cancelled")+(Sales!N2:N1001="Returned"))
```
