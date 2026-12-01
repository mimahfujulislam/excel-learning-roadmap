# EX084 · Catch a failed lookup with IFERROR — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex084) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** IFERROR · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IFERROR(VLOOKUP("P999",Products!$A$2:$B$40,2,FALSE),"Not found")
```

## How it works & expected result

- `IFERROR(value, value_if_error)` returns the formula result, or the alternative if **any** error occurs.

**Result:**

| | Verified result |
|---|---|
| Result | `Not found` |

## Common mistake

Wrapping everything in IFERROR hides real mistakes (typos, wrong ranges). Use it only where an error is expected.

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **16** (EX084).
