# EX210 · Your first pivot table — Solution

[⬅ Problem statement](../../exercises/advanced/04_pivot_tables.md#ex210) · [Solutions index](README.md) · [📘 Topic guide](../../pivot-tables/README.md)

**Concept:** Pivot table basics · **Difficulty:** ⭐ Easy

## Step-by-step

1. Click inside the data → **Insert → PivotTable** → New Worksheet → OK.
2. Drag **Region** to *Rows* and **Revenue** to *Values*.
3. Right-click a value → Number Format → Currency.

## How it works & expected result

**Expected pivot values (East, North, South, West, Grand Total):**

| | Verified result |
|---|---|
| Value 1 | `255,927.21` |
| Value 2 | `226,208.37` |
| Value 3 | `194,401.17` |
| Value 4 | `231,970.40` |
| Value 5 | `908,507.15` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **31** (EX210).
The checking formula used there:

```excel
=SUMIF(Sales!G2:G1001,"East",Sales!L2:L1001)
```
