# EX172 · Position with XMATCH — Solution

[⬅ Problem statement](../../exercises/intermediate/06_lookup_functions.md#ex172) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/lookup-functions/README.md)

**Concept:** XMATCH · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
=XMATCH("Sep",Targets!C1:N1)   and   =XMATCH("Henry Walsh",Sales!H2:H1001,0,-1)
```

> **Version note:** this function needs **Microsoft 365 or Excel 2021+** (it also works in Excel for the web).

## How it works & expected result

- XMATCH defaults to exact match and can search last-to-first (`-1`).

**Verified positions:**

| | Verified result |
|---|---|
| Value 1 | `9` |
| Value 2 | `997` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **104** (EX172).
The checking formula used there:

```excel
=MATCH("Sep",Targets!C1:N1,0)
```
