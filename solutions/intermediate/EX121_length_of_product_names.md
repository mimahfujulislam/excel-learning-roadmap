# EX121 · Length of product names — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex121) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** LEN (+ MAX array) · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=LEN(B2)   and   =MAX(LEN(B2:B40))
```

> **Array formula:** in Microsoft 365/Excel 2021 just press **Enter**. In Excel 2019 or older press **Ctrl+Shift+Enter** (Excel shows `{ }` around it).

## How it works & expected result

- `LEN` counts characters including spaces.
- `MAX(LEN(range))` is an **array formula**: in Microsoft 365 just press Enter; in Excel 2019 and older press **Ctrl+Shift+Enter**.

**Results (first product, longest):**

| | Verified result |
|---|---|
| Value 1 | `17` |
| Value 2 | `25` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **53** (EX121).
The checking formula used there:

```excel
=LEN(Products!B2)
```
