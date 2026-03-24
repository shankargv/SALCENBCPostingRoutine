codeunit 50100 "Update Posting Date Routine"
{
    // TableNo deliberately removed so any caller can Run() it
    // For Job Queue, use 50101 which can optionally bind to Job Queue Entry

    Permissions =
        tabledata "Sales Header" = r,
        tabledata "Purchase Header" = r,
        tabledata "Transfer Header" = r,
        tabledata "Warehouse Receipt Header" = r,
        tabledata "Warehouse Shipment Header" = r;


    trigger OnRun()
    begin
        UpdateSalesOrders();
        UpdatePurchaseOrders();
        UpdateTransferOrders();
        UpdateWhseReceipts();
        UpdateWhseShipments();
        UpdateOpenSalesInvoices();
        UpdateOpenPurchaseInvoices();
    end;

    local procedure UpdateSalesOrders()
    var
        SalesHeader: Record "Sales Header";
        UpdatedCount: Integer;
    begin
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetFilter("Posting Date", '<>%1', Today());
        if not SalesHeader.IsEmpty() then
            UpdatedCount := SalesHeader.Count;
        if SalesHeader.FindSet() then
            repeat
                SalesHeader."Posting Date" := Today();
                SalesHeader.Validate("Posting Date");   // triggers doc date, due date, etc.
                SalesHeader.Modify(true);
            until SalesHeader.Next() = 0;
        if UpdatedCount > 0 then
            Message(StrSubstNo('Updated %1 Sales Orders.', UpdatedCount));
    end;

    local procedure UpdatePurchaseOrders()
    var
        PurchHeader: Record "Purchase Header";
        UpdatedCount: Integer;
    begin
        PurchHeader.SetRange("Document Type", PurchHeader."Document Type"::Order);
        PurchHeader.SetFilter("Posting Date", '<>%1', Today());
        if not PurchHeader.IsEmpty() then
            UpdatedCount := PurchHeader.Count;
        if PurchHeader.FindSet() then
            repeat
                PurchHeader."Posting Date" := Today();
                PurchHeader.Validate("Posting Date");
                PurchHeader.Modify(true);
            until PurchHeader.Next() = 0;
        if UpdatedCount > 0 then
            Message(StrSubstNo('Updated %1 Purchase Orders.', UpdatedCount));
    end;

    local procedure UpdateTransferOrders()
    var
        TransHeader: Record "Transfer Header";
        UpdatedCount: Integer;
    begin
        TransHeader.SetRange(Status, TransHeader.Status::Open);
        TransHeader.SetFilter("Posting Date", '<>%1', Today());
        if not TransHeader.IsEmpty() then
            UpdatedCount := TransHeader.Count;
        if TransHeader.FindSet() then
            repeat
                TransHeader."Posting Date" := Today();
                TransHeader.Validate("Posting Date");
                TransHeader.Modify(true);
            until TransHeader.Next() = 0;
        if UpdatedCount > 0 then
            Message(StrSubstNo('Updated %1 Transfer Orders.', UpdatedCount));
    end;

    local procedure UpdateWhseReceipts()
    var
        WhseReceiptHeader: Record "Warehouse Receipt Header";
        UpdatedCount: Integer;
    begin
        WhseReceiptHeader.SetRange("Document Status", WhseReceiptHeader."Document Status"::" ");
        WhseReceiptHeader.SetFilter("Posting Date", '<>%1', Today());
        if not WhseReceiptHeader.IsEmpty() then
            UpdatedCount := WhseReceiptHeader.Count;
        if WhseReceiptHeader.FindSet() then
            repeat
                WhseReceiptHeader."Posting Date" := Today();
                WhseReceiptHeader.Validate("Posting Date");
                WhseReceiptHeader.Modify(true);
            until WhseReceiptHeader.Next() = 0;
        if UpdatedCount > 0 then
            Message(StrSubstNo('Updated %1 Warehouse Receipts.', UpdatedCount));
    end;

    local procedure UpdateWhseShipments()
    var
        WhseShipmentHeader: Record "Warehouse Shipment Header";
        UpdatedCount: Integer;
    begin
        WhseShipmentHeader.SetRange("Document Status", WhseShipmentHeader."Document Status"::" ");
        WhseShipmentHeader.SetFilter("Posting Date", '<>%1', Today());
        if not WhseShipmentHeader.IsEmpty() then
            UpdatedCount := WhseShipmentHeader.Count;
        if WhseShipmentHeader.FindSet() then
            repeat
                WhseShipmentHeader."Posting Date" := Today();
                WhseShipmentHeader.Validate("Posting Date");
                WhseShipmentHeader.Modify(true);
            until WhseShipmentHeader.Next() = 0;
        if UpdatedCount > 0 then
            Message(StrSubstNo('Updated %1 Warehouse Shipments.', UpdatedCount));
    end;

    local procedure UpdateOpenSalesInvoices()
    var
        SalesHeader: Record "Sales Header";
        UpdatedCount: Integer;
    begin
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Invoice);
        SalesHeader.SetRange(Status, SalesHeader.Status::Open);
        SalesHeader.SetFilter("Posting Date", '<>%1', Today());
        if not SalesHeader.IsEmpty() then
            UpdatedCount := SalesHeader.Count;
        if SalesHeader.FindSet() then
            repeat
                SalesHeader."Posting Date" := Today();
                SalesHeader.Validate("Posting Date");   // BC: updates Document Date, Due Date, Price/Discount checks
                SalesHeader.Modify(true);
            until SalesHeader.Next() = 0;
        if UpdatedCount > 0 then
            Message(StrSubstNo('Updated %1 Open Sales Invoices.', UpdatedCount));
    end;

    local procedure UpdateOpenPurchaseInvoices()
    var
        PurchHeader: Record "Purchase Header";
        UpdatedCount: Integer;
    begin
        PurchHeader.SetRange("Document Type", PurchHeader."Document Type"::Invoice);
        PurchHeader.SetRange(Status, PurchHeader.Status::Open);
        PurchHeader.SetFilter("Posting Date", '<>%1', Today());
        if not PurchHeader.IsEmpty() then
            UpdatedCount := PurchHeader.Count;
        if PurchHeader.FindSet() then
            repeat
                PurchHeader."Posting Date" := Today();
                PurchHeader.Validate("Posting Date");
                PurchHeader.Modify(true);
            until PurchHeader.Next() = 0;
        if UpdatedCount > 0 then
            Message(StrSubstNo('Updated %1 Open Purchase Invoices.', UpdatedCount));
    end;

}
