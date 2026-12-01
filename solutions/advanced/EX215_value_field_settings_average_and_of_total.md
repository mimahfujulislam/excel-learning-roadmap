# EX215 · Value field settings: average and % of total — Solution

[⬅ Problem statement](../../exercises/advanced/04_pivot_tables.md#ex215) · [Solutions index](README.md) · [📘 Topic guide](../../pivot-tables/README.md)

**Concept:** Value Field Settings / Show Values As · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Drag Revenue into Values three times.
2. 2nd field → Value Field Settings → Summarize by **Average**.
3. 3rd field → **Show Values As → % of Grand Total**.

## How it works & expected result

**Electronics average order and share (as a decimal):**

| | Verified result |
|---|---|
| Value 1 | `1,370.15` |
| Value 2 | `0.48` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **36** (EX215).
The checking formula used there:

```excel
=AVERAGEIF(Sales!F2:F1001,"Electronics",Sales!L2:L1001)
```
