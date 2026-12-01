# EX167 · Look left: ID from product name — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex167) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** INDEX + MATCH / XLOOKUP · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=INDEX(Products!A2:A40,MATCH("Standing Desk Electric",Products!B2:B40,0))
```

## How it works & expected result

- VLOOKUP cannot look left. `MATCH` finds the row position in column B; `INDEX` returns that position from column A.
- 365: `=XLOOKUP("Standing Desk Electric",B2:B40,A2:A40)`.

**Result:**

| | Verified result |
|---|---|
| Result | `P024` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **99** (EX167).
