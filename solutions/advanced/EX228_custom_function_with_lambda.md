# EX228 · Custom function with LAMBDA — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex228) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** LAMBDA + Name Manager · **Difficulty:** ⭐⭐⭐ Challenging

## Formula

```excel
Name Manager → New → Name: MARGINPCT → Refers to: =LAMBDA(price,cost,(price-cost)/price)   then   =MARGINPCT(E2,F2)
```

> **Version note:** this function needs **Microsoft 365 or Excel 2021+** (it also works in Excel for the web).

## How it works & expected result

- Test a LAMBDA in a cell first: `=LAMBDA(p,c,(p-c)/p)(E2,F2)`.
- Once named, the function works like a built-in one anywhere in the workbook.

**Result for the first product:**

| | Verified result |
|---|---|
| Result | `32.1%` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **49** (EX228).
The checking formula used there:

```excel
=(Products!E2-Products!F2)/Products!E2
```
