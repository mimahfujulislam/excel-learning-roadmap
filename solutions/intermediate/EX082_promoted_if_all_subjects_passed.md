# EX082 · Promoted if all subjects passed — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex082) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** AND vs MIN shortcut · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IF(AND(F2>=50,G2>=50,H2>=50,I2>=50,J2>=50),"Promoted","Repeat")   or   =IF(MIN(F2:J2)>=50,"Promoted","Repeat")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- If the **lowest** score is ≥ 50, then all scores are ≥ 50 — so `MIN` replaces five comparisons.

**Number of promoted students:**

| | Verified result |
|---|---|
| Result | `88` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **14** (EX082).
The checking formula used there:

```excel
=SUMPRODUCT(--((Students!F2:F121>=50)*(Students!G2:G121>=50)*(Students!H2:H121>=50)*(Students!I2:I121>=50)*(Students!J2:J121>=50)))
```
