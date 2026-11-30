# Extracting Text — LEFT, RIGHT, MID, LEN, FIND and SEARCH

[⬅ Level 4 overview](README.md) · [Next: Cleaning & case ➡](02_cleaning_and_case.md)

## LEFT, RIGHT, MID

```excel
LEFT(text, [num_chars])          first characters (default 1)
RIGHT(text, [num_chars])         last characters (default 1)
MID(text, start_num, num_chars)  characters from the middle
```

| Data | Goal | Formula | Result |
|---|---|---|---|
| `SO-10001` (Sales!A2) | number part | `=RIGHT(A2,5)` | `10001` |
| `SO-10001` | prefix | `=LEFT(A2,2)` | `SO` |
| `Chicago` | 3-letter code | `=UPPER(LEFT(E2,3))` | `CHI` |
| `(558) 284-1982` (Customers!D2) | area code | `=MID(D2,2,3)` | `558` |

These work when the pieces are always the **same length and position**. When they are not (names!), combine them with FIND or SEARCH.

## LEN

```excel
LEN(text)
```

Counts characters, including spaces. Uses: check code lengths (`=LEN(A2)=8`), detect hidden spaces (`=LEN(A2)<>LEN(TRIM(A2))`), and calculate "everything after position x" (`LEN(text)-x`).

## FIND and SEARCH — where is it?

```excel
FIND(find_text, within_text, [start_num])
SEARCH(find_text, within_text, [start_num])
```

Both return the **position** of the first occurrence, or `#VALUE!` if not found.

| | FIND | SEARCH |
|---|---|---|
| Case-sensitive | ✅ yes | ❌ no |
| Wildcards `*` `?` | ❌ no | ✅ yes |
| `="pro"` in `"ProBook 14 Laptop"` | #VALUE! | 1 |

## Dynamic extraction with FIND

### First name (everything before the space)

```excel
=LEFT(B2, FIND(" ",B2)-1)
```

For `Sofia Lopez`: FIND returns 6 → LEFT takes 6−1 = 5 characters → `Sofia`.

### Last name (everything after the space)

```excel
=MID(B2, FIND(" ",B2)+1, 100)                 start one after the space, take "plenty"
=RIGHT(B2, LEN(B2)-FIND(" ",B2))              length minus position of the space
```

### Email domain

```excel
=MID(N2, FIND("@",N2)+1, 100)                 kpatel@company.com → company.com
=IFERROR(MID(N2,FIND("@",N2)+1,100),"")       blank email → blank instead of #VALUE!
```

### Text between two characters

Area code between `(` and `)`:

```excel
=MID(D2, FIND("(",D2)+1, FIND(")",D2)-FIND("(",D2)-1)
```

### The second occurrence

`FIND(" ", A2, FIND(" ", A2)+1)` finds the second space (start searching just after the first).

## Testing whether text contains something

```excel
=ISNUMBER(SEARCH("chair",B2))        TRUE if the product name contains "chair" (any case)
=IF(ISNUMBER(SEARCH("desk",B2)),"Desk","Other")
```

COUNTIF with wildcards counts them directly: `=COUNTIF(Products!B2:B40,"*chair*")`.

## Microsoft 365 shortcuts

```excel
=TEXTBEFORE(B2," ")      first name
=TEXTAFTER(B2," ")       last name
=TEXTAFTER(N2,"@")       domain
```

## Common mistakes

- Forgetting `-1` / `+1` around FIND → the space is included in the result.
- FIND on text with different case → #VALUE!; use SEARCH.
- Results look like numbers but are **text** (`"10001"`): wrap in [VALUE](04_text_value_conversion.md) or `--` if you need to calculate.
- Names with middle names or double spaces — clean with TRIM first, and check exceptions.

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

[Next: Cleaning & case ➡](02_cleaning_and_case.md)
