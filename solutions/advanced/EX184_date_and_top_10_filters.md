# EX184 · Date and top-10 filters — Solution

[⬅ Problem statement](../../exercises/advanced/01_data_management.md#ex184) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/README.md)

**Concept:** Date filters, Top 10 filter · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. OrderDate ▾ → **Date Filters → Between** 1-Oct-2025 and 31-Dec-2025 (or tick only Oct–Dec in the tree).
2. Clear it, then Revenue ▾ → **Number Filters → Top 10…** → Top 10 Items.

## How it works & expected result

**The 10th largest revenue (the smallest one shown by the Top-10 filter):**

| | Verified result |
|---|---|
| Result | `4,619.96` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **5** (EX184).
The checking formula used there:

```excel
=LARGE(Sales!L2:L1001,10)
```
