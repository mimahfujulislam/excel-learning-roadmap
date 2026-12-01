# EX243 · Edit recorded code with relative references — Solution

[⬅ Problem statement](../../exercises/advanced/07_vba_macros.md#ex243) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/08_vba_macros.md)

**Concept:** VBA editor basics · **Difficulty:** ⭐⭐ Medium

## Step-by-step

1. Recorded code often contains `Sheets("Sales").Select` and `Selection` — replace with `With ActiveSheet.Rows(1) … End With`.
2. Remove unnecessary `.Select` lines; work with objects directly.

## How it works & expected result

**Expected result:** See `FormatHeader` in [Module1.bas](../../advanced-excel/vba/Module1.bas) — it uses `ActiveSheet` instead of a fixed sheet name.

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **64** (EX243).
