# EX132 · List all furniture products in one cell — Solution

[⬅ Problem statement](../../exercises/intermediate/04_text_functions.md#ex132) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/text-functions/README.md)

**Concept:** TEXTJOIN + IF (array) · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=TEXTJOIN(", ",TRUE,IF(Products!C2:C40="Furniture",Products!B2:B40,""))
```

> **Array formula:** in Microsoft 365/Excel 2021 just press **Enter**. In Excel 2019 or older press **Ctrl+Shift+Enter** (Excel shows `{ }` around it).

## How it works & expected result

- `IF` returns the name for furniture rows and "" for others; TEXTJOIN skips the empty ones.
- In Excel 2019 confirm with Ctrl+Shift+Enter; in 365 just Enter.

**Result:**

| | Verified result |
|---|---|
| Result | `Ergonomic Office Chair, Mesh Task Chair, Executive Leather Chair, Standing Desk Electric, Compact Writing Desk, L-Shaped Corner Desk, 3-Drawer Filing Cabinet, Bookshelf 5-Tier, Mobile Pedestal` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **64** (EX132).
The checking formula used there:

```excel
=TEXTJOIN(", ",TRUE,IF(Products!C2:C40="Furniture",Products!B2:B40,""))
```
