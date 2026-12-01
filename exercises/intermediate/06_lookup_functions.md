# Lookup & Reference Functions — Exercises

Level: **Intermediate (Levels 3–6 – Logical, Text, Date & Lookup Functions)** · 21 exercises · [⬅ Back to intermediate exercises](README.md) · [📘 Learn this topic first](../../formulas-and-functions/lookup-functions/README.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX160](#ex160) | Product name for each order | ⭐ Easy | VLOOKUP exact match |
| [EX161](#ex161) | Customer name and segment | ⭐ Easy | VLOOKUP |
| [EX162](#ex162) | Grade with approximate VLOOKUP | ⭐⭐ Medium | VLOOKUP approximate match |
| [EX163](#ex163) | Commission rate by sales volume | ⭐⭐⭐ Challenging | SUMIF + approximate VLOOKUP |
| [EX164](#ex164) | March target with HLOOKUP | ⭐⭐ Medium | HLOOKUP |
| [EX165](#ex165) | Product name with XLOOKUP | ⭐⭐ Medium | XLOOKUP |
| [EX166](#ex166) | XLOOKUP with a not-found message | ⭐⭐ Medium | XLOOKUP if_not_found |
| [EX167](#ex167) | Look left: ID from product name | ⭐⭐ Medium | INDEX + MATCH / XLOOKUP |
| [EX168](#ex168) | INDEX basics | ⭐ Easy | INDEX |
| [EX169](#ex169) | MATCH basics | ⭐ Easy | MATCH |
| [EX170](#ex170) | Unit cost and profit per order | ⭐⭐ Medium | INDEX + MATCH |
| [EX171](#ex171) | Two-way lookup | ⭐⭐ Medium | INDEX + MATCH + MATCH |
| [EX172](#ex172) | Position with XMATCH | ⭐⭐⭐ Challenging | XMATCH |
| [EX173](#ex173) | Weekday names with CHOOSE | ⭐ Easy | CHOOSE |
| [EX174](#ex174) | Revenue of the last 10 orders with OFFSET | ⭐⭐⭐ Challenging | OFFSET + COUNTA |
| [EX175](#ex175) | Sum a sheet chosen by name (INDIRECT) | ⭐⭐⭐ Challenging | INDIRECT |
| [EX176](#ex176) | Lookup with two criteria | ⭐⭐⭐ Challenging | Multi-criteria INDEX/MATCH |
| [EX177](#ex177) | XLOOKUP with multiple criteria | ⭐⭐⭐ Challenging | XLOOKUP Boolean logic |
| [EX178](#ex178) | Tax rate with approximate match | ⭐⭐ Medium | VLOOKUP TRUE |
| [EX179](#ex179) | Customer's last transaction date | ⭐⭐ Medium | MAXIFS as a lookup |
| [EX180](#ex180) | Inventory stock value | ⭐⭐ Medium | INDEX/MATCH + arithmetic |

---

<a id="ex160"></a>
### EX160 · Product name for each order

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv), [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | VLOOKUP exact match |

**Problem**

Bring the ProductName from Products into Sales using VLOOKUP on ProductID.

**Expected output:** Product names next to each order.

➡️ **Solution:** [EX160 solution](../../solutions/intermediate/EX160_product_name_for_each_order.md)

---

<a id="ex161"></a>
### EX161 · Customer name and segment

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv), [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | VLOOKUP |

**Problem**

Add CustomerName and Segment to Sales with two VLOOKUPs.

**Expected output:** Two looked-up columns.

➡️ **Solution:** [EX161 solution](../../solutions/intermediate/EX161_customer_name_and_segment.md)

---

<a id="ex162"></a>
### EX162 · Grade with approximate VLOOKUP

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Students`](../../datasets/student_data.csv), [`GradeScale`](../../datasets/grade_scale.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | VLOOKUP approximate match |

**Problem**

Assign letter grades by looking up each student's average in the **GradeScale** table (MinScore sorted ascending).

**Expected output:** Grades identical to the nested-IF exercise.

➡️ **Solution:** [EX162 solution](../../solutions/intermediate/EX162_grade_with_approximate_vlookup.md)

---

<a id="ex163"></a>
### EX163 · Commission rate by sales volume

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv), [`Commission`](../../datasets/commission_rates.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SUMIF + approximate VLOOKUP |

**Problem**

Total revenue per sales rep (SUMIF), then find the commission rate from the **Commission** table with approximate VLOOKUP. Use `Alice Morgan`.

**Expected output:** A total and a rate.

➡️ **Solution:** [EX163 solution](../../solutions/intermediate/EX163_commission_rate_by_sales_volume.md)

---

<a id="ex164"></a>
### EX164 · March target with HLOOKUP

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Targets`](../../datasets/sales_targets.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | HLOOKUP |

**Problem**

Targets has months across row 1. Use HLOOKUP to return the **March** target of Alice Morgan (sheet row 2) and Grace Liu (sheet row 8).

**Expected output:** Two numbers.

➡️ **Solution:** [EX164 solution](../../solutions/intermediate/EX164_march_target_with_hlookup.md)

---

<a id="ex165"></a>
### EX165 · Product name with XLOOKUP

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv), [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | XLOOKUP |
| **Excel version** | Microsoft 365 / Excel 2021+ (older alternative in the solution) |

**Problem**

Repeat the product-name lookup with **XLOOKUP**.

**Expected output:** Same names as VLOOKUP.

➡️ **Solution:** [EX165 solution](../../solutions/intermediate/EX165_product_name_with_xlookup.md)

---

<a id="ex166"></a>
### EX166 · XLOOKUP with a not-found message

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | XLOOKUP if_not_found |
| **Excel version** | Microsoft 365 / Excel 2021+ (older alternative in the solution) |

**Problem**

Look up the price of ProductID `P050` (missing) with XLOOKUP and return `Unknown product`.

**Expected output:** The message.

➡️ **Solution:** [EX166 solution](../../solutions/intermediate/EX166_xlookup_with_a_not_found_message.md)

---

<a id="ex167"></a>
### EX167 · Look left: ID from product name

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | INDEX + MATCH / XLOOKUP |

**Problem**

Find the ProductID of `Standing Desk Electric` (the ID column is to the **left** of the name).

**Expected output:** A product ID.

➡️ **Solution:** [EX167 solution](../../solutions/intermediate/EX167_look_left_id_from_product_name.md)

---

<a id="ex168"></a>
### EX168 · INDEX basics

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | INDEX |

**Problem**

Return the 10th product name and the value at row 5, column 5 of the Products data range A2:H40.

**Expected output:** A name and a price.

➡️ **Solution:** [EX168 solution](../../solutions/intermediate/EX168_index_basics.md)

---

<a id="ex169"></a>
### EX169 · MATCH basics

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | MATCH |

**Problem**

Find the position of `Ergonomic Office Chair` in the product-name list.

**Expected output:** A position number.

➡️ **Solution:** [EX169 solution](../../solutions/intermediate/EX169_match_basics.md)

---

<a id="ex170"></a>
### EX170 · Unit cost and profit per order

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv), [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | INDEX + MATCH |

**Problem**

Using INDEX/MATCH bring UnitCost into Sales and calculate order profit = Revenue − Quantity × UnitCost.

**Expected output:** Profit per order.

➡️ **Solution:** [EX170 solution](../../solutions/intermediate/EX170_unit_cost_and_profit_per_order.md)

---

<a id="ex171"></a>
### EX171 · Two-way lookup

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Targets`](../../datasets/sales_targets.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | INDEX + MATCH + MATCH |

**Problem**

Return the target for **Grace Liu** in **October** (rep down the side, month across the top).

**Expected output:** One number.

➡️ **Solution:** [EX171 solution](../../solutions/intermediate/EX171_two_way_lookup.md)

---

<a id="ex172"></a>
### EX172 · Position with XMATCH

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Targets`](../../datasets/sales_targets.csv), [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | XMATCH |
| **Excel version** | Microsoft 365 / Excel 2021+ (older alternative in the solution) |

**Problem**

Find the position of month `Sep` in Targets!C1:N1 with XMATCH, and the position of the last order by Henry Walsh (search from the bottom).

**Expected output:** Two positions.

➡️ **Solution:** [EX172 solution](../../solutions/intermediate/EX172_position_with_xmatch.md)

---

<a id="ex173"></a>
### EX173 · Weekday names with CHOOSE

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | CHOOSE |

**Problem**

Return `Mon`…`Sun` for each OrderDate using CHOOSE and WEEKDAY.

**Expected output:** Day name per order.

➡️ **Solution:** [EX173 solution](../../solutions/intermediate/EX173_weekday_names_with_choose.md)

---

<a id="ex174"></a>
### EX174 · Revenue of the last 10 orders with OFFSET

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | OFFSET + COUNTA |

**Problem**

Sum the Revenue of the **last 10 orders** in a way that still works when new rows are added.

**Expected output:** A currency value.

➡️ **Solution:** [EX174 solution](../../solutions/intermediate/EX174_revenue_of_the_last_10_orders_with_offset.md)

---

<a id="ex175"></a>
### EX175 · Sum a sheet chosen by name (INDIRECT)

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Expenses`](../../datasets/finance_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | INDIRECT |

**Problem**

Type `Expenses` in A1 of a sheet. Write a formula that sums column F (rows 2–601) of whatever sheet is named in A1.

**Expected output:** Total expenses.

➡️ **Solution:** [EX175 solution](../../solutions/intermediate/EX175_sum_a_sheet_chosen_by_name_indirect.md)

---

<a id="ex176"></a>
### EX176 · Lookup with two criteria

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Budget`](../../datasets/department_budget.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Multi-criteria INDEX/MATCH |

**Problem**

Return the AnnualBudget for Department `IT` **and** Category `Software` with INDEX/MATCH on two conditions.

**Expected output:** One currency value.

➡️ **Solution:** [EX176 solution](../../solutions/intermediate/EX176_lookup_with_two_criteria.md)

---

<a id="ex177"></a>
### EX177 · XLOOKUP with multiple criteria

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Budget`](../../datasets/department_budget.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | XLOOKUP Boolean logic |
| **Excel version** | Microsoft 365 / Excel 2021+ (older alternative in the solution) |

**Problem**

Return the Finance + Marketing budget with a single XLOOKUP using two conditions.

**Expected output:** One currency value.

➡️ **Solution:** [EX177 solution](../../solutions/intermediate/EX177_xlookup_with_multiple_criteria.md)

---

<a id="ex178"></a>
### EX178 · Tax rate with approximate match

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv), [`TaxBrackets`](../../datasets/tax_brackets.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | VLOOKUP TRUE |

**Problem**

Look up each employee's applicable rate in **TaxBrackets** (approximate match) and compute the annual tax = Salary × rate.

**Expected output:** Tax per employee.

➡️ **Solution:** [EX178 solution](../../solutions/intermediate/EX178_tax_rate_with_approximate_match.md)

---

<a id="ex179"></a>
### EX179 · Customer's last transaction date

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Transactions`](../../datasets/customer_transactions.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | MAXIFS as a lookup |

**Problem**

Find the most recent TransactionDate for customer `C0001`.

**Expected output:** A date.

➡️ **Solution:** [EX179 solution](../../solutions/intermediate/EX179_customer_s_last_transaction_date.md)

---

<a id="ex180"></a>
### EX180 · Inventory stock value

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Inventory`](../../datasets/inventory_data.csv), [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | INDEX/MATCH + arithmetic |

**Problem**

In Inventory, calculate stock value = ClosingStock × UnitCost (looked up from Products).

**Expected output:** Value per product, and the total.

➡️ **Solution:** [EX180 solution](../../solutions/intermediate/EX180_inventory_stock_value.md)
