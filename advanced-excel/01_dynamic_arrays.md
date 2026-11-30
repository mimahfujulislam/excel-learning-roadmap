# Dynamic Array Functions — FILTER, SORT, SORTBY, UNIQUE, SEQUENCE and more

[⬅ Level 10 overview](README.md) · [Next: LET & LAMBDA ➡](02_let_and_lambda.md)

> **Version:** Microsoft 365, Excel 2021/2024, Excel for the web. Excel 2019 and older show `#NAME?` — alternatives are given for each function.

## Spilling

A dynamic-array formula is typed in **one cell** but can return **many values**, which *spill* into the neighbouring cells. A blue border shows the spill range.

```excel
=UNIQUE(Sales!G2:G1001)      → North, East, West, South spill down 4 cells
```

| Concept | Meaning |
|---|---|
| **Spill range** | the cells filled by the result; only the first cell contains the formula |
| **`A2#`** | the spill range operator — refers to the *whole* result starting in A2 |
| **`#SPILL!`** | the result can't spill: something is in the way (or the formula is inside a Table) |
| **`@`** | implicit intersection — forces a single value (seen in old formulas opened in 365) |

## UNIQUE

```excel
UNIQUE(array, [by_col], [exactly_once])
=UNIQUE(Sales!G2:G1001)                    distinct regions (4)
=COUNTA(UNIQUE(Sales!D2:D1001))            distinct customers who ordered (200)
=UNIQUE(Sales!G2:H1001)                    distinct region + rep combinations
=UNIQUE(Sales!D2:D1001,,TRUE)              customers who ordered exactly once
```

Old Excel: Advanced Filter → *Unique records only*, or `=SUMPRODUCT(1/COUNTIF(r,r))` to count.

## SORT and SORTBY

```excel
SORT(array, [sort_index], [sort_order], [by_col])
SORTBY(array, by_array1, [sort_order1], [by_array2, sort_order2], …)

=SORT(UNIQUE(Products!C2:C40))                       categories A→Z
=SORT(Sales!A2:N1001,12,-1)                          orders by Revenue (column 12), descending
=SORTBY(Products!B2:B40,Products!E2:E40,-1)          product names by price, without showing price
=SORTBY(Sales!A2:N1001,Sales!G2:G1001,1,Sales!L2:L1001,-1)   region A→Z, then revenue high→low
```

## FILTER

```excel
FILTER(array, include, [if_empty])

=FILTER(Sales!A2:N1001, Sales!G2:G1001="East")                                    all East orders
=FILTER(Sales!A2:N1001, (Sales!G2:G1001="East")*(Sales!L2:L1001>2000), "None")   AND → multiply (34 rows)
=FILTER(Sales!A2:N1001, (Sales!N2:N1001="Cancelled")+(Sales!N2:N1001="Returned")) OR → add
=FILTER(Products!B2:B40, ISNUMBER(SEARCH("desk",Products!B2:B40)))                contains "desk"
=SUM(FILTER(Sales!L2:L1001, Sales!F2:F1001="Furniture"))                          use the result in another function
```

Without `if_empty`, no matches → `#CALC!`.

## SEQUENCE

```excel
SEQUENCE(rows, [columns], [start], [step])

=SEQUENCE(10)                            1…10
=SEQUENCE(12,1,DATE(2025,1,1),31)        (approximate months — better:)
=EDATE(DATE(2025,1,1),SEQUENCE(12,1,0))  first day of each month of 2025
=SEQUENCE(52,1,DATE(2025,1,6),7)         every Monday of 2025
=SEQUENCE(5,5)                           5×5 grid 1…25
```

## Newer helpers (Microsoft 365, Excel 2024)

| Function | Example | Does |
|---|---|---|
| `TAKE(array,rows,[cols])` | `=TAKE(SORT(Sales!L2:L1001,,-1),5)` | first/last n rows (negative = from the end) |
| `DROP(array,rows,[cols])` | `=DROP(range,1)` | remove rows/cols |
| `CHOOSECOLS(array,col1,…)` | `=CHOOSECOLS(Sales!A2:N1001,1,8,12)` | pick columns |
| `CHOOSEROWS` | `=CHOOSEROWS(range,1,-1)` | pick rows (first and last) |
| `VSTACK` / `HSTACK` | `=VSTACK(Jan!A2:C50,Feb!A2:C50)` | append arrays |
| `TOCOL` / `TOROW` | `=TOCOL(Targets!C2:N9)` | flatten a block |
| `WRAPROWS` / `WRAPCOLS` | | reshape a list |
| `EXPAND` | | pad an array |
| `GROUPBY` / `PIVOTBY` | `=GROUPBY(Sales!G2:G1001,Sales!L2:L1001,SUM)` | formula-based pivot tables (newest 365) |

## Putting them together: a live top-5 report

```excel
=TAKE(SORTBY(CHOOSECOLS(Sales!A2:N1001,1,8,12),Sales!L2:L1001,-1),5)
```

Reads inside-out: pick OrderID, SalesRep, Revenue → sort by revenue descending → keep 5 rows.

### A self-updating summary

```excel
A2:  =SORT(UNIQUE(Sales!G2:G1001))
B2:  =SUMIFS(Sales!L2:L1001,Sales!G2:G1001,A2#)
C2:  =B2#/SUM(B2#)
```

`A2#` makes SUMIFS return one result per region, so B and C spill automatically too.

## Common mistakes

- `#SPILL!` → clear the cells below/right; formulas inside Excel Tables can't spill.
- Referencing `A2:A5` instead of `A2#` → misses new items.
- Sharing with Excel 2019 users → they see `_xlfn.` / `#NAME?`. Provide static values or legacy formulas.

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

[Next: LET & LAMBDA ➡](02_let_and_lambda.md)
