# Excel Automation — Introduction to Macros and VBA

[⬅ Previous: Advanced dashboard design](07_advanced_dashboard_design.md) · [Level 10 overview](README.md) · [Next: Projects ➡](../projects/README.md)

## What are macros?

A **macro** is a recorded or written set of instructions that Excel can replay. Macros are written in **VBA** (Visual Basic for Applications). They automate repetitive tasks: formatting reports, generating sheets, looping through rows, exporting PDFs.

Availability: Excel desktop for Windows and Mac. **Not** in Excel for the web — there, use **Office Scripts** (Automate tab, TypeScript) or Power Automate.

## Setup

1. **Show the Developer tab**: File → Options → Customize Ribbon → tick **Developer**.
2. **Macro security**: Developer → Macro Security → *Disable VBA macros with notification* (recommended). Only enable macros in files you trust — macros can run any code.
3. Save macro workbooks as **`.xlsm`** (or `.xlsb`). In `.xlsx` the code is removed.

## The macro recorder

1. Developer → **Record Macro** → name `FormatHeader` (no spaces), optional shortcut, store in *This Workbook*.
2. Perform the actions (bold row 1, fill colour, freeze panes…).
3. Developer → **Stop Recording**.
4. Run: Developer → **Macros** (`Alt+F8`) → select → Run. Or assign to a button: Insert → Shapes → right-click → *Assign Macro*.

**Use Relative References** (Developer tab) records movements relative to the active cell instead of fixed addresses.

## The VBA editor

`Alt+F11` opens the editor:

```text
Project Explorer (workbooks, sheets, Modules) │ Code window
Properties window                             │
Immediate window (Ctrl+G): ? Range("A1").Value │
```

Recorded code lives in **Modules** (Module1…). Insert → Module adds a new one. To import the sample file from this repository: right-click the project → **Import File…** → [`vba/Module1.bas`](vba/Module1.bas).

## VBA building blocks

```vba
Sub HelloExcel()                          ' a procedure (macro)
    Dim total As Double                   ' declare a variable
    total = Application.WorksheetFunction.Sum(Range("Sales!L2:L1001"))
    MsgBox "Total revenue: " & Format(total, "$#,##0.00")
End Sub
```

### The object model (most used objects)

| Object | Example |
|---|---|
| `Workbook` | `ThisWorkbook`, `Workbooks("data.xlsx")` |
| `Worksheet` | `Worksheets("Sales")`, `ActiveSheet` |
| `Range` | `Range("A1")`, `Range("A2:N1001")`, `Cells(r, c)` |
| Properties | `.Value`, `.Formula`, `.Font.Bold`, `.Interior.Color`, `.NumberFormat` |
| Methods | `.Copy`, `.ClearContents`, `.Sort`, `.AutoFilter`, `.Delete` |

### Last row (used in almost every macro)

```vba
lastRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row
```

### Decisions and loops

```vba
For r = 2 To lastRow
    If ws.Cells(r, "C").Value + ws.Cells(r, "D").Value - ws.Cells(r, "E").Value <= ws.Cells(r, "F").Value Then
        ws.Rows(r).Interior.Color = RGB(255, 204, 153)   ' orange
    End If
Next r
```

Other structures: `For Each cell In rng … Next`, `Do While … Loop`, `Select Case`, `With … End With`.

## Sample macros in this repository

[`vba/Module1.bas`](vba/Module1.bas) contains:

| Macro | Does |
|---|---|
| `FormatHeader` | formats and freezes the header row of the active sheet |
| `HighlightLowStock` | loops through Inventory and colours products at/below reorder level |
| `BuildRegionReport` | creates a *Report* sheet with SUMIF formulas, formatting and a column chart |
| `ExportActiveSheetToPDF` | saves the active sheet as a PDF next to the workbook |
| `Grade(score)` | a user-defined worksheet function |

## User-defined functions

<a id="user-defined-functions"></a>

A `Function` in a standard module can be used in cells like a built-in function:

```vba
Public Function Grade(score As Double) As String
    Select Case score
        Case Is >= 90: Grade = "A+"
        Case Is >= 80: Grade = "A"
        Case Is >= 70: Grade = "B"
        Case Is >= 60: Grade = "C"
        Case Is >= 50: Grade = "D"
        Case Else: Grade = "F"
    End Select
End Function
```

In a cell: `=Grade(AVERAGE(F2:J2))`. In Microsoft 365 a [named LAMBDA](02_let_and_lambda.md) is often a macro-free alternative.

## Events

Code in a sheet or ThisWorkbook module can run automatically:

```vba
Private Sub Worksheet_Change(ByVal Target As Range)
    If Not Intersect(Target, Me.Range("B2")) Is Nothing Then
        Me.PivotTables(1).PivotCache.Refresh
    End If
End Sub
```

Other events: `Workbook_Open`, `Worksheet_SelectionChange`, `Workbook_BeforeSave`.

## Debugging

- `F8` steps through code line by line; `F9` sets a breakpoint; hover a variable to see its value.
- `Debug.Print x` writes to the Immediate window.
- `On Error GoTo Handler` for error handling; `Application.ScreenUpdating = False` for speed (turn it back on!).

## Good practice

- `Option Explicit` at the top of every module (forces variable declarations).
- Avoid `.Select` / `Selection` — work with objects directly.
- Comment your code (`'`), use meaningful names.
- Keep a copy before running macros that delete data — **macros cannot be undone with Ctrl+Z**.

## Practice

<!-- EXERCISES:a7 -->
Exercises for this topic — [Automation with Macros & VBA](../exercises/advanced/07_vba_macros.md) (5 exercises):

- [EX242 · Record your first macro](../exercises/advanced/07_vba_macros.md#ex242) ⭐ — [solution](../solutions/advanced/EX242_record_your_first_macro.md)
- [EX243 · Edit recorded code with relative references](../exercises/advanced/07_vba_macros.md#ex243) ⭐⭐ — [solution](../solutions/advanced/EX243_edit_recorded_code_with_relative_references.md)
- [EX244 · Loop: highlight low stock](../exercises/advanced/07_vba_macros.md#ex244) ⭐⭐⭐ — [solution](../solutions/advanced/EX244_loop_highlight_low_stock.md)
- [EX245 · Automate a monthly report](../exercises/advanced/07_vba_macros.md#ex245) ⭐⭐⭐ — [solution](../solutions/advanced/EX245_automate_a_monthly_report.md)
- [EX246 · User-defined function](../exercises/advanced/07_vba_macros.md#ex246) ⭐⭐ — [solution](../solutions/advanced/EX246_user_defined_function.md)
<!-- /EXERCISES -->

🎉 **Level 10 complete!** Put everything together in the [projects](../projects/README.md).
