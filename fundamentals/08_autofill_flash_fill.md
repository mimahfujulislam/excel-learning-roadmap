# 8. AutoFill and Flash Fill

[⬅ Previous: Copy & Paste](07_selecting_copy_paste.md) · [Level 1 overview](README.md) · [Next: Formatting Cells ➡](09_formatting_cells.md)

## AutoFill

The **fill handle** is the small square at the bottom-right corner of the selected cell. Dragging it continues a pattern; double-clicking it fills down as far as the neighbouring column has data.

| Start with | Drag result |
|---|---|
| `1` | 1, 1, 1 … (hold `Ctrl` while dragging to get 1, 2, 3…) |
| `1`, `2` (select both) | 1, 2, 3, 4 … |
| `0`, `5` | 0, 5, 10, 15 … (the step is the difference) |
| `Jan` | Feb, Mar, Apr … |
| `Monday` / `Mon` | Tuesday … / Tue … |
| `Q1` | Q2, Q3, Q4, Q1 … |
| `Product 1` | Product 2, Product 3 … |
| `31-Jan-2026` | Fills days; use **Auto Fill Options → Fill Months** for 28-Feb, 31-Mar … |
| `08:00`, `08:30` | 09:00, 09:30 … |
| A formula `=I2*J2` | `=I3*J3`, `=I4*J4` … |

After filling, the **Auto Fill Options** button lets you switch between *Copy Cells*, *Fill Series*, *Fill Formatting Only*, *Fill Without Formatting*, *Fill Days/Weekdays/Months/Years*.

### Fill Series dialog — precise control

Home → Editing → **Fill → Series…**: choose Rows/Columns, Linear/Growth/Date, Step value and Stop value. Example: type `1` in A1 → Fill → Series → Columns, Step 1, Stop 100 → OK.

### Custom lists

File → Options → Advanced → **Edit Custom Lists** lets you add your own sequence (e.g. North, South, East, West). Type the first item and drag — Excel fills the rest. Custom lists also work in **custom sorting**.

## Flash Fill (Excel 2013+)

Flash Fill looks at **examples you type** and fills the rest of the column with the same pattern. No formula needed.

### Step-by-step: extract first names

1. Next to the `CustomerName` column, type the first name of the first customer.
2. Start typing the second one — Excel shows a grey preview. Press **Enter** to accept, or
3. Press `Ctrl+E` (Data → **Flash Fill**).

Things Flash Fill can do: split names, combine first + last, change case, extract numbers from codes, reformat phone numbers, build emails (`first.last@company.com`).

### Flash Fill vs formulas

| | Flash Fill | Formula |
|---|---|---|
| Speed to set up | Very fast | Needs function knowledge |
| Updates when source changes | ❌ No (static values) | ✅ Yes |
| Handles exceptions | Guesses; check results! | Exactly as written |
| Repeatable on new data | Must redo | Automatic |

Use Flash Fill for one-off clean-ups; use formulas ([Level 4 text functions](../formulas-and-functions/text-functions/README.md)) or Power Query for repeated work.

## Common mistakes

- **Flash Fill guesses wrong** on irregular data (e.g. middle names). Give a second example that shows the exception, then press `Ctrl+E` again.
- **Flash Fill doesn't trigger:** it must be in a column directly next to the source data, and Flash Fill must be enabled (File → Options → Advanced → *Automatically Flash Fill*).
- **Double-click on the fill handle stops early:** it stops at the first blank cell of the neighbouring column.

## Practice

<!-- EXERCISES:b3 -->
Exercises for this topic — [AutoFill & Flash Fill](../exercises/beginner/03_autofill_flashfill.md) (4 exercises):

- [EX013 · AutoFill number and date series](../exercises/beginner/03_autofill_flashfill.md#ex013) ⭐ — [solution](../solutions/beginner/EX013_autofill_number_and_date_series.md)
- [EX014 · AutoFill custom steps (every 5)](../exercises/beginner/03_autofill_flashfill.md#ex014) ⭐ — [solution](../solutions/beginner/EX014_autofill_custom_steps_every_5.md)
- [EX015 · Flash Fill – first names](../exercises/beginner/03_autofill_flashfill.md#ex015) ⭐ — [solution](../solutions/beginner/EX015_flash_fill_first_names.md)
- [EX016 · Flash Fill – build email-style usernames](../exercises/beginner/03_autofill_flashfill.md#ex016) ⭐⭐ — [solution](../solutions/beginner/EX016_flash_fill_build_email_style_usernames.md)
<!-- /EXERCISES -->

[Next: Formatting Cells ➡](09_formatting_cells.md)
