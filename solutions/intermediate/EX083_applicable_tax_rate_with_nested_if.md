# EX083 · Applicable tax rate with nested IF — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex083) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** Nested IF with ranges · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IF(J2<30000,0,IF(J2<60000,10%,IF(J2<100000,20%,30%)))
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- When testing with `<`, start from the **lowest** threshold.
- Level 6 solves this with an approximate VLOOKUP on TaxBrackets.

**Rates for rows 2, 6, 19, 25:**

| | Verified result |
|---|---|
| Row 2 | `10.0%` |
| Row 6 | `20.0%` |
| Row 19 | `20.0%` |
| Row 25 | `10.0%` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **15** (EX083).
The checking formula used there:

```excel
=IF(Employees!J2<30000,0,IF(Employees!J2<60000,10%,IF(Employees!J2<100000,20%,30%)))
```
