# EX134 · Is it a chair? — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex134) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** ISNUMBER + SEARCH · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=ISNUMBER(SEARCH("chair",B2))
```

## How it works & expected result

- SEARCH returns a number if found and #VALUE! if not; ISNUMBER turns that into TRUE/FALSE.

**Number of TRUE results:**

| | Verified result |
|---|---|
| Result | `3` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **66** (EX134).
The checking formula used there:

```excel
=SUMPRODUCT(--ISNUMBER(SEARCH("chair",Products!B2:B40)))
```
