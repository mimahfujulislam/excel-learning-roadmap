# IF, Nested IF, IFS, AND, OR, NOT and SWITCH

[⬅ Level 3 overview](README.md) · [Next: IFERROR & IFNA ➡](02_iferror_ifna.md)

## Logical tests — TRUE or FALSE

A **logical test** is a comparison that is either TRUE or FALSE.

| Test | Read as | Example (Sales row 2) |
|---|---|---|
| `L2>=1000` | Revenue is at least 1,000 | FALSE (402.61) |
| `G2="North"` | Region equals North (not case-sensitive) | TRUE |
| `N2<>"Delivered"` | Status is **not** Delivered | FALSE |
| `B2>DATE(2025,6,30)` | Order date after 30 June | FALSE |

Type `=L2>=1000` in a cell: Excel shows TRUE or FALSE. In calculations TRUE counts as **1** and FALSE as **0**.

## IF

```excel
IF(logical_test, value_if_true, [value_if_false])
```

- **logical_test** – the question.
- **value_if_true** – returned when the answer is TRUE (text in quotes, a number, a formula, or a cell).
- **value_if_false** – returned otherwise. If omitted, Excel returns FALSE.

### Examples

```excel
=IF(F2>=50,"Pass","Fail")                     Students: Math result
=IF(L2>=1000,"High","Standard")               Sales: order size
=IF(L2>=500,0,25)                             Shipping fee: free above 500
=IF(K2>0,L2,"")                               Show revenue only for discounted orders ("" = empty text)
=IF(AND(L2="Active",K2>=4),J2*10%,0)          Employees: bonus
```

### Step-by-step: Pass/Fail column

1. On **Students**, click L1 and type `MathResult`.
2. In L2 type `=IF(F2>=50,"Pass","Fail")` and press Enter.
3. Double-click the fill handle to copy down.
4. Check: row 2 (Math 76) → Pass, row 3 (Math 45) → Fail.

## Nested IF — more than two outcomes

Put another IF in the *value_if_false* argument:

```excel
=IF(M2>=90,"A+",IF(M2>=80,"A",IF(M2>=70,"B",IF(M2>=60,"C",IF(M2>=50,"D","F")))))
```

How Excel reads it for an average of 77.2:

1. 77.2 >= 90? No → go to the next IF
2. 77.2 >= 80? No → next
3. 77.2 >= 70? **Yes → "B"** (stop)

> **Order matters.** With `>=` test the **highest** threshold first. With `<` test the **lowest** first. Count your brackets: 5 IFs need 5 closing `)`.

For more than 3–4 levels, a lookup table with [approximate VLOOKUP/XLOOKUP](../lookup-functions/05_multi_criteria_and_approximate.md) is easier to maintain.

## IFS (Excel 2019 / 365)

```excel
IFS(test1, value1, [test2, value2], …)
```

```excel
=IFS(M2>=90,"A+",M2>=80,"A",M2>=70,"B",M2>=60,"C",M2>=50,"D",TRUE,"F")
```

IFS returns the value of the **first TRUE test**. Add `TRUE, value` at the end as the *else*, otherwise IFS returns `#N/A` when nothing matches.

## AND, OR, NOT

```excel
AND(logical1, [logical2], …)   → TRUE if ALL are TRUE
OR(logical1, [logical2], …)    → TRUE if ANY is TRUE
NOT(logical)                   → reverses TRUE/FALSE
```

| Formula | Meaning |
|---|---|
| `=AND(M2>=80,K2>=0.9)` | average ≥ 80 **and** attendance ≥ 90 % |
| `=OR(N2="Cancelled",N2="Returned")` | cancelled **or** returned |
| `=NOT(N2="Delivered")` | not delivered (same as `N2<>"Delivered"`) |
| `=AND(G2="West",OR(F2="Electronics",F2="Furniture"))` | West **and** (Electronics **or** Furniture) |

They are almost always used **inside IF**:

```excel
=IF(AND(M2>=80,K2>=0.9),"Eligible","Not eligible")
=IF(OR(N2="Cancelled",N2="Returned"),"Review","")
```

### Truth table

| A | B | AND(A,B) | OR(A,B) | NOT(A) |
|---|---|---|---|---|
| TRUE | TRUE | TRUE | TRUE | FALSE |
| TRUE | FALSE | FALSE | TRUE | FALSE |
| FALSE | TRUE | FALSE | TRUE | TRUE |
| FALSE | FALSE | FALSE | FALSE | TRUE |

## SWITCH (Excel 2019 / 365)

Compares **one** value against a list of exact matches:

```excel
SWITCH(expression, value1, result1, [value2, result2], …, [default])
=SWITCH(G2,"North","N","South","S","East","E","West","W","?")
```

Use IFS for ranges (`>=`), SWITCH for exact values.

## Shortcuts with MIN/MAX

"Every subject ≥ 50" is the same as "the lowest subject ≥ 50":

```excel
=IF(MIN(F2:J2)>=50,"Promoted","Repeat")
```

## Common mistakes

| Mistake | Fix |
|---|---|
| Text without quotes: `=IF(F2>=50,Pass,Fail)` → #NAME? | `"Pass"` |
| Numbers in quotes: `=IF(L2>"1000",…)` compares text | `L2>1000` |
| `=IF(G2="North" OR "South",…)` | `=IF(OR(G2="North",G2="South"),…)` |
| `=IF(10<F2<50,…)` (maths notation) | `=IF(AND(F2>10,F2<50),…)` |
| Dates typed as text: `B2>"30/06/2025"` | `B2>DATE(2025,6,30)` |
| Wrong order in nested IF | Highest threshold first with `>=` |

## Real-world uses

Pass/fail, grade bands, bonus eligibility, overdue flags, free-shipping thresholds, commission tiers, data-quality flags (`=IF(N2="","Missing email","")`).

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

[Next: IFERROR & IFNA ➡](02_iferror_ifna.md)
