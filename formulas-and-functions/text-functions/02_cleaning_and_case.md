# Cleaning Text and Changing Case — TRIM, CLEAN, UPPER, LOWER, PROPER, SUBSTITUTE, REPLACE

[⬅ Previous: Extracting text](01_extracting_text.md) · [Level 4 overview](README.md) · [Next: Joining & splitting ➡](03_joining_and_splitting.md)

## TRIM and CLEAN

```excel
TRIM(text)     removes leading/trailing spaces and reduces inner multiple spaces to one
CLEAN(text)    removes non-printing characters (line breaks, control codes)
```

| Raw (MessyContacts) | `=TRIM(A2)` |
|---|---|
| `AVA  JACKSON ` | `AVA JACKSON` |
| `  sofia lopez` | `sofia lopez` |

> Data copied from websites often contains **non-breaking spaces** (character 160) that TRIM does not remove. Use `=TRIM(SUBSTITUTE(A2,CHAR(160)," "))`.

## UPPER, LOWER, PROPER

```excel
=UPPER("chicago")      CHICAGO
=LOWER("AVA.JACKSON@MAIL.COM")   ava.jackson@mail.com
=PROPER("ava jackson") Ava Jackson
```

Combine with TRIM: `=PROPER(TRIM(A2))`. PROPER capitalises after any non-letter, so `o'brien` → `O'Brien` (good) but `mcdonald` → `Mcdonald` (check exceptions).

## SUBSTITUTE — replace by content

```excel
SUBSTITUTE(text, old_text, new_text, [instance_num])
```

| Formula | Result |
|---|---|
| `=SUBSTITUTE("978.725.1719",".","")` | `9787251719` |
| `=SUBSTITUTE("Bank Transfer","Bank","Wire")` | `Wire Transfer` |
| `=SUBSTITUTE("a-b-c","-","/",2)` | `a-b/c` (only the 2nd) |

**Nest** SUBSTITUTE to remove several characters — the standard way to normalise phone numbers:

```excel
=RIGHT(SUBSTITUTE(SUBSTITUTE(SUBSTITUTE(SUBSTITUTE(SUBSTITUTE(C2,"(",""),")","")," ",""),"-",""),".",""),10)
```

Read it from the inside out: remove `(` → remove `)` → remove spaces → remove `-` → remove `.` → keep the last 10 digits (drops a `+1` country code).

**Counting occurrences** — a neat trick:

```excel
=LEN(A2)-LEN(SUBSTITUTE(A2," ",""))        number of spaces
=LEN(TRIM(B2))-LEN(SUBSTITUTE(TRIM(B2)," ",""))+1   number of words
```

## REPLACE — replace by position

```excel
REPLACE(old_text, start_num, num_chars, new_text)
```

```excel
=REPLACE("(558) 284-1982",7,3,"***")      (558) ***-1982     mask digits
=REPLACE("P001",1,1,"PRD-")               PRD-001
```

| Use SUBSTITUTE when… | Use REPLACE when… |
|---|---|
| you know **what** text to change | you know **where** it is |

## A complete cleaning recipe for MessyContacts

| Column | Formula |
|---|---|
| Name | `=PROPER(TRIM(A2))` |
| Email | `=LOWER(TRIM(B2))` |
| Phone | nested SUBSTITUTE + RIGHT (above) |
| City | `=PROPER(TRIM(D2))` |
| Plan | `=IF(TRIM(F2)="","Unknown",PROPER(TRIM(F2)))` |

Then **Copy → Paste Values**, delete the raw columns and **Remove Duplicates**. The same steps in Power Query are repeatable with one click ([Level 10](../../advanced-excel/04_power_query.md)).

## Common mistakes

- Cleaning in place by retyping — use helper columns, then paste values.
- Forgetting that the results are formulas: deleting the raw column breaks them. Paste Values first.
- PROPER on codes (`p001` → `P001` fine, but `usa` → `Usa`).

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

[Next: Joining & splitting ➡](03_joining_and_splitting.md)
