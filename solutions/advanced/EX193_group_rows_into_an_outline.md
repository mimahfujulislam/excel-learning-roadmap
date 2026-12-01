# EX193 · Group rows into an outline — Solution

[⬅ Problem statement](../../exercises/advanced/01_data_management.md#ex193) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/README.md)

**Concept:** Subtotal & Group/Outline · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Sort by Region first (Subtotal works on blocks of equal values).
2. **Data → Outline → Subtotal**: At each change in *Region*, Use function *Sum*, Add subtotal to *Revenue* → OK.
3. Click the **2** outline button (left margin) to see only subtotals.
4. Manual grouping: select rows → `Shift+Alt+→` (group) / `Shift+Alt+←` (ungroup).

## How it works & expected result

**Subtotals you should see (East, North, South, West):**

| | Verified result |
|---|---|
| Value 1 | `255,927.21` |
| Value 2 | `226,208.37` |
| Value 3 | `194,401.17` |
| Value 4 | `231,970.40` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **14** (EX193).
The checking formula used there:

```excel
=SUMIF(Sales!G2:G1001,"East",Sales!L2:L1001)
```
