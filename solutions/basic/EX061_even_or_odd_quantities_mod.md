# EX061 · Even or odd quantities (MOD) — Solution

[⬅ Problem statement](../../exercises/basic/03_rounding_math.md#ex061) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/basic-functions/03_rounding_and_math.md)

**Concept:** MOD · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=MOD(I2,2)  → 0 = even, 1 = odd
```

## How it works & expected result

- Every even number divided by 2 leaves remainder 0.
- To count them in one cell: `=SUMPRODUCT(--(MOD(I2:I1001,2)=0))` (SUMPRODUCT is explained in Level 10).

**Number of even-quantity orders:**

| | Verified result |
|---|---|
| Result | `483` |

## Check it yourself

Open [`basic_solutions_workbook.xlsx`](basic_solutions_workbook.xlsx) → sheet **Answers** → row **30** (EX061).
The checking formula used there:

```excel
=SUMPRODUCT(--(MOD(Sales!I2:I1001,2)=0))
```
