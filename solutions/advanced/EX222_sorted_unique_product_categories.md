# EX222 · Sorted unique product categories — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex222) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** SORT + UNIQUE · **Difficulty:** ⭐ Easy

## Formula

```excel
=SORT(UNIQUE(Products!C2:C40))
```

> **Version note:** this function needs **Microsoft 365 or Excel 2021+** (it also works in Excel for the web).

## How it works & expected result

- Nesting dynamic-array functions is normal: UNIQUE produces the list, SORT orders it.

**Expected result:** Accessories · Electronics · Furniture · Office Supplies

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **43** (EX222).
