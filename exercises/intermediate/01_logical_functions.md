# IF, Nested IF, IFS, AND, OR, NOT, IFERROR, IFNA — Exercises

Level: **Intermediate (Levels 3–6 – Logical, Text, Date & Lookup Functions)** · 18 exercises · [⬅ Back to intermediate exercises](README.md) · [📘 Learn this topic first](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX070](#ex070) | Pass or fail in Math | ⭐ Easy | IF |
| [EX071](#ex071) | Flag high-value orders | ⭐ Easy | IF |
| [EX072](#ex072) | Letter grade with nested IF | ⭐⭐ Medium | Nested IF |
| [EX073](#ex073) | Letter grade with IFS | ⭐⭐ Medium | IFS |
| [EX074](#ex074) | Scholarship eligibility (AND) | ⭐⭐ Medium | IF + AND |
| [EX075](#ex075) | Orders needing review (OR) | ⭐⭐ Medium | IF + OR |
| [EX076](#ex076) | Not yet delivered (NOT) | ⭐ Easy | NOT |
| [EX077](#ex077) | Annual bonus calculation | ⭐⭐ Medium | IF + AND with calculation |
| [EX078](#ex078) | Quantity discount tier (IFS) | ⭐⭐ Medium | IFS |
| [EX079](#ex079) | Region code with SWITCH | ⭐⭐ Medium | SWITCH |
| [EX080](#ex080) | Probation status | ⭐⭐ Medium | IF with dates |
| [EX081](#ex081) | Priority shipping (AND + OR) | ⭐⭐⭐ Challenging | Combining AND & OR |
| [EX082](#ex082) | Promoted if all subjects passed | ⭐⭐ Medium | AND vs MIN shortcut |
| [EX083](#ex083) | Applicable tax rate with nested IF | ⭐⭐ Medium | Nested IF with ranges |
| [EX084](#ex084) | Catch a failed lookup with IFERROR | ⭐⭐ Medium | IFERROR |
| [EX085](#ex085) | Check whether a customer has transactions (IFNA) | ⭐⭐ Medium | IFNA |
| [EX086](#ex086) | Budget utilisation with error protection | ⭐⭐⭐ Challenging | IFERROR around a ratio |
| [EX087](#ex087) | Late shipment flag | ⭐⭐ Medium | IF + AND with date difference |

---

<a id="ex070"></a>
### EX070 · Pass or fail in Math

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | IF |

**Problem**

On **Students**, add a column `MathResult` that shows `Pass` when the Math score (F) is **50 or more**, otherwise `Fail`.

**Expected output:** The text Pass or Fail for each student.

➡️ **Solution:** [EX070 solution](../../solutions/intermediate/EX070_pass_or_fail_in_math.md)

---

<a id="ex071"></a>
### EX071 · Flag high-value orders

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | IF |

**Problem**

On Sales, add `OrderSize`: `High` if Revenue ≥ 1,000, otherwise `Standard`.

**Expected output:** High/Standard per order.

➡️ **Solution:** [EX071 solution](../../solutions/intermediate/EX071_flag_high_value_orders.md)

---

<a id="ex072"></a>
### EX072 · Letter grade with nested IF

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Nested IF |

**Problem**

Calculate each student's average of the five subjects, then assign a grade with **nested IFs**: ≥90 `A+`, ≥80 `A`, ≥70 `B`, ≥60 `C`, ≥50 `D`, otherwise `F`.

**Expected output:** A letter grade per student.

➡️ **Solution:** [EX072 solution](../../solutions/intermediate/EX072_letter_grade_with_nested_if.md)

---

<a id="ex073"></a>
### EX073 · Letter grade with IFS

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | IFS |

**Problem**

Rewrite the previous grade formula using **IFS** (Excel 2019 / Microsoft 365).

**Expected output:** Identical grades to the nested IF version.

➡️ **Solution:** [EX073 solution](../../solutions/intermediate/EX073_letter_grade_with_ifs.md)

---

<a id="ex074"></a>
### EX074 · Scholarship eligibility (AND)

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | IF + AND |

**Problem**

A student qualifies for a scholarship if the **average ≥ 80 AND attendance ≥ 90 %**. Show `Eligible` / `Not eligible`.

**Expected output:** Eligible/Not eligible per student.

➡️ **Solution:** [EX074 solution](../../solutions/intermediate/EX074_scholarship_eligibility_and.md)

---

<a id="ex075"></a>
### EX075 · Orders needing review (OR)

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | IF + OR |

**Problem**

Flag an order with `Review` if its status is **Cancelled OR Returned**; leave the cell empty otherwise.

**Expected output:** "Review" or empty text.

➡️ **Solution:** [EX075 solution](../../solutions/intermediate/EX075_orders_needing_review_or.md)

---

<a id="ex076"></a>
### EX076 · Not yet delivered (NOT)

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | NOT |

**Problem**

Return TRUE for every order that is **not** `Delivered`, using NOT.

**Expected output:** TRUE/FALSE per order.

➡️ **Solution:** [EX076 solution](../../solutions/intermediate/EX076_not_yet_delivered_not.md)

---

<a id="ex077"></a>
### EX077 · Annual bonus calculation

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | IF + AND with calculation |

**Problem**

On Employees: an **Active** employee with a PerformanceRating of **4 or 5** gets a bonus of 10 % of salary; everyone else gets 0.

**Expected output:** A bonus amount (or 0) per employee.

➡️ **Solution:** [EX077 solution](../../solutions/intermediate/EX077_annual_bonus_calculation.md)

---

<a id="ex078"></a>
### EX078 · Quantity discount tier (IFS)

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | IFS |

**Problem**

Suggest a discount tier from Quantity: ≥20 → 15 %, ≥10 → 10 %, ≥5 → 5 %, otherwise 0 %.

**Expected output:** A percentage per order.

➡️ **Solution:** [EX078 solution](../../solutions/intermediate/EX078_quantity_discount_tier_ifs.md)

---

<a id="ex079"></a>
### EX079 · Region code with SWITCH

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | SWITCH |

**Problem**

Convert Region to a code: North→`N`, South→`S`, East→`E`, West→`W`, anything else→`?`.

**Expected output:** One-letter code per order.

➡️ **Solution:** [EX079 solution](../../solutions/intermediate/EX079_region_code_with_switch.md)

---

<a id="ex080"></a>
### EX080 · Probation status

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | IF with dates |

**Problem**

Employees hired **after 30-Jun-2025** are still on probation. Return `Probation` or `Confirmed`.

**Expected output:** Status text per employee.

➡️ **Solution:** [EX080 solution](../../solutions/intermediate/EX080_probation_status.md)

---

<a id="ex081"></a>
### EX081 · Priority shipping (AND + OR)

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Combining AND & OR |

**Problem**

Mark an order `Priority` when it is in the **West** region **and** the category is **Electronics or Furniture**.

**Expected output:** Priority/blank.

➡️ **Solution:** [EX081 solution](../../solutions/intermediate/EX081_priority_shipping_and_or.md)

---

<a id="ex082"></a>
### EX082 · Promoted if all subjects passed

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Students`](../../datasets/student_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | AND vs MIN shortcut |

**Problem**

A student is `Promoted` only if **every** subject score is ≥ 50; otherwise `Repeat`. Write it with AND, then find a shorter version with MIN.

**Expected output:** Promoted/Repeat per student.

➡️ **Solution:** [EX082 solution](../../solutions/intermediate/EX082_promoted_if_all_subjects_passed.md)

---

<a id="ex083"></a>
### EX083 · Applicable tax rate with nested IF

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Nested IF with ranges |

**Problem**

Assign an income-tax rate from annual Salary: < 30,000 → 0 %, < 60,000 → 10 %, < 100,000 → 20 %, otherwise 30 %.

**Expected output:** A rate per employee.

➡️ **Solution:** [EX083 solution](../../solutions/intermediate/EX083_applicable_tax_rate_with_nested_if.md)

---

<a id="ex084"></a>
### EX084 · Catch a failed lookup with IFERROR

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | IFERROR |

**Problem**

Look up the product name for the ID `P999` (which does not exist). Show `Not found` instead of #N/A.

**Expected output:** The text Not found.

➡️ **Solution:** [EX084 solution](../../solutions/intermediate/EX084_catch_a_failed_lookup_with_iferror.md)

---

<a id="ex085"></a>
### EX085 · Check whether a customer has transactions (IFNA)

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Transactions`](../../datasets/customer_transactions.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | IFNA |

**Problem**

Using MATCH, find the first row position of customer `C0109` in Transactions!B2:B801. Return `No transactions` if the ID is not found. Test with `C0109` and `C0001`.

**Expected output:** A position number or the message.

➡️ **Solution:** [EX085 solution](../../solutions/intermediate/EX085_check_whether_a_customer_has_transactions_ifn.md)

---

<a id="ex086"></a>
### EX086 · Budget utilisation with error protection

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Expenses`](../../datasets/finance_data.csv), [`Budget`](../../datasets/department_budget.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | IFERROR around a ratio |

**Problem**

For the department/category `HR` + `Training`, calculate Actual ÷ Budget where Actual is the SUMIFS of approved+pending+rejected expenses. Wrap it in IFERROR so a zero budget shows 0.

**Expected output:** A percentage.

➡️ **Solution:** [EX086 solution](../../solutions/intermediate/EX086_budget_utilisation_with_error_protection.md)

---

<a id="ex087"></a>
### EX087 · Late shipment flag

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | IF + AND with date difference |

**Problem**

An order is `Late` if it shipped **more than 5 days** after the order date and its status is not Cancelled.

**Expected output:** Late/On time per order.

➡️ **Solution:** [EX087 solution](../../solutions/intermediate/EX087_late_shipment_flag.md)
