# Formulas and Functions (Levels 2–6)

[⬅ Main README](../README.md) · [⬅ Level 1 Fundamentals](../fundamentals/README.md)

Formulas are what turn Excel from a table into a calculator. This section takes you from your first `=A1+B1` to multi-criteria lookups.

| Level | Folder | Topics | Exercises |
|---|---|---|---|
| 2 | [basic-functions](basic-functions/README.md) | Formulas, operators, references, SUM, AVERAGE, MIN/MAX, COUNT family, PRODUCT, ROUND family, INT, MOD, SUBTOTAL, errors | [basic](../exercises/basic/README.md) |
| 3 | [logical-functions](logical-functions/README.md) | IF, nested IF, IFS, AND, OR, NOT, IFERROR, IFNA, SUMIF(S), COUNTIF(S), AVERAGEIF(S), conditional formatting, data validation | [intermediate 01–03](../exercises/intermediate/README.md) |
| 4 | [text-functions](text-functions/README.md) | LEFT, RIGHT, MID, LEN, TRIM, case functions, CONCAT, TEXTJOIN, FIND, SEARCH, SUBSTITUTE, REPLACE, TEXT, VALUE, TEXTSPLIT | [intermediate 04](../exercises/intermediate/04_text_functions.md) |
| 5 | [date-functions](date-functions/README.md) | TODAY, NOW, DATE, DAY/MONTH/YEAR, DATEDIF, EDATE, EOMONTH, WORKDAY, NETWORKDAYS, WEEKDAY, WEEKNUM, YEARFRAC | [intermediate 05](../exercises/intermediate/05_date_functions.md) |
| 6 | [lookup-functions](lookup-functions/README.md) | VLOOKUP, HLOOKUP, XLOOKUP, INDEX, MATCH, XMATCH, CHOOSE, OFFSET, INDIRECT, multi-criteria and approximate lookups | [intermediate 06](../exercises/intermediate/06_lookup_functions.md) |
| 10 | [advanced-functions](advanced-functions/README.md) | SUMPRODUCT, RANK, AGGREGATE, classic array formulas (bridge to [dynamic arrays](../advanced-excel/01_dynamic_arrays.md)) | [advanced 05](../exercises/advanced/05_dynamic_arrays_advanced_formulas.md) |

## How to read function syntax in this course

```excel
VLOOKUP(lookup_value, table_array, col_index_num, [range_lookup])
```

- Words between the brackets are **arguments** (the inputs), separated by commas.
- Arguments in **[square brackets] are optional**.
- Some regional settings (e.g. many European countries) use **semicolons** instead of commas: `=IF(A1>5;"Yes";"No")`. If Excel rejects a formula from this course, replace `,` with `;`.

## Function compatibility quick reference

| Function(s) | Excel 2016 | Excel 2019 | Excel 2021 | Microsoft 365 / Web |
|---|:---:|:---:|:---:|:---:|
| SUM, IF, VLOOKUP, INDEX/MATCH, SUMIFS, COUNTIFS, IFERROR, TEXT, DATEDIF | ✅ | ✅ | ✅ | ✅ |
| IFS, SWITCH, MAXIFS, MINIFS, CONCAT, TEXTJOIN | ❌ | ✅ | ✅ | ✅ |
| XLOOKUP, XMATCH, FILTER, SORT, SORTBY, UNIQUE, SEQUENCE, LET | ❌ | ❌ | ✅ | ✅ |
| LAMBDA, TEXTSPLIT, TEXTBEFORE/AFTER, VSTACK, TAKE, DROP, CHOOSECOLS | ❌ | ❌ | ❌ (2024 ✅) | ✅ |

Every exercise that needs a newer function says so and gives an older-version alternative.
