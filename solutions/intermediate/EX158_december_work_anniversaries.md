# EX158 · December work anniversaries — Solution

[⬅ Problem statement](../../exercises/intermediate/05_date_functions.md#ex158) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/date-functions/README.md)

**Concept:** MONTH in SUMPRODUCT · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=SUMPRODUCT(--(MONTH(Employees!G2:G151)=12))
```

## How it works & expected result

- `MONTH(range)` returns an array of month numbers; `=12` makes TRUE/FALSE; `--` turns them into 1/0; SUMPRODUCT adds them.

**Result:**

| | Verified result |
|---|---|
| Result | `10` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **90** (EX158).
