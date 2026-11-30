# Level 6 — Lookup and Reference Functions

[⬅ Formulas overview](../README.md) · [⬅ Level 5](../date-functions/README.md) · [Next level: Data management ➡](../../data-analysis/README.md)

Business data lives in **several related tables**. The `Sales` sheet knows a `ProductID` (P035) but not the product's name or cost — those live in `Products`. Lookup functions fetch information from one table into another using a shared **key**.

```text
Sales                               Products
OrderID   ProductID   Quantity      ProductID  ProductName           UnitCost
SO-10001  P035   ───────────────►   P035       Highlighters 6-Pack   …
```

## Lessons

| # | Lesson | Functions |
|---|---|---|
| 1 | [VLOOKUP and HLOOKUP](01_vlookup_hlookup.md) | Classic vertical/horizontal lookups |
| 2 | [XLOOKUP](02_xlookup.md) | The modern all-in-one lookup (365/2021+) |
| 3 | [INDEX, MATCH and XMATCH](03_index_match_xmatch.md) | Flexible lookups that work in every version, two-way lookups |
| 4 | [CHOOSE, OFFSET and INDIRECT](04_choose_offset_indirect.md) | Reference functions for dynamic ranges and selections |
| 5 | [Multiple criteria and approximate matching](05_multi_criteria_and_approximate.md) | Lookups on two keys, bands/tiers, exact vs approximate |

## Which lookup should I use?

| Situation | Recommended |
|---|---|
| Microsoft 365 / Excel 2021+ | **XLOOKUP** |
| Must work in Excel 2016/2019 | **INDEX + MATCH** |
| Quick lookup, key in the first column, file shared with old versions | VLOOKUP (with `FALSE`!) |
| Table with headers across the top | HLOOKUP or INDEX/MATCH/MATCH |
| Bands/tiers (grades, tax, commission) | Approximate match on a sorted table |
| Latest/largest value for a key | MAXIFS, or XLOOKUP with search_mode −1 |

## Exercises

[Lookup exercises](../../exercises/intermediate/06_lookup_functions.md) — Sales ↔ Products ↔ Customers, Targets, Budget, GradeScale, TaxBrackets, Commission.
