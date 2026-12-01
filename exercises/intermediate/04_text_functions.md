# Text Functions — Exercises

Level: **Intermediate (Levels 3–6 – Logical, Text, Date & Lookup Functions)** · 22 exercises · [⬅ Back to intermediate exercises](README.md) · [📘 Learn this topic first](../../formulas-and-functions/text-functions/README.md)

> Work in a **copy** of [`datasets/excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx) unless the exercise says otherwise. Try every exercise yourself before opening its solution.

| ID | Exercise | Difficulty | Concept |
|---|---|---|---|
| [EX118](#ex118) | Numeric part of the OrderID | ⭐ Easy | RIGHT |
| [EX119](#ex119) | City code | ⭐ Easy | LEFT + UPPER |
| [EX120](#ex120) | Area code from phone | ⭐ Easy | MID |
| [EX121](#ex121) | Length of product names | ⭐⭐ Medium | LEN (+ MAX array) |
| [EX122](#ex122) | Last name from full name | ⭐⭐ Medium | MID + FIND (or RIGHT + LEN + FIND) |
| [EX123](#ex123) | Email domain | ⭐⭐ Medium | MID + FIND + IFERROR |
| [EX124](#ex124) | Remove extra spaces | ⭐ Easy | TRIM |
| [EX125](#ex125) | Proper-case names | ⭐ Easy | PROPER + TRIM |
| [EX126](#ex126) | Standardise emails | ⭐ Easy | LOWER + TRIM |
| [EX127](#ex127) | Digits-only phone numbers | ⭐⭐⭐ Challenging | Nested SUBSTITUTE + RIGHT |
| [EX128](#ex128) | Mask phone numbers | ⭐⭐ Medium | REPLACE |
| [EX129](#ex129) | Full name with & and CONCAT | ⭐ Easy | & operator, CONCAT |
| [EX130](#ex130) | Last, First format | ⭐ Easy | CONCATENATE |
| [EX131](#ex131) | Join several cells with TEXTJOIN | ⭐⭐ Medium | TEXTJOIN |
| [EX132](#ex132) | List all furniture products in one cell | ⭐⭐⭐ Challenging | TEXTJOIN + IF (array) |
| [EX133](#ex133) | FIND vs SEARCH | ⭐⭐ Medium | FIND (case-sensitive) vs SEARCH |
| [EX134](#ex134) | Is it a chair? | ⭐⭐ Medium | ISNUMBER + SEARCH |
| [EX135](#ex135) | Readable order sentence | ⭐⭐ Medium | TEXT + & |
| [EX136](#ex136) | Convert text numbers with VALUE | ⭐ Easy | VALUE |
| [EX137](#ex137) | Count words in a product name | ⭐⭐⭐ Challenging | LEN + SUBSTITUTE |
| [EX138](#ex138) | Split names with TEXTSPLIT | ⭐⭐ Medium | TEXTSPLIT |
| [EX139](#ex139) | Standardise plan names | ⭐⭐ Medium | PROPER + TRIM + COUNTIF |

---

<a id="ex118"></a>
### EX118 · Numeric part of the OrderID

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | RIGHT |

**Problem**

Extract the 5-digit number from OrderID (`SO-10001` → `10001`).

**Expected output:** Text such as 10001.

➡️ **Solution:** [EX118 solution](../../solutions/intermediate/EX118_numeric_part_of_the_orderid.md)

---

<a id="ex119"></a>
### EX119 · City code

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | LEFT + UPPER |

**Problem**

Create a 3-letter upper-case code from each customer's City (`Chicago` → `CHI`).

**Expected output:** Three capital letters.

➡️ **Solution:** [EX119 solution](../../solutions/intermediate/EX119_city_code.md)

---

<a id="ex120"></a>
### EX120 · Area code from phone

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | MID |

**Problem**

Customer phones look like `(312) 555-0199`. Extract the 3-digit area code.

**Expected output:** Three digits as text.

➡️ **Solution:** [EX120 solution](../../solutions/intermediate/EX120_area_code_from_phone.md)

---

<a id="ex121"></a>
### EX121 · Length of product names

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | LEN (+ MAX array) |

**Problem**

Find the length of each product name, then the longest name length in the list.

**Expected output:** A number per product, plus the maximum.

➡️ **Solution:** [EX121 solution](../../solutions/intermediate/EX121_length_of_product_names.md)

---

<a id="ex122"></a>
### EX122 · Last name from full name

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | MID + FIND (or RIGHT + LEN + FIND) |

**Problem**

Extract the **last name** from CustomerName (`Ava Jackson` → `Jackson`).

**Expected output:** Last names.

➡️ **Solution:** [EX122 solution](../../solutions/intermediate/EX122_last_name_from_full_name.md)

---

<a id="ex123"></a>
### EX123 · Email domain

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | MID + FIND + IFERROR |

**Problem**

Extract the domain after `@` from employee emails. Blank emails should give an empty result.

**Expected output:** Domain text such as company.com.

➡️ **Solution:** [EX123 solution](../../solutions/intermediate/EX123_email_domain.md)

---

<a id="ex124"></a>
### EX124 · Remove extra spaces

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`MessyContacts`](../../datasets/messy_customer_contacts.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | TRIM |

**Problem**

Clean RawName in MessyContacts with TRIM. How many characters are removed from the first record?

**Expected output:** Clean names; a number of removed characters.

➡️ **Solution:** [EX124 solution](../../solutions/intermediate/EX124_remove_extra_spaces.md)

---

<a id="ex125"></a>
### EX125 · Proper-case names

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`MessyContacts`](../../datasets/messy_customer_contacts.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | PROPER + TRIM |

**Problem**

Make RawName look like `Ava Jackson`: trimmed, first letter of each word capitalised.

**Expected output:** Neat names.

➡️ **Solution:** [EX125 solution](../../solutions/intermediate/EX125_proper_case_names.md)

---

<a id="ex126"></a>
### EX126 · Standardise emails

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`MessyContacts`](../../datasets/messy_customer_contacts.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | LOWER + TRIM |

**Problem**

Convert RawEmail to trimmed **lower case**.

**Expected output:** Lower-case emails.

➡️ **Solution:** [EX126 solution](../../solutions/intermediate/EX126_standardise_emails.md)

---

<a id="ex127"></a>
### EX127 · Digits-only phone numbers

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`MessyContacts`](../../datasets/messy_customer_contacts.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | Nested SUBSTITUTE + RIGHT |

**Problem**

RawPhone has many formats (`(978) 725-1719`, `978.725.1719`, `+1 9787251719` …). Produce a clean **10-digit** string.

**Expected output:** 10 digits per row.

➡️ **Solution:** [EX127 solution](../../solutions/intermediate/EX127_digits_only_phone_numbers.md)

---

<a id="ex128"></a>
### EX128 · Mask phone numbers

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | REPLACE |

**Problem**

For privacy, replace the 3 digits after the area code in Customers!Phone with `***` (`(312) 555-0199` → `(312) ***-0199`).

**Expected output:** Masked phones.

➡️ **Solution:** [EX128 solution](../../solutions/intermediate/EX128_mask_phone_numbers.md)

---

<a id="ex129"></a>
### EX129 · Full name with & and CONCAT

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | & operator, CONCAT |

**Problem**

Create `FullName` from FirstName and LastName with a space — once with `&` and once with `CONCAT`.

**Expected output:** Names such as Kevin Patel.

➡️ **Solution:** [EX129 solution](../../solutions/intermediate/EX129_full_name_with_and_concat.md)

---

<a id="ex130"></a>
### EX130 · Last, First format

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Employees`](../../datasets/employee_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | CONCATENATE |

**Problem**

Build `Patel, Kevin` style names using CONCATENATE.

**Expected output:** Last, First names.

➡️ **Solution:** [EX130 solution](../../solutions/intermediate/EX130_last_first_format.md)

---

<a id="ex131"></a>
### EX131 · Join several cells with TEXTJOIN

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | TEXTJOIN |

**Problem**

Create a label `City | Region | Segment` for each customer with TEXTJOIN, skipping empty cells.

**Expected output:** Labels like Chicago | North | Consumer.

➡️ **Solution:** [EX131 solution](../../solutions/intermediate/EX131_join_several_cells_with_textjoin.md)

---

<a id="ex132"></a>
### EX132 · List all furniture products in one cell

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | TEXTJOIN + IF (array) |

**Problem**

Produce one comma-separated list of every product whose Category is Furniture.

**Expected output:** One long text value.

➡️ **Solution:** [EX132 solution](../../solutions/intermediate/EX132_list_all_furniture_products_in_one_cell.md)

---

<a id="ex133"></a>
### EX133 · FIND vs SEARCH

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | FIND (case-sensitive) vs SEARCH |

**Problem**

In the first product name (`Products!B2`) find the position of `pro` using FIND and using SEARCH. Why do the results differ?

**Expected output:** One error/message and one number.

➡️ **Solution:** [EX133 solution](../../solutions/intermediate/EX133_find_vs_search.md)

---

<a id="ex134"></a>
### EX134 · Is it a chair?

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | ISNUMBER + SEARCH |

**Problem**

Return TRUE when a product name contains the word `Chair` (any case).

**Expected output:** TRUE/FALSE per product.

➡️ **Solution:** [EX134 solution](../../solutions/intermediate/EX134_is_it_a_chair.md)

---

<a id="ex135"></a>
### EX135 · Readable order sentence

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | TEXT + & |

**Problem**

Build a sentence like `Order SO-10001 on 01-Jan-2025 worth $402.61`.

**Expected output:** One sentence per order.

➡️ **Solution:** [EX135 solution](../../solutions/intermediate/EX135_readable_order_sentence.md)

---

<a id="ex136"></a>
### EX136 · Convert text numbers with VALUE

| | |
|---|---|
| **Difficulty** | ⭐ Easy |
| **Dataset** | [`Sales`](../../datasets/sales_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | VALUE |

**Problem**

Turn the text `10001` extracted from the OrderID into a real number and add 1.

**Expected output:** Numbers such as 10002.

➡️ **Solution:** [EX136 solution](../../solutions/intermediate/EX136_convert_text_numbers_with_value.md)

---

<a id="ex137"></a>
### EX137 · Count words in a product name

| | |
|---|---|
| **Difficulty** | ⭐⭐⭐ Challenging |
| **Dataset** | [`Products`](../../datasets/product_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | LEN + SUBSTITUTE |

**Problem**

Count the words in each product name.

**Expected output:** Word counts.

➡️ **Solution:** [EX137 solution](../../solutions/intermediate/EX137_count_words_in_a_product_name.md)

---

<a id="ex138"></a>
### EX138 · Split names with TEXTSPLIT

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`Customers`](../../datasets/customer_data.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | TEXTSPLIT |
| **Excel version** | Microsoft 365 / Excel 2021+ (older alternative in the solution) |

**Problem**

Split each CustomerName into first and last name in two columns using **TEXTSPLIT** (Microsoft 365).

**Expected output:** Two spilled cells per row.

➡️ **Solution:** [EX138 solution](../../solutions/intermediate/EX138_split_names_with_textsplit.md)

---

<a id="ex139"></a>
### EX139 · Standardise plan names

| | |
|---|---|
| **Difficulty** | ⭐⭐ Medium |
| **Dataset** | [`MessyContacts`](../../datasets/messy_customer_contacts.csv) (sheet of the same name in [`excel_practice_data.xlsx`](../../datasets/excel_practice_data.xlsx)) |
| **Concept / function** | PROPER + TRIM + COUNTIF |

**Problem**

Plan values are `basic`, `BASIC`, `premium `… Make them consistent (`Basic`, `Premium`, `Standard`) and count Premium customers.

**Expected output:** Clean plan names and a count.

➡️ **Solution:** [EX139 solution](../../solutions/intermediate/EX139_standardise_plan_names.md)
