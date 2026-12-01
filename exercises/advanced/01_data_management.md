# Sorting, Filtering, Tables, Cleaning & Named Ranges — Exercises

Level: **Advanced (Levels 7–10 – Data Management, Visualization, Pivot Tables & Advanced Excel)** · 14 exercises · [⬅ Back to advanced exercises](README.md) · [📘 Learn this topic first](../../data-analysis/README.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX181](#ex181) | Multi-level sort | ⭐ Easy | Custom sort (multiple levels) |
| [EX182](#ex182) | Custom list sort | ⭐⭐ Medium | Sort with a custom list |
| [EX183](#ex183) | AutoFilter with multiple conditions | ⭐⭐ Medium | AutoFilter |
| [EX184](#ex184) | Date and top-10 filters | ⭐⭐ Medium | Date filters, Top 10 filter |
| [EX185](#ex185) | Advanced Filter to another location | ⭐⭐⭐ Challenging | Advanced Filter |
| [EX186](#ex186) | Convert data to an Excel Table | ⭐⭐ Medium | Excel Tables & structured references |
| [EX187](#ex187) | Remove duplicate records | ⭐⭐ Medium | Remove Duplicates |
| [EX188](#ex188) | Text to Columns | ⭐ Easy | Text to Columns |
| [EX189](#ex189) | Clean the messy contacts list | ⭐⭐⭐ Challenging | Data-cleaning workflow |
| [EX190](#ex190) | Handle missing values | ⭐⭐ Medium | Go To Special, filling blanks |
| [EX191](#ex191) | Convert text dates to real dates | ⭐⭐⭐ Challenging | DATEVALUE / Text to Columns / Power Query |
| [EX192](#ex192) | Create and use named ranges | ⭐⭐ Medium | Named ranges |
| [EX193](#ex193) | Group rows into an outline | ⭐⭐ Medium | Subtotal & Group/Outline |
| [EX194](#ex194) | Unique list of sales reps (no formulas) | ⭐ Easy | Unique records |

---

<a id="ex181"></a>
### EX181 · Multi-level sort

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Custom sort (multiple levels) |

**Problem**

Sort the Sales table by **Region (A→Z)**, then **Revenue (largest → smallest)**. Which order is first after sorting?

**Expected output:** The top row's OrderID and Revenue.

➡️ **Solution:** [EX181 solution](../../solutions/advanced/EX181_multi_level_sort.md)

---

<a id="ex182"></a>
### EX182 · Custom list sort

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Sort with a custom list |

**Problem**

Sort Employees by Department in this **custom** order: Sales, Marketing, Operations, IT, Finance, HR.

**Expected output:** Rows grouped in the custom order.

➡️ **Solution:** [EX182 solution](../../solutions/advanced/EX182_custom_list_sort.md)

---

<a id="ex183"></a>
### EX183 · AutoFilter with multiple conditions

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | AutoFilter |

**Problem**

Filter Sales to show **Electronics** orders in **North or South** with Revenue **> 2,000**. How many rows remain?

**Expected output:** Visible row count in the status bar.

➡️ **Solution:** [EX183 solution](../../solutions/advanced/EX183_autofilter_with_multiple_conditions.md)

---

<a id="ex184"></a>
### EX184 · Date and top-10 filters

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Date filters, Top 10 filter |

**Problem**

Using filter menus only, show (a) orders from **Q4 2025**, then (b) the **top 10 orders by Revenue**. What is the smallest revenue in the top 10?

**Expected output:** A currency value.

➡️ **Solution:** [EX184 solution](../../solutions/advanced/EX184_date_and_top_10_filters.md)

---

<a id="ex185"></a>
### EX185 · Advanced Filter to another location

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Advanced Filter |

**Problem**

Use **Advanced Filter** to copy all Furniture orders from the West region with Quantity ≥ 3 to a new area, showing only OrderID, SalesRep and Revenue.

**Expected output:** A filtered extract with three columns.

➡️ **Solution:** [EX185 solution](../../solutions/advanced/EX185_advanced_filter_to_another_location.md)

---

<a id="ex186"></a>
### EX186 · Convert data to an Excel Table

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Excel Tables & structured references |

**Problem**

Convert the Products range into an Excel **Table** named `tblProducts`, add a Total Row and a calculated column `Margin` = `[@UnitPrice]-[@UnitCost]`.

**Expected output:** A formatted table with banded rows, a total row and a structured-reference column.

➡️ **Solution:** [EX186 solution](../../solutions/advanced/EX186_convert_data_to_an_excel_table.md)

---

<a id="ex187"></a>
### EX187 · Remove duplicate records

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`MessyContacts`](../../datasets/messy_customer_contacts.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Remove Duplicates |

**Problem**

Copy MessyContacts to a new sheet and use **Remove Duplicates** on all columns. How many rows are removed?

**Expected output:** Excel's message: *N duplicate values found and removed*.

➡️ **Solution:** [EX187 solution](../../solutions/advanced/EX187_remove_duplicate_records.md)

---

<a id="ex188"></a>
### EX188 · Text to Columns

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Text to Columns |

**Problem**

Split CustomerName in a copy of Customers into First and Last name using **Text to Columns**.

**Expected output:** Two columns of names.

➡️ **Solution:** [EX188 solution](../../solutions/advanced/EX188_text_to_columns.md)

---

<a id="ex189"></a>
### EX189 · Clean the messy contacts list

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`MessyContacts`](../../datasets/messy_customer_contacts.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Data-cleaning workflow |

**Problem**

Create a clean version of MessyContacts with columns Name (proper case, single spaces), Email (lower case, trimmed), Phone (10 digits), City (proper, trimmed) and Plan (proper). Count rows with a missing Plan.

**Expected output:** A tidy table and a count of blank plans.

➡️ **Solution:** [EX189 solution](../../solutions/advanced/EX189_clean_the_messy_contacts_list.md)

---

<a id="ex190"></a>
### EX190 · Handle missing values

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Go To Special, filling blanks |

**Problem**

In Employees, fill blank Email cells with the text `missing@company.com` using **Go To Special → Blanks**, but only inside column N.

**Expected output:** No blank emails remain.

➡️ **Solution:** [EX190 solution](../../solutions/advanced/EX190_handle_missing_values.md)

---

<a id="ex191"></a>
### EX191 · Convert text dates to real dates

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`MessyContacts`](../../datasets/messy_customer_contacts.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | DATEVALUE / Text to Columns / Power Query |

**Problem**

SignupDate in MessyContacts is stored as text in three formats. Convert every value to a real date.

**Expected output:** Real dates (right-aligned, sortable).

➡️ **Solution:** [EX191 solution](../../solutions/advanced/EX191_convert_text_dates_to_real_dates.md)

---

<a id="ex192"></a>
### EX192 · Create and use named ranges

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Named ranges |

**Problem**

Name Sales!L2:L1001 `Revenue` and Sales!G2:G1001 `Region`, then compute West revenue with `=SUMIF(Region,"West",Revenue)`.

**Expected output:** West revenue.

➡️ **Solution:** [EX192 solution](../../solutions/advanced/EX192_create_and_use_named_ranges.md)

---

<a id="ex193"></a>
### EX193 · Group rows into an outline

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Subtotal & Group/Outline |

**Problem**

Sort Sales by Region and use **Data → Subtotal** to insert a revenue subtotal per region, then collapse the outline to level 2.

**Expected output:** Four regional subtotals and a grand total.

➡️ **Solution:** [EX193 solution](../../solutions/advanced/EX193_group_rows_into_an_outline.md)

---

<a id="ex194"></a>
### EX194 · Unique list of sales reps (no formulas)

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Unique records |

**Problem**

Produce a list of unique SalesRep names using **Advanced Filter → Unique records only**. How many reps?

**Expected output:** A count.

➡️ **Solution:** [EX194 solution](../../solutions/advanced/EX194_unique_list_of_sales_reps_no_formulas.md)
