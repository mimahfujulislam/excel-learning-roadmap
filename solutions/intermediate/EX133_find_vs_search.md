# EX133 · FIND vs SEARCH — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex133) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** FIND (case-sensitive) vs SEARCH · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=FIND("pro",B2)   vs   =SEARCH("pro",B2)
```

## How it works & expected result

- `FIND` is **case-sensitive** and does not allow wildcards; `SEARCH` ignores case and allows `*`/`?`.

**Results (FIND, SEARCH):**

| | Verified result |
|---|---|
| Value 1 | `not found` |
| Value 2 | `1` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **65** (EX133).
The checking formula used there:

```excel
=IFERROR(FIND("pro",Products!B2),"not found")
```
