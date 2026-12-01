# EX164 · March target with HLOOKUP — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex164) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** HLOOKUP · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=HLOOKUP("Mar",Targets!$C$1:$N$9,2,FALSE)
```

## How it works & expected result

- HLOOKUP searches the **top row** and returns a value from the row number you give (row 1 of the range is the header, so row 2 = Alice and row 8 = Grace).

**Results:**

| | Verified result |
|---|---|
| Value 1 | `8,500` |
| Value 2 | `10,000` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **96** (EX164).
