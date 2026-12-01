# EX156 · Days since last restock — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex156) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** Date difference + IF · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IF(DATE(2025,12,31)-H2>60,"Check","OK")
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

**Rows 2–4:**

| | Verified result |
|---|---|
| Row 2 | `118 days – Check` |
| Row 3 | `30 days – OK` |
| Row 4 | `31 days – OK` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **88** (EX156).
The checking formula used there:

```excel
=(DATE(2025,12,31)-Inventory!H2)&" days – "&IF(DATE(2025,12,31)-Inventory!H2>60,"Check","OK")
```
