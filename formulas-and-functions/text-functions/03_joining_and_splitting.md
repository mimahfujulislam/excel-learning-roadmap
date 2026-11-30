# Joining and Splitting Text — &, CONCATENATE, CONCAT, TEXTJOIN, TEXTSPLIT, Flash Fill

[⬅ Previous: Cleaning & case](02_cleaning_and_case.md) · [Level 4 overview](README.md) · [Next: TEXT & VALUE ➡](04_text_value_conversion.md)

## Joining text

### The `&` operator (all versions)

```excel
=B2&" "&C2                     Kevin Patel
=C2&", "&B2                    Patel, Kevin
="Q"&ROUNDUP(MONTH(B2)/3,0)    Q1
```

### CONCATENATE (legacy) and CONCAT (2019+)

```excel
CONCATENATE(text1, [text2], …)       accepts single cells only
CONCAT(text1, [text2], …)            also accepts ranges: =CONCAT(B2:D2)
```

CONCATENATE still works for compatibility, but CONCAT replaces it.

### TEXTJOIN (2019+) — with a delimiter

```excel
TEXTJOIN(delimiter, ignore_empty, text1, [text2], …)
```

```excel
=TEXTJOIN(" | ",TRUE,E2:G2)                              Chicago | North | Consumer
=TEXTJOIN(", ",TRUE,IF(Products!C2:C40="Furniture",Products!B2:B40,""))
```

The second formula lists every furniture product in one cell. IF returns names for furniture rows and `""` for others; `ignore_empty = TRUE` skips the empty ones. In Excel 2019 confirm it with **Ctrl+Shift+Enter** (array formula); in 365 just press Enter.

### Joining numbers and dates

`="Total: "&SUM(L2:L1001)` shows `Total: 908507.15` without formatting, and a date shows its serial number. Use [TEXT](04_text_value_conversion.md): `="Total: "&TEXT(SUM(L2:L1001),"$#,##0")`.

## Splitting text

### Formula approach (all versions)

```excel
=LEFT(B2,FIND(" ",B2)-1)          first name
=MID(B2,FIND(" ",B2)+1,100)       last name
```

### TEXTSPLIT (Microsoft 365)

```excel
TEXTSPLIT(text, col_delimiter, [row_delimiter], [ignore_empty], [match_mode], [pad_with])
=TEXTSPLIT(B2," ")            → Sofia │ Lopez  (spills into two cells)
=TEXTSPLIT("a,b;c,d",",",";") → 2×2 array
```

Related 365 functions: `TEXTBEFORE(text, delimiter)`, `TEXTAFTER(text, delimiter)`.

### Text to Columns (all versions, no formulas)

Data → **Text to Columns** → Delimited (space, comma, tab, other) or Fixed width → choose destination → Finish. It overwrites the columns to the right, so insert empty columns first. Covered in [Data cleaning](../../data-analysis/04_data_cleaning.md).

### Flash Fill (`Ctrl+E`)

Type one or two examples of the desired result next to the data and press `Ctrl+E`. Great for one-off jobs; it does not update when the source changes. See [AutoFill and Flash Fill](../../fundamentals/08_autofill_flash_fill.md).

## Choosing a method

| Need | Best tool |
|---|---|
| One-off split/merge | Flash Fill or Text to Columns |
| Must update automatically | Formulas (TEXTSPLIT in 365) |
| Repeated import every month | Power Query (Split Column, Merge Columns) |

## Common mistakes

- Forgetting the space: `=B2&C2` → `KevinPatel`.
- TEXTJOIN/CONCAT in Excel 2016 → `#NAME?`. Use `&`.
- `#SPILL!` from TEXTSPLIT: cells to the right aren't empty.

## Practice

<!-- EXERCISES:i4 -->
Exercises for this topic — [Text Functions](../../exercises/intermediate/04_text_functions.md) (22 exercises):

