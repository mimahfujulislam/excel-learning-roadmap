# EX005 · Use the Name Box to jump and select — Solution

[⬅ Problem statement](../../exercises/beginner/01_interface_workbooks.md#ex005) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/03_excel_interface_ribbon.md)

**Concept:** Name Box · **Difficulty:** ⭐ Easy

## Formula

```excel
=COUNTA(Sales!G2:G1001)
```

## Step-by-step

1. Click inside the Name Box, type `L500`, press **Enter**.
2. Click the Name Box again, type `G2:G1001`, press **Enter** — the range is selected.
3. Look at the status bar (bottom right): **Count** shows the number of non-empty cells.

## How it works & expected result

- `COUNTA` counts non-empty cells — the same number the status bar shows.

| | Verified result |
|---|---|
| Result | `1,000` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **6** (EX005).
