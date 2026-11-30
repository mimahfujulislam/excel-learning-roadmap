# Multiple Criteria and Approximate vs Exact Matching

[⬅ Previous: CHOOSE, OFFSET, INDIRECT](04_choose_offset_indirect.md) · [Level 6 overview](README.md) · [Next level: Data management ➡](../../data-analysis/README.md)

## Exact vs approximate matching

| | Exact | Approximate |
|---|---|---|
| VLOOKUP / HLOOKUP | `FALSE` / `0` | `TRUE` / `1` / omitted |
| MATCH | `0` | `1` (default) / `-1` |
| XLOOKUP | `0` (default) | `-1` (next smaller) / `1` (next larger) |
| Data must be sorted | no | **yes** (ascending for TRUE / 1) |
| Typical use | IDs, names, codes | bands, tiers, brackets, grades |

### How approximate match works

With `TRUE`, Excel finds the **largest value that is less than or equal to** the lookup value. The **GradeScale** table:

| MinScore | Grade |
|---|---|
| 0 | F |
| 50 | D |
| 60 | C |
| 70 | B |
| 80 | A |
| 90 | A+ |

An average of 77.2 → largest MinScore ≤ 77.2 is 70 → **B**.

```excel
=VLOOKUP(M2,GradeScale!$A$2:$D$7,2,TRUE)
=XLOOKUP(M2,GradeScale!$A$2:$A$7,GradeScale!$B$2:$B$7,,-1)
=INDEX(GradeScale!$B$2:$B$7,MATCH(M2,GradeScale!$A$2:$A$7,1))
```

This replaces a 5-level nested IF and is easy to maintain: change a threshold in the table and every grade updates.

### More band lookups in the datasets

```excel
=VLOOKUP(J2,TaxBrackets!$A$2:$B$5,2,TRUE)                 tax rate for a salary
=VLOOKUP(rep_total,Commission!$A$2:$B$6,2,TRUE)           commission rate for sales volume
```

### ⚠️ The danger of an accidental approximate match

`=VLOOKUP("C0150",Customers!A2:J201,2)` (no 4th argument) on an **unsorted** table may return a wrong customer **without any error**. On sorted data it may return the *previous* ID when the exact one is missing. Always write `FALSE`/`0` for IDs and names.

## Lookups with two (or more) criteria

The Budget table needs **Department + Category** to find one row.

### Option 1 — SUMIFS (when the combination is unique and the result is a number)

```excel
=SUMIFS(Budget!C2:C37,Budget!A2:A37,"IT",Budget!B2:B37,"Software")
```

Simple and works in every version. Returns 0 (not an error) if nothing matches.

### Option 2 — INDEX/MATCH with Boolean logic (any data type)

```excel
=INDEX(Budget!C2:C37,MATCH(1,(Budget!A2:A37="IT")*(Budget!B2:B37="Software"),0))
```

`(A="IT")*(B="Software")` creates an array of 1s and 0s; MATCH finds the first 1. In Excel 2019 and older confirm with **Ctrl+Shift+Enter**.

### Option 3 — XLOOKUP (365)

```excel
=XLOOKUP(1,(Budget!A2:A37="IT")*(Budget!B2:B37="Software"),Budget!C2:C37)
```

### Option 4 — helper key column

Add a column `=A2&"|"&B2` (e.g. `IT|Software`) to the table, then a normal VLOOKUP/XLOOKUP on `"IT"&"|"&"Software"`. Easy to understand and fast.

## Returning the latest or all matches

| Need | Formula |
|---|---|
| Last transaction date of a customer | `=MAXIFS(Transactions!C:C,Transactions!B:B,"C0001")` |
| Last match (365) | `=XLOOKUP("C0001",Transactions!B:B,Transactions!E:E,,0,-1)` |
| All matches (365) | `=FILTER(Transactions!A2:G801,Transactions!B2:B801="C0001")` |

## Practice

<!-- EXERCISES:i6 -->
Exercises for this topic — [Lookup & Reference Functions](../../exercises/intermediate/06_lookup_functions.md) (21 exercises):

