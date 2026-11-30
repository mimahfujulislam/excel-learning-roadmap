# XLOOKUP (Microsoft 365 / Excel 2021+)

[⬅ Previous: VLOOKUP & HLOOKUP](01_vlookup_hlookup.md) · [Level 6 overview](README.md) · [Next: INDEX, MATCH, XMATCH ➡](03_index_match_xmatch.md)

> **Version:** Microsoft 365, Excel 2021, Excel 2024, Excel for the web. Not available in Excel 2019 or older — use [INDEX/MATCH](03_index_match_xmatch.md) there.

## Syntax

```excel
XLOOKUP(lookup_value, lookup_array, return_array, [if_not_found], [match_mode], [search_mode])
```

| Argument | Meaning |
|---|---|
| lookup_value | What to find |
| lookup_array | Where to look (one column or row) |
| return_array | What to return (same size; can be several columns) |
| if_not_found | Value if nothing is found (instead of #N/A) |
| match_mode | **0 exact (default)**, -1 exact or next smaller, 1 exact or next larger, 2 wildcard |
| search_mode | 1 first-to-last (default), **-1 last-to-first**, 2/-2 binary search on sorted data |

## Examples

```excel
=XLOOKUP(E2,Products!$A$2:$A$40,Products!$B$2:$B$40)                    product name
=XLOOKUP("P050",Products!A2:A40,Products!E2:E40,"Unknown product")       not-found message
=XLOOKUP("Standing Desk Electric",Products!B2:B40,Products!A2:A40)       look LEFT → P024
=XLOOKUP(E2,Products!$A$2:$A$40,Products!$B$2:$D$40)                    returns 3 columns (spills)
=XLOOKUP("Henry Walsh",Sales!H2:H1001,Sales!B2:B1001,,0,-1)             date of Henry's LAST order
=XLOOKUP(M2,GradeScale!A2:A7,GradeScale!B2:B7,,-1)                      approximate: grade band
=XLOOKUP("*Desk*",Products!B2:B40,Products!B2:B40,,2)                   first name containing "Desk"
```

## Why XLOOKUP is better than VLOOKUP

| | VLOOKUP | XLOOKUP |
|---|---|---|
| Default match | approximate ⚠️ | exact ✅ |
| Look left | ❌ | ✅ |
| Breaks when columns are inserted | ✅ (yes, it breaks) | ❌ (no) |
| Built-in not-found value | ❌ | ✅ |
| Search from the bottom | ❌ | ✅ |
| Return several columns | ❌ | ✅ |
| Horizontal and vertical | separate functions | one function |

## Two-way lookup with nested XLOOKUP

```excel
=XLOOKUP("Oct",Targets!C1:N1,XLOOKUP("Grace Liu",Targets!A2:A9,Targets!C2:N9))     → 12,500
```

The inner XLOOKUP returns Grace Liu's whole row of targets; the outer one picks October from it.

## Multiple criteria

```excel
=XLOOKUP(1,(Budget!A2:A37="Finance")*(Budget!B2:B37="Marketing"),Budget!C2:C37)
```

Each condition gives TRUE/FALSE; multiplying gives 1 only where both are TRUE. See [multi-criteria lookups](05_multi_criteria_and_approximate.md).

## Older-version equivalents

| XLOOKUP | Excel 2016/2019 |
|---|---|
| `=XLOOKUP(E2,A:A,B:B)` | `=INDEX(B:B,MATCH(E2,A:A,0))` |
| `=XLOOKUP(E2,A:A,B:B,"None")` | `=IFNA(INDEX(B:B,MATCH(E2,A:A,0)),"None")` |

## Common mistakes

- lookup_array and return_array of different sizes → `#VALUE!`.
- Opening the file in Excel 2019 → `#NAME?` (the formula is shown as `_xlfn.XLOOKUP`).
- Returning several columns into cells that aren't empty → `#SPILL!`.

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

[Next: INDEX, MATCH, XMATCH ➡](03_index_match_xmatch.md)
