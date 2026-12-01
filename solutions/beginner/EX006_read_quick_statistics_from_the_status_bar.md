# EX006 · Read quick statistics from the status bar — Solution

[⬅ Problem statement](../../exercises/beginner/01_interface_workbooks.md#ex006) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/03_excel_interface_ribbon.md)

**Concept:** Status bar · **Difficulty:** ⭐ Easy

## Step-by-step

1. Click **I2**, then press `Ctrl+Shift+↓` to extend the selection to the last value.
2. Read **Average**, **Count** and **Sum** on the status bar.
3. Right-click the status bar to switch on **Minimum**, **Maximum** and **Numerical Count** too.

## How it works & expected result

- The verified values are shown in order: Sum, Average, Count.

| | Verified result |
|---|---|
| Value 1 | `6,695.00` |
| Value 2 | `6.70` |
| Value 3 | `1,000.00` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **7** (EX006).
The checking formula used there:

```excel
=SUM(Sales!I2:I1001)
```
