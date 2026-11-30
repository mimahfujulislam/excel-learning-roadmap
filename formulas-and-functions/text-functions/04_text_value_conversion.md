# Converting Between Text and Numbers — TEXT, VALUE, NUMBERVALUE

[⬅ Previous: Joining & splitting](03_joining_and_splitting.md) · [Level 4 overview](README.md) · [Next level: Date functions ➡](../date-functions/README.md)

## TEXT — number to formatted text

```excel
TEXT(value, format_text)
```

TEXT uses the same codes as [custom number formats](../../fundamentals/09_formatting_cells.md#custom-number-formats).

| Formula (Sales row 2) | Result |
|---|---|
| `=TEXT(B2,"dd-mmm-yyyy")` | 01-Jan-2025 |
| `=TEXT(B2,"dddd")` | Wednesday |
| `=TEXT(B2,"mmmm yyyy")` | January 2025 |
| `=TEXT(L2,"$#,##0.00")` | $402.61 |
| `=TEXT(K2,"0%")` | 0% |
| `=TEXT(23500,"#,##0.0,""K""")` | 23.5K |
| `=TEXT(7,"000")` | 007 |

### Building readable sentences

```excel
="Order "&A2&" on "&TEXT(B2,"dd-mmm-yyyy")&" worth "&TEXT(L2,"$#,##0.00")
→ Order SO-10001 on 01-Jan-2025 worth $402.61
```

> ⚠️ The result of TEXT is **text** — you can't sum it. Keep calculations on the original numbers; use TEXT only for labels and display.

## VALUE — text that looks like a number → real number

```excel
VALUE(text)
```

Text functions always return text, even `"10001"`. Convert before calculating or comparing with numbers:

```excel
=VALUE(RIGHT(A2,5))+1        10002
=--RIGHT(A2,5)               the "double unary" shortcut — same result
=RIGHT(A2,5)*1               also works
```

## NUMBERVALUE — locale-independent conversion

```excel
NUMBERVALUE(text, [decimal_separator], [group_separator])
=NUMBERVALUE("1.234,56", ",", ".")     1234.56   (European format)
```

## Fixing "numbers stored as text" in bulk

1. Select the column → click the green ⚠ → **Convert to Number**, or
2. Data → **Text to Columns** → Finish (re-parses the column), or
3. Type `1` in a cell, copy it, select the column → Paste Special → **Multiply**.

## Text dates → real dates

`=DATEVALUE("2025-09-30")` or `=--"2025-09-30"` converts text that Excel recognises as a date. Formats that depend on regional settings (`01/24/2024` vs `24/01/2024`) are risky — Power Query's *Change Type → Using Locale* is the reliable fix ([Level 10](../../advanced-excel/04_power_query.md)).

## Common mistakes

- `=TEXT(B2,"dd/mm/yyyy")` in a lookup key while the other table has real dates → no match.
- Using TEXT format codes from another language: in a German Excel `yyyy` is `JJJJ`.
- VALUE on text with spaces or currency symbols that your locale doesn't recognise → `#VALUE!`. TRIM/SUBSTITUTE first.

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

🎉 **Level 4 complete!** Continue with [Level 5 – Date and time functions](../date-functions/README.md).
