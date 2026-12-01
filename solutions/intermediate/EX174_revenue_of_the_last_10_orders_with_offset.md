# EX174 · Revenue of the last 10 orders with OFFSET — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex174) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** OFFSET + COUNTA · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=SUM(OFFSET(Sales!$L$1,COUNTA(Sales!$L:$L)-10,0,10,1))
```

## How it works & expected result

- `OFFSET(reference, rows, cols, [height], [width])` builds a range by moving from a starting cell.
- COUNTA counts filled cells (1,001 including the header), so we move down 991 rows and take 10 rows.
- OFFSET is *volatile* (recalculates constantly) — on big models prefer INDEX: `=SUM(INDEX(L:L,COUNTA(L:L)-9):INDEX(L:L,COUNTA(L:L)))`.

**Result:**

| | Verified result |
|---|---|
| Result | `6,639.29` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **106** (EX174).
