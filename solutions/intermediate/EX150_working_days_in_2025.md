# EX150 · Working days in 2025 — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex150) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** NETWORKDAYS · **Difficulty:** ⭐ Easy

## Formula

```excel
=NETWORKDAYS(DATE(2025,1,1),DATE(2025,12,31),Holidays!A2:A12)
```

## How it works & expected result

- NETWORKDAYS counts both start and end dates if they are working days.

**Result:**

| | Verified result |
|---|---|
| Result | `250` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **82** (EX150).
