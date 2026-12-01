# EX242 · Record your first macro — Solution

[⬅ Problem statement](../../exercises/advanced/07_vba_macros.md#ex242) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/08_vba_macros.md)

**Concept:** Macro recorder · **Difficulty:** ⭐ Easy

## Step-by-step

1. Enable the **Developer** tab: File → Options → Customize Ribbon → tick Developer.
2. **Developer → Record Macro** → name `FormatHeader`, store in *This Workbook* → OK.
3. Do the formatting steps → **Stop Recording**.
4. File → Save As → **Excel Macro-Enabled Workbook (*.xlsm)**.
5. Run: Developer → Macros → FormatHeader → Run (or assign to a button).

## How it works & expected result

**Expected result:** Running `FormatHeader` formats any sheet's header row in one click. Example code: [FormatHeader in Module1.bas](../../advanced-excel/vba/Module1.bas).

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **63** (EX242).
