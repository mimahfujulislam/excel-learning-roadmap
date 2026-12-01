# EX171 · Two-way lookup — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex171) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** INDEX + MATCH + MATCH · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=INDEX(Targets!C2:N9,MATCH("Grace Liu",Targets!A2:A9,0),MATCH("Oct",Targets!C1:N1,0))
```

## How it works & expected result

- The first MATCH finds the row, the second MATCH finds the column; INDEX returns the intersection.

**Result:**

| | Verified result |
|---|---|
| Result | `12,500` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **103** (EX171).
