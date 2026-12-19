// Power Query (M) used to load and clean Online Retail.xlsx
// Home > Transform data > Advanced Editor
// Change the file path in Source to where the Excel file sits on your computer.
let
    Source = Excel.Workbook(File.Contents("C:\Users\jaina\Downloads\Online Retail.xlsx"), null, true),
    #"Online Retail_Sheet" = Source{[Item="Online Retail",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(#"Online Retail_Sheet", [PromoteAllScalars=true]),

    // 1. Correct data types (InvoiceNo stays text because cancelled invoices start with "C")
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"InvoiceNo", type text}, {"StockCode", type text}, {"Description", type text}, {"Quantity", Int64.Type}, {"InvoiceDate", type datetime}, {"UnitPrice", type number}, {"CustomerID", Int64.Type}, {"Country", type text}}),

    // 2. Remove exact duplicate rows
    #"Removed Duplicates" = Table.Distinct(#"Changed Type"),

    // 3. Remove cancelled orders (InvoiceNo starting with "C")
    #"Removed Cancellations" = Table.SelectRows(#"Removed Duplicates", each [InvoiceNo] <> null and not Text.StartsWith([InvoiceNo], "C")),

    // 4. Brief check: quantity must not be below 1 unit (removes returns)
    #"Check Quantity at least 1" = Table.SelectRows(#"Removed Cancellations", each [Quantity] <> null and [Quantity] >= 1),

    // 5. Brief check: unit price must not be below $0 (removes pricing errors)
    #"Check UnitPrice not below 0" = Table.SelectRows(#"Check Quantity at least 1", each [UnitPrice] <> null and [UnitPrice] >= 0),

    // 6. New columns
    #"Added Revenue" = Table.AddColumn(#"Check UnitPrice not below 0", "Revenue", each [Quantity] * [UnitPrice], type number),
    #"Added Month Start" = Table.AddColumn(#"Added Revenue", "Month Start", each Date.StartOfMonth(DateTime.Date([InvoiceDate])), type date),
    #"Added InvoiceDay" = Table.AddColumn(#"Added Month Start", "InvoiceDay", each DateTime.Date([InvoiceDate]), type date)
in
    #"Added InvoiceDay"
