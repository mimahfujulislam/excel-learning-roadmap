# EX010 · Paste Special – Values only — Solution

[⬅ Problem statement](../../exercises/beginner/02_data_entry_selection.md#ex010) · [Solutions index](README.md) · [📘 Topic guide](../../fundamentals/06_data_entry_editing.md)

**Concept:** Paste Special · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=Sales!I2*Sales!J2
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## Step-by-step

1. Type `=I2*J2` in **P2**, press Enter, then double-click the fill handle to copy it down.
2. Select P2:P1001 → `Ctrl+C`.
3. Click **Q2** → **Home → Paste ▾ → Paste Values** (or `Ctrl+Alt+V` → *Values* → OK).
4. Delete column P. Column Q still shows the numbers because Paste Values stores results, not formulas.

## How it works & expected result

- Values in the first three rows (gross amount before discount) are shown below.

| | Verified result |
|---|---|
| Row 2 | `402.61` |
| Row 3 | `84.58` |
| Row 4 | `929.75` |

## Check it yourself

Open [`beginner_solutions_workbook.xlsx`](beginner_solutions_workbook.xlsx) → sheet **Answers** → row **11** (EX010).
