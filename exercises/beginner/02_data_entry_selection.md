# Data Entry, Editing, Selecting & Paste Special — Exercises

Level: **Beginner (Level 1 – Excel Fundamentals)** · 6 exercises · [⬅ Back to beginner exercises](README.md) · [📘 Learn this topic first](../../fundamentals/06_data_entry_editing.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX007](#ex007) | Enter a small product price list | ⭐ Easy | Data entry & editing |
| [EX008](#ex008) | Undo, redo and clear content vs. clear all | ⭐ Easy | Editing |
| [EX009](#ex009) | Select non-adjacent columns | ⭐ Easy | Selecting cells & ranges |
| [EX010](#ex010) | Paste Special – Values only | ⭐⭐ Medium | Paste Special |
| [EX011](#ex011) | Paste Special – Multiply to apply a price increase | ⭐⭐ Medium | Paste Special operations |
| [EX012](#ex012) | Transpose a table | ⭐⭐ Medium | Paste Special – Transpose |

---

<a id="ex007"></a>
### EX007 · Enter a small product price list

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | Data entry & editing |

**Problem**

In a new sheet, enter the table below exactly (headers in row 1):

| Product | Price | Stock |
|---|---|---|
| Wireless Mouse | 24.99 | 120 |
| USB-C Hub 7-in-1 | 39.99 | 75 |
| Desk Organizer | 18.50 | 40 |

Then correct the Desk Organizer price to `19.50` by **editing** the cell (not retyping).

**Expected output:** A 4-row × 3-column table; the edited cell shows 19.5.

➡️ **Solution:** [EX007 solution](../../solutions/beginner/EX007_enter_a_small_product_price_list.md)

---

<a id="ex008"></a>
### EX008 · Undo, redo and clear content vs. clear all

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | Editing |

**Problem**

Type `Test` into C10 and make it bold with a yellow fill. (a) Press **Delete** — what remains? (b) Undo, then use **Home → Clear → Clear All**. What is the difference?

**Expected output:** An explanation of the difference between deleting contents and clearing formats.

➡️ **Solution:** [EX008 solution](../../solutions/beginner/EX008_undo_redo_and_clear_content_vs_clear_all.md)

---

<a id="ex009"></a>
### EX009 · Select non-adjacent columns

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Selecting cells & ranges |

**Problem**

On the Sales sheet select the columns **OrderID**, **Region** and **Revenue** at the same time (non-adjacent selection) and copy them to a new sheet named `Extract`.

**Expected output:** A new sheet with three columns: OrderID, Region, Revenue (1,001 rows including header).

➡️ **Solution:** [EX009 solution](../../solutions/beginner/EX009_select_non_adjacent_columns.md)

---

<a id="ex010"></a>
### EX010 · Paste Special – Values only

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Paste Special |

**Problem**

In the Sales sheet create a helper formula in P2: `=I2*J2` and fill it down. Copy P2:P1001 and paste it into Q2 as **values only**. Then delete column P. Does Q still show numbers?

**Expected output:** Column Q keeps the numbers even after column P is deleted, because they are static values.

➡️ **Solution:** [EX010 solution](../../solutions/beginner/EX010_paste_special_values_only.md)

---

<a id="ex011"></a>
### EX011 · Paste Special – Multiply to apply a price increase

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Paste Special operations |

**Problem**

Copy the **UnitPrice** column of Products (E2:E40) to column J of the same sheet. Type `1.05` in L1, copy it, select J2:J40 and use **Paste Special → Multiply** to raise every copied price by 5 %.

**Expected output:** Column J shows prices 5 % higher than column E; first value ≈ original × 1.05.

➡️ **Solution:** [EX011 solution](../../solutions/beginner/EX011_paste_special_multiply_to_apply_a_price_incre.md)

---

<a id="ex012"></a>
### EX012 · Transpose a table

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Targets`](../../datasets/sales_targets.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Paste Special – Transpose |

**Problem**

Copy the header row and the first three data rows of **Targets** (A1:N4) and paste them **transposed** (rows become columns) starting at A15 of a new sheet.

**Expected output:** A 14-row × 4-column block: months run down column A instead of across.

➡️ **Solution:** [EX012 solution](../../solutions/beginner/EX012_transpose_a_table.md)
