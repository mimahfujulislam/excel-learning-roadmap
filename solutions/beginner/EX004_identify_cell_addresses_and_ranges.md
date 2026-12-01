# EX004 · Identify cell addresses and ranges — Solution

[⬅ Problem statement](../../exercises/beginner/01_interface_workbooks.md#ex004) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/03_excel_interface_ribbon.md)

**Concept:** Rows, columns, cells & references · **Difficulty:** ⭐ Easy

## Formula

```excel
=Sales!H2
```

## Step-by-step

1. Look along row 1: *Revenue* is in column **L**, so its address is **L1**.
2. Quantity is in column **I**; the data runs from row 2 to row 1001 → range **I2:I1001**.
3. Click **H2** (or type `H2` in the Name Box and press Enter) and read the value.

## How it works & expected result

- `=Sales!H2` simply returns whatever is stored in H2 of the Sales sheet.

| | Verified result |
|---|---|
| Result | `Alice Morgan` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **5** (EX004).
