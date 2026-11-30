# 7. Selecting Cells, Copy, Cut, Paste and Paste Special

[⬅ Previous: Data Entry](06_data_entry_editing.md) · [Level 1 overview](README.md) · [Next: AutoFill & Flash Fill ➡](08_autofill_flash_fill.md)

## Selecting

| To select… | Mouse | Keyboard |
|---|---|---|
| A range | Drag | `Shift+Arrow` |
| To the end of the data | — | `Ctrl+Shift+Arrow` |
| The whole table (current region) | — | `Ctrl+A` (inside the data) |
| Entire column / row | Click the header letter/number | `Ctrl+Space` / `Shift+Space` |
| Non-adjacent ranges | `Ctrl`+drag | `Shift+F8` then select |
| The whole sheet | Triangle at top-left | `Ctrl+A` twice |
| A typed range | — | Type `G2:G1001` in the Name Box → Enter |
| Only blanks, formulas, constants… | — | `F5` → **Special…** |

## Copy, cut and paste

| Action | Shortcut | Notes |
|---|---|---|
| Copy | `Ctrl+C` | A moving dashed border ("marching ants") appears |
| Cut | `Ctrl+X` | Moves the cells; formulas pointing at them follow the move |
| Paste | `Ctrl+V` | Pastes everything: values, formulas, formats, comments |
| Cancel copy mode | `Esc` | |
| Drag to move | Drag the border of a selection | Hold `Ctrl` to copy instead |

**Copying formulas** adjusts relative references (e.g. `=I2*J2` copied one row down becomes `=I3*J3`). **Cutting** a formula does not change its references.

## Paste Special (`Ctrl+Alt+V`)

Paste Special lets you choose **what** to paste and can even do maths while pasting.

| Option | What it pastes | Typical use |
|---|---|---|
| **Values** | Only the results, no formulas | "Freeze" calculated results, remove links to other files |
| **Formulas** | Formulas without formatting | |
| **Formats** | Only formatting | Like Format Painter |
| **Column widths** | Only widths | Copy a table layout |
| **Transpose** | Rotates rows ↔ columns | Turn a horizontal list into a vertical one |
| **Operation: Add / Subtract / Multiply / Divide** | Combines the copied value with the destination | Raise all prices by 5 %, convert cents to dollars |
| **Skip blanks** | Doesn't overwrite with empty cells | Merging partial updates |
| **Paste Link** | Creates `=Sheet!A1` links | Live references |

### Step-by-step: raise prices by 5 % without formulas

1. Copy the UnitPrice column of `Products` to an empty column.
2. Type `1.05` in any empty cell and copy it.
3. Select the copied prices → `Ctrl+Alt+V` → **Multiply** → OK.
4. Every price is multiplied by 1.05. Delete the `1.05` helper cell.

### Step-by-step: freeze formula results

1. Select cells containing formulas → `Ctrl+C`.
2. Home → Paste ▾ → **Values** (icon with *123*).
3. The formula bar now shows numbers, not formulas.

## The Clipboard pane

Home → Clipboard ↘ opens a pane that stores up to 24 copied items; click any item to paste it.

## Common mistakes

- **Pasting values over the only copy of your formulas.** Keep a backup or paste values into a new column.
- **Paste area is a different size.** Excel shows an error if the destination shape doesn't match a multi-cell copy — select just the top-left cell before pasting.
- **Transposing formulas that use relative references** — results may point to unexpected cells. Paste Values first, then transpose.

## Practice

<!-- EXERCISES:b2 -->
Exercises for this topic — [Data Entry, Editing, Selecting & Paste Special](../exercises/beginner/02_data_entry_selection.md) (6 exercises):

- [EX007 · Enter a small product price list](../exercises/beginner/02_data_entry_selection.md#ex007) ⭐ — [solution](../solutions/beginner/EX007_enter_a_small_product_price_list.md)
- [EX008 · Undo, redo and clear content vs. clear all](../exercises/beginner/02_data_entry_selection.md#ex008) ⭐ — [solution](../solutions/beginner/EX008_undo_redo_and_clear_content_vs_clear_all.md)
- [EX009 · Select non-adjacent columns](../exercises/beginner/02_data_entry_selection.md#ex009) ⭐ — [solution](../solutions/beginner/EX009_select_non_adjacent_columns.md)
- [EX010 · Paste Special – Values only](../exercises/beginner/02_data_entry_selection.md#ex010) ⭐⭐ — [solution](../solutions/beginner/EX010_paste_special_values_only.md)
- [EX011 · Paste Special – Multiply to apply a price increase](../exercises/beginner/02_data_entry_selection.md#ex011) ⭐⭐ — [solution](../solutions/beginner/EX011_paste_special_multiply_to_apply_a_price_incre.md)
- [EX012 · Transpose a table](../exercises/beginner/02_data_entry_selection.md#ex012) ⭐⭐ — [solution](../solutions/beginner/EX012_transpose_a_table.md)
<!-- /EXERCISES -->

[Next: AutoFill & Flash Fill ➡](08_autofill_flash_fill.md)
