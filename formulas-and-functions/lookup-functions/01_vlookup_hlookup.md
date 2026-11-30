# VLOOKUP and HLOOKUP

[⬅ Level 6 overview](README.md) · [Next: XLOOKUP ➡](02_xlookup.md)

## VLOOKUP

```excel
VLOOKUP(lookup_value, table_array, col_index_num, [range_lookup])
```

| Argument | Meaning |
|---|---|
| **lookup_value** | What you are looking for (e.g. the ProductID in Sales!E2) |
| **table_array** | The table to search. The lookup value must be in its **first column** |
| **col_index_num** | Which column of the table to return (1 = first column of the table) |
| **range_lookup** | `FALSE` = exact match ✅ · `TRUE`/omitted = approximate match ⚠️ |

### Step-by-step: product name for each order

1. In `Sales`, click O1 and type `ProductName`.
2. In O2 type:

   ```excel
   =VLOOKUP(E2,Products!$A$2:$H$40,2,FALSE)
   ```

3. Press Enter → `Highlighters 6-Pack`. Double-click the fill handle.

How Excel reads it: *"Find the value of E2 (P035) in the first column of Products!A2:H40, go across to column 2 of that table and return what's there — exact matches only."*

The table is **absolute** (`$A$2:$H$40`) so it doesn't slide down as the formula is copied.

### Several columns from one table

| Column wanted | col_index_num |
|---|---|
| ProductName (B) | 2 |
| Category (C) | 3 |
| UnitPrice (E) | 5 |
| UnitCost (F) | 6 |

Tip: `=VLOOKUP($E2,Products!$A$2:$H$40,COLUMN(B1),FALSE)` copied to the right returns columns 2, 3, 4 … automatically.

## HLOOKUP

```excel
HLOOKUP(lookup_value, table_array, row_index_num, [range_lookup])
```

Same idea, but searches the **top row** and returns a value from a row below. The `Targets` sheet has months across the top:

```excel
=HLOOKUP("Mar",Targets!$C$1:$N$9,2,FALSE)      → 8,500   (Alice Morgan, row 2 of the range)
=HLOOKUP("Mar",Targets!$C$1:$N$9,8,FALSE)      → 10,000  (Grace Liu, row 8 of the range — row 1 is the header)
```

## Limitations of VLOOKUP/HLOOKUP

1. **Can't look left** — the key must be in the first column. (Use INDEX/MATCH or XLOOKUP.)
2. **Fixed column number** — inserting a column into the table silently returns the wrong column.
3. **Approximate match is the default** — forgetting `FALSE` can return wrong results without any error.
4. Returns only the **first** match.
5. Slower on huge tables when used thousands of times with whole-column references.

## Common errors

| Problem | Cause | Fix |
|---|---|---|
| `#N/A` | Not found: typo, extra spaces, number vs text (`101` vs `"101"`) | TRIM, VALUE/TEXT, check the key |
| `#REF!` | col_index_num larger than the table width | Widen the table or fix the number |
| Wrong value, no error | Missing `FALSE`, or a column was inserted | Add `FALSE`; use XLOOKUP/INDEX-MATCH |
| Results shift when copied | Table not absolute | `$A$2:$H$40` |

Wrap expected misses in `IFNA`: `=IFNA(VLOOKUP(E2,Products!$A$2:$H$40,2,FALSE),"Unknown")`.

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

[Next: XLOOKUP ➡](02_xlookup.md)
