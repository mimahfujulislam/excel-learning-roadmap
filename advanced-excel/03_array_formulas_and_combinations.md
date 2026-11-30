# Array Formulas and Advanced Formula Combinations

[⬅ Previous: LET & LAMBDA](02_let_and_lambda.md) · [Level 10 overview](README.md) · [Next: Power Query ➡](04_power_query.md)

## What is an array formula?

An **array** is a list of values: `{1,2,3}` (a row, commas) or `{1;2;3}` (a column, semicolons). An **array formula** performs a calculation on every item of an array at once.

```excel
=Sales!I2:I1001*Sales!J2:J1001          1,000 results (spills in 365)
=SUM(Sales!I2:I1001*Sales!J2:J1001)     one result: total gross value
```

- **Microsoft 365 / 2021**: just press Enter.
- **Excel 2019 and older**: press **Ctrl+Shift+Enter** (CSE); Excel shows `{=…}`. Or use SUMPRODUCT, which handles arrays natively.

See also: [SUMPRODUCT, RANK, AGGREGATE & classic arrays](../formulas-and-functions/advanced-functions/01_sumproduct_rank_aggregate.md).

## Boolean logic — the core trick

| Expression | Result |
|---|---|
| `(G2:G1001="East")` | array of TRUE/FALSE |
| `--(G2:G1001="East")` | 1/0 |
| `(A)*(B)` | AND |
| `(A)+(B)>0` | OR |
| `1-(A)` | NOT |

## A library of useful patterns

### Conditional aggregation without helper columns

```excel
=SUMPRODUCT((MONTH(Sales!B2:B1001)=12)*Sales!L2:L1001)                        December revenue
=SUMPRODUCT((Sales!G2:G1001="West")*(WEEKDAY(Sales!B2:B1001,2)>5)*Sales!L2:L1001)   West weekend revenue
=MAX(IF(Sales!G2:G1001="South",Sales!L2:L1001))                               largest South order (CSE in old Excel)
```

### Lookups

```excel
=INDEX(Budget!C2:C37,MATCH(1,(Budget!A2:A37="IT")*(Budget!B2:B37="Software"),0))       two criteria
=INDEX(Sales!A2:A1001,MATCH(MAX(Sales!L2:L1001),Sales!L2:L1001,0))                     ID of the largest order
=LOOKUP(2,1/(Transactions!B2:B801="C0001"),Transactions!C2:C801)                       last match (all versions)
```

### Counting

```excel
=SUMPRODUCT(1/COUNTIF(Sales!D2:D1001,Sales!D2:D1001))           distinct customers
=SUMPRODUCT(--(LEN(Products!B2:B40)>20))                        names longer than 20 chars
=SUMPRODUCT(--ISNUMBER(SEARCH("chair",Products!B2:B40)))        names containing "chair"
```

### Ranking within a group

```excel
=COUNTIFS($G$2:$G$1001,G2,$L$2:$L$1001,">"&L2)+1               rank of each order within its region
```

### Top-n with ties (classic)

```excel
=LARGE($L$2:$L$1001,ROWS($A$1:A1))                               copy down 5 rows → top 5 values
=INDEX($A$2:$A$1001,AGGREGATE(15,6,(ROW($L$2:$L$1001)-1)/($L$2:$L$1001=N2),COUNTIF($N$2:N2,N2)))   matching IDs, handling ties
```

### Dynamic date windows

```excel
=SUMIFS(Sales!L2:L1001,Sales!B2:B1001,">"&EOMONTH(TODAY(),-4),Sales!B2:B1001,"<="&EOMONTH(TODAY(),-1))   last 3 full months
```

### Combining text from many rows (365 / 2019 CSE)

```excel
=TEXTJOIN(", ",TRUE,IF(Products!C2:C40="Furniture",Products!B2:B40,""))
```

## Building complex formulas safely

1. Build the formula **in pieces** in separate cells; check each result.
2. Combine them, or wrap the pieces in **LET** with descriptive names.
3. Use **Evaluate Formula** (Formulas tab) or select part of a formula in the bar and press **F9** to see its value (press Esc afterwards!).
4. Add a check cell comparing your result to a simpler method (e.g. a pivot table).

## Performance tips

- Avoid whole-column references (`A:A`) inside array formulas.
- Prefer SUMIFS/COUNTIFS (fast) over SUMPRODUCT when the condition allows.
- Limit volatile functions (OFFSET, INDIRECT, TODAY) in large models.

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

[Next: Power Query ➡](04_power_query.md)
