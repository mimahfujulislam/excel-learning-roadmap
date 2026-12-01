# SUBTOTAL & Basic Error Handling — Exercises

Level: **Basic (Level 2 – Basic Formulas & Functions)** · 5 exercises · [⬅ Back to basic exercises](README.md) · [📘 Learn this topic first](../../formulas-and-functions/basic-functions/04_subtotal_and_errors.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX065](#ex065) | SUBTOTAL that respects filters | ⭐⭐ Medium | SUBTOTAL(9 / 109) |
| [EX066](#ex066) | Count and average of visible rows | ⭐⭐ Medium | SUBTOTAL(103 / 101) |
| [EX067](#ex067) | Recognise common error values | ⭐ Easy | Excel error types |
| [EX068](#ex068) | Avoid division-by-zero errors with IF | ⭐⭐ Medium | Basic error prevention with IF |
| [EX069](#ex069) | Trace precedents of a formula | ⭐⭐ Medium | Formula auditing |

---

<a id="ex065"></a>
### EX065 · SUBTOTAL that respects filters

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUBTOTAL(9 / 109) |

**Problem**

Above the Sales table (or below it, in L1003), write a SUBTOTAL formula that sums Revenue **only for visible rows**. Then filter Region = East and watch it change.

**Expected output:** Unfiltered: the grand total; filtered: only East revenue.

➡️ **Solution:** [EX065 solution](../../solutions/basic/EX065_subtotal_that_respects_filters.md)

---

<a id="ex066"></a>
### EX066 · Count and average of visible rows

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUBTOTAL(103 / 101) |

**Problem**

With SUBTOTAL, show the **count** of visible orders and the **average** visible revenue. Test with a filter on Category = Furniture.

**Expected output:** Two numbers that change with the filter.

➡️ **Solution:** [EX066 solution](../../solutions/basic/EX066_count_and_average_of_visible_rows.md)

---

<a id="ex067"></a>
### EX067 · Recognise common error values

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Excel error types |

**Problem**

Type each formula in an empty cell and write down the error Excel returns: (1) `=10/0`  (2) `="abc"*2`  (3) `=SUMM(1,2)`  (4) `=VLOOKUP("ZZZ",Products!A2:B40,2,FALSE)`  (5) a formula that pointed to a column you then deleted.

**Expected output:** Five different error codes.

➡️ **Solution:** [EX067 solution](../../solutions/basic/EX067_recognise_common_error_values.md)

---

<a id="ex068"></a>
### EX068 · Avoid division-by-zero errors with IF

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Inventory`](../../datasets/inventory_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Basic error prevention with IF |

**Problem**

In Inventory, calculate `TurnoverRatio` = StockOut ÷ OpeningStock. Protect the formula so it shows an empty text "" if OpeningStock is 0.

**Expected output:** A ratio per product; no #DIV/0! errors.

➡️ **Solution:** [EX068 solution](../../solutions/basic/EX068_avoid_division_by_zero_errors_with_if.md)

---

<a id="ex069"></a>
### EX069 · Trace precedents of a formula

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Payroll`](../../datasets/payroll_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Formula auditing |

**Problem**

In the Payroll sheet, select a NetPay cell (from the *Monthly net pay* exercise) and use **Formulas → Trace Precedents**. Then use **Evaluate Formula** to step through it.

**Expected output:** Blue arrows pointing to the cells used by the formula; the Evaluate dialog shows each calculation step.

➡️ **Solution:** [EX069 solution](../../solutions/basic/EX069_trace_precedents_of_a_formula.md)
