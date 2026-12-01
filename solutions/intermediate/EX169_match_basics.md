# EX169 · MATCH basics — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex169) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** MATCH · **Difficulty:** ⭐ Easy

## Formula

```excel
=MATCH("Ergonomic Office Chair",Products!B2:B40,0)
```

## How it works & expected result

- `MATCH(lookup_value, lookup_array, 0)` — 0 means exact; it returns a **position**, not a value.

**Result:**

| | Verified result |
|---|---|
| Result | `21` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **101** (EX169).
