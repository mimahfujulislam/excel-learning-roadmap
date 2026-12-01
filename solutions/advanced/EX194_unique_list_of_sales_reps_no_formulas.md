# EX194 · Unique list of sales reps (no formulas) — Solution

[⬅ Problem statement](../../exercises/advanced/01_data_management.md#ex194) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/README.md)

**Concept:** Unique records · **Difficulty:** ⭐ Easy

## Step-by-step

1. Select H1:H1001 → Data → Advanced → Copy to another location → tick **Unique records only** → choose an output cell → OK.

## How it works & expected result

**Number of unique reps:**

| | Verified result |
|---|---|
| Result | `8` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **15** (EX194).
The checking formula used there:

```excel
=SUMPRODUCT(1/COUNTIF(Sales!H2:H1001,Sales!H2:H1001))
```
