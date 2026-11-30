Attribute VB_Name = "Module1"
'==============================================================================
' Excel Learning Roadmap - sample macros (Level 10)
' Import: Alt+F11 > right-click VBAProject > Import File... > Module1.bas
' Use with a copy of datasets/excel_practice_data.xlsx saved as .xlsm
' Macros cannot be undone with Ctrl+Z - always work on a copy.
'==============================================================================
Option Explicit

'------------------------------------------------------------------------------
' FormatHeader: bold white header on dark blue, autofit, freeze row 1.
' Works on whichever sheet is active.
'------------------------------------------------------------------------------
Public Sub FormatHeader()
    Dim ws As Worksheet
    Dim lastCol As Long
    Set ws = ActiveSheet
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column

    With ws.Range(ws.Cells(1, 1), ws.Cells(1, lastCol))
        .Font.Bold = True
        .Font.Color = RGB(255, 255, 255)
        .Interior.Color = RGB(31, 78, 120)
        .HorizontalAlignment = xlCenter
        .WrapText = True
    End With
    ws.Columns.AutoFit

    ws.Activate
    ActiveWindow.FreezePanes = False
    ws.Range("A2").Select
    ActiveWindow.FreezePanes = True
End Sub

'------------------------------------------------------------------------------
' HighlightLowStock: colours Inventory rows orange when
' ClosingStock (Opening + In - Out) <= ReorderLevel. Reports how many.
'------------------------------------------------------------------------------
Public Sub HighlightLowStock()
    Dim ws As Worksheet
    Dim lastRow As Long, r As Long, flagged As Long
    Dim closingStock As Double

    Set ws = ThisWorkbook.Worksheets("Inventory")
    lastRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row
    ws.Range("A2:H" & lastRow).Interior.Pattern = xlNone   ' reset old colours

    For r = 2 To lastRow
        closingStock = ws.Cells(r, "C").Value + ws.Cells(r, "D").Value - ws.Cells(r, "E").Value
        If closingStock <= ws.Cells(r, "F").Value Then
            ws.Range("A" & r & ":H" & r).Interior.Color = RGB(255, 204, 153)
            flagged = flagged + 1
        End If
    Next r

    MsgBox flagged & " product(s) are at or below their reorder level.", vbInformation, "Low stock"
End Sub

'------------------------------------------------------------------------------
' BuildRegionReport: creates a fresh "Report" sheet with revenue by region
' (live SUMIF formulas), formatting and a column chart.
'------------------------------------------------------------------------------
Public Sub BuildRegionReport()
    Dim ws As Worksheet
    Dim regions As Variant
    Dim i As Long
    Dim co As ChartObject

    regions = Array("North", "South", "East", "West")

    Application.DisplayAlerts = False
    On Error Resume Next
    ThisWorkbook.Worksheets("Report").Delete
    On Error GoTo 0
    Application.DisplayAlerts = True

    Set ws = ThisWorkbook.Worksheets.Add(After:=ThisWorkbook.Worksheets(ThisWorkbook.Worksheets.Count))
    ws.Name = "Report"

    ws.Range("A1").Value = "Revenue by Region - 2025"
    ws.Range("A1").Font.Size = 14
    ws.Range("A1").Font.Bold = True
    ws.Range("A3:B3").Value = Array("Region", "Revenue")

    For i = LBound(regions) To UBound(regions)
        ws.Cells(4 + i, 1).Value = regions(i)
        ws.Cells(4 + i, 2).Formula = "=SUMIF(Sales!$G$2:$G$1001,A" & (4 + i) & ",Sales!$L$2:$L$1001)"
    Next i
    ws.Range("A8").Value = "Total"
    ws.Range("B8").Formula = "=SUM(B4:B7)"

    ws.Range("A3:B3").Font.Bold = True
    ws.Range("A3:B3").Interior.Color = RGB(31, 78, 120)
    ws.Range("A3:B3").Font.Color = RGB(255, 255, 255)
    ws.Range("A8:B8").Font.Bold = True
    ws.Range("B4:B8").NumberFormat = "$#,##0.00"
    ws.Columns("A:B").AutoFit

    Set co = ws.ChartObjects.Add(Left:=ws.Range("D3").Left, Top:=ws.Range("D3").Top, Width:=420, Height:=250)
    With co.Chart
        .ChartType = xlColumnClustered
        .SetSourceData Source:=ws.Range("A3:B7")
        .HasTitle = True
        .ChartTitle.Text = "Revenue by Region"
        .HasLegend = False
    End With
End Sub

'------------------------------------------------------------------------------
' ExportActiveSheetToPDF: saves the active sheet as a PDF next to the workbook.
'------------------------------------------------------------------------------
Public Sub ExportActiveSheetToPDF()
    Dim path As String
    If ThisWorkbook.Path = "" Then
        MsgBox "Save the workbook first.", vbExclamation
        Exit Sub
    End If
    path = ThisWorkbook.Path & Application.PathSeparator & ActiveSheet.Name & "_" & Format(Date, "yyyy-mm-dd") & ".pdf"
    ActiveSheet.ExportAsFixedFormat Type:=xlTypePDF, Filename:=path, Quality:=xlQualityStandard, OpenAfterPublish:=False
    MsgBox "Saved: " & path, vbInformation
End Sub

'------------------------------------------------------------------------------
' Grade: user-defined worksheet function.  In a cell: =Grade(AVERAGE(F2:J2))
'------------------------------------------------------------------------------
Public Function Grade(ByVal score As Double) As String
    Select Case score
        Case Is >= 90: Grade = "A+"
        Case Is >= 80: Grade = "A"
        Case Is >= 70: Grade = "B"
        Case Is >= 60: Grade = "C"
        Case Is >= 50: Grade = "D"
        Case Else: Grade = "F"
    End Select
End Function
