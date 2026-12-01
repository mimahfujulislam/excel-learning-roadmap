# EX076 · Not yet delivered (NOT) — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex076) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** NOT · **Difficulty:** ⭐ Easy

## Formula

```excel
=NOT(N2="Delivered")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `NOT` flips TRUE↔FALSE. `=N2<>"Delivered"` gives the same result.

**Number of TRUE results:**

| | Verified result |
|---|---|
| Result | `187` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **8** (EX076).
The checking formula used there:

```excel
=COUNTIF(Sales!N2:N1001,"<>Delivered")
```
