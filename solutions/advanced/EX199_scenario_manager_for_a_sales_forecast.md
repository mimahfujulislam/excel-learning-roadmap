# EX199 · Scenario Manager for a sales forecast — Solution

[⬅ Problem statement](../../exercises/advanced/02_what_if_analysis.md#ex199) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/06_what_if_analysis.md)

**Concept:** Scenario Manager · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. B1 = `=SUM(Sales!L2:L1001)`, B2 = growth, B3 = returns rate, B4 = `=B1*(1+B2)*(1-B3)`.
2. **What-If Analysis → Scenario Manager → Add** each scenario with changing cells B2:B3.
3. Click **Summary** → Result cells `B4` → OK. Excel creates a *Scenario Summary* sheet.

## How it works & expected result

**Forecast for Pessimistic, Base, Optimistic:**

| | Verified result |
|---|---|
| Value 1 | `852,543.11` |
| Value 2 | `914,866.70` |
| Value 3 | `987,002.17` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **20** (EX199).
The checking formula used there:

```excel
=SUM(Sales!L2:L1001)*(1+0.02)*(1-0.08)
```
