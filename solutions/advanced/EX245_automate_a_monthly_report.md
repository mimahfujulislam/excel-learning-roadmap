# EX245 · Automate a monthly report — Solution

[⬅ Problem statement](../../exercises/advanced/07_vba_macros.md#ex245) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/08_vba_macros.md)

**Concept:** VBA: sheets, formulas, charts · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. See `BuildRegionReport` in [Module1.bas](../../advanced-excel/vba/Module1.bas).
2. The macro deletes an old *Report* sheet (with alerts off), adds a new one, writes formulas with `.Formula`, then `ChartObjects.Add`.

## How it works & expected result

**Values the report should show (North, South, East, West):**

| | Verified result |
|---|---|
| Value 1 | `226,208.37` |
| Value 2 | `194,401.17` |
| Value 3 | `255,927.21` |
| Value 4 | `231,970.40` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **66** (EX245).
The checking formula used there:

```excel
=SUMIF(Sales!G2:G1001,"North",Sales!L2:L1001)
```
