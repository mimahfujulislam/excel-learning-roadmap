# EX071 · Flag high-value orders — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex071) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** IF · **Difficulty:** ⭐ Easy

## Formula

```excel
=IF(L2>=1000,"High","Standard")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Results for orders in rows 2–6:**

| | Verified result |
|---|---|
| Row 2 | `Standard` |
| Row 3 | `Standard` |
| Row 4 | `Standard` |
| Row 5 | `Standard` |
| Row 6 | `High` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **3** (EX071).
The checking formula used there:

```excel
=IF(Sales!L2>=1000,"High","Standard")
```
