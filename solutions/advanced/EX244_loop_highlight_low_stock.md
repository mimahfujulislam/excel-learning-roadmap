# EX244 · Loop: highlight low stock — Solution

[⬅ Problem statement](../../exercises/advanced/07_vba_macros.md#ex244) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/08_vba_macros.md)

**Concept:** For loops & If in VBA · **Difficulty:** ⭐⭐⭐ Challenging

## Step-by-step

1. See `HighlightLowStock` in [Module1.bas](../../advanced-excel/vba/Module1.bas).
2. `lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row` finds the last row (like Ctrl+↑ from the bottom).
3. Inside `For r = 2 To lastRow` compute `C+D-E` and compare with column F.

## How it works & expected result

**Rows coloured:**

| | Verified result |
|---|---|
| Result | `5` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **65** (EX244).
The checking formula used there:

```excel
=SUMPRODUCT(--((Inventory!C2:C40+Inventory!D2:D40-Inventory!E2:E40)<=Inventory!F2:F40))
```
