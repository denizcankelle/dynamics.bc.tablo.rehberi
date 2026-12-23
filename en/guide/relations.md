# Table Relationship Diagrams

[← Home](../README.md) · [Türkçe](../../bc/iliski-semasi.md)

The diagrams show how the tables are connected. Business Central does not define these connections as foreign keys in the database. The boxes use the names in the program; for the SQL names see [table names](tables.md#table-and-field-names-in-sql).

## Sales process

```mermaid
erDiagram
    "Customer" ||--o{ "Sales Header" : "Sell-to Customer No."
    "Sales Header" ||--o{ "Sales Line" : "Document Type, Document No."
    "Item" ||--o{ "Sales Line" : "No. (Type = 2)"
    "Sales Shipment Header" ||--o{ "Sales Shipment Line" : "Document No."
    "Sales Line" ||--o{ "Sales Shipment Line" : "Order No., Order Line No."
    "Sales Invoice Header" ||--o{ "Sales Invoice Line" : "Document No."
    "Sales Cr.Memo Header" ||--o{ "Sales Cr.Memo Line" : "Document No."
    "Customer" ||--o{ "Sales Invoice Header" : "Bill-to Customer No."
    "Sales Invoice Header" ||--o| "Cust. Ledger Entry" : "No. = Document No."
```

## Customer and vendor accounts

```mermaid
erDiagram
    "Customer" ||--o{ "Cust. Ledger Entry" : "Customer No."
    "Cust. Ledger Entry" ||--o{ "Detailed Cust. Ledg. Entry" : "Cust. Ledger Entry No."
    "Customer Posting Group" ||--o{ "Customer" : "Customer Posting Group"
    "Payment Terms" ||--o{ "Customer" : "Payment Terms Code"
    "Vendor" ||--o{ "Vendor Ledger Entry" : "Vendor No."
    "Vendor Ledger Entry" ||--o{ "Detailed Vendor Ledg. Entry" : "Vendor Ledger Entry No."
    "Vendor Posting Group" ||--o{ "Vendor" : "Vendor Posting Group"
```

## Purchase process

```mermaid
erDiagram
    "Vendor" ||--o{ "Purchase Header" : "Buy-from Vendor No."
    "Purchase Header" ||--o{ "Purchase Line" : "Document Type, Document No."
    "Item" ||--o{ "Purchase Line" : "No. (Type = 2)"
    "Purch. Rcpt. Header" ||--o{ "Purch. Rcpt. Line" : "Document No."
    "Purchase Line" ||--o{ "Purch. Rcpt. Line" : "Order No., Order Line No."
    "Purch. Inv. Header" ||--o{ "Purch. Inv. Line" : "Document No."
    "Purch. Inv. Header" ||--o| "Vendor Ledger Entry" : "No. = Document No."
```

## General ledger

```mermaid
erDiagram
    "G/L Account" ||--o{ "G/L Entry" : "G/L Account No."
    "G/L Entry" ||--o{ "G/L Entry - VAT Entry Link" : "G/L Entry No."
    "VAT Entry" ||--o{ "G/L Entry - VAT Entry Link" : "VAT Entry No."
    "Dimension Set Entry" }o--o{ "G/L Entry" : "Dimension Set ID"
    "Dimension Value" ||--o{ "Dimension Set Entry" : "Dimension Code, Dimension Value Code"
    "Dimension" ||--o{ "Dimension Value" : "Dimension Code"
    "Bank Account" ||--o{ "Bank Account Ledger Entry" : "Bank Account No."
    "G/L Entry" ||--o{ "G/L - Item Ledger Relation" : "G/L Entry No."
    "Value Entry" ||--o{ "G/L - Item Ledger Relation" : "Value Entry No."
```

## Inventory and cost

```mermaid
erDiagram
    "Item" ||--o{ "Item Ledger Entry" : "Item No."
    "Item Ledger Entry" ||--o{ "Value Entry" : "Item Ledger Entry No."
    "Item Ledger Entry" ||--o{ "Item Application Entry" : "Item Ledger Entry No."
    "Item" ||--o{ "Item Variant" : "Item No."
    "Item" ||--o{ "Item Unit of Measure" : "Item No."
    "Item" ||--o{ "Item Reference" : "Item No."
    "Item" ||--o{ "Stockkeeping Unit" : "Item No."
    "Location" ||--o{ "Item Ledger Entry" : "Location Code"
    "Location" ||--o{ "Bin" : "Location Code"
    "Bin" ||--o{ "Warehouse Entry" : "Location Code, Bin Code"
```

## Production

```mermaid
erDiagram
    "Production Order" ||--o{ "Prod. Order Line" : "Status, Prod. Order No."
    "Prod. Order Line" ||--o{ "Prod. Order Component" : "Status, Prod. Order No., Prod. Order Line No."
    "Production Order" ||--o{ "Prod. Order Routing Line" : "Status, Prod. Order No."
    "Production BOM Header" ||--o{ "Production BOM Line" : "Production BOM No."
    "Production BOM Header" ||--o{ "Item" : "Production BOM No."
    "Routing Header" ||--o{ "Routing Line" : "Routing No."
    "Routing Header" ||--o{ "Item" : "Routing No."
    "Work Center" ||--o{ "Capacity Ledger Entry" : "Work Center No."
```

## Approvals and workflows

```mermaid
erDiagram
    "Workflow" ||--o{ "Workflow Step" : "Workflow Code"
    "Workflow" ||--o{ "Workflow Step Instance" : "Workflow Code"
    "Workflow User Group" ||--o{ "Workflow User Group Member" : "Workflow User Group Code"
    "User Setup" ||--o{ "Approval Entry" : "Approver ID"
    "Approval Entry" ||--o{ "Approval Comment Line" : "Record ID to Approve"
```

## Service

```mermaid
erDiagram
    "Service Header" ||--o{ "Service Item Line" : "Document Type, Document No."
    "Service Header" ||--o{ "Service Line" : "Document Type, Document No."
    "Service Item" ||--o{ "Service Item Line" : "Service Item No."
    "Customer" ||--o{ "Service Item" : "Customer No."
    "Service Contract Header" ||--o{ "Service Contract Line" : "Contract Type, Contract No."
    "Service Item" ||--o{ "Service Ledger Entry" : "Service Item No. (Serviced)"
```

## Intercompany transactions

```mermaid
erDiagram
    "IC Partner" ||--o{ "IC Outbox Transaction" : "IC Partner Code"
    "IC Partner" ||--o{ "IC Inbox Transaction" : "IC Partner Code"
    "IC Outbox Transaction" ||--o{ "IC Outbox Sales Header" : "IC Transaction No."
    "IC Inbox Transaction" ||--o{ "IC Inbox Sales Header" : "IC Transaction No."
    "IC Partner" ||--o{ "Handled IC Inbox Trans." : "IC Partner Code"
```

## Shopify extension

```mermaid
erDiagram
    "Shpfy Shop" ||--o{ "Shpfy Order Header" : "Shop Code"
    "Shpfy Order Header" ||--o{ "Shpfy Order Line" : "Shopify Order Id"
    "Shpfy Product" ||--o{ "Shpfy Variant" : "Product Id"
    "Shpfy Variant" ||--o{ "Shpfy Order Line" : "Shopify Variant Id"
    "Sales Header" ||--o| "Shpfy Order Header" : "Sales Order No."
    "Shpfy Order Header" ||--o{ "Shpfy Refund Header" : "Order Id"
```

## Subscription extension

```mermaid
erDiagram
    "Subscription Header" ||--o{ "Subscription Line" : "Subscription Header No."
    "Customer Subscription Contract" ||--o{ "Cust. Sub. Contract Line" : "Subscription Contract No."
    "Subscription Line" ||--o| "Cust. Sub. Contract Line" : "Subscription Line Entry No."
    "Subscription Line" ||--o{ "Billing Line" : "Subscription Line Entry No."
    "Customer" ||--o{ "Customer Subscription Contract" : "Sell-to Customer No."
    "Billing Line Archive" }o--|| "Sales Invoice Header" : "Document No. = No."
```

## Quality extension

```mermaid
erDiagram
    "Qlty. Inspection Template Hdr." ||--o{ "Qlty. Inspection Template Line" : "Template Code"
    "Qlty. Test" ||--o{ "Qlty. Inspection Template Line" : "Test Code"
    "Qlty. Inspection Template Hdr." ||--o{ "Qlty. Inspection Header" : "Template Code"
    "Qlty. Inspection Header" ||--o{ "Qlty. Inspection Line" : "Inspection No., Re-inspection No."
    "Qlty. Inspection Result" ||--o{ "Qlty. Inspection Header" : "Result Code"
    "Item" ||--o{ "Qlty. Inspection Header" : "Source Item No."
```

## CRM, projects and fixed assets

```mermaid
erDiagram
    "Contact" ||--o{ "Contact Business Relation" : "Contact No."
    "Customer" ||--o| "Contact Business Relation" : "No. (Link to Table = 1)"
    "Contact" ||--o{ "Opportunity" : "Contact No."
    "Job" ||--o{ "Job Task" : "Job No."
    "Job Task" ||--o{ "Job Planning Line" : "Job No., Job Task No."
    "Job Task" ||--o{ "Job Ledger Entry" : "Job No., Job Task No."
    "Fixed Asset" ||--o{ "FA Depreciation Book" : "FA No."
    "Depreciation Book" ||--o{ "FA Depreciation Book" : "Depreciation Book Code"
    "Fixed Asset" ||--o{ "FA Ledger Entry" : "FA No."
```
