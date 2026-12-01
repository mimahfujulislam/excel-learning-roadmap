# EX230 · Rank students — Solution

[⬅ Problem statement](../../exercises/advanced/05_dynamic_arrays_advanced_formulas.md#ex230) · [Solutions index](README.md) · [📘 Topic guide](../../advanced-excel/01_dynamic_arrays.md)

**Concept:** RANK.EQ · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=RANK.EQ(L2,$L$2:$L$121,0)
```

## How it works & expected result

- `RANK.EQ(number, ref, 0)` — 0 = descending. Ties share the same rank.

**Rank of row 2 (verified with a counting formula):**

| | Verified result |
|---|---|
| Result | `30` |

## Check it yourself

Open [`advanced_solutions_workbook.xlsx`](advanced_solutions_workbook.xlsx) → sheet **Answers** → row **51** (EX230).
The checking formula used there:

```excel
=SUMPRODUCT(--((Students!F2:F121+Students!G2:G121+Students!H2:H121+Students!I2:I121+Students!J2:J121)>SUM(Students!F2:J2)))+1
```
