# EX198 · Two-variable data table — Solution

[⬅ Problem statement](../../exercises/advanced/02_what_if_analysis.md#ex198) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/06_what_if_analysis.md)

**Concept:** Data Table (two variables) · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. Put the formula `=PMT(B2/12,B3,-B1)` in the top-left corner D10.
2. Rates in D11:D17, terms in E10:H10.
3. Select D10:H17 → Data Table → Row input `B3`, Column input `B2`.

## How it works & expected result

**Check values at 6 % for 36 and 72 months:**

| | Verified result |
|---|---|
| Value 1 | `760.55` |
| Value 2 | `414.32` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **19** (EX198).
The checking formula used there:

```excel
=PMT(0.06/12,36,-25000)
```