- [EX160 · Product name for each order](../../exercises/intermediate/06_lookup_functions.md#ex160) ⭐ — [solution](../../solutions/intermediate/EX160_product_name_for_each_order.md)
- [EX161 · Customer name and segment](../../exercises/intermediate/06_lookup_functions.md#ex161) ⭐ — [solution](../../solutions/intermediate/EX161_customer_name_and_segment.md)
- [EX162 · Grade with approximate VLOOKUP](../../exercises/intermediate/06_lookup_functions.md#ex162) ⭐⭐ — [solution](../../solutions/intermediate/EX162_grade_with_approximate_vlookup.md)
- [EX163 · Commission rate by sales volume](../../exercises/intermediate/06_lookup_functions.md#ex163) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX163_commission_rate_by_sales_volume.md)
- [EX164 · March target with HLOOKUP](../../exercises/intermediate/06_lookup_functions.md#ex164) ⭐⭐ — [solution](../../solutions/intermediate/EX164_march_target_with_hlookup.md)
- [EX165 · Product name with XLOOKUP](../../exercises/intermediate/06_lookup_functions.md#ex165) ⭐⭐ — [solution](../../solutions/intermediate/EX165_product_name_with_xlookup.md)
- [EX166 · XLOOKUP with a not-found message](../../exercises/intermediate/06_lookup_functions.md#ex166) ⭐⭐ — [solution](../../solutions/intermediate/EX166_xlookup_with_a_not_found_message.md)
- [EX167 · Look left: ID from product name](../../exercises/intermediate/06_lookup_functions.md#ex167) ⭐⭐ — [solution](../../solutions/intermediate/EX167_look_left_id_from_product_name.md)
- [EX168 · INDEX basics](../../exercises/intermediate/06_lookup_functions.md#ex168) ⭐ — [solution](../../solutions/intermediate/EX168_index_basics.md)
- [EX169 · MATCH basics](../../exercises/intermediate/06_lookup_functions.md#ex169) ⭐ — [solution](../../solutions/intermediate/EX169_match_basics.md)
- [EX170 · Unit cost and profit per order](../../exercises/intermediate/06_lookup_functions.md#ex170) ⭐⭐ — [solution](../../solutions/intermediate/EX170_unit_cost_and_profit_per_order.md)
- [EX171 · Two-way lookup](../../exercises/intermediate/06_lookup_functions.md#ex171) ⭐⭐ — [solution](../../solutions/intermediate/EX171_two_way_lookup.md)
- [EX172 · Position with XMATCH](../../exercises/intermediate/06_lookup_functions.md#ex172) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX172_position_with_xmatch.md)
- [EX173 · Weekday names with CHOOSE](../../exercises/intermediate/06_lookup_functions.md#ex173) ⭐ — [solution](../../solutions/intermediate/EX173_weekday_names_with_choose.md)
- [EX174 · Revenue of the last 10 orders with OFFSET](../../exercises/intermediate/06_lookup_functions.md#ex174) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX174_revenue_of_the_last_10_orders_with_offset.md)
- [EX175 · Sum a sheet chosen by name (INDIRECT)](../../exercises/intermediate/06_lookup_functions.md#ex175) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX175_sum_a_sheet_chosen_by_name_indirect.md)
- [EX176 · Lookup with two criteria](../../exercises/intermediate/06_lookup_functions.md#ex176) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX176_lookup_with_two_criteria.md)
- [EX177 · XLOOKUP with multiple criteria](../../exercises/intermediate/06_lookup_functions.md#ex177) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX177_xlookup_with_multiple_criteria.md)
- [EX178 · Tax rate with approximate match](../../exercises/intermediate/06_lookup_functions.md#ex178) ⭐⭐ — [solution](../../solutions/intermediate/EX178_tax_rate_with_approximate_match.md)
- [EX179 · Customer's last transaction date](../../exercises/intermediate/06_lookup_functions.md#ex179) ⭐⭐ — [solution](../../solutions/intermediate/EX179_customer_s_last_transaction_date.md)
- [EX180 · Inventory stock value](../../exercises/intermediate/06_lookup_functions.md#ex180) ⭐⭐ — [solution](../../solutions/intermediate/EX180_inventory_stock_value.md)
<!-- /EXERCISES -->

🎉 **Level 6 complete!** Continue with [Level 7 – Data management and analysis](../../data-analysis/README.md).
