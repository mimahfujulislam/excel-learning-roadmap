# EX098 · Hotel spending (wildcards) — Solution

[⬅ Problem statement](../../exercises/intermediate/02_conditional_aggregation.md#ex098) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/03_conditional_aggregation.md)

**Concept:** SUMIF with wildcards · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=SUMIF(Expenses!E2:E601,"*Hotel*",Expenses!F2:F601)
```

## How it works & expected result

- `*` = any characters, `?` = one character. `"*Hotel*"` matches *CityStay Hotels*.

**Result:**

| | Verified result |
|---|---|
| Result | `65,170.65` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **30** (EX098).
