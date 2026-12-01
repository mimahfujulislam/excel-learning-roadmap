# EX139 · Standardise plan names — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex139) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** PROPER + TRIM + COUNTIF · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=PROPER(TRIM(F2))
```

## How it works & expected result

- COUNTIF alone would miss `premium ` (trailing space), so the cleaned version is counted.

**Premium count:**

| | Verified result |
|---|---|
| Result | `21` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **71** (EX139).
The checking formula used there:

```excel
=SUMPRODUCT(--(PROPER(TRIM(MessyContacts!F2:F66))="Premium"))
```
