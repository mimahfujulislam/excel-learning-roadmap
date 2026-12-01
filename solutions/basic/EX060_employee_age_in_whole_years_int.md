# EX060 · Employee age in whole years (INT) — Solution

[⬅ Problem statement](../../exercises/basic/03_rounding_math.md#ex060) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/03_rounding_and_math.md)

**Concept:** INT · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=INT((DATE(2025,12,31)-H2)/365.25)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- Subtracting two dates gives days. Dividing by 365.25 gives (fractional) years.
- `INT` drops the decimals (rounds **down**), so 34.9 becomes 34 — exactly how ages work.

**Ages of the first three employees:**

| | Verified result |
|---|---|
| Row 2 | `40` |
| Row 3 | `30` |
| Row 4 | `47` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **29** (EX060).
The checking formula used there:

```excel
=INT((DATE(2025,12,31)-Employees!H2)/365.25)
```
