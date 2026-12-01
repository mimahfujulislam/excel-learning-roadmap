# EX085 · Check whether a customer has transactions (IFNA) — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex085) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** IFNA · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IFNA(MATCH("C0109",Transactions!$B$2:$B$801,0),"No transactions")
```

## How it works & expected result

- `IFNA` catches **only** #N/A, so a different error (e.g. #REF!) would still show — safer than IFERROR for lookups.

**Results for C0109 and C0001:**

| | Verified result |
|---|---|
| Value 1 | `No transactions` |
| Value 2 | `157` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **17** (EX085).
The checking formula used there:

```excel
=IFNA(MATCH("C0109",Transactions!B2:B801,0),"No transactions")
```
