# EX192 · Create and use named ranges — Solution

[⬅ Problem statement](../../exercises/advanced/01_data_management.md#ex192) · [Solutions index](README.md) · [📘 Topic guide](../../data-analysis/README.md)

**Concept:** Named ranges · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=SUMIF(Region,"West",Revenue)
```

## Step-by-step

1. Select L2:L1001, click the **Name Box**, type `Revenue`, press Enter. Repeat for Region.
2. Manage names via **Formulas → Name Manager**.
3. Names make formulas readable and work as absolute references.

## How it works & expected result

**Result:**

| | Verified result |
|---|---|
| Result | `231,970.40` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **13** (EX192).
The checking formula used there:

```excel
=SUMIF(Sales!G2:G1001,"West",Sales!L2:L1001)
```