- [EX118 · Numeric part of the OrderID](../../exercises/intermediate/04_text_functions.md#ex118) ⭐ — [solution](../../solutions/intermediate/EX118_numeric_part_of_the_orderid.md)
- [EX119 · City code](../../exercises/intermediate/04_text_functions.md#ex119) ⭐ — [solution](../../solutions/intermediate/EX119_city_code.md)
- [EX120 · Area code from phone](../../exercises/intermediate/04_text_functions.md#ex120) ⭐ — [solution](../../solutions/intermediate/EX120_area_code_from_phone.md)
- [EX121 · Length of product names](../../exercises/intermediate/04_text_functions.md#ex121) ⭐⭐ — [solution](../../solutions/intermediate/EX121_length_of_product_names.md)
- [EX122 · Last name from full name](../../exercises/intermediate/04_text_functions.md#ex122) ⭐⭐ — [solution](../../solutions/intermediate/EX122_last_name_from_full_name.md)
- [EX123 · Email domain](../../exercises/intermediate/04_text_functions.md#ex123) ⭐⭐ — [solution](../../solutions/intermediate/EX123_email_domain.md)
- [EX124 · Remove extra spaces](../../exercises/intermediate/04_text_functions.md#ex124) ⭐ — [solution](../../solutions/intermediate/EX124_remove_extra_spaces.md)
- [EX125 · Proper-case names](../../exercises/intermediate/04_text_functions.md#ex125) ⭐ — [solution](../../solutions/intermediate/EX125_proper_case_names.md)
- [EX126 · Standardise emails](../../exercises/intermediate/04_text_functions.md#ex126) ⭐ — [solution](../../solutions/intermediate/EX126_standardise_emails.md)
- [EX127 · Digits-only phone numbers](../../exercises/intermediate/04_text_functions.md#ex127) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX127_digits_only_phone_numbers.md)
- [EX128 · Mask phone numbers](../../exercises/intermediate/04_text_functions.md#ex128) ⭐⭐ — [solution](../../solutions/intermediate/EX128_mask_phone_numbers.md)
- [EX129 · Full name with & and CONCAT](../../exercises/intermediate/04_text_functions.md#ex129) ⭐ — [solution](../../solutions/intermediate/EX129_full_name_with_and_concat.md)
- [EX130 · Last, First format](../../exercises/intermediate/04_text_functions.md#ex130) ⭐ — [solution](../../solutions/intermediate/EX130_last_first_format.md)
- [EX131 · Join several cells with TEXTJOIN](../../exercises/intermediate/04_text_functions.md#ex131) ⭐⭐ — [solution](../../solutions/intermediate/EX131_join_several_cells_with_textjoin.md)
- [EX132 · List all furniture products in one cell](../../exercises/intermediate/04_text_functions.md#ex132) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX132_list_all_furniture_products_in_one_cell.md)
- [EX133 · FIND vs SEARCH](../../exercises/intermediate/04_text_functions.md#ex133) ⭐⭐ — [solution](../../solutions/intermediate/EX133_find_vs_search.md)
- [EX134 · Is it a chair?](../../exercises/intermediate/04_text_functions.md#ex134) ⭐⭐ — [solution](../../solutions/intermediate/EX134_is_it_a_chair.md)
- [EX135 · Readable order sentence](../../exercises/intermediate/04_text_functions.md#ex135) ⭐⭐ — [solution](../../solutions/intermediate/EX135_readable_order_sentence.md)
- [EX136 · Convert text numbers with VALUE](../../exercises/intermediate/04_text_functions.md#ex136) ⭐ — [solution](../../solutions/intermediate/EX136_convert_text_numbers_with_value.md)
- [EX137 · Count words in a product name](../../exercises/intermediate/04_text_functions.md#ex137) ⭐⭐⭐ — [solution](../../solutions/intermediate/EX137_count_words_in_a_product_name.md)
- [EX138 · Split names with TEXTSPLIT](../../exercises/intermediate/04_text_functions.md#ex138) ⭐⭐ — [solution](../../solutions/intermediate/EX138_split_names_with_textsplit.md)
- [EX139 · Standardise plan names](../../exercises/intermediate/04_text_functions.md#ex139) ⭐⭐ — [solution](../../solutions/intermediate/EX139_standardise_plan_names.md)
<!-- /EXERCISES -->

[Next: TEXT & VALUE ➡](04_text_value_conversion.md)
