# EX042 · Reference another worksheet — Solution

[⬅ Problem statement](../../exercises/basic/01_formulas_references.md#ex042) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/01_understanding_formulas.md)

**Concept:** Cross-sheet references · **Difficulty:** ⭐ Easy

## Formula

```excel
=Products!B2   and   =Products!E2
```

## How it works & expected result

- Type `=`, click the Products tab, click B2, press Enter — Excel writes `=Products!B2`.
- If a sheet name contains spaces it must be wrapped in quotes: `='Sales 2025'!B2`.

**Values:**

| | Verified result |
|---|---|
| Value 1 | `ProBook 14 Laptop` |
| Value 2 | `1,179.99` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **11** (EX042).
The checking formula used there:

```excel
=Products!B2
```
