# Rows, Columns, Find & Replace, Freeze Panes — Exercises

Level: **Beginner (Level 1 – Excel Fundamentals)** · 7 exercises · [⬅ Back to beginner exercises](README.md) · [📘 Learn this topic first](../../fundamentals/10_rows_columns_management.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX023](#ex023) | AutoFit and set exact column widths | ⭐ Easy | Row height & column width |
| [EX024](#ex024) | Insert and delete rows and columns | ⭐ Easy | Inserting & deleting rows/columns |
| [EX025](#ex025) | Hide and unhide columns | ⭐ Easy | Hiding & unhiding |
| [EX026](#ex026) | Find all orders of one sales rep | ⭐ Easy | Find |
| [EX027](#ex027) | Replace a payment method name | ⭐ Easy | Find & Replace |
| [EX028](#ex028) | Freeze the header row and first column | ⭐ Easy | Freeze Panes |
| [EX029](#ex029) | Wildcard search | ⭐⭐ Medium | Find with wildcards |

---

<a id="ex023"></a>
### EX023 · AutoFit and set exact column widths

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Row height & column width |

**Problem**

On Customers, AutoFit all column widths, then set column **C (Email)** to exactly 35 and row 1 height to 30.

**Expected output:** All columns fit their content; Email column width 35; header row taller.

➡️ **Solution:** [EX023 solution](../../solutions/beginner/EX023_autofit_and_set_exact_column_widths.md)

---

<a id="ex024"></a>
### EX024 · Insert and delete rows and columns

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Inserting & deleting rows/columns |

**Problem**

On Products: insert a new column between UnitCost and Supplier titled `Margin`, insert two blank rows above row 2, then delete those two rows again.

**Expected output:** A new empty Margin column G; the data starts in row 2 again.

➡️ **Solution:** [EX024 solution](../../solutions/beginner/EX024_insert_and_delete_rows_and_columns.md)

---

<a id="ex025"></a>
### EX025 · Hide and unhide columns

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Hiding & unhiding |

**Problem**

On Employees, hide the columns **DateOfBirth** and **Salary** (sensitive data), then unhide them.

**Expected output:** Columns H and J disappear (letters skip from G to I, I to K), then reappear.

➡️ **Solution:** [EX025 solution](../../solutions/beginner/EX025_hide_and_unhide_columns.md)

---

<a id="ex026"></a>
### EX026 · Find all orders of one sales rep

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Find |

**Problem**

Use **Find All** (`Ctrl+F`) on the Sales sheet to find every order handled by *Farhan Ali*. How many cells are found?

**Expected output:** The count shown at the bottom of the Find dialog.

➡️ **Solution:** [EX026 solution](../../solutions/beginner/EX026_find_all_orders_of_one_sales_rep.md)

---

<a id="ex027"></a>
### EX027 · Replace a payment method name

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Find & Replace |

**Problem**

The finance team renamed *Bank Transfer* to *Wire Transfer*. On a **copy** of the Sales sheet, replace every occurrence in column M.

**Expected output:** All *Bank Transfer* values in column M become *Wire Transfer*; Excel reports how many replacements were made.

➡️ **Solution:** [EX027 solution](../../solutions/beginner/EX027_replace_a_payment_method_name.md)

---

<a id="ex028"></a>
### EX028 · Freeze the header row and first column

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Freeze Panes |

**Problem**

On Sales, freeze row 1 **and** column A so both the headers and the OrderID stay visible when you scroll right and down.

**Expected output:** Row 1 and column A remain visible while scrolling.

➡️ **Solution:** [EX028 solution](../../solutions/beginner/EX028_freeze_the_header_row_and_first_column.md)

---

<a id="ex029"></a>
### EX029 · Wildcard search

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Find with wildcards |

**Problem**

Using **Find All** with wildcards, find all products on the Products sheet whose name contains the word `Desk` anywhere. How many are there?

**Expected output:** A count of matching product names.

➡️ **Solution:** [EX029 solution](../../solutions/beginner/EX029_wildcard_search.md)
