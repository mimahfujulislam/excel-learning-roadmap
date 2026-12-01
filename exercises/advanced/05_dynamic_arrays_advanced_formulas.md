# Dynamic Arrays, LET, LAMBDA & Advanced Formulas — Exercises

Level: **Advanced (Levels 7–10 – Data Management, Visualization, Pivot Tables & Advanced Excel)** · 14 exercises · [⬅ Back to advanced exercises](README.md) · [📘 Learn this topic first](../../advanced-excel/01_dynamic_arrays.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX221](#ex221) | Unique regions with UNIQUE | ⭐ Easy | UNIQUE |
| [EX222](#ex222) | Sorted unique product categories | ⭐ Easy | SORT + UNIQUE |
| [EX223](#ex223) | FILTER East orders over 2,000 | ⭐⭐ Medium | FILTER |
| [EX224](#ex224) | Top 5 orders with SORTBY and TAKE | ⭐⭐⭐ Challenging | SORTBY / TAKE / CHOOSECOLS |
| [EX225](#ex225) | Date list with SEQUENCE | ⭐⭐ Medium | SEQUENCE |
| [EX226](#ex226) | Dynamic revenue summary | ⭐⭐⭐ Challenging | Spill references (#) |
| [EX227](#ex227) | Readable formulas with LET | ⭐⭐ Medium | LET |
| [EX228](#ex228) | Custom function with LAMBDA | ⭐⭐⭐ Challenging | LAMBDA + Name Manager |
| [EX229](#ex229) | Conditional sum with SUMPRODUCT | ⭐⭐ Medium | SUMPRODUCT with conditions |
| [EX230](#ex230) | Rank students | ⭐⭐ Medium | RANK.EQ |
| [EX231](#ex231) | Weighted average score | ⭐⭐ Medium | SUMPRODUCT weighted average |
| [EX232](#ex232) | Count unique customers who bought | ⭐⭐⭐ Challenging | Distinct count |
| [EX233](#ex233) | AGGREGATE ignoring errors | ⭐⭐⭐ Challenging | AGGREGATE |
| [EX234](#ex234) | Revenue by month and region matrix (one formula) | ⭐⭐⭐ Challenging | SUMIFS + mixed refs |

---

<a id="ex221"></a>
### EX221 · Unique regions with UNIQUE

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | UNIQUE |
| **Excel version** | Microsoft 365 / Excel 2021+ (older alternative in the solution) |

**Problem**

Return the list of distinct regions with `UNIQUE`, and count them.

**Expected output:** A spilled list of 4 regions and the number 4.

➡️ **Solution:** [EX221 solution](../../solutions/advanced/EX221_unique_regions_with_unique.md)

---

<a id="ex222"></a>
### EX222 · Sorted unique product categories

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SORT + UNIQUE |
| **Excel version** | Microsoft 365 / Excel 2021+ (older alternative in the solution) |

**Problem**

Return the categories sorted A→Z using SORT and UNIQUE together.

**Expected output:** A spilled, sorted list.

➡️ **Solution:** [EX222 solution](../../solutions/advanced/EX222_sorted_unique_product_categories.md)

---

<a id="ex223"></a>
### EX223 · FILTER East orders over 2,000

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | FILTER |
| **Excel version** | Microsoft 365 / Excel 2021+ (older alternative in the solution) |

**Problem**

Return every East order with Revenue > 2,000 (all columns) with FILTER, and show `None` if there are no matches.

**Expected output:** A spilled table.

➡️ **Solution:** [EX223 solution](../../solutions/advanced/EX223_filter_east_orders_over_2_000.md)

---

<a id="ex224"></a>
### EX224 · Top 5 orders with SORTBY and TAKE

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SORTBY / TAKE / CHOOSECOLS |
| **Excel version** | Microsoft 365 / Excel 2021+ (older alternative in the solution) |

**Problem**

Return the OrderID and Revenue of the 5 largest orders, sorted descending.

**Expected output:** A 5 × 2 spilled table.

➡️ **Solution:** [EX224 solution](../../solutions/advanced/EX224_top_5_orders_with_sortby_and_take.md)

---

<a id="ex225"></a>
### EX225 · Date list with SEQUENCE

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | None – new blank workbook/sheet |
| **Concept / function** | SEQUENCE |
| **Excel version** | Microsoft 365 / Excel 2021+ (older alternative in the solution) |

**Problem**

Create a list of all Mondays in 2025 with SEQUENCE.

**Expected output:** 52 dates.

➡️ **Solution:** [EX225 solution](../../solutions/advanced/EX225_date_list_with_sequence.md)

---

<a id="ex226"></a>
### EX226 · Dynamic revenue summary

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Spill references (#) |
| **Excel version** | Microsoft 365 / Excel 2021+ (older alternative in the solution) |

**Problem**

Build a self-updating summary: regions via UNIQUE in A2 and `=SUMIFS(Sales!L2:L1001,Sales!G2:G1001,A2#)` in B2.

**Expected output:** A 4-row summary that grows if new regions appear.

➡️ **Solution:** [EX226 solution](../../solutions/advanced/EX226_dynamic_revenue_summary.md)

---

<a id="ex227"></a>
### EX227 · Readable formulas with LET

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | LET |
| **Excel version** | Microsoft 365 / Excel 2021+ (older alternative in the solution) |

**Problem**

Using LET, compute the share of West revenue in total revenue, naming `west` and `total` once.

**Expected output:** A percentage.

➡️ **Solution:** [EX227 solution](../../solutions/advanced/EX227_readable_formulas_with_let.md)

---

<a id="ex228"></a>
### EX228 · Custom function with LAMBDA

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | LAMBDA + Name Manager |
| **Excel version** | Microsoft 365 / Excel 2021+ (older alternative in the solution) |

**Problem**

Create a named LAMBDA `MARGINPCT(price, cost)` that returns (price − cost)/price, and use it on the first product.

**Expected output:** A percentage.

➡️ **Solution:** [EX228 solution](../../solutions/advanced/EX228_custom_function_with_lambda.md)

---

<a id="ex229"></a>
### EX229 · Conditional sum with SUMPRODUCT

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUMPRODUCT with conditions |

**Problem**

Calculate revenue of **Delivered Electronics** orders paid by **PayPal** using SUMPRODUCT (works in every version).

**Expected output:** Currency value.

➡️ **Solution:** [EX229 solution](../../solutions/advanced/EX229_conditional_sum_with_sumproduct.md)

---

<a id="ex230"></a>
### EX230 · Rank students

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | RANK.EQ |

**Problem**

Rank every student by Total score (highest = 1) and find the rank of the student in row 2.

**Expected output:** Rank numbers.

➡️ **Solution:** [EX230 solution](../../solutions/advanced/EX230_rank_students.md)

---

<a id="ex231"></a>
### EX231 · Weighted average score

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUMPRODUCT weighted average |

**Problem**

Weights: Math 30 %, Science 25 %, English 20 %, History 10 %, Computer 15 % (put them in a row). Compute each student's weighted average.

**Expected output:** Weighted average per student.

➡️ **Solution:** [EX231 solution](../../solutions/advanced/EX231_weighted_average_score.md)

---

<a id="ex232"></a>
### EX232 · Count unique customers who bought

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Distinct count |

**Problem**

How many **distinct** customers placed at least one order? Classic formula + 365 formula.

**Expected output:** One number.

➡️ **Solution:** [EX232 solution](../../solutions/advanced/EX232_count_unique_customers_who_bought.md)

---

<a id="ex233"></a>
### EX233 · AGGREGATE ignoring errors

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Inventory`](../../datasets/inventory_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | AGGREGATE |

**Problem**

Column P contains some #DIV/0! errors. Return the largest value **ignoring errors** with AGGREGATE. Test with the Inventory turnover ratio (StockOut/OpeningStock).

**Expected output:** Largest ratio.

➡️ **Solution:** [EX233 solution](../../solutions/advanced/EX233_aggregate_ignoring_errors.md)

---

<a id="ex234"></a>
### EX234 · Revenue by month and region matrix (one formula)

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUMIFS + mixed refs |

**Problem**

Make a 12 × 4 grid (months down, regions across) with **one** SUMPRODUCT/SUMIFS formula copied across and down using mixed references.

**Expected output:** 48 values that add up to total revenue.

➡️ **Solution:** [EX234 solution](../../solutions/advanced/EX234_revenue_by_month_and_region_matrix_one_formul.md)
