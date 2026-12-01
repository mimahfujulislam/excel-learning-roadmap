# EX145 · Employee age with DATEDIF — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex145) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** DATEDIF · **Difficulty:** ⭐ Easy

## Formula

```excel
=DATEDIF(H2,DATE(2025,12,31),"y")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- `DATEDIF(start, end, unit)`: "y" years, "m" months, "d" days, "ym" months after whole years, "md" days after whole months.
- DATEDIF is a hidden legacy function — it does not appear in autocomplete, but works in all versions.
- In real use replace the fixed date with `TODAY()`.

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `40` |
| Row 3 | `30` |
| Row 4 | `47` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **77** (EX145).
The checking formula used there:

```excel
=DATEDIF(Employees!H2,DATE(2025,12,31),"y")
```
