# EX168 · INDEX basics — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex168) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** INDEX · **Difficulty:** ⭐ Easy

## Formula

```excel
=INDEX(Products!B2:B40,10)   and   =INDEX(Products!A2:H40,5,5)
```

## How it works & expected result

- `INDEX(array, row, [column])` returns the value at a position.

**Results:**

| | Verified result |
|---|---|
| Value 1 | `InkJet Color Printer` |
| Value 2 | `354.99` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **100** (EX168).
The checking formula used there:

```excel
=INDEX(Products!B2:B40,10)
```
