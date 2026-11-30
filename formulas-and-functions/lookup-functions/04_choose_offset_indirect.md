# CHOOSE, OFFSET and INDIRECT

[⬅ Previous: INDEX & MATCH](03_index_match_xmatch.md) · [Level 6 overview](README.md) · [Next: Multi-criteria & approximate ➡](05_multi_criteria_and_approximate.md)

## CHOOSE — pick the nth item from a list

```excel
CHOOSE(index_num, value1, [value2], …)
```

```excel
=CHOOSE(2,"Bronze","Silver","Gold")                                   → Silver
=CHOOSE(WEEKDAY(B2,2),"Mon","Tue","Wed","Thu","Fri","Sat","Sun")      day name
=CHOOSE(ROUNDUP(MONTH(B2)/3,0),"Q1","Q2","Q3","Q4")                   quarter
=SUM(CHOOSE(C1,Sales!L2:L1001,Sales!I2:I1001))                        sum revenue (1) or quantity (2) — a scenario switch
```

`index_num` must be between 1 and the number of values (up to 254).

## OFFSET — build a range by moving from a starting point

```excel
OFFSET(reference, rows, cols, [height], [width])
```

| Formula | Returns |
|---|---|
| `=OFFSET(A1,2,3)` | the cell D3 (2 down, 3 right) |
| `=SUM(OFFSET(Sales!L1,1,0,10,1))` | L2:L11 (first 10 revenues) |
| `=SUM(OFFSET(Sales!$L$1,COUNTA(Sales!$L:$L)-10,0,10,1))` | **last 10** revenues — grows with the data |
| `=AVERAGE(OFFSET(B2,0,0,1,3))` | rolling 3-period average when copied |

OFFSET is useful for **dynamic named ranges** (charts that grow automatically) and rolling windows.

> ⚠️ OFFSET is **volatile** — it recalculates on every change in the workbook, which slows large models. Alternatives: an [Excel Table](../../data-analysis/03_excel_tables.md), INDEX ranges (`=SUM(INDEX(L:L,2):INDEX(L:L,11))`), or 365's `TAKE`/`DROP`.

## INDIRECT — turn text into a reference

```excel
INDIRECT(ref_text, [a1])
```

```excel
=INDIRECT("B5")                              value of B5
=INDIRECT("Sales!L"&ROW())                   column L of the same row on Sales
=SUM(INDIRECT("'"&A1&"'!F2:F601"))           sum column F of the sheet named in A1
=INDIRECT(A2)                                a named range whose name is typed in A2 (dependent drop-downs)
```

### Uses

- Summary sheets where each row reads a different monthly sheet (`January`, `February`, …).
- [Dependent drop-down lists](../logical-functions/05_data_validation_dropdowns.md#dependent-cascading-drop-downs).
- References that must **not** change when rows are inserted.

### Risks

- Volatile (slow), like OFFSET.
- Breaks silently when sheets are renamed — the text isn't updated.
- Doesn't work with references to **closed** workbooks.

## Common mistakes

- CHOOSE with index 0 or larger than the list → `#VALUE!`.
- OFFSET height/width of 0 → `#REF!`.
- INDIRECT with a sheet name containing spaces but no quotes → `#REF!`. Use `"'"&name&"'!A1"`.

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

[Next: Multi-criteria & approximate ➡](05_multi_criteria_and_approximate.md)
