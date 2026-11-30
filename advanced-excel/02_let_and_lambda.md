# LET and LAMBDA

[⬅ Previous: Dynamic arrays](01_dynamic_arrays.md) · [Level 10 overview](README.md) · [Next: Array formulas & combinations ➡](03_array_formulas_and_combinations.md)

## LET — give names to parts of a formula

```excel
LET(name1, value1, [name2, value2, …], calculation)
```

Without LET a formula often repeats the same piece:

```excel
=SUMIF(Sales!G2:G1001,"West",Sales!L2:L1001)/SUM(Sales!L2:L1001)
```

With LET:

```excel
=LET(
   revenue, Sales!L2:L1001,
   region,  Sales!G2:G1001,
   west,    SUMIF(region,"West",revenue),
   total,   SUM(revenue),
   west/total)                                      → 25.5 %
```

Benefits: **readable** (names explain the logic), **faster** (each part is calculated once), **easier to change** (edit one definition). Use `Alt+Enter` for line breaks inside the formula bar.

Version: Microsoft 365 and Excel 2021+.

### LET with dynamic arrays

```excel
=LET(
   data,  Sales!A2:N1001,
   east,  FILTER(data, CHOOSECOLS(data,7)="East"),
   top,   TAKE(SORTBY(east, CHOOSECOLS(east,12), -1), 10),
   CHOOSECOLS(top,1,8,12))                          top 10 East orders: ID, rep, revenue
```

## LAMBDA — create your own functions

```excel
LAMBDA([parameter1, parameter2, …], calculation)
```

Version: Microsoft 365 / Excel for the web (also Excel 2024).

### Step 1 — test in a cell

```excel
=LAMBDA(price,cost,(price-cost)/price)(Products!E2,Products!F2)     → 32.1 %
```

The values in the second pair of brackets are passed to the parameters.

### Step 2 — save it as a name

**Formulas → Name Manager → New**

- Name: `MARGINPCT`
- Refers to: `=LAMBDA(price,cost,(price-cost)/price)`
- Comment: *Margin as % of price*

### Step 3 — use it like a built-in function

```excel
=MARGINPCT(E2,F2)
```

### More useful custom functions

| Name | Refers to |
|---|---|
| `GRADE` | `=LAMBDA(score, XLOOKUP(score, GradeScale!$A$2:$A$7, GradeScale!$B$2:$B$7,,-1))` |
| `NETPAY` | `=LAMBDA(gross,tax,other, gross-tax-other)` |
| `CLEANNAME` | `=LAMBDA(t, PROPER(TRIM(t)))` |
| `WORKDAYSBETWEEN` | `=LAMBDA(a,b, NETWORKDAYS(a,b,Holidays!$A$2:$A$12))` |

## Helper functions that take a LAMBDA

| Function | Applies the LAMBDA to | Example |
|---|---|---|
| `MAP(array, lambda)` | each value | `=MAP(MessyContacts!A2:A66, LAMBDA(x, PROPER(TRIM(x))))` |
| `BYROW(array, lambda)` | each row | `=BYROW(Students!F2:J121, LAMBDA(r, AVERAGE(r)))` |
| `BYCOL(array, lambda)` | each column | `=BYCOL(Students!F2:J121, LAMBDA(c, MAX(c)))` |
| `REDUCE(initial, array, lambda)` | accumulates | running calculations |
| `SCAN(initial, array, lambda)` | accumulates, returns every step | `=SCAN(0, Sales!L2:L1001, LAMBDA(a,v, a+v))` running total |
| `MAKEARRAY(rows, cols, lambda)` | builds an array | |

## Older-version alternatives

LET → helper cells with clear labels. LAMBDA → VBA **user-defined functions** ([VBA lesson](08_vba_macros.md#user-defined-functions)).

## Common mistakes

- Names that look like cell addresses (`A1`, `TAX1`) are not allowed in LET.
- A LAMBDA typed in a cell without arguments → `#CALC!`.
- Forgetting that named LAMBDAs live in the **workbook** — copy them to other files (or use the *Advanced Formula Environment* add-in).

## Practice

<!-- EXERCISES:a5 -->
Exercises for this topic — [Dynamic Arrays, LET, LAMBDA & Advanced Formulas](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md) (14 exercises):

- [EX221 · Unique regions with UNIQUE](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex221) ⭐ — [solution](../solutions/advanced/EX221_unique_regions_with_unique.md)
- [EX222 · Sorted unique product categories](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex222) ⭐ — [solution](../solutions/advanced/EX222_sorted_unique_product_categories.md)
- [EX223 · FILTER East orders over 2,000](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex223) ⭐⭐ — [solution](../solutions/advanced/EX223_filter_east_orders_over_2_000.md)
- [EX224 · Top 5 orders with SORTBY and TAKE](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex224) ⭐⭐⭐ — [solution](../solutions/advanced/EX224_top_5_orders_with_sortby_and_take.md)
- [EX225 · Date list with SEQUENCE](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex225) ⭐⭐ — [solution](../solutions/advanced/EX225_date_list_with_sequence.md)
- [EX226 · Dynamic revenue summary](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex226) ⭐⭐⭐ — [solution](../solutions/advanced/EX226_dynamic_revenue_summary.md)
- [EX227 · Readable formulas with LET](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex227) ⭐⭐ — [solution](../solutions/advanced/EX227_readable_formulas_with_let.md)
- [EX228 · Custom function with LAMBDA](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex228) ⭐⭐⭐ — [solution](../solutions/advanced/EX228_custom_function_with_lambda.md)
- [EX229 · Conditional sum with SUMPRODUCT](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex229) ⭐⭐ — [solution](../solutions/advanced/EX229_conditional_sum_with_sumproduct.md)
- [EX230 · Rank students](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex230) ⭐⭐ — [solution](../solutions/advanced/EX230_rank_students.md)
- [EX231 · Weighted average score](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex231) ⭐⭐ — [solution](../solutions/advanced/EX231_weighted_average_score.md)
- [EX232 · Count unique customers who bought](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex232) ⭐⭐⭐ — [solution](../solutions/advanced/EX232_count_unique_customers_who_bought.md)
- [EX233 · AGGREGATE ignoring errors](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex233) ⭐⭐⭐ — [solution](../solutions/advanced/EX233_aggregate_ignoring_errors.md)
- [EX234 · Revenue by month and region matrix (one formula)](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex234) ⭐⭐⭐ — [solution](../solutions/advanced/EX234_revenue_by_month_and_region_matrix_one_formul.md)
<!-- /EXERCISES -->

[Next: Array formulas & combinations ➡](03_array_formulas_and_combinations.md)
