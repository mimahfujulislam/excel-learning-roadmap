# EX176 · Lookup with two criteria — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex176) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** Multi-criteria INDEX/MATCH · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=INDEX(Budget!C2:C37,MATCH(1,(Budget!A2:A37="IT")*(Budget!B2:B37="Software"),0))
```

> **Array formula:** in Microsoft 365/Excel 2021 just press **Enter**. In Excel 2019 or older press **Ctrl+Shift+Enter** (Excel shows `{ }` around it).

## How it works & expected result

- Each condition becomes TRUE/FALSE; multiplying gives 1 only where **both** are TRUE. MATCH finds that 1.
- Excel 2019 and older: confirm with Ctrl+Shift+Enter.

**Result:**

| | Verified result |
|---|---|
| Result | `18,000.00` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **108** (EX176).
The checking formula used there:

```excel
=INDEX(Budget!C2:C37,MATCH(1,(Budget!A2:A37="IT")*(Budget!B2:B37="Software"),0))
```
