# Automation with Macros & VBA — Exercises

Level: **Advanced (Levels 7–10 – Data Management, Visualization, Pivot Tables & Advanced Excel)** · 5 exercises · [⬅ Back to advanced exercises](README.md) · [📘 Learn this topic first](../../advanced-excel/08_vba_macros.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX242](#ex242) | Record your first macro | ⭐ Easy | Macro recorder |
| [EX243](#ex243) | Edit recorded code with relative references | ⭐⭐ Medium | VBA editor basics |
| [EX244](#ex244) | Loop: highlight low stock | ⭐⭐⭐ Challenging | For loops & If in VBA |
| [EX245](#ex245) | Automate a monthly report | ⭐⭐⭐ Challenging | VBA: sheets, formulas, charts |
| [EX246](#ex246) | User-defined function | ⭐⭐ Medium | Function procedures |

---

<a id="ex242"></a>
### EX242 · Record your first macro

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Macro recorder |

**Problem**

Record a macro `FormatHeader` that makes row 1 bold, blue-filled and frozen. Save the file as **.xlsm** and run it on another sheet.

**Expected output:** A reusable macro.

➡️ **Solution:** [EX242 solution](../../solutions/advanced/EX242_record_your_first_macro.md)

---

<a id="ex243"></a>
### EX243 · Edit recorded code with relative references

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | VBA editor basics |

**Problem**

Open the VBA editor (Alt+F11), review the recorded code, and change it so it works on the **active** sheet whatever its name.

**Expected output:** Clean VBA code.

➡️ **Solution:** [EX243 solution](../../solutions/advanced/EX243_edit_recorded_code_with_relative_references.md)

---

<a id="ex244"></a>
### EX244 · Loop: highlight low stock

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Inventory`](../../datasets/inventory_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | For loops & If in VBA |

**Problem**

Write a macro that loops through Inventory rows and colours the row orange when ClosingStock ≤ ReorderLevel. How many rows should be coloured?

**Expected output:** Rows highlighted by code.

➡️ **Solution:** [EX244 solution](../../solutions/advanced/EX244_loop_highlight_low_stock.md)

---

<a id="ex245"></a>
### EX245 · Automate a monthly report

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | VBA: sheets, formulas, charts |

**Problem**

Write a macro that creates a new sheet `Report`, writes a revenue-by-region summary with SUMIF formulas, formats it and adds a column chart.

**Expected output:** A generated report sheet.

➡️ **Solution:** [EX245 solution](../../solutions/advanced/EX245_automate_a_monthly_report.md)

---

<a id="ex246"></a>
### EX246 · User-defined function

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Function procedures |

**Problem**

Write a VBA function `Grade(score)` that returns A+/A/B/C/D/F and use it in a cell: `=Grade(M2)`.

**Expected output:** A custom worksheet function.

➡️ **Solution:** [EX246 solution](../../solutions/advanced/EX246_user_defined_function.md)
