# EX163 · Commission rate by sales volume — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex163) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** SUMIF + approximate VLOOKUP · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=VLOOKUP(SUMIF(Sales!$H$2:$H$1001,"Alice Morgan",Sales!$L$2:$L$1001),Commission!$A$2:$B$6,2,TRUE)
```

## How it works & expected result

**Results (Alice's revenue, commission rate as a decimal):**

| | Verified result |
|---|---|
| Value 1 | `117,263.1600` |
| Value 2 | `0.0700` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **95** (EX163).
The checking formula used there:

```excel
=SUMIF(Sales!H2:H1001,"Alice Morgan",Sales!L2:L1001)
```
