# EX011 · Paste Special – Multiply to apply a price increase — Solution

[⬅ Problem statement](../../exercises/beginner/02_data_entry_selection.md#ex011) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/06_data_entry_editing.md)

**Concept:** Paste Special operations · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=ROUND(Products!E2*1.05,2)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## Step-by-step

1. Select E2:E40, copy, click J2, paste.
2. Type `1.05` in **L1** and copy it (`Ctrl+C`).
3. Select **J2:J40** → `Ctrl+Alt+V` → under *Operation* choose **Multiply** → OK.
4. Each cell in J is multiplied by 1.05. Delete L1 afterwards.

## How it works & expected result

**Expected prices for the first three products (rounded to cents):**

| | Verified result |
|---|---|
| Row 2 | `1,238.99` |
| Row 3 | `1,212.74` |
| Row 4 | `913.49` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **12** (EX011).
