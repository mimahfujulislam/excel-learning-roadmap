# EX070 · Pass or fail in Math — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex070) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** IF · **Difficulty:** ⭐ Easy

## Formula

```excel
=IF(F2>=50,"Pass","Fail")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `IF(logical_test, value_if_true, value_if_false)`.
- `F2>=50` is the test: it is either TRUE or FALSE.
- Text results must be in double quotes.

**Results for the first three students:**

| | Verified result |
|---|---|
| Row 2 | `Pass` |
| Row 3 | `Fail` |
| Row 4 | `Pass` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **2** (EX070).
The checking formula used there:

```excel
=IF(Students!F2>=50,"Pass","Fail")
```
