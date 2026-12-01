# EX155 · Orders in November — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex155) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** COUNTIFS with DATE/EOMONTH · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=COUNTIFS(Sales!B2:B1001,">="&DATE(2025,11,1),Sales!B2:B1001,"<="&EOMONTH(DATE(2025,11,1),0))
```

## How it works & expected result

**Result:**

| | Verified result |
|---|---|
| Result | `87` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **87** (EX155).
