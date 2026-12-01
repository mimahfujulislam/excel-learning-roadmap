# EX003 · Navigate a large dataset with the keyboard — Solution

[⬅ Problem statement](../../exercises/beginner/01_interface_workbooks.md#ex003) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/03_excel_interface_ribbon.md)

**Concept:** Navigation & shortcuts · **Difficulty:** ⭐ Easy

## Step-by-step

1. Click cell **A1** of the Sales sheet (`Ctrl+Home` jumps there).
2. Press `Ctrl+↓` — the cursor jumps to the last filled cell in column A. Read the row number in the **Name Box**.
3. Press `Ctrl+Home` again, then `Ctrl+→` to jump to the last filled column in row 1.
4. `Ctrl+End` jumps straight to the bottom-right corner of the used range (row and column at once).

## How it works & expected result

- The checking formula counts the filled cells in column A (`COUNTA`) and returns the row of the last one.

| | Verified result |
|---|---|
| Result | `1,001` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **4** (EX003).
The checking formula used there:

```excel
=ROW(INDEX(Sales!A:A,COUNTA(Sales!A:A)))
```
