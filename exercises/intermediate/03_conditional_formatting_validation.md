# Conditional Formatting, Data Validation & Drop-downs — Exercises

Level: **Intermediate (Levels 3–6 – Logical, Text, Date & Lookup Functions)** · 10 exercises · [⬅ Back to intermediate exercises](README.md) · [📘 Learn this topic first](../../formulas-and-functions/logical-functions/04_conditional_formatting.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX108](#ex108) | Highlight big orders | ⭐ Easy | Conditional Formatting – cell rules |
| [EX109](#ex109) | Highlight whole rows of cancelled orders | ⭐⭐ Medium | Conditional Formatting – formula rules |
| [EX110](#ex110) | Colour scale for test scores | ⭐ Easy | Colour scales |
| [EX111](#ex111) | Data bars for stock levels | ⭐ Easy | Data bars |
| [EX112](#ex112) | Icon set for performance ratings | ⭐⭐ Medium | Icon sets |
| [EX113](#ex113) | Highlight low stock with a formula | ⭐⭐ Medium | Formula-based CF |
| [EX114](#ex114) | Find duplicate emails in messy data | ⭐⭐ Medium | Duplicate values rule |
| [EX115](#ex115) | Drop-down list for Region | ⭐ Easy | Data Validation – List |
| [EX116](#ex116) | Restrict scores to 0–100 | ⭐ Easy | Data Validation – Whole number |
| [EX117](#ex117) | Dependent drop-down lists | ⭐⭐⭐ Challenging | Named ranges + INDIRECT in validation |

---

<a id="ex108"></a>
### EX108 · Highlight big orders

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Conditional Formatting – cell rules |

**Problem**

Use **Highlight Cells Rules → Greater Than** to colour Revenue cells above 1,000 light red.

**Expected output:** Red-highlighted Revenue cells.

➡️ **Solution:** [EX108 solution](../../solutions/intermediate/EX108_highlight_big_orders.md)

---

<a id="ex109"></a>
### EX109 · Highlight whole rows of cancelled orders

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Conditional Formatting – formula rules |

**Problem**

Shade the **entire row** (A:N) of every Cancelled order grey using a formula rule.

**Expected output:** Grey rows for cancelled orders.

➡️ **Solution:** [EX109 solution](../../solutions/intermediate/EX109_highlight_whole_rows_of_cancelled_orders.md)

---

<a id="ex110"></a>
### EX110 · Colour scale for test scores

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Colour scales |

**Problem**

Apply a **Green-Yellow-Red** colour scale to all subject scores (F2:J121) so high scores are green.

**Expected output:** A heat-map of scores.

➡️ **Solution:** [EX110 solution](../../solutions/intermediate/EX110_colour_scale_for_test_scores.md)

---

<a id="ex111"></a>
### EX111 · Data bars for stock levels

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Inventory`](../../datasets/inventory_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Data bars |

**Problem**

Add a ClosingStock column to Inventory (C+D−E) and show **solid blue data bars** on it.

**Expected output:** Bars proportional to stock.

➡️ **Solution:** [EX111 solution](../../solutions/intermediate/EX111_data_bars_for_stock_levels.md)

---

<a id="ex112"></a>
### EX112 · Icon set for performance ratings

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Icon sets |

**Problem**

Apply a **3-arrows** icon set to PerformanceRating: green up for ≥4, yellow side for 3, red down for ≤2.

**Expected output:** Arrows next to ratings.

➡️ **Solution:** [EX112 solution](../../solutions/intermediate/EX112_icon_set_for_performance_ratings.md)

---

<a id="ex113"></a>
### EX113 · Highlight low stock with a formula

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Inventory`](../../datasets/inventory_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Formula-based CF |

**Problem**

Highlight the ProductID in Inventory in **orange** when ClosingStock (C+D−E) is **at or below** the ReorderLevel.

**Expected output:** Orange IDs for products to reorder.

➡️ **Solution:** [EX113 solution](../../solutions/intermediate/EX113_highlight_low_stock_with_a_formula.md)

---

<a id="ex114"></a>
### EX114 · Find duplicate emails in messy data

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`MessyContacts`](../../datasets/messy_customer_contacts.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Duplicate values rule |

**Problem**

In **MessyContacts**, use **Duplicate Values** to highlight repeated RawEmail entries. How many cells are highlighted?

**Expected output:** Count of highlighted cells.

➡️ **Solution:** [EX114 solution](../../solutions/intermediate/EX114_find_duplicate_emails_in_messy_data.md)

---

<a id="ex115"></a>
### EX115 · Drop-down list for Region

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Data Validation – List |

**Problem**

Create an order-entry area on a new sheet: in B2 make a **drop-down** that only allows North, South, East or West.

**Expected output:** A drop-down arrow in B2 with four options.

➡️ **Solution:** [EX115 solution](../../solutions/intermediate/EX115_drop_down_list_for_region.md)

---

<a id="ex116"></a>
### EX116 · Restrict scores to 0–100

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Data Validation – Whole number |

**Problem**

On Students, restrict F2:J121 so only **whole numbers from 0 to 100** can be entered; show a warning otherwise.

**Expected output:** Invalid entries rejected.

➡️ **Solution:** [EX116 solution](../../solutions/intermediate/EX116_restrict_scores_to_0_100.md)

---

<a id="ex117"></a>
### EX117 · Dependent drop-down lists

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Named ranges + INDIRECT in validation |

**Problem**

Build two drop-downs: **Category** (Electronics, Accessories, Furniture, Office Supplies) and a dependent **SubCategory** list that shows only sub-categories of the selected category.

**Expected output:** The second list changes when the first changes.

➡️ **Solution:** [EX117 solution](../../solutions/intermediate/EX117_dependent_drop_down_lists.md)
