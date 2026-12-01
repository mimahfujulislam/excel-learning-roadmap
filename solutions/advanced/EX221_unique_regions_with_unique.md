# EX221 · Unique regions with UNIQUE — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex221) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** UNIQUE · **Difficulty:** ⭐ Easy

## Formula

```excel
=UNIQUE(Sales!G2:G1001)   and   =COUNTA(UNIQUE(Sales!G2:G1001))
```

> **Version note:** this function needs **Microsoft 365 or Excel 2021+** (it also works in Excel for the web).

## How it works & expected result

- The formula is written once; results **spill** into the cells below. A `#SPILL!` error means something is blocking those cells.

**Distinct count (verified with the classic `SUMPRODUCT(1/COUNTIF())` pattern):**

| | Verified result |
|---|---|
| Result | `4` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **42** (EX221).
The checking formula used there:

```excel
=SUMPRODUCT(1/COUNTIF(Sales!G2:G1001,Sales!G2:G1001))
```
