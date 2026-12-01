# EX077 · Annual bonus calculation — Solution

[⬅ Problem statement](../../exercises/intermediate/01_logical_functions.md#ex077) · [Solutions index](README.md) · [📘 Topic guide](../../formulas-and-functions/logical-functions/01_if_ifs_and_or_not.md)

**Concept:** IF + AND with calculation · **Difficulty:** ⭐⭐ Medium

## Formula

```excel
=IF(AND(L2="Active",K2>=4),J2*10%,0)
```

Enter it in the first data row (row 2) and copy it down (double-click the fill handle).

## How it works & expected result

- The value_if_true can be a calculation: `J2*10%`.
- Total bonus pool: `=SUMPRODUCT((L2:L151="Active")*(K2:K151>=4)*J2:J151)*10%`.

**Bonuses rows 2–7:**

| | Verified result |
|---|---|
| Value 1 | `0.00` |
| Value 2 | `0.00` |
| Value 3 | `5,990.00` |
| Value 4 | `0.00` |
| Value 5 | `6,590.00` |

## Check it yourself

Open [`intermediate_solutions_workbook.xlsx`](intermediate_solutions_workbook.xlsx) → sheet **Answers** → row **9** (EX077).
The checking formula used there:

```excel
=IF(AND(Employees!L2="Active",Employees!K2>=4),Employees!J2*10%,0)
```
