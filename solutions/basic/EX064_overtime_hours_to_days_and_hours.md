# EX064 · Overtime hours to days and hours — Solution

[⬅ Problem statement](../../exercises/basic/03_rounding_math.md#ex064) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/03_rounding_and_math.md)

**Concept:** INT & MOD together · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=INT(total/8)   and   =MOD(total,8)   where total =SUMIF(Payroll!B2:B379,"E1001",Payroll!G2:G379)
```

## How it works & expected result

- SUMIF (Level 3) totals the overtime hours for E1001.
- `INT(total/8)` = full days, `MOD(total,8)` = hours left.

**Results (days, hours):**

| | Verified result |
|---|---|
| Value 1 | `1` |
| Value 2 | `3` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **33** (EX064).
The checking formula used there:

```excel
=INT(SUMIF(Payroll!B2:B379,"E1001",Payroll!G2:G379)/8)
```
