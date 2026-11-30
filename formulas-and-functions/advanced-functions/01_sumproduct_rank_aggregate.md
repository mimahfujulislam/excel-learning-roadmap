# SUMPRODUCT, RANK, AGGREGATE and Classic Array Formulas

[⬅ Advanced functions overview](README.md)

## SUMPRODUCT

```excel
SUMPRODUCT(array1, [array2], …)
```

Multiplies arrays item by item and adds the results.

```excel
=SUMPRODUCT(Sales!I2:I1001,Sales!J2:J1001)       Σ Quantity × UnitPrice (gross sales before discount)
=SUMPRODUCT(F2:J2,{0.3,0.25,0.2,0.1,0.15})       weighted average score (weights sum to 1)
```

### Conditional sums and counts with SUMPRODUCT

Comparisons inside SUMPRODUCT return TRUE/FALSE arrays. Multiplying converts them to 1/0:

```excel
=SUMPRODUCT((Sales!N2:N1001="Delivered")*(Sales!F2:F1001="Electronics")*(Sales!M2:M1001="PayPal")*Sales!L2:L1001)
=SUMPRODUCT(--(WEEKDAY(Sales!B2:B1001,2)>5))           count weekend orders
=SUMPRODUCT(--(MONTH(Employees!G2:G151)=12))           hire anniversaries in December
=SUMPRODUCT(1/COUNTIF(Sales!D2:D1001,Sales!D2:D1001))  distinct customers
```

The double minus `--` converts TRUE/FALSE into 1/0. SUMPRODUCT can do what SUMIFS can't: conditions on **calculated** values (month of a date, weekday, length of a text).

## RANK.EQ and RANK.AVG

```excel
RANK.EQ(number, ref, [order])      order 0 = descending (largest = 1), 1 = ascending
RANK.AVG(number, ref, [order])     ties get the average rank
```

```excel
=RANK.EQ(L2,$L$2:$L$121,0)      rank students by total score
```

Two students with the same total share a rank (e.g. both 5th; the next is 7th). `RANK` (no suffix) is the older name for RANK.EQ.

Related: `LARGE(range,k)`, `SMALL(range,k)`, `PERCENTRANK.INC`, `PERCENTILE.INC`, `QUARTILE.INC`.

## AGGREGATE — SUBTOTAL with superpowers (2010+)

```excel
AGGREGATE(function_num, options, ref1, [k])
```

| function_num | | options | |
|---|---|---|---|
| 1 AVERAGE | 9 SUM | 0 | ignore nested SUBTOTAL/AGGREGATE |
| 2 COUNT | 12 MEDIAN | 3 | ignore hidden rows, errors, nested |
| 4 MAX | 14 LARGE | **6** | **ignore error values** |
| 5 MIN | 15 SMALL | 7 | ignore hidden rows and errors |

```excel
=AGGREGATE(9,6,P2:P40)                                    SUM ignoring #DIV/0! in the column
=AGGREGATE(14,6,Inventory!E2:E40/Inventory!C2:C40,1)      largest ratio, errors skipped
=AGGREGATE(15,6,ROW(A2:A1001)/(G2:G1001="West"),3)        row of the 3rd West order (classic trick)
```

## Classic array formulas (Ctrl+Shift+Enter)

Before Microsoft 365, formulas that process whole arrays inside a function that normally expects one value had to be entered with **Ctrl+Shift+Enter** (CSE). Excel shows them with braces: `{=MAX(LEN(B2:B40))}`.

```excel
{=MAX(LEN(Products!B2:B40))}                                         longest name
{=MAX(IF(Sales!G2:G1001="South",Sales!L2:L1001))}                    largest South order (MAXIFS before 2019)
{=INDEX(Budget!C2:C37,MATCH(1,(Budget!A2:A37="IT")*(Budget!B2:B37="Software"),0))}
{=TEXTJOIN(", ",TRUE,IF(Products!C2:C40="Furniture",Products!B2:B40,""))}
```

In **Microsoft 365 and Excel 2021** these are just normal formulas — press Enter; results can spill. See [Dynamic arrays](../../advanced-excel/01_dynamic_arrays.md).

## Common mistakes

- SUMPRODUCT arrays of different sizes → `#VALUE!`.
- Whole-column references in SUMPRODUCT (`A:A`) → very slow. Use exact ranges or Tables.
- Editing a CSE formula and pressing just Enter in old Excel → wrong result or #VALUE!.

## Practice

<!-- EXERCISES:a5 -->
Exercises for this topic — [Dynamic Arrays, LET, LAMBDA & Advanced Formulas](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md) (14 exercises):

- [EX221 · Unique regions with UNIQUE](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex221) ⭐ — [solution](../../solutions/advanced/EX221_unique_regions_with_unique.md)
- [EX222 · Sorted unique product categories](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex222) ⭐ — [solution](../../solutions/advanced/EX222_sorted_unique_product_categories.md)
- [EX223 · FILTER East orders over 2,000](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex223) ⭐⭐ — [solution](../../solutions/advanced/EX223_filter_east_orders_over_2_000.md)
- [EX224 · Top 5 orders with SORTBY and TAKE](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex224) ⭐⭐⭐ — [solution](../../solutions/advanced/EX224_top_5_orders_with_sortby_and_take.md)
- [EX225 · Date list with SEQUENCE](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex225) ⭐⭐ — [solution](../../solutions/advanced/EX225_date_list_with_sequence.md)
- [EX226 · Dynamic revenue summary](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex226) ⭐⭐⭐ — [solution](../../solutions/advanced/EX226_dynamic_revenue_summary.md)
- [EX227 · Readable formulas with LET](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex227) ⭐⭐ — [solution](../../solutions/advanced/EX227_readable_formulas_with_let.md)
- [EX228 · Custom function with LAMBDA](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex228) ⭐⭐⭐ — [solution](../../solutions/advanced/EX228_custom_function_with_lambda.md)
- [EX229 · Conditional sum with SUMPRODUCT](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex229) ⭐⭐ — [solution](../../solutions/advanced/EX229_conditional_sum_with_sumproduct.md)
- [EX230 · Rank students](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex230) ⭐⭐ — [solution](../../solutions/advanced/EX230_rank_students.md)
- [EX231 · Weighted average score](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex231) ⭐⭐ — [solution](../../solutions/advanced/EX231_weighted_average_score.md)
- [EX232 · Count unique customers who bought](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex232) ⭐⭐⭐ — [solution](../../solutions/advanced/EX232_count_unique_customers_who_bought.md)
- [EX233 · AGGREGATE ignoring errors](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex233) ⭐⭐⭐ — [solution](../../solutions/advanced/EX233_aggregate_ignoring_errors.md)
- [EX234 · Revenue by month and region matrix (one formula)](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex234) ⭐⭐⭐ — [solution](../../solutions/advanced/EX234_revenue_by_month_and_region_matrix_one_formul.md)
<!-- /EXERCISES -->
