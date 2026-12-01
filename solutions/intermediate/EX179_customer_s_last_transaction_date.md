# EX179 · Customer's last transaction date — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex179) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** MAXIFS as a lookup · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=MAXIFS(Transactions!C2:C801,Transactions!B2:B801,"C0001")
```

## How it works & expected result

- When you need the latest/largest match, MAXIFS is simpler than a lookup.

**Result:**

| | Verified result |
|---|---|
| Result | `29-Dec-2025` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **111** (EX179).
