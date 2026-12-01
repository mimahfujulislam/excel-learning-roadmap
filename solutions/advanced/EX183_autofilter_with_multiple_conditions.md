# EX183 · AutoFilter with multiple conditions — Solution

[⬅ Problem statement](../../exercises/advanced/01_data_management.md#ex183) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/README.md)

**Concept:** AutoFilter · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Click inside the table → `Ctrl+Shift+L` (Data → Filter).
2. Category ▾ → tick only *Electronics*.
3. Region ▾ → tick *North* and *South*.
4. Revenue ▾ → **Number Filters → Greater Than** → 2000.
5. Status bar shows *N of 1000 records found*.

## How it works & expected result

**Rows that remain visible:**

| | Verified result |
|---|---|
| Result | `31` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **4** (EX183).
The checking formula used there:

```excel
=COUNTIFS(Sales!F2:F1001,"Electronics",Sales!G2:G1001,"North",Sales!L2:L1001,">2000")+COUNTIFS(Sales!F2:F1001,"Electronics",Sales!G2:G1001,"South",Sales!L2:L1001,">2000")
```
