# IFERROR and IFNA

[⬅ Previous: IF, AND, OR](01_if_ifs_and_or_not.md) · [Level 3 overview](README.md) · [Next: SUMIF, COUNTIF… ➡](03_conditional_aggregation.md)

## Why handle errors?

Some errors are **expected**: a lookup for a product that doesn't exist, a ratio where the denominator is sometimes 0. Showing `#N/A` or `#DIV/0!` in a report looks broken and makes totals fail. These two functions replace an error with something friendlier.

## IFERROR

```excel
IFERROR(value, value_if_error)
```

Returns `value` if it is not an error; otherwise returns `value_if_error`. It catches **every** error type.

```excel
=IFERROR(E2/C2,0)                                               ratio, 0 if C2 is 0/empty
=IFERROR(VLOOKUP("P999",Products!$A$2:$B$40,2,FALSE),"Not found")
=IFERROR(MID(N2,FIND("@",N2)+1,100),"")                         email domain, blank if no email
```

## IFNA (Excel 2013+)

```excel
IFNA(value, value_if_na)
```

Catches **only** `#N/A` — the error lookups return when nothing is found. Other errors (`#REF!`, `#VALUE!`, `#NAME?`) still show, which is good: they indicate a real problem in your formula.

```excel
=IFNA(MATCH("C0109",Transactions!$B$2:$B$801,0),"No transactions")
```

`C0109` has no transactions in the dataset, so the formula returns *No transactions*. `C0001` returns its first position.

## Which one should I use?

| Situation | Use |
|---|---|
| Lookups (VLOOKUP, MATCH, INDEX/MATCH) | **IFNA** — hides "not found" but not mistakes |
| Division that can be 0 | IFERROR, or better `IF(denominator=0, …)` |
| Text extraction that may fail (FIND on a blank) | IFERROR |
| XLOOKUP | Its own `if_not_found` argument |

## IFERROR vs checking first

```excel
=IFERROR(E2/C2,"")        catches any error, including a typo in E2
=IF(C2=0,"",E2/C2)        catches exactly the expected problem
```

The second version is more transparent. Professionals prefer checking for the specific condition when it is easy.

## Related information functions

| Function | TRUE when… |
|---|---|
| `ISERROR(value)` | any error |
| `ISNA(value)` | #N/A |
| `ISNUMBER(value)` | a number (incl. dates) |
| `ISTEXT(value)` | text |
| `ISBLANK(cell)` | truly empty cell |
| `ERROR.TYPE(value)` | returns 1–8 identifying the error |

## Common mistakes

- **Wrapping whole models in IFERROR** — a misspelled range name returns "0" silently and nobody notices. Use it only where an error is expected.
- **Returning 0 instead of ""** when the result is displayed as a percentage — 0 % may be misleading; "" or "n/a" is clearer.
- **IFNA in Excel 2010** — not available; use `IF(ISNA(…),…,…)`.

## Practice

<!-- EXERCISES:i1 -->
Exercises for this topic — [IF, Nested IF, IFS, AND, OR, NOT, IFERROR, IFNA](../../exercises/intermediate/01_logical_functions.md) (18 exercises):

- [EX070 · Pass or fail in Math](../../exercises/intermediate/01_logical_functions.md#ex070) ⭐ — [solution](../../solutions/intermediate/EX070_pass_or_fail_in_math.md)
- [EX071 · Flag high-value orders](../../exercises/intermediate/01_logical_functions.md#ex071) ⭐ — [solution](../../solutions/intermediate/EX071_flag_high_value_orders.md)
- [EX072 · Letter grade with nested IF](../../exercises/intermediate/01_logical_functions.md#ex072) ⭐⭐ — [solution](../../solutions/intermediate/EX072_letter_grade_with_nested_if.md)
- [EX073 · Letter grade with IFS](../../exercises/intermediate/01_logical_functions.md#ex073) ⭐⭐ — [solution](../../solutions/intermediate/EX073_letter_grade_with_ifs.md)
- [EX074 · Scholarship eligibility (AND)](../../exercises/intermediate/01_logical_functions.md#ex074) ⭐⭐ — [solution](../../solutions/intermediate/EX074_scholarship_eligibility_and.md)
- [EX075 · Orders needing review (OR)](../../exercises/intermediate/01_logical_functions.md#ex075) ⭐⭐ — [solution](../../solutions/intermediate/EX075_orders_needing_review_or.md)
- [EX076 · Not yet delivered (NOT)](../../exercises/intermediate/01_logical_functions.md#ex076) ⭐ — [solution](../../solutions/intermediate/EX076_not_yet_delivered_not.md)
- [EX077 · Annual bonus calculation](../../exercises/intermediate/01_logical_functions.md#ex077) ⭐⭐ — [solution](../../solutions/intermediate/EX077_annual_bonus_calculation.md)
- [EX078 · Quantity discount tier (IFS)](../../exercises/intermediate/01_logical_functions.md#ex078) ⭐⭐ — [solution](../../solutions/intermediate/EX078_quantity_discount_tier_ifs.md)
- [EX079 · Region code with SWITCH](../../exercises/intermediate/01_logical_functions.md#ex079) ⭐⭐ — [solution](../../solutions/intermediate/EX079_region_code_with_switch.md)
- [EX080 · Probation status](../../exercises/intermediate/01_logical_functions.md#ex080) ⭐⭐ — [solution](../../solutions/intermediate/EX080_probation_status.md)
- [EX081 · Priority shipping (AND + OR)](../../exercises/intermediate/01_logical_functions.md#ex081) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX081_priority_shipping_and_or.md)
- [EX082 · Promoted if all subjects passed](../../exercises/intermediate/01_logical_functions.md#ex082) ⭐⭐ — [solution](../../solutions/intermediate/EX082_promoted_if_all_subjects_passed.md)
- [EX083 · Applicable tax rate with nested IF](../../exercises/intermediate/01_logical_functions.md#ex083) ⭐⭐ — [solution](../../solutions/intermediate/EX083_applicable_tax_rate_with_nested_if.md)
- [EX084 · Catch a failed lookup with IFERROR](../../exercises/intermediate/01_logical_functions.md#ex084) ⭐⭐ — [solution](../../solutions/intermediate/EX084_catch_a_failed_lookup_with_iferror.md)
- [EX085 · Check whether a customer has transactions (IFNA)](../../exercises/intermediate/01_logical_functions.md#ex085) ⭐⭐ — [solution](../../solutions/intermediate/EX085_check_whether_a_customer_has_transactions_ifn.md)
- [EX086 · Budget utilisation with error protection](../../exercises/intermediate/01_logical_functions.md#ex086) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX086_budget_utilisation_with_error_protection.md)
- [EX087 · Late shipment flag](../../exercises/intermediate/01_logical_functions.md#ex087) ⭐⭐ — [solution](../../solutions/intermediate/EX087_late_shipment_flag.md)
<!-- /EXERCISES -->

[Next: SUMIF, COUNTIF… ➡](03_conditional_aggregation.md)
