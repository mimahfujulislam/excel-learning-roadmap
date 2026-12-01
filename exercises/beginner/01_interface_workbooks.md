# Excel Interface, Workbooks & Worksheets — Exercises

Level: **Beginner (Level 1 – Excel Fundamentals)** · 6 exercises · [⬅ Back to beginner exercises](README.md) · [📘 Learn this topic first](../../fundamentals/03_excel_interface_ribbon.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX001](#ex001) | Create and save your first workbook | ⭐ Easy | Creating & saving workbooks |
| [EX002](#ex002) | Rename, add and colour worksheets | ⭐ Easy | Worksheets |
| [EX003](#ex003) | Navigate a large dataset with the keyboard | ⭐ Easy | Navigation & shortcuts |
| [EX004](#ex004) | Identify cell addresses and ranges | ⭐ Easy | Rows, columns, cells & references |
| [EX005](#ex005) | Use the Name Box to jump and select | ⭐ Easy | Name Box |
| [EX006](#ex006) | Read quick statistics from the status bar | ⭐ Easy | Status bar |

---

<a id="ex001"></a>
### EX001 · Create and save your first workbook

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | Creating & saving workbooks |

**Problem**

Open Excel, create a **blank workbook**, type `Monthly Budget` in cell **A1**, and save it as `my_first_workbook.xlsx` in a folder called `Excel Practice`.

**Expected output:** A saved file named `my_first_workbook.xlsx` whose cell A1 contains the text *Monthly Budget*.

➡️ **Solution:** [EX001 solution](../../solutions/beginner/EX001_create_and_save_your_first_workbook.md)

---

<a id="ex002"></a>
### EX002 · Rename, add and colour worksheets

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | Worksheets |

**Problem**

In a new workbook, rename `Sheet1` to `January`, add two more sheets named `February` and `March`, and give each tab a different colour.

**Expected output:** Three worksheet tabs in the order January, February, March, each with its own tab colour.

➡️ **Solution:** [EX002 solution](../../solutions/beginner/EX002_rename_add_and_colour_worksheets.md)

---

<a id="ex003"></a>
### EX003 · Navigate a large dataset with the keyboard

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Navigation & shortcuts |

**Problem**

Open `datasets/excel_practice_data.xlsx`, go to the **Sales** sheet and, using only the keyboard, find (a) the last used row number and (b) the last used column letter.

**Expected output:** Two answers: the last row number and the last column letter of the Sales table.

➡️ **Solution:** [EX003 solution](../../solutions/beginner/EX003_navigate_a_large_dataset_with_the_keyboard.md)

---

<a id="ex004"></a>
### EX004 · Identify cell addresses and ranges

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Rows, columns, cells & references |

**Problem**

On the **Sales** sheet, write down: (a) the address of the header *Revenue*, (b) the range that contains every Quantity value, (c) the value in cell **H2**.

**Expected output:** A cell address, a range address and a text value.

➡️ **Solution:** [EX004 solution](../../solutions/beginner/EX004_identify_cell_addresses_and_ranges.md)

---

<a id="ex005"></a>
### EX005 · Use the Name Box to jump and select

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Name Box |

**Problem**

Using the **Name Box** (left of the formula bar), jump to cell **L500** on the Sales sheet, then select the range **G2:G1001** in one step.

**Expected output:** The active cell L500 is displayed, then the whole Region column (999+1 cells) is selected; the status bar shows `Count: 1000`.

➡️ **Solution:** [EX005 solution](../../solutions/beginner/EX005_use_the_name_box_to_jump_and_select.md)

---

<a id="ex006"></a>
### EX006 · Read quick statistics from the status bar

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Status bar |

**Problem**

Select all Quantity values on the Sales sheet (I2:I1001). Without writing any formula, read the **Sum**, **Average** and **Count** from the status bar.

**Expected output:** Three numbers shown at the bottom right of the Excel window.

➡️ **Solution:** [EX006 solution](../../solutions/beginner/EX006_read_quick_statistics_from_the_status_bar.md)
