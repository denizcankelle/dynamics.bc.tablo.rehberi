# Purchasing

[← Home](../README.md) · [Türkçe](../../moduller/06-satinalma.md) · 21 tables

| Table | Description |
|---|---|
| [`Purchase Header`](#purchase-header) | Headers of open purchase documents: quote, order, invoice, return, credit memo |
| [`Purchase Line`](#purchase-line) | Lines of open purchase documents |
| [`Purch. Rcpt. Header`](#purch-rcpt-header) | Posted purchase receipt headers |
| [`Purch. Rcpt. Line`](#purch-rcpt-line) | Posted purchase receipt lines |
| [`Purch. Inv. Header`](#purch-inv-header) | Posted purchase invoice headers |
| [`Purch. Inv. Line`](#purch-inv-line) | Posted purchase invoice lines |
| [`Purch. Cr. Memo Hdr.`](#purch-cr-memo-hdr) | Posted purchase credit memo headers |
| [`Purch. Cr. Memo Line`](#purch-cr-memo-line) | Posted purchase credit memo lines |
| [`Return Shipment Header`](#return-shipment-header) | Posted return shipment headers (returns to vendors) |
| [`Return Shipment Line`](#return-shipment-line) | Posted return shipment lines (returns to vendors) |
| [`Purchase Header Archive`](#purchase-header-archive) | Headers of archived purchase document versions |
| [`Purchase Line Archive`](#purchase-line-archive) | Lines of archived purchase document versions |
| [`Purch. Comment Line`](#purch-comment-line) | Comments on purchase documents |
| [`Item Charge Assignment (Purch)`](#item-charge-assignment-purch) | Assignment of item charges (freight, customs) to purchase lines |
| [`Over-Receipt Code`](#over-receipt-code) | Rules for receiving more than was ordered |
| [`Standard Purchase Code`](#standard-purchase-code) | Sets of reusable purchase lines |
| [`Standard Purchase Line`](#standard-purchase-line) | Reusable purchase lines |
| [`Standard Vendor Purchase Code`](#standard-vendor-purchase-code) | Standard purchase line sets linked to vendors |
| [`Purchase Prepayment %`](#purchase-prepayment-) | Prepayment percentages for purchases |
| [`Purchases & Payables Setup`](#purchases--payables-setup) | Purchases and payables setup (single row) |
| [`Purch. Comment Line Archive`](#purch-comment-line-archive) | Comments on archived purchase documents |

## Purchase Header

Headers of open purchase documents: quote, order, invoice, return, credit memo

> Table number 38. SQL name: `[COMPANY NAME$Purchase Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purchase Header]` in NAV (if that version has it).

> Only open documents are here. Posted invoices are in `Purch. Inv. Header` and receipts in `Purch. Rcpt. Header`.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `Document Type, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order) |
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `No.` | Code | 20 | Number of the document the record belongs to |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Pay-to Name` | Text | 100 | Pay-to vendor: name |
| `Pay-to Name 2` | Text | 50 | Pay-to vendor: second name line |
| `Pay-to Address` | Text | 100 | Pay-to vendor: street address |
| `Pay-to Address 2` | Text | 50 | Pay-to vendor: second address line |
| `Pay-to City` | Text | 30 | Pay-to vendor: city |
| `Pay-to Contact` | Text | 100 | Pay-to vendor: contact |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Order Date` | Date |  | Date the order was placed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Vendor Posting Group` | Code | 20 | Group that decides the payables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Purchaser Code` | Code | 20 | Purchaser responsible |
| `Order Class` | Code | 10 | Order class |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Purch. Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Recalculate Invoice Disc.` | Boolean |  | Invoice discount must be recalculated; FlowField, not in SQL, calculated from Purchase Line |
| `Receive` | Boolean |  | Receive (posting option) |
| `Invoice` | Boolean |  | Invoice (posting option) |
| `Print Posted Documents` | Boolean |  | Print posted documents |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Purchase Line |
| `Amount Including VAT` | Decimal |  | Total with VAT added; FlowField, not in SQL, calculated from Purchase Line |
| `Receiving No.` | Code | 20 | Number of the receipt to be created |
| `Posting No.` | Code | 20 | Number of the posted document to be created |
| `Last Receiving No.` | Code | 20 | Last receipt number |
| `Last Posting No.` | Code | 20 | Number of the last posted document |
| `Vendor Order No.` | Code | 35 | Order number of the vendor |
| `Vendor Shipment No.` | Code | 35 | Shipment (delivery note) number of the vendor |
| `Vendor Invoice No.` | Code | 35 | Invoice number of the vendor |
| `Vendor Cr. Memo No.` | Code | 35 | Credit memo number of the vendor |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Buy-from Vendor Name` | Text | 100 | Buy-from vendor: vendor name |
| `Buy-from Vendor Name 2` | Text | 50 | Buy-from vendor: second line of the vendor name |
| `Buy-from Address` | Text | 100 | Buy-from vendor: street address |
| `Buy-from Address 2` | Text | 50 | Buy-from vendor: second address line |
| `Buy-from City` | Text | 30 | Buy-from vendor: city |
| `Buy-from Contact` | Text | 100 | Buy-from vendor: contact |
| `Pay-to Post Code` | Code | 20 | Pay-to vendor: postal code |
| `Pay-to County` | Text | 30 | Pay-to vendor: county or state |
| `Pay-to Country/Region Code` | Code | 10 | Pay-to vendor: country/region code |
| `Buy-from Post Code` | Code | 20 | Buy-from vendor: postal code |
| `Buy-from County` | Text | 30 | Buy-from vendor: county or state |
| `Buy-from Country/Region Code` | Code | 10 | Buy-from vendor: country/region code |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Order Address Code` | Code | 10 | Alternative address of the vendor for orders |
| `Entry Point` | Code | 10 | Port or airport the goods enter the country through |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Receiving No. Series` | Code | 20 | Number series for receipts |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Applies-to ID` | Code | 50 | Application mark (entries with the same value are applied together) |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Released, 2 Pending Approval, 3 Pending Prepayment) |
| `Invoice Discount Calculation` | Option |  | How the invoice discount is calculated (0 None, 1 %, 2 Amount) |
| `Invoice Discount Value` | Decimal |  | Value of the invoice discount |
| `Send IC Document` | Boolean |  | Send the intercompany document |
| `IC Status` | Enum |  | Intercompany status (0 New, 1 Pending, 2 Sent) |
| `Buy-from IC Partner Code` | Code | 20 | Buy-from vendor: intercompany partner code |
| `Pay-to IC Partner Code` | Code | 20 | Pay-to vendor: intercompany partner code |
| `IC Reference Document No.` | Code | 20 | Intercompany reference document number |
| `IC Direction` | Enum |  | Intercompany direction (0 Outgoing, 1 Incoming) |
| `Prepayment No.` | Code | 20 | Prepayment invoice number |
| `Last Prepayment No.` | Code | 20 | Last prepayment invoice number |
| `Prepmt. Cr. Memo No.` | Code | 20 | Prepayment credit memo number |
| `Last Prepmt. Cr. Memo No.` | Code | 20 | Last prepayment credit memo number |
| `Prepayment %` | Decimal |  | Prepayment percentage |
| `Prepayment No. Series` | Code | 20 | Number series for prepayments |
| `Compress Prepayment` | Boolean |  | Combine prepayment lines |
| `Prepayment Due Date` | Date |  | Due date of the prepayment |
| `Prepmt. Cr. Memo No. Series` | Code | 20 | Number series for prepayment credit memos |
| `Prepmt. Posting Description` | Text | 100 | Posting description of the prepayment |
| `Prepmt. Pmt. Discount Date` | Date |  | Payment discount date of the prepayment |
| `Prepmt. Payment Terms Code` | Code | 10 | Payment terms code of the prepayment |
| `Prepmt. Payment Discount %` | Decimal |  | Payment discount on the prepayment (%) |
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Close` | Boolean |  | Close the spend request |
| `Quote No.` | Code | 20 | Quote it was created from |
| `Job Queue Status` | Enum |  | Job queue status (0 blank, 1 Scheduled for Posting, 2 Error, 3 Posting) |
| `Job Queue Entry ID` | Guid |  | Job queue entry |
| `Incoming Document Entry No.` | Integer |  | Entry number of the incoming document |
| `Creditor No.` | Code | 20 | Number that identifies the vendor in payments |
| `Payment Reference` | Code | 50 | Reference text or number for the payment |
| `Invoice Received Date` | Date |  | Date the invoice was received |
| `Journal Templ. Name` | Code | 10 | Name of the journal template |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Self-Billing Invoice` | Boolean |  | Self-billing |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `A. Rcd. Not Inv. Ex. VAT (LCY)` | Decimal |  | Amount received but not invoiced (excluding VAT), in local currency; FlowField, not in SQL, calculated from Purchase Line |
| `Amt. Rcd. Not Invoiced (LCY)` | Decimal |  | Amount received but not invoiced, in local currency; FlowField, not in SQL, calculated from Purchase Line |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Remit-to Code` | Code | 20 | Remit-to address: code |
| `Invoice Discount Amount` | Decimal |  | Invoice discount amount; FlowField, not in SQL, calculated from Purchase Line |
| `No. of Archived Versions` | Integer |  | Number of archived versions; FlowField, not in SQL, calculated from Purchase Header Archive |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Buy-from Contact No.` | Code | 20 | Buy-from vendor: contact number |
| `Pay-to Contact No.` | Code | 20 | Pay-to vendor: contact number |
| `Buy-from Vendor Templ. Code` | Code | 20 | Buy-from vendor: vendor template code |
| `Pay-to Vendor Templ. Code` | Code | 20 | Pay-to vendor: vendor template code |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Partially Invoiced` | Boolean |  | Partially invoiced; FlowField, not in SQL, calculated from Purchase Line |
| `Completely Received` | Boolean |  | Completely received; FlowField, not in SQL, calculated from Purchase Line |
| `Posting from Whse. Ref.` | Integer |  | Posted from the warehouse |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Received Not Invoiced` | Boolean |  | Received but not invoiced; FlowField, not in SQL, calculated from Purchase Line |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |
| `Lead Time Calculation` | DateFormula |  | Lead time formula |
| `Inbound Whse. Handling Time` | DateFormula |  | Handling time for inbound goods |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Vendor Authorization No.` | Code | 35 | Return authorization number from the vendor |
| `Return Shipment No.` | Code | 20 | Posted return shipment it refers to |
| `Return Shipment No. Series` | Code | 20 | Number series for return shipments |
| `Ship` | Boolean |  | Ship (posting option) |
| `Last Return Shipment No.` | Code | 20 | Last return shipment number |
| `Receipt on Invoice` | Boolean |  | Receive when the invoice is posted |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Pending Approvals` | Integer |  | Number of pending approvals; FlowField, not in SQL, calculated from Approval Entry |
| `Doc. Amount Incl. VAT` | Decimal |  | Document amount including VAT (check total) |
| `Doc. Amount VAT` | Decimal |  | Document VAT amount (check total) |
| `E-Document Link` | Guid |  | SystemId of the linked e-document; added by E-Document Core |
| `Amount Incl. VAT To Inv.` | Decimal |  | Amount including VAT to invoice; FlowField, not in SQL, calculated from Purchase Line; added by E-Document Core |
| `Recurring Billing` | Boolean |  | Created by subscription billing; added by Subscription Billing |
| `Sustainability Lines Exist` | Boolean |  | Has sustainability lines; FlowField, not in SQL, calculated from Purchase Line; added by Sustainability |
| `Emission C02` | Decimal |  | CO2 emission; FlowField, not in SQL, calculated from Purchase Line; added by Sustainability |
| `Emission CH4` | Decimal |  | CH4 emission; FlowField, not in SQL, calculated from Purchase Line; added by Sustainability |
| `Emission N2O` | Decimal |  | N2O emission; FlowField, not in SQL, calculated from Purchase Line; added by Sustainability |
| `Posted Emission C02` | Decimal |  | CO2 emission posted; FlowField, not in SQL, calculated from Purchase Line; added by Sustainability |
| `Posted Emission CH4` | Decimal |  | CH4 emission posted; FlowField, not in SQL, calculated from Purchase Line; added by Sustainability |
| `Posted Emission N2O` | Decimal |  | N2O emission posted; FlowField, not in SQL, calculated from Purchase Line; added by Sustainability |
| `Energy Consumption` | Decimal |  | Energy consumption; FlowField, not in SQL, calculated from Purchase Line; added by Sustainability |
| `Posted Energy Consumption` | Decimal |  | Energy consumption posted; FlowField, not in SQL, calculated from Purchase Line; added by Sustainability |
| `Total Emission Cost` | Decimal |  | Total emission cost; FlowField, not in SQL, calculated from Purchase Line; added by Sustainability |
| `Posted Total Emission Cost` | Decimal |  | Total emission cost posted; FlowField, not in SQL, calculated from Purchase Line; added by Sustainability |
| `Subc. Location Code` | Code | 10 | Location code of the subcontractor; added by Subcontracting |
| `Subc. Order` | Boolean |  | Whether it is a subcontracting order; FlowField, not in SQL, calculated from Purchase Line; added by Subcontracting |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |
| `Withholding Tax Amount` | Decimal |  | Withholding tax amount; added by Withholding Tax |
| `WHT Actual Vendor No.` | Code | 20 | Number of the actual vendor for withholding tax; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to Name` | [`Vendor`](03-satici.md#vendor) | Matches Name |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Pay-to Country/Region Code = '' |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Ship-to Country/Region Code = '' |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Last Receiving No.` | [`Purch. Rcpt. Header`](#purch-rcpt-header) | Matches No. |
| `Last Posting No.` | [`Purch. Inv. Header`](#purch-inv-header) | Matches No. |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Buy-from Vendor Name` | [`Vendor`](03-satici.md#vendor) | Matches Name |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Buy-from Country/Region Code = '' |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Pay-to Country/Region Code = '' |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Buy-from Country/Region Code = '' |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Ship-to Country/Region Code = '' |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Matches Code; Vendor No. = Buy-from Vendor No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Receiving No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Buy-from IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Pay-to IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Last Prepayment No.` | [`Purch. Inv. Header`](#purch-inv-header) | Matches No. |
| `Last Prepmt. Cr. Memo No.` | [`Purch. Cr. Memo Hdr.`](#purch-cr-memo-hdr) | Matches No. |
| `Prepayment No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Prepmt. Cr. Memo No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Prepmt. Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | Matches No. |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Matches Entry No. |
| `Journal Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Remit-to Code` | [`Remit Address`](03-satici.md#remit-address) | Matches Code; Vendor No. = Buy-from Vendor No. |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Pay-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Buy-from Vendor Templ. Code` | [`Vendor Templ.`](03-satici.md#vendor-templ) | Matches Code |
| `Pay-to Vendor Templ. Code` | [`Vendor Templ.`](03-satici.md#vendor-templ) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Return Shipment No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Last Return Shipment No.` | [`Return Shipment Header`](#return-shipment-header) | Matches No. |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Subc. Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |
| `WHT Actual Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |

## Purchase Line

Lines of open purchase documents

> Table number 39. SQL name: `[COMPANY NAME$Purchase Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purchase Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Primary key:** `Document Type, Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order) |
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account) |
| `No.` | Code | 20 | Number of the item, account or resource (depending on Type) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Outstanding Quantity` | Decimal |  | Quantity not yet shipped or received |
| `Qty. to Invoice` | Decimal |  | Quantity to invoice |
| `Qty. to Receive` | Decimal |  | Quantity to receive |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Unit Price (LCY)` | Decimal |  | Unit sales price, in local currency |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Job No.` | Code | 20 | Project number |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Recalculate Invoice Disc.` | Boolean |  | Invoice discount must be recalculated |
| `Outstanding Amount` | Decimal |  | Amount not yet shipped or received |
| `Qty. Rcd. Not Invoiced` | Decimal |  | Quantity received but not invoiced |
| `Amt. Rcd. Not Invoiced` | Decimal |  | Amount received but not invoiced |
| `Quantity Received` | Decimal |  | Quantity received |
| `Quantity Invoiced` | Decimal |  | Quantity that has been invoiced |
| `Receipt No.` | Code | 20 | Posted receipt it refers to |
| `Receipt Line No.` | Integer |  | Line on the posted receipt |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Profit %` | Decimal |  | Profit percentage |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Sales Order No.` | Code | 20 | Sales order it is linked to |
| `Sales Order Line No.` | Integer |  | Line number of the sales order |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Entry Point` | Code | 10 | Port or airport the goods enter the country through |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Outstanding Amount (LCY)` | Decimal |  | Outstanding amount, in local currency |
| `Amt. Rcd. Not Invoiced (LCY)` | Decimal |  | Amount received but not invoiced, in local currency |
| `Reserved Quantity` | Decimal |  | Reserved quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Blanket Order No.` | Code | 20 | Blanket order it was created from |
| `Blanket Order Line No.` | Integer |  | Line number of the blanket order |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `Inv. Disc. Amount to Invoice` | Decimal |  | Invoice discount amount to invoice |
| `VAT Identifier` | Code | 20 | Groups lines that have the same VAT rate |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `Prepayment %` | Decimal |  | Prepayment percentage |
| `Prepmt. Line Amount` | Decimal |  | Prepayment line amount |
| `Prepmt. Amt. Inv.` | Decimal |  | Prepayment line amount invoiced |
| `Prepmt. Amt. Incl. VAT` | Decimal |  | Prepayment amount including VAT |
| `Prepayment Amount` | Decimal |  | Prepayment amount |
| `Prepmt. VAT Base Amt.` | Decimal |  | Prepayment VAT base |
| `Prepayment VAT %` | Decimal |  | Prepayment VAT rate (%) |
| `Prepmt. VAT Calc. Type` | Enum |  | VAT calculation type for prepayments (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Prepayment VAT Identifier` | Code | 20 | Prepayment VAT identifier |
| `Prepayment Tax Area Code` | Code | 20 | Tax area code of the prepayment |
| `Prepayment Tax Liable` | Boolean |  | Prepayment is liable for sales tax |
| `Prepayment Tax Group Code` | Code | 20 | Tax group code of the prepayment |
| `Prepmt Amt to Deduct` | Decimal |  | Prepayment amount to deduct |
| `Prepmt Amt Deducted` | Decimal |  | Prepayment amount deducted |
| `Prepayment Line` | Boolean |  | The line was created for a prepayment |
| `Prepmt. Amount Inv. Incl. VAT` | Decimal |  | Prepayment amount invoiced including VAT |
| `Prepmt. Amount Inv. (LCY)` | Decimal |  | Prepayment amount invoiced, in local currency |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Prepmt. VAT Amount Inv. (LCY)` | Decimal |  | Prepayment VAT amount invoiced, in local currency |
| `Prepayment VAT Difference` | Decimal |  | Prepayment VAT difference |
| `Prepmt VAT Diff. to Deduct` | Decimal |  | Prepayment VAT difference to deduct |
| `Prepmt VAT Diff. Deducted` | Decimal |  | Prepayment VAT difference deducted |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Outstanding Amt. Ex. VAT (LCY)` | Decimal |  | Outstanding amount (excluding VAT), in local currency |
| `A. Rcd. Not Inv. Ex. VAT (LCY)` | Decimal |  | Amount received but not invoiced (excluding VAT), in local currency |
| `Pmt. Discount Amount` | Decimal |  | Payment discount amount |
| `Prepmt. Pmt. Discount Amount` | Decimal |  | Payment discount amount of the prepayment |
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Close` | Boolean |  | Close the spend request |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Line Type` | Enum |  | Project line type (0 blank, 1 Budget, 2 Billable, 3 Both Budget and Billable) |
| `Job Unit Price` | Decimal |  | Project unit price |
| `Job Total Price` | Decimal |  | Total project price |
| `Job Line Amount` | Decimal |  | Project line amount |
| `Job Line Discount Amount` | Decimal |  | Project line discount amount |
| `Job Line Discount %` | Decimal |  | Project line discount (%) |
| `Job Unit Price (LCY)` | Decimal |  | Project unit price, in local currency |
| `Job Total Price (LCY)` | Decimal |  | Total project price, in local currency |
| `Job Line Amount (LCY)` | Decimal |  | Project line amount, in local currency |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Project line discount amount, in local currency |
| `Job Currency Factor` | Decimal |  | Project currency factor |
| `Job Currency Code` | Code | 20 | Project currency code |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Job Remaining Qty.` | Decimal |  | Quantity remaining on the project |
| `Job Remaining Qty. (Base)` | Decimal |  | Quantity remaining on the project (in base unit) |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Returns Deferral Start Date` | Date |  | Deferral start date for returns |
| `Selected Alloc. Account No.` | Code | 20 | Selected allocation account |
| `Alloc. Acc. Modified by User` | Boolean |  | Allocation was changed by the user; FlowField, not in SQL |
| `Allocation Account No.` | Code | 20 | Number of the allocation account |
| `Alloc. Purch. Line SystemId` | Guid |  | SystemId of the allocated purchase line |
| `Invoicing From Line SystemId` | Guid |  | SystemId of the invoiced line |
| `Matched Order Lines` | Integer |  | Number of matched order lines; FlowField, not in SQL, calculated from Matched Order Line |
| `Matched Inv./Cr. Memo Lines` | Integer |  | Number of matched invoice/credit memo lines; FlowField, not in SQL, calculated from Matched Order Line |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Outstanding Qty. (Base)` | Decimal |  | Outstanding quantity (in base unit) |
| `Qty. to Invoice (Base)` | Decimal |  | Quantity to invoice (in base unit) |
| `Qty. to Receive (Base)` | Decimal |  | Quantity to receive (in base unit) |
| `Qty. Rcd. Not Invoiced (Base)` | Decimal |  | Quantity received but not invoiced (in base unit) |
| `Qty. Received (Base)` | Decimal |  | Quantity received (in base unit) |
| `Qty. Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `FA Posting Type` | Enum |  | Fixed asset posting type (0 blank, 1 Acquisition Cost, 2 Maintenance, 4 Appreciation) |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Salvage Value` | Decimal |  | Value left at the end of the depreciation |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
| `Depr. Acquisition Cost` | Boolean |  | Depreciate the acquisition cost |
| `Maintenance Code` | Code | 10 | Type of maintenance done |
| `Insurance No.` | Code | 20 | Insurance policy number |
| `Budgeted FA No.` | Code | 20 | Number of the budgeted fixed asset |
| `Duplicate in Depreciation Book` | Code | 10 | Depreciation book to copy to |
| `Use Duplication List` | Boolean |  | Use the copy list |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Special Order` | Boolean |  | Bought for one specific sales order |
| `Special Order Sales No.` | Code | 20 | Sales number of the special order |
| `Special Order Sales Line No.` | Integer |  | Sales line number of the special order |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Whse. Outstanding Qty. (Base)` | Decimal |  | Quantity outstanding on warehouse documents (in base unit); FlowField, not in SQL, calculated from Warehouse Receipt Line |
| `Completely Received` | Boolean |  | Completely received |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |
| `Lead Time Calculation` | DateFormula |  | Lead time formula |
| `Inbound Whse. Handling Time` | DateFormula |  | Handling time for inbound goods |
| `Planned Receipt Date` | Date |  | Planned receipt date |
| `Order Date` | Date |  | Date the order was placed |
| `Allow Item Charge Assignment` | Boolean |  | Allow item charge assignment |
| `Qty. to Assign` | Decimal |  | Quantity to assign; FlowField, not in SQL, calculated from Document Type |
| `Qty. Assigned` | Decimal |  | Quantity assigned; FlowField, not in SQL, calculated from Document Type |
| `Return Qty. to Ship` | Decimal |  | Return quantity to ship |
| `Return Qty. to Ship (Base)` | Decimal |  | Return quantity to ship (in base unit) |
| `Return Qty. Shipped Not Invd.` | Decimal |  | Return quantity shipped but not invoiced |
| `Ret. Qty. Shpd Not Invd.(Base)` | Decimal |  | Return quantity shipped but not invoiced (in base unit) |
| `Return Shpd. Not Invd.` | Decimal |  | Return amount shipped but not invoiced |
| `Return Shpd. Not Invd. (LCY)` | Decimal |  | Return amount shipped but not invoiced, in local currency |
| `Return Qty. Shipped` | Decimal |  | Return quantity shipped |
| `Return Qty. Shipped (Base)` | Decimal |  | Return quantity shipped (in base unit) |
| `Item Charge Qty. to Handle` | Decimal |  | Item charge quantity to handle; FlowField, not in SQL, calculated from Document Type |
| `Non-Deductible VAT %` | Decimal |  | Non-deductible VAT rate (%) |
| `Non-Deductible VAT Base` | Decimal |  | Part of the base whose VAT cannot be deducted |
| `Non-Deductible VAT Amount` | Decimal |  | Part of the VAT that cannot be deducted |
| `Non-Deductible VAT Diff.` | Decimal |  | Non-deductible VAT difference |
| `Prepmt. Non-Deduct. VAT Base` | Decimal |  | Non-deductible VAT base of the prepayment |
| `Prepmt. Non-Deduct. VAT Amount` | Decimal |  | Non-deductible VAT amount of the prepayment |
| `Item Charge Has Non.Ded. VAT` | Boolean |  | Item charge has non-deductible VAT |
| `Return Shipment No.` | Code | 20 | Posted return shipment it refers to |
| `Return Shipment Line No.` | Integer |  | Line on the posted return shipment |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Subtype` | Option |  | Subtype (0 blank, 1 Item - Inventory, 2 Item - Service, 3 Comment) |
| `Copied From Posted Doc.` | Boolean |  | Copied from a posted document |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Attached Doc Count` | Integer |  | Number of attached documents; FlowField, not in SQL, calculated from Document Attachment |
| `Attached Lines Count` | Integer |  | Number of linked lines; FlowField, not in SQL, calculated from Purchase Line |
| `Over-Receipt Quantity` | Decimal |  | Quantity over-received |
| `Over-Receipt Code` | Code | 20 | Rule that allows receiving more than ordered |
| `Over-Receipt Approval Status` | Enum |  | Over-receipt approval status (0 blank, 1 Pending, 2 Approved) |
| `Buy-from Vendor Name` | Text | 100 | Buy-from vendor: vendor name; FlowField, not in SQL, calculated from Vendor |
| `Receipt on Invoice` | Boolean |  | Receive when the invoice is posted |
| `No. of Fixed Asset Cards` | Integer |  | Number of fixed asset cards to create |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `MPS Order` | Boolean |  | Master production schedule order |
| `Planning Flexibility` | Enum |  | Planning flexibility (0 Unlimited, 1 None) |
| `Safety Lead Time` | DateFormula |  | Extra time added to protect against delays |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Operation No.` | Code | 10 | Step in the routing |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Finished` | Boolean |  | Finished |
| `Prod. Order Line No.` | Integer |  | Production order line number |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |
| `Amount Incl. VAT To Inv.` | Decimal |  | Amount including VAT to invoice; added by E-Document Core |
| `Recurring Billing from` | Date |  | Start of the billed period; added by Subscription Billing |
| `Recurring Billing to` | Date |  | End of the billed period; added by Subscription Billing |
| `Discount` | Boolean |  | Discount line; added by Subscription Billing |
| `Attached to Sub. Contract line` | Boolean |  | Subscription contract line it is attached to; FlowField, not in SQL, calculated from Billing Line; added by Subscription Billing |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `Emission CO2 Per Unit` | Decimal |  | CO2 emission per unit; added by Sustainability |
| `Emission CH4 Per Unit` | Decimal |  | CH4 emission per unit; added by Sustainability |
| `Emission N2O Per Unit` | Decimal |  | N2O emission per unit; added by Sustainability |
| `Emission CO2` | Decimal |  | CO2 emission; added by Sustainability |
| `Emission CH4` | Decimal |  | CH4 emission; added by Sustainability |
| `Emission N2O` | Decimal |  | N2O emission; added by Sustainability |
| `Posted Emission CO2` | Decimal |  | CO2 emission posted; added by Sustainability |
| `Posted Emission CH4` | Decimal |  | CH4 emission posted; added by Sustainability |
| `Posted Emission N2O` | Decimal |  | N2O emission posted; added by Sustainability |
| `Energy Source Code` | Code | 20 | Energy source code; added by Sustainability |
| `Renewable Energy` | Boolean |  | Renewable energy; added by Sustainability |
| `Energy Consumption Per Unit` | Decimal |  | Energy consumption per unit; added by Sustainability |
| `Energy Consumption` | Decimal |  | Energy consumption; added by Sustainability |
| `Posted Energy Consumption` | Decimal |  | Energy consumption posted; added by Sustainability |
| `Source of Emission Data` | Enum |  | Source of the emission data (0 blank, 1 Vendor, 2 Calculation, 3 Other); added by Sustainability |
| `Emission Verified` | Boolean |  | Emission is verified; added by Sustainability |
| `CBAM Compliance` | Boolean |  | Complies with the carbon border adjustment mechanism (CBAM); added by Sustainability |
| `Emission Cost Per Unit` | Decimal |  | Emission cost per unit; added by Sustainability |
| `Total Emission Cost` | Decimal |  | Total emission cost; added by Sustainability |
| `Posted Total Emission Cost` | Decimal |  | Total emission cost posted; added by Sustainability |
| `Fuel/Electricity` | Decimal |  | Amount of fuel/electricity; added by Sustainability |
| `Distance` | Decimal |  | Distance; added by Sustainability |
| `Custom Amount` | Decimal |  | Custom amount; added by Sustainability |
| `Installation Multiplier` | Decimal |  | Installation multiplier; added by Sustainability |
| `Time Factor` | Decimal |  | Time factor; added by Sustainability |
| `Received Sust. Cert. Type Code` | Code | 50 | Type code of the sustainability certificate; added by Sustainability |
| `Subc. Prod. Order No.` | Code | 20 | Production order number (subcontracting); added by Subcontracting |
| `Subc. Prod. Order Line No.` | Integer |  | Production order line number (subcontracting); added by Subcontracting |
| `Subc. Routing No.` | Code | 20 | Routing number (subcontracting); added by Subcontracting |
| `Subc. Rtng Reference No.` | Integer |  | Routing reference number (subcontracting); added by Subcontracting |
| `Subc. Operation No.` | Code | 10 | Operation number for subcontracting; added by Subcontracting |
| `Subc. Work Center No.` | Code | 20 | Number of the subcontracting work center; added by Subcontracting |
| `Subc. Purchase Line Type` | Enum |  | Subcontracting type of the purchase line; added by Subcontracting |
| `Transfer WIP Item` | Boolean |  | Transfer of work in process; added by Subcontracting |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Withholding tax product posting group; added by Withholding Tax |
| `Automatic Account Group` | Code | 10 | Automatic account group; added by Automatic Account Codes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Document No.` | [`Purchase Header`](#purchase-header) | Matches No.; Document Type = Document Type |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account; when System-Created Entry = false |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item; when Document Type ≠ Credit Memo & ≠ Return Order |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Type = Fixed Asset |
| `Description` | [`G/L Account`](01-finans.md#gl-account) | Matches Name; when Type = G/L Account; when System-Created Entry = false |
| `Description` | [`Item`](08-stok.md#item) | Matches Description; when Type = Item; when Document Type ≠ Credit Memo & ≠ Return Order |
| `Description` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches Description; when Type = Fixed Asset |
| `Description` | [`Item Charge`](08-stok.md#item-charge) | Matches Description; when Type = Charge (Item) |
| `Description` | [`Resource`](12-proje-kaynak.md#resource) | Matches Name; when Type = Resource |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Sales Order No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Drop Shipment = true |
| `Sales Order Line No.` | [`Sales Line`](05-satis.md#sales-line) | Matches Line No.; Document No. = Sales Order No.; when Drop Shipment = true |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Purchase Line`](#purchase-line) | Matches Line No.; Document Type = Document Type; Document No. = Document No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Blanket Order No.` | [`Purchase Header`](#purchase-header) | Matches No. |
| `Blanket Order Line No.` | [`Purchase Line`](#purchase-line) | Matches Line No.; Document No. = Blanket Order No. |
| `Prepayment Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Prepayment Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | Matches No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Matches Deferral Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item; when Document Type ≠ Credit Memo & ≠ Return Order |
| `Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Matches Bin Code; Location Code = Location Code; Item No. = No.; Variant Code = Variant Code; Document Type = Order |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item; when No. ≠ '' |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource; when No. ≠ '' |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code; Type = Charge (Item) |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Matches Code |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | Matches No. |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No. |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Matches Code |
| `Special Order Sales No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Special Order = true |
| `Special Order Sales Line No.` | [`Sales Line`](05-satis.md#sales-line) | Matches Line No.; Document No. = Special Order Sales No.; when Special Order = true |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Over-Receipt Code` | [`Over-Receipt Code`](#over-receipt-code) | Matches Code |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Prod. Order No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Energy Source Code` | [`Sustainability Energy Source`](27-surdurulebilirlik.md#sustainability-energy-source) | Matches No. |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Prod. Order No.; Routing No. = Subc. Routing No.; Routing Reference No. = Subc. Rtng Reference No. |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Matches Code |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | Matches No. |

## Purch. Rcpt. Header

Posted purchase receipt headers

> Table number 120. SQL name: `[COMPANY NAME$Purch_ Rcpt_ Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purch_ Rcpt_ Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `No.` | Code | 20 | Posted receipt it refers to |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Pay-to Name` | Text | 100 | Pay-to vendor: name |
| `Pay-to Name 2` | Text | 50 | Pay-to vendor: second name line |
| `Pay-to Address` | Text | 100 | Pay-to vendor: street address |
| `Pay-to Address 2` | Text | 50 | Pay-to vendor: second address line |
| `Pay-to City` | Text | 30 | Pay-to vendor: city |
| `Pay-to Contact` | Text | 100 | Pay-to vendor: contact |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Order Date` | Date |  | Date the order was placed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Vendor Posting Group` | Code | 20 | Group that decides the payables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Purchaser Code` | Code | 20 | Purchaser responsible |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Purch. Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Vendor Order No.` | Code | 35 | Order number of the vendor |
| `Vendor Shipment No.` | Code | 35 | Shipment (delivery note) number of the vendor |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Buy-from Vendor Name` | Text | 100 | Buy-from vendor: vendor name |
| `Buy-from Vendor Name 2` | Text | 50 | Buy-from vendor: second line of the vendor name |
| `Buy-from Address` | Text | 100 | Buy-from vendor: street address |
| `Buy-from Address 2` | Text | 50 | Buy-from vendor: second address line |
| `Buy-from City` | Text | 30 | Buy-from vendor: city |
| `Buy-from Contact` | Text | 100 | Buy-from vendor: contact |
| `Pay-to Post Code` | Code | 20 | Pay-to vendor: postal code |
| `Pay-to County` | Text | 30 | Pay-to vendor: county or state |
| `Pay-to Country/Region Code` | Code | 10 | Pay-to vendor: country/region code |
| `Buy-from Post Code` | Code | 20 | Buy-from vendor: postal code |
| `Buy-from County` | Text | 30 | Buy-from vendor: county or state |
| `Buy-from Country/Region Code` | Code | 10 | Buy-from vendor: country/region code |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Order Address Code` | Code | 10 | Alternative address of the vendor for orders |
| `Entry Point` | Code | 10 | Port or airport the goods enter the country through |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Order No. Series` | Code | 20 | Number series for orders |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Quote No.` | Code | 20 | Quote it was created from |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Buy-from Contact No.` | Code | 20 | Buy-from vendor: contact number |
| `Pay-to Contact no.` | Code | 20 | Pay-to vendor: contact number |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |
| `Lead Time Calculation` | DateFormula |  | Lead time formula |
| `Inbound Whse. Handling Time` | DateFormula |  | Handling time for inbound goods |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Matches Code; Vendor No. = Buy-from Vendor No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Order No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Pay-to Contact no.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |

## Purch. Rcpt. Line

Posted purchase receipt lines

> Table number 121. SQL name: `[COMPANY NAME$Purch_ Rcpt_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purch_ Rcpt_ Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account) |
| `No.` | Code | 20 | Number of the item, account or resource (depending on Type) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Unit Price (LCY)` | Decimal |  | Unit sales price, in local currency |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Item Rcpt. Entry No.` | Integer |  | Number of the item ledger entry for the receipt |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Job No.` | Code | 20 | Project number |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Qty. Rcd. Not Invoiced` | Decimal |  | Quantity received but not invoiced |
| `Quantity Invoiced` | Decimal |  | Quantity that has been invoiced |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Sales Order No.` | Code | 20 | Sales order it is linked to |
| `Sales Order Line No.` | Integer |  | Line number of the sales order |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Entry Point` | Code | 10 | Port or airport the goods enter the country through |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Currency Code` | Code | 10 | Currency code (blank: local currency); FlowField, not in SQL, calculated from Purch. Rcpt. Header |
| `Blanket Order No.` | Code | 20 | Blanket order it was created from |
| `Blanket Order Line No.` | Integer |  | Line number of the blanket order |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `Posting Date` | Date |  | Date the entry is posted on |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Line Type` | Enum |  | Project line type (0 blank, 1 Budget, 2 Billable, 3 Both Budget and Billable) |
| `Job Unit Price` | Decimal |  | Project unit price |
| `Job Total Price` | Decimal |  | Total project price |
| `Job Line Amount` | Decimal |  | Project line amount |
| `Job Line Discount Amount` | Decimal |  | Project line discount amount |
| `Job Line Discount %` | Decimal |  | Project line discount (%) |
| `Job Unit Price (LCY)` | Decimal |  | Project unit price, in local currency |
| `Job Total Price (LCY)` | Decimal |  | Total project price, in local currency |
| `Job Line Amount (LCY)` | Decimal |  | Project line amount, in local currency |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Project line discount amount, in local currency |
| `Job Currency Factor` | Decimal |  | Project currency factor |
| `Job Currency Code` | Code | 20 | Project currency code |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `FA Posting Type` | Enum |  | Fixed asset posting type (0 blank, 1 Acquisition Cost, 2 Maintenance, 4 Appreciation) |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Salvage Value` | Decimal |  | Value left at the end of the depreciation |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
| `Depr. Acquisition Cost` | Boolean |  | Depreciate the acquisition cost |
| `Maintenance Code` | Code | 10 | Type of maintenance done |
| `Insurance No.` | Code | 20 | Insurance policy number |
| `Budgeted FA No.` | Code | 20 | Number of the budgeted fixed asset |
| `Duplicate in Depreciation Book` | Code | 10 | Depreciation book to copy to |
| `Use Duplication List` | Boolean |  | Use the copy list |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Special Order Sales No.` | Code | 20 | Sales number of the special order |
| `Special Order Sales Line No.` | Integer |  | Sales line number of the special order |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |
| `Lead Time Calculation` | DateFormula |  | Lead time formula |
| `Inbound Whse. Handling Time` | DateFormula |  | Handling time for inbound goods |
| `Planned Receipt Date` | Date |  | Planned receipt date |
| `Order Date` | Date |  | Date the order was placed |
| `Vendor Order No.` | Code | 35 | Order number of the vendor |
| `Vendor Shipment No.` | Code | 35 | Shipment (delivery note) number of the vendor |
| `Your Reference` | Text | 35 | The other party's reference |
| `Item Charge Base Amount` | Decimal |  | Base amount for item charges |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Document Id` | Guid |  | SystemId of the document |
| `Over-Receipt Quantity` | Decimal |  | Quantity over-received |
| `Over-Receipt Code 2` | Code | 20 | Rule that allows receiving more than ordered |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Operation No.` | Code | 10 | Step in the routing |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Prod. Order Line No.` | Integer |  | Production order line number |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `Emission CO2 Per Unit` | Decimal |  | CO2 emission per unit; added by Sustainability |
| `Emission CH4 Per Unit` | Decimal |  | CH4 emission per unit; added by Sustainability |
| `Emission N2O Per Unit` | Decimal |  | N2O emission per unit; added by Sustainability |
| `Emission CO2` | Decimal |  | CO2 emission; added by Sustainability |
| `Emission CH4` | Decimal |  | CH4 emission; added by Sustainability |
| `Emission N2O` | Decimal |  | N2O emission; added by Sustainability |
| `Energy Source Code` | Code | 20 | Energy source code; added by Sustainability |
| `Renewable Energy` | Boolean |  | Renewable energy; added by Sustainability |
| `Energy Consumption Per Unit` | Decimal |  | Energy consumption per unit; added by Sustainability |
| `Energy Consumption` | Decimal |  | Energy consumption; added by Sustainability |
| `Source of Emission Data` | Enum |  | Source of the emission data (0 blank, 1 Vendor, 2 Calculation, 3 Other); added by Sustainability |
| `Emission Verified` | Boolean |  | Emission is verified; added by Sustainability |
| `CBAM Compliance` | Boolean |  | Complies with the carbon border adjustment mechanism (CBAM); added by Sustainability |
| `Emission Cost per Unit` | Decimal |  | Emission cost per unit; added by Sustainability |
| `Total Emission Cost` | Decimal |  | Total emission cost; added by Sustainability |
| `Fuel/Electricity` | Decimal |  | Amount of fuel/electricity; added by Sustainability |
| `Distance` | Decimal |  | Distance; added by Sustainability |
| `Custom Amount` | Decimal |  | Custom amount; added by Sustainability |
| `Installation Multiplier` | Decimal |  | Installation multiplier; added by Sustainability |
| `Time Factor` | Decimal |  | Time factor; added by Sustainability |
| `Subc. Prod. Order No.` | Code | 20 | Production order number (subcontracting); added by Subcontracting |
| `Subc. Prod. Order Line No.` | Integer |  | Production order line number (subcontracting); added by Subcontracting |
| `Subc. Routing No.` | Code | 20 | Routing number (subcontracting); added by Subcontracting |
| `Subc. Rtng Reference No.` | Integer |  | Routing reference number (subcontracting); added by Subcontracting |
| `Subc. Operation No.` | Code | 10 | Operation number for subcontracting; added by Subcontracting |
| `Subc. Work Center No.` | Code | 20 | Number of the subcontracting work center; added by Subcontracting |
| `Automatic Account Group` | Code | 10 | Automatic account group; added by Automatic Account Codes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Document No.` | [`Purch. Rcpt. Header`](#purch-rcpt-header) | Matches No. |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Type = Fixed Asset |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Purch. Rcpt. Line`](#purch-rcpt-line) | Matches Line No.; Document No. = Document No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Blanket Order No.` | [`Purchase Header`](#purchase-header) | Matches No. |
| `Blanket Order Line No.` | [`Purchase Line`](#purchase-line) | Matches Line No.; Document No. = Blanket Order No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Matches Code |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | Matches No. |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No. |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code; when Type = Item |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Matches Code |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Over-Receipt Code 2` | [`Over-Receipt Code`](#over-receipt-code) | Matches Code |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Prod. Order No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Energy Source Code` | [`Sustainability Energy Source`](27-surdurulebilirlik.md#sustainability-energy-source) | Matches No. |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Prod. Order No.; Routing No. = Subc. Routing No.; Routing Reference No. = Subc. Rtng Reference No. |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | Matches No. |

## Purch. Inv. Header

Posted purchase invoice headers

> Table number 122. SQL name: `[COMPANY NAME$Purch_ Inv_ Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purch_ Inv_ Header]` in NAV (if that version has it).

> Document totals (`Amount`, `Amount Including VAT`) are FlowFields: sum `Purch. Inv. Line`.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `No.` | Code | 20 | Invoice number (assigned by the system) |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Pay-to Name` | Text | 100 | Pay-to vendor: name |
| `Pay-to Name 2` | Text | 50 | Pay-to vendor: second name line |
| `Pay-to Address` | Text | 100 | Pay-to vendor: street address |
| `Pay-to Address 2` | Text | 50 | Pay-to vendor: second address line |
| `Pay-to City` | Text | 30 | Pay-to vendor: city |
| `Pay-to Contact` | Text | 100 | Pay-to vendor: contact |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Order Date` | Date |  | Date the order was placed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Vendor Posting Group` | Code | 20 | Group that decides the payables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Purchaser Code` | Code | 20 | Purchaser responsible |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Purch. Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Purch. Inv. Line |
| `Amount Including VAT` | Decimal |  | Total with VAT added; FlowField, not in SQL, calculated from Purch. Inv. Line |
| `Vendor Order No.` | Code | 35 | Order number of the vendor |
| `Vendor Invoice No.` | Code | 35 | Invoice number of the vendor |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Buy-from Vendor Name` | Text | 100 | Buy-from vendor: vendor name |
| `Buy-from Vendor Name 2` | Text | 50 | Buy-from vendor: second line of the vendor name |
| `Buy-from Address` | Text | 100 | Buy-from vendor: street address |
| `Buy-from Address 2` | Text | 50 | Buy-from vendor: second address line |
| `Buy-from City` | Text | 30 | Buy-from vendor: city |
| `Buy-from Contact` | Text | 100 | Buy-from vendor: contact |
| `Pay-to Post Code` | Code | 20 | Pay-to vendor: postal code |
| `Pay-to County` | Text | 30 | Pay-to vendor: county or state |
| `Pay-to Country/Region Code` | Code | 10 | Pay-to vendor: country/region code |
| `Buy-from Post Code` | Code | 20 | Buy-from vendor: postal code |
| `Buy-from County` | Text | 30 | Buy-from vendor: county or state |
| `Buy-from Country/Region Code` | Code | 10 | Buy-from vendor: country/region code |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Order Address Code` | Code | 10 | Alternative address of the vendor for orders |
| `Entry Point` | Code | 10 | Port or airport the goods enter the country through |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Pre-Assigned No. Series` | Code | 20 | Number series of the draft document |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Order No. Series` | Code | 20 | Number series for orders |
| `Pre-Assigned No.` | Code | 20 | Number of the draft document |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Prepayment No. Series` | Code | 20 | Number series for prepayments |
| `Prepayment Invoice` | Boolean |  | Prepayment invoice |
| `Prepayment Order No.` | Code | 20 | Order number of the prepayment |
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Close` | Boolean |  | Close the spend request |
| `Quote No.` | Code | 20 | Quote it was created from |
| `Creditor No.` | Code | 20 | Number that identifies the vendor in payments |
| `Payment Reference` | Code | 50 | Reference text or number for the payment |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Self-Billing Invoice` | Boolean |  | Self-billing |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Remit-to Code` | Code | 20 | Remit-to address: code |
| `Closed` | Boolean |  | No longer open for processing; FlowField, not in SQL, calculated from Vendor Ledger Entry |
| `Remaining Amount` | Decimal |  | Amount that is still open; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Vendor Ledger Entry No.` | Integer |  | Vendor ledger entry number |
| `Invoice Discount Amount` | Decimal |  | Invoice discount amount; FlowField, not in SQL, calculated from Purch. Inv. Line |
| `Cancelled` | Boolean |  | The document has been canceled; FlowField, not in SQL, calculated from Cancelled Document |
| `Corrective` | Boolean |  | Correction document; FlowField, not in SQL, calculated from Cancelled Document |
| `Dispute Status` | Code | 10 | Whether the invoice is disputed |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Buy-from Contact No.` | Code | 20 | Buy-from vendor: contact number |
| `Pay-to Contact No.` | Code | 20 | Pay-to vendor: contact number |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Draft Invoice SystemId` | Guid |  | SystemId of the draft invoice |
| `Recurring Billing` | Boolean |  | Created by subscription billing; added by Subscription Billing |
| `Sustainability Lines Exist` | Boolean |  | Has sustainability lines; FlowField, not in SQL, calculated from Purch. Inv. Line; added by Sustainability |
| `Emission C02` | Decimal |  | CO2 emission; FlowField, not in SQL, calculated from Sustainability Ledger Entry; added by Sustainability |
| `Emission CH4` | Decimal |  | CH4 emission; FlowField, not in SQL, calculated from Sustainability Ledger Entry; added by Sustainability |
| `Emission N2O` | Decimal |  | N2O emission; FlowField, not in SQL, calculated from Sustainability Ledger Entry; added by Sustainability |
| `Energy Consumption` | Decimal |  | Energy consumption; FlowField, not in SQL, calculated from Sustainability Ledger Entry; added by Sustainability |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |
| `Rem. Wthldg. Tax Pre. Amt(LCY)` | Decimal |  | Remaining prepayment withholding tax, in local currency; FlowField, not in SQL, calculated from Withholding Tax Entry; added by Withholding Tax |
| `Paid Wthldg. Tax Pre. Amt(LCY)` | Decimal |  | Prepayment withholding tax paid, in local currency; FlowField, not in SQL, calculated from Withholding Tax Entry; added by Withholding Tax |
| `Tot. Wthldg. Tax Pre. Amt(LCY)` | Decimal |  | Total prepayment withholding tax, in local currency; FlowField, not in SQL, calculated from Withholding Tax Entry; added by Withholding Tax |
| `WHT Actual Vendor No.` | Code | 20 | Number of the actual vendor for withholding tax; added by Withholding Tax |
| `Wthldg. Tax Document Marked` | Boolean |  | Withholding tax document is marked; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Matches Code; Vendor No. = Buy-from Vendor No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Order No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Prepayment No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | Matches No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Remit-to Code` | [`Remit Address`](03-satici.md#remit-address) | Matches Code; Vendor No. = Buy-from Vendor No. |
| `Vendor Ledger Entry No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Matches Entry No. |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Pay-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |

## Purch. Inv. Line

Posted purchase invoice lines

> Table number 123. SQL name: `[COMPANY NAME$Purch_ Inv_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purch_ Inv_ Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account) |
| `No.` | Code | 20 | Number of the item, account or resource (depending on Type) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Unit Price (LCY)` | Decimal |  | Unit sales price, in local currency |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Job No.` | Code | 20 | Project number |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Receipt No.` | Code | 20 | Posted receipt it refers to |
| `Receipt Line No.` | Integer |  | Line on the posted receipt |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Entry Point` | Code | 10 | Port or airport the goods enter the country through |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Blanket Order No.` | Code | 20 | Blanket order it was created from |
| `Blanket Order Line No.` | Integer |  | Line number of the blanket order |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `VAT Identifier` | Code | 20 | Groups lines that have the same VAT rate |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `Prepayment Line` | Boolean |  | The line was created for a prepayment |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Posting Date` | Date |  | Date the entry is posted on |
| `IC Cross-Reference No.` | Code | 50 | Intercompany cross-reference number |
| `Pmt. Discount Amount` | Decimal |  | Payment discount amount |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Line Type` | Enum |  | Project line type (0 blank, 1 Budget, 2 Billable, 3 Both Budget and Billable) |
| `Job Unit Price` | Decimal |  | Project unit price |
| `Job Total Price` | Decimal |  | Total project price |
| `Job Line Amount` | Decimal |  | Project line amount |
| `Job Line Discount Amount` | Decimal |  | Project line discount amount |
| `Job Line Discount %` | Decimal |  | Project line discount (%) |
| `Job Unit Price (LCY)` | Decimal |  | Project unit price, in local currency |
| `Job Total Price (LCY)` | Decimal |  | Total project price, in local currency |
| `Job Line Amount (LCY)` | Decimal |  | Project line amount, in local currency |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Project line discount amount, in local currency |
| `Job Currency Factor` | Decimal |  | Project currency factor |
| `Job Currency Code` | Code | 20 | Project currency code |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Allocation Account No.` | Code | 20 | Number of the allocation account |
| `Alloc. Purch. Line SystemId` | Guid |  | SystemId of the allocated purchase line |
| `Matched Order Lines` | Integer |  | Number of matched order lines; FlowField, not in SQL, calculated from Posted Matched Order Line |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `FA Posting Type` | Enum |  | Fixed asset posting type (0 blank, 1 Acquisition Cost, 2 Maintenance, 4 Appreciation) |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Salvage Value` | Decimal |  | Value left at the end of the depreciation |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
| `Depr. Acquisition Cost` | Boolean |  | Depreciate the acquisition cost |
| `Maintenance Code` | Code | 10 | Type of maintenance done |
| `Insurance No.` | Code | 20 | Insurance policy number |
| `Budgeted FA No.` | Code | 20 | Number of the budgeted fixed asset |
| `Duplicate in Depreciation Book` | Code | 10 | Depreciation book to copy to |
| `Use Duplication List` | Boolean |  | Use the copy list |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Non-Deductible VAT %` | Decimal |  | Non-deductible VAT rate (%) |
| `Non-Deductible VAT Base` | Decimal |  | Part of the base whose VAT cannot be deducted |
| `Non-Deductible VAT Amount` | Decimal |  | Part of the VAT that cannot be deducted |
| `Non-Deductible VAT Diff.` | Decimal |  | Non-deductible VAT difference |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Buy-from Vendor Name` | Text | 100 | Buy-from vendor: vendor name; FlowField, not in SQL, calculated from Vendor |
| `No. of Fixed Asset Cards` | Integer |  | Number of fixed asset cards to create |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Close` | Boolean |  | Close the spend request |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Operation No.` | Code | 10 | Step in the routing |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Prod. Order Line No.` | Integer |  | Production order line number |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to; added by Subscription Billing |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract; added by Subscription Billing |
| `Recurring Billing from` | Date |  | Start of the billed period; added by Subscription Billing |
| `Recurring Billing to` | Date |  | End of the billed period; added by Subscription Billing |
| `Discount` | Boolean |  | Discount line; added by Subscription Billing |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `Emission CO2 Per Unit` | Decimal |  | CO2 emission per unit; added by Sustainability |
| `Emission CH4 Per Unit` | Decimal |  | CH4 emission per unit; added by Sustainability |
| `Emission N2O Per Unit` | Decimal |  | N2O emission per unit; added by Sustainability |
| `Emission CO2` | Decimal |  | CO2 emission; added by Sustainability |
| `Emission CH4` | Decimal |  | CH4 emission; added by Sustainability |
| `Emission N2O` | Decimal |  | N2O emission; added by Sustainability |
| `Energy Source Code` | Code | 20 | Energy source code; added by Sustainability |
| `Renewable Energy` | Boolean |  | Renewable energy; added by Sustainability |
| `Energy Consumption Per Unit` | Decimal |  | Energy consumption per unit; added by Sustainability |
| `Energy Consumption` | Decimal |  | Energy consumption; added by Sustainability |
| `Source of Emission Data` | Enum |  | Source of the emission data (0 blank, 1 Vendor, 2 Calculation, 3 Other); added by Sustainability |
| `Emission Verified` | Boolean |  | Emission is verified; added by Sustainability |
| `CBAM Compliance` | Boolean |  | Complies with the carbon border adjustment mechanism (CBAM); added by Sustainability |
| `Emission Cost per Unit` | Decimal |  | Emission cost per unit; added by Sustainability |
| `Total Emission Cost` | Decimal |  | Total emission cost; added by Sustainability |
| `Fuel/Electricity` | Decimal |  | Amount of fuel/electricity; added by Sustainability |
| `Distance` | Decimal |  | Distance; added by Sustainability |
| `Custom Amount` | Decimal |  | Custom amount; added by Sustainability |
| `Installation Multiplier` | Decimal |  | Installation multiplier; added by Sustainability |
| `Time Factor` | Decimal |  | Time factor; added by Sustainability |
| `CBAM Reported` | Boolean |  | Included in the CBAM report; added by Sustainability |
| `Subc. Prod. Order No.` | Code | 20 | Production order number (subcontracting); added by Subcontracting |
| `Subc. Prod. Order Line No.` | Integer |  | Production order line number (subcontracting); added by Subcontracting |
| `Subc. Routing No.` | Code | 20 | Routing number (subcontracting); added by Subcontracting |
| `Subc. Rtng Reference No.` | Integer |  | Routing reference number (subcontracting); added by Subcontracting |
| `Subc. Operation No.` | Code | 10 | Operation number for subcontracting; added by Subcontracting |
| `Subc. Work Center No.` | Code | 20 | Number of the subcontracting work center; added by Subcontracting |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Withholding tax product posting group; added by Withholding Tax |
| `Automatic Account Group` | Code | 10 | Automatic account group; added by Automatic Account Codes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Document No.` | [`Purch. Inv. Header`](#purch-inv-header) | Matches No. |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Type = Fixed Asset |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Purch. Inv. Line`](#purch-inv-line) | Matches Line No.; Document No. = Document No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Blanket Order No.` | [`Purchase Header`](#purchase-header) | Matches No. |
| `Blanket Order Line No.` | [`Purchase Line`](#purchase-line) | Matches Line No.; Document No. = Blanket Order No. |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Matches Deferral Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Matches Code |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | Matches No. |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No. |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code; when Type = Item |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | Matches No. |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Prod. Order No. |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](25-abonelik.md#vendor-subscription-contract) | Matches No. |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](25-abonelik.md#vend-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Energy Source Code` | [`Sustainability Energy Source`](27-surdurulebilirlik.md#sustainability-energy-source) | Matches No. |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Prod. Order No.; Routing No. = Subc. Routing No.; Routing Reference No. = Subc. Rtng Reference No. |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Matches Code |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | Matches No. |

## Purch. Cr. Memo Hdr.

Posted purchase credit memo headers

> Table number 124. SQL name: `[COMPANY NAME$Purch_ Cr_ Memo Hdr_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purch_ Cr_ Memo Hdr_]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `No.` | Code | 20 | Credit memo number (assigned by the system) |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Pay-to Name` | Text | 100 | Pay-to vendor: name |
| `Pay-to Name 2` | Text | 50 | Pay-to vendor: second name line |
| `Pay-to Address` | Text | 100 | Pay-to vendor: street address |
| `Pay-to Address 2` | Text | 50 | Pay-to vendor: second address line |
| `Pay-to City` | Text | 30 | Pay-to vendor: city |
| `Pay-to Contact` | Text | 100 | Pay-to vendor: contact |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Vendor Posting Group` | Code | 20 | Group that decides the payables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Purchaser Code` | Code | 20 | Purchaser responsible |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Purch. Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Purch. Cr. Memo Line |
| `Amount Including VAT` | Decimal |  | Total with VAT added; FlowField, not in SQL, calculated from Purch. Cr. Memo Line |
| `Vendor Cr. Memo No.` | Code | 35 | Credit memo number of the vendor |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Buy-from Vendor Name` | Text | 100 | Buy-from vendor: vendor name |
| `Buy-from Vendor Name 2` | Text | 50 | Buy-from vendor: second line of the vendor name |
| `Buy-from Address` | Text | 100 | Buy-from vendor: street address |
| `Buy-from Address 2` | Text | 50 | Buy-from vendor: second address line |
| `Buy-from City` | Text | 30 | Buy-from vendor: city |
| `Buy-from Contact` | Text | 100 | Buy-from vendor: contact |
| `Pay-to Post Code` | Code | 20 | Pay-to vendor: postal code |
| `Pay-to County` | Text | 30 | Pay-to vendor: county or state |
| `Pay-to Country/Region Code` | Code | 10 | Pay-to vendor: country/region code |
| `Buy-from Post Code` | Code | 20 | Buy-from vendor: postal code |
| `Buy-from County` | Text | 30 | Buy-from vendor: county or state |
| `Buy-from Country/Region Code` | Code | 10 | Buy-from vendor: country/region code |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Order Address Code` | Code | 10 | Alternative address of the vendor for orders |
| `Entry Point` | Code | 10 | Port or airport the goods enter the country through |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Pre-Assigned No. Series` | Code | 20 | Number series of the draft document |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Pre-Assigned No.` | Code | 20 | Number of the draft document |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Prepmt. Cr. Memo No. Series` | Code | 20 | Number series for prepayment credit memos |
| `Prepayment Credit Memo` | Boolean |  | Prepayment credit memo |
| `Prepayment Order No.` | Code | 20 | Order number of the prepayment |
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Close` | Boolean |  | Close the spend request |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Paid` | Boolean |  | Paid; FlowField, not in SQL, calculated from Vendor Ledger Entry |
| `Remaining Amount` | Decimal |  | Amount that is still open; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Vendor Ledger Entry No.` | Integer |  | Vendor ledger entry number |
| `Invoice Discount Amount` | Decimal |  | Invoice discount amount; FlowField, not in SQL, calculated from Purch. Cr. Memo Line |
| `Cancelled` | Boolean |  | The document has been canceled; FlowField, not in SQL, calculated from Cancelled Document |
| `Corrective` | Boolean |  | Correction document; FlowField, not in SQL, calculated from Cancelled Document |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Buy-from Contact No.` | Code | 20 | Buy-from vendor: contact number |
| `Pay-to Contact No.` | Code | 20 | Pay-to vendor: contact number |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Return Order No.` | Code | 20 | Return order it belongs to |
| `Return Order No. Series` | Code | 20 | Number series for return orders |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Draft Cr. Memo SystemId` | Guid |  | SystemId of the draft credit memo |
| `Recurring Billing` | Boolean |  | Created by subscription billing; added by Subscription Billing |
| `Sustainability Lines Exist` | Boolean |  | Has sustainability lines; FlowField, not in SQL, calculated from Purch. Cr. Memo Line; added by Sustainability |
| `Emission C02` | Decimal |  | CO2 emission; FlowField, not in SQL, calculated from Sustainability Ledger Entry; added by Sustainability |
| `Emission CH4` | Decimal |  | CH4 emission; FlowField, not in SQL, calculated from Sustainability Ledger Entry; added by Sustainability |
| `Emission N2O` | Decimal |  | N2O emission; FlowField, not in SQL, calculated from Sustainability Ledger Entry; added by Sustainability |
| `Energy Consumption` | Decimal |  | Energy consumption; FlowField, not in SQL, calculated from Sustainability Ledger Entry; added by Sustainability |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |
| `Rem. Wthldg. Tax Pre. Amt(LCY)` | Decimal |  | Remaining prepayment withholding tax, in local currency; FlowField, not in SQL, calculated from Withholding Tax Entry; added by Withholding Tax |
| `Paid Wthldg. Tax Pre. Amt(LCY)` | Decimal |  | Prepayment withholding tax paid, in local currency; FlowField, not in SQL, calculated from Withholding Tax Entry; added by Withholding Tax |
| `Tot. Wthldg. Tax Pre. Amt(LCY)` | Decimal |  | Total prepayment withholding tax, in local currency; FlowField, not in SQL, calculated from Withholding Tax Entry; added by Withholding Tax |
| `WHT Actual Vendor No.` | Code | 20 | Number of the actual vendor for withholding tax; added by Withholding Tax |
| `Wthldg. Tax Document Marked` | Boolean |  | Withholding tax document is marked; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Matches Code; Vendor No. = Buy-from Vendor No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Prepmt. Cr. Memo No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | Matches No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Vendor Ledger Entry No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Matches Entry No. |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Pay-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Return Order No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |

## Purch. Cr. Memo Line

Posted purchase credit memo lines

> Table number 125. SQL name: `[COMPANY NAME$Purch_ Cr_ Memo Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purch_ Cr_ Memo Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account) |
| `No.` | Code | 20 | Number of the item, account or resource (depending on Type) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Unit Price (LCY)` | Decimal |  | Unit sales price, in local currency |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Job No.` | Code | 20 | Project number |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Entry Point` | Code | 10 | Port or airport the goods enter the country through |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Blanket Order No.` | Code | 20 | Blanket order it was created from |
| `Blanket Order Line No.` | Integer |  | Line number of the blanket order |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `VAT Identifier` | Code | 20 | Groups lines that have the same VAT rate |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `Prepayment Line` | Boolean |  | The line was created for a prepayment |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Posting Date` | Date |  | Date the entry is posted on |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Pmt. Discount Amount` | Decimal |  | Payment discount amount |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Line Type` | Enum |  | Project line type (0 blank, 1 Budget, 2 Billable, 3 Both Budget and Billable) |
| `Job Unit Price` | Decimal |  | Project unit price |
| `Job Total Price` | Decimal |  | Total project price |
| `Job Line Amount` | Decimal |  | Project line amount |
| `Job Line Discount Amount` | Decimal |  | Project line discount amount |
| `Job Line Discount %` | Decimal |  | Project line discount (%) |
| `Job Unit Price (LCY)` | Decimal |  | Project unit price, in local currency |
| `Job Total Price (LCY)` | Decimal |  | Total project price, in local currency |
| `Job Line Amount (LCY)` | Decimal |  | Project line amount, in local currency |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Project line discount amount, in local currency |
| `Job Currency Factor` | Decimal |  | Project currency factor |
| `Job Currency Code` | Code | 20 | Project currency code |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `FA Posting Type` | Enum |  | Fixed asset posting type (0 blank, 1 Acquisition Cost, 2 Maintenance, 4 Appreciation) |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Salvage Value` | Decimal |  | Value left at the end of the depreciation |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
| `Depr. Acquisition Cost` | Boolean |  | Depreciate the acquisition cost |
| `Maintenance Code` | Code | 10 | Type of maintenance done |
| `Insurance No.` | Code | 20 | Insurance policy number |
| `Budgeted FA No.` | Code | 20 | Number of the budgeted fixed asset |
| `Duplicate in Depreciation Book` | Code | 10 | Depreciation book to copy to |
| `Use Duplication List` | Boolean |  | Use the copy list |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Non-Deductible VAT %` | Decimal |  | Non-deductible VAT rate (%) |
| `Non-Deductible VAT Base` | Decimal |  | Part of the base whose VAT cannot be deducted |
| `Non-Deductible VAT Amount` | Decimal |  | Part of the VAT that cannot be deducted |
| `Non-Deductible VAT Diff.` | Decimal |  | Non-deductible VAT difference |
| `Return Shipment No.` | Code | 20 | Posted return shipment it refers to |
| `Return Shipment Line No.` | Integer |  | Line on the posted return shipment |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Buy-from Vendor Name` | Text | 100 | Buy-from vendor: vendor name; FlowField, not in SQL, calculated from Vendor |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to; added by Subscription Billing |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract; added by Subscription Billing |
| `Recurring Billing from` | Date |  | Start of the billed period; added by Subscription Billing |
| `Recurring Billing to` | Date |  | End of the billed period; added by Subscription Billing |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `Emission CO2 Per Unit` | Decimal |  | CO2 emission per unit; added by Sustainability |
| `Emission CH4 Per Unit` | Decimal |  | CH4 emission per unit; added by Sustainability |
| `Emission N2O Per Unit` | Decimal |  | N2O emission per unit; added by Sustainability |
| `Emission CO2` | Decimal |  | CO2 emission; added by Sustainability |
| `Emission CH4` | Decimal |  | CH4 emission; added by Sustainability |
| `Emission N2O` | Decimal |  | N2O emission; added by Sustainability |
| `Energy Source Code` | Code | 20 | Energy source code; added by Sustainability |
| `Renewable Energy` | Boolean |  | Renewable energy; added by Sustainability |
| `Energy Consumption Per Unit` | Decimal |  | Energy consumption per unit; added by Sustainability |
| `Energy Consumption` | Decimal |  | Energy consumption; added by Sustainability |
| `Source of Emission Data` | Enum |  | Source of the emission data (0 blank, 1 Vendor, 2 Calculation, 3 Other); added by Sustainability |
| `Emission Verified` | Boolean |  | Emission is verified; added by Sustainability |
| `CBAM Compliance` | Boolean |  | Complies with the carbon border adjustment mechanism (CBAM); added by Sustainability |
| `Emission Cost per Unit` | Decimal |  | Emission cost per unit; added by Sustainability |
| `Total Emission Cost` | Decimal |  | Total emission cost; added by Sustainability |
| `Fuel/Electricity` | Decimal |  | Amount of fuel/electricity; added by Sustainability |
| `Distance` | Decimal |  | Distance; added by Sustainability |
| `Custom Amount` | Decimal |  | Custom amount; added by Sustainability |
| `Installation Multiplier` | Decimal |  | Installation multiplier; added by Sustainability |
| `Time Factor` | Decimal |  | Time factor; added by Sustainability |
| `Subc. Prod. Order No.` | Code | 20 | Production order number (subcontracting); added by Subcontracting |
| `Subc. Prod. Order Line No.` | Integer |  | Production order line number (subcontracting); added by Subcontracting |
| `Subc. Routing No.` | Code | 20 | Routing number (subcontracting); added by Subcontracting |
| `Subc. Rtng Reference No.` | Integer |  | Routing reference number (subcontracting); added by Subcontracting |
| `Subc. Operation No.` | Code | 10 | Operation number for subcontracting; added by Subcontracting |
| `Subc. Work Center No.` | Code | 20 | Number of the subcontracting work center; added by Subcontracting |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Withholding tax product posting group; added by Withholding Tax |
| `WHT Paid Amount Incl. VAT` | Decimal |  | Amount paid including VAT (for withholding tax); added by Withholding Tax |
| `WHT Paid VAT` | Decimal |  | VAT paid (for withholding tax); added by Withholding Tax |
| `WHT External Document No.` | Code | 35 | External document number for withholding tax; added by Withholding Tax |
| `Automatic Account Group` | Code | 10 | Automatic account group; added by Automatic Account Codes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Document No.` | [`Purch. Cr. Memo Hdr.`](#purch-cr-memo-hdr) | Matches No. |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Type = Fixed Asset |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Purch. Cr. Memo Line`](#purch-cr-memo-line) | Matches Line No.; Document No. = Document No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Blanket Order No.` | [`Purchase Header`](#purchase-header) | Matches No. |
| `Blanket Order Line No.` | [`Purchase Line`](#purchase-line) | Matches Line No.; Document No. = Blanket Order No. |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Matches Deferral Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Matches Code |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | Matches No. |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No. |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code; when Type = Item |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](25-abonelik.md#vendor-subscription-contract) | Matches No. |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](25-abonelik.md#vend-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Energy Source Code` | [`Sustainability Energy Source`](27-surdurulebilirlik.md#sustainability-energy-source) | Matches No. |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Prod. Order No.; Routing No. = Subc. Routing No.; Routing Reference No. = Subc. Rtng Reference No. |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Matches Code |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | Matches No. |

## Return Shipment Header

Posted return shipment headers (returns to vendors)

> Table number 6650. SQL name: `[COMPANY NAME$Return Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Return Shipment Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `No.` | Code | 20 | Number that identifies the record |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Pay-to Name` | Text | 100 | Pay-to vendor: name |
| `Pay-to Name 2` | Text | 50 | Pay-to vendor: second name line |
| `Pay-to Address` | Text | 100 | Pay-to vendor: street address |
| `Pay-to Address 2` | Text | 50 | Pay-to vendor: second address line |
| `Pay-to City` | Text | 30 | Pay-to vendor: city |
| `Pay-to Contact` | Text | 100 | Pay-to vendor: contact |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Vendor Posting Group` | Code | 20 | Group that decides the payables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Purchaser Code` | Code | 20 | Purchaser responsible |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Purch. Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Buy-from Vendor Name` | Text | 100 | Buy-from vendor: vendor name |
| `Buy-from Vendor Name 2` | Text | 50 | Buy-from vendor: second line of the vendor name |
| `Buy-from Address` | Text | 100 | Buy-from vendor: street address |
| `Buy-from Address 2` | Text | 50 | Buy-from vendor: second address line |
| `Buy-from City` | Text | 30 | Buy-from vendor: city |
| `Buy-from Contact` | Text | 100 | Buy-from vendor: contact |
| `Pay-to Post Code` | Code | 20 | Pay-to vendor: postal code |
| `Pay-to County` | Text | 30 | Pay-to vendor: county or state |
| `Pay-to Country/Region Code` | Code | 10 | Pay-to vendor: country/region code |
| `Buy-from Post Code` | Code | 20 | Buy-from vendor: postal code |
| `Buy-from County` | Text | 30 | Buy-from vendor: county or state |
| `Buy-from Country/Region Code` | Code | 10 | Buy-from vendor: country/region code |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Order Address Code` | Code | 10 | Alternative address of the vendor for orders |
| `Entry Point` | Code | 10 | Port or airport the goods enter the country through |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Buy-from Contact No.` | Code | 20 | Buy-from vendor: contact number |
| `Pay-to Contact No.` | Code | 20 | Pay-to vendor: contact number |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Vendor Authorization No.` | Code | 35 | Return authorization number from the vendor |
| `Return Order No.` | Code | 20 | Return order it belongs to |
| `Return Order No. Series` | Code | 20 | Number series for return orders |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Pay-to Country/Region Code = '' |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Ship-to Country/Region Code = '' |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Buy-from Country/Region Code = '' |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Pay-to Country/Region Code = '' |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Buy-from Country/Region Code = '' |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Ship-to Country/Region Code = '' |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Matches Code; Vendor No. = Buy-from Vendor No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Pay-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Return Order No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |

## Return Shipment Line

Posted return shipment lines (returns to vendors)

> Table number 6651. SQL name: `[COMPANY NAME$Return Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Return Shipment Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Unit Price (LCY)` | Decimal |  | Unit sales price, in local currency |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Item Shpt. Entry No.` | Integer |  | Number of the item entry for the shipment |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Job No.` | Code | 20 | Project number |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Quantity Invoiced` | Decimal |  | Quantity that has been invoiced |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Entry Point` | Code | 10 | Port or airport the goods enter the country through |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Currency Code` | Code | 10 | Currency code (blank: local currency); FlowField, not in SQL, calculated from Return Shipment Header |
| `Blanket Order No.` | Code | 20 | Blanket order it was created from |
| `Blanket Order Line No.` | Integer |  | Line number of the blanket order |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Posting Date` | Date |  | Date the entry is posted on |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `FA Posting Type` | Enum |  | Fixed asset posting type (0 blank, 1 Acquisition Cost, 2 Maintenance, 4 Appreciation) |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Salvage Value` | Decimal |  | Value left at the end of the depreciation |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
| `Depr. Acquisition Cost` | Boolean |  | Depreciate the acquisition cost |
| `Maintenance Code` | Code | 10 | Type of maintenance done |
| `Insurance No.` | Code | 20 | Insurance policy number |
| `Budgeted FA No.` | Code | 20 | Number of the budgeted fixed asset |
| `Duplicate in Depreciation Book` | Code | 10 | Depreciation book to copy to |
| `Use Duplication List` | Boolean |  | Use the copy list |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Return Qty. Shipped Not Invd.` | Decimal |  | Return quantity shipped but not invoiced |
| `Item Charge Base Amount` | Decimal |  | Base amount for item charges |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Return Order No.` | Code | 20 | Return order it belongs to |
| `Return Order Line No.` | Integer |  | Return order line number |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Buy-from Vendor Name` | Text | 100 | Buy-from vendor: vendor name; FlowField, not in SQL, calculated from Vendor |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `Emission CO2 Per Unit` | Decimal |  | CO2 emission per unit; added by Sustainability |
| `Emission CH4 Per Unit` | Decimal |  | CH4 emission per unit; added by Sustainability |
| `Emission N2O Per Unit` | Decimal |  | N2O emission per unit; added by Sustainability |
| `Emission CO2` | Decimal |  | CO2 emission; added by Sustainability |
| `Emission CH4` | Decimal |  | CH4 emission; added by Sustainability |
| `Emission N2O` | Decimal |  | N2O emission; added by Sustainability |
| `Energy Source Code` | Code | 20 | Energy source code; added by Sustainability |
| `Renewable Energy` | Boolean |  | Renewable energy; added by Sustainability |
| `Energy Consumption Per Unit` | Decimal |  | Energy consumption per unit; added by Sustainability |
| `Energy Consumption` | Decimal |  | Energy consumption; added by Sustainability |
| `Source of Emission Data` | Enum |  | Source of the emission data (0 blank, 1 Vendor, 2 Calculation, 3 Other); added by Sustainability |
| `Emission Verified` | Boolean |  | Emission is verified; added by Sustainability |
| `CBAM Compliance` | Boolean |  | Complies with the carbon border adjustment mechanism (CBAM); added by Sustainability |
| `Emission Cost per Unit` | Decimal |  | Emission cost per unit; added by Sustainability |
| `Total Emission Cost` | Decimal |  | Total emission cost; added by Sustainability |
| `Fuel/Electricity` | Decimal |  | Amount of fuel/electricity; added by Sustainability |
| `Distance` | Decimal |  | Distance; added by Sustainability |
| `Custom Amount` | Decimal |  | Custom amount; added by Sustainability |
| `Installation Multiplier` | Decimal |  | Installation multiplier; added by Sustainability |
| `Time Factor` | Decimal |  | Time factor; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Document No.` | [`Return Shipment Header`](#return-shipment-header) | Matches No. |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Type = Fixed Asset |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Return Shipment Line`](#return-shipment-line) | Matches Line No.; Document No. = Document No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Blanket Order No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No. |
| `Blanket Order Line No.` | [`Sales Line`](05-satis.md#sales-line) | Matches Line No.; Document No. = Blanket Order No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Matches Code |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | Matches No. |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No. |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code; when Type = Item |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Energy Source Code` | [`Sustainability Energy Source`](27-surdurulebilirlik.md#sustainability-energy-source) | Matches No. |

## Purchase Header Archive

Headers of archived purchase document versions

> Table number 5109. SQL name: `[COMPANY NAME$Purchase Header Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purchase Header Archive]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `Document Type, No., Doc. No. Occurrence, Version No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order) |
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `No.` | Code | 20 | Number that identifies the record |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Pay-to Name` | Text | 100 | Pay-to vendor: name |
| `Pay-to Name 2` | Text | 50 | Pay-to vendor: second name line |
| `Pay-to Address` | Text | 100 | Pay-to vendor: street address |
| `Pay-to Address 2` | Text | 50 | Pay-to vendor: second address line |
| `Pay-to City` | Text | 30 | Pay-to vendor: city |
| `Pay-to Contact` | Text | 100 | Pay-to vendor: contact |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Order Date` | Date |  | Date the order was placed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Vendor Posting Group` | Code | 20 | Group that decides the payables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Purchaser Code` | Code | 20 | Purchaser responsible |
| `Order Class` | Code | 10 | Order class |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Purch. Comment Line Archive |
| `No. Printed` | Integer |  | Number of times printed |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Receive` | Boolean |  | Receive (posting option) |
| `Invoice` | Boolean |  | Invoice (posting option) |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Purchase Line Archive |
| `Amount Including VAT` | Decimal |  | Total with VAT added; FlowField, not in SQL, calculated from Purchase Line Archive |
| `Receiving No.` | Code | 20 | Number of the receipt to be created |
| `Posting No.` | Code | 20 | Number of the posted document to be created |
| `Last Receiving No.` | Code | 20 | Last receipt number |
| `Last Posting No.` | Code | 20 | Number of the last posted document |
| `Vendor Order No.` | Code | 35 | Order number of the vendor |
| `Vendor Shipment No.` | Code | 35 | Shipment (delivery note) number of the vendor |
| `Vendor Invoice No.` | Code | 35 | Invoice number of the vendor |
| `Vendor Cr. Memo No.` | Code | 35 | Credit memo number of the vendor |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Buy-from Vendor Name` | Text | 100 | Buy-from vendor: vendor name |
| `Buy-from Vendor Name 2` | Text | 50 | Buy-from vendor: second line of the vendor name |
| `Buy-from Address` | Text | 100 | Buy-from vendor: street address |
| `Buy-from Address 2` | Text | 50 | Buy-from vendor: second address line |
| `Buy-from City` | Text | 30 | Buy-from vendor: city |
| `Buy-from Contact` | Text | 100 | Buy-from vendor: contact |
| `Pay-to Post Code` | Code | 20 | Pay-to vendor: postal code |
| `Pay-to County` | Text | 30 | Pay-to vendor: county or state |
| `Pay-to Country/Region Code` | Code | 10 | Pay-to vendor: country/region code |
| `Buy-from Post Code` | Code | 20 | Buy-from vendor: postal code |
| `Buy-from County` | Text | 30 | Buy-from vendor: county or state |
| `Buy-from Country/Region Code` | Code | 10 | Buy-from vendor: country/region code |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Order Address Code` | Code | 10 | Alternative address of the vendor for orders |
| `Entry Point` | Code | 10 | Port or airport the goods enter the country through |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Receiving No. Series` | Code | 20 | Number series for receipts |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Applies-to ID` | Code | 50 | Application mark (entries with the same value are applied together) |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Released, 2 Pending Approval, 3 Pending Prepayment) |
| `Invoice Discount Calculation` | Option |  | How the invoice discount is calculated (0 None, 1 %, 2 Amount) |
| `Invoice Discount Value` | Decimal |  | Value of the invoice discount |
| `Send IC Document` | Boolean |  | Send the intercompany document |
| `IC Status` | Enum |  | Intercompany status (0 New, 1 Pending, 2 Sent) |
| `Buy-from IC Partner Code` | Code | 20 | Buy-from vendor: intercompany partner code |
| `Pay-to IC Partner Code` | Code | 20 | Pay-to vendor: intercompany partner code |
| `IC Reference Document No.` | Code | 20 | Intercompany reference document number |
| `IC Direction` | Enum |  | Intercompany direction (0 Outgoing, 1 Incoming) |
| `Prepayment No.` | Code | 20 | Prepayment invoice number |
| `Last Prepayment No.` | Code | 20 | Last prepayment invoice number |
| `Prepmt. Cr. Memo No.` | Code | 20 | Prepayment credit memo number |
| `Last Prepmt. Cr. Memo No.` | Code | 20 | Last prepayment credit memo number |
| `Prepayment %` | Decimal |  | Prepayment percentage |
| `Prepayment No. Series` | Code | 20 | Number series for prepayments |
| `Compress Prepayment` | Boolean |  | Combine prepayment lines |
| `Prepayment Due Date` | Date |  | Due date of the prepayment |
| `Prepmt. Cr. Memo No. Series` | Code | 20 | Number series for prepayment credit memos |
| `Prepmt. Posting Description` | Text | 100 | Posting description of the prepayment |
| `Prepmt. Pmt. Discount Date` | Date |  | Payment discount date of the prepayment |
| `Prepmt. Payment Terms Code` | Code | 10 | Payment terms code of the prepayment |
| `Prepmt. Payment Discount %` | Decimal |  | Payment discount on the prepayment (%) |
| `No. of Archived Versions` | Integer |  | Number of archived versions; FlowField, not in SQL, calculated from Purchase Header Archive |
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Close` | Boolean |  | Close the spend request |
| `Purchase Quote No.` | Code | 20 | Purchase quote number |
| `Incoming Document Entry No.` | Integer |  | Entry number of the incoming document |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Source Doc. Exists` | Boolean |  | Source document still exists; FlowField, not in SQL, calculated from Purchase Header |
| `Last Archived Date` | DateTime |  | Date last archived; FlowField, not in SQL, calculated from Purchase Header Archive |
| `Interaction Exist` | Boolean |  | Has logged interactions |
| `Time Archived` | Time |  | Time archived |
| `Date Archived` | Date |  | Date archived |
| `Archived By` | Code | 50 | User who archived it |
| `Version No.` | Integer |  | Number of the archived version |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Buy-from Contact No.` | Code | 20 | Buy-from vendor: contact number |
| `Pay-to Contact No.` | Code | 20 | Pay-to vendor: contact number |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Completely Received` | Boolean |  | Completely received; FlowField, not in SQL, calculated from Purchase Line Archive |
| `Posting from Whse. Ref.` | Integer |  | Posted from the warehouse |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |
| `Lead Time Calculation` | DateFormula |  | Lead time formula |
| `Inbound Whse. Handling Time` | DateFormula |  | Handling time for inbound goods |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Vendor Authorization No.` | Code | 35 | Return authorization number from the vendor |
| `Return Shipment No.` | Code | 20 | Posted return shipment it refers to |
| `Return Shipment No. Series` | Code | 20 | Number series for return shipments |
| `Ship` | Boolean |  | Ship (posting option) |
| `Last Return Shipment No.` | Code | 20 | Last return shipment number |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Subc. Location Code` | Code | 10 | Location code of the subcontractor; added by Subcontracting |
| `Subc. Order` | Boolean |  | Whether it is a subcontracting order; FlowField, not in SQL, calculated from Purchase Line; added by Subcontracting |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Last Receiving No.` | [`Purch. Rcpt. Header`](#purch-rcpt-header) | Matches No. |
| `Last Posting No.` | [`Purch. Inv. Header`](#purch-inv-header) | Matches No. |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Matches Code; Vendor No. = Buy-from Vendor No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Receiving No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Buy-from IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Pay-to IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Last Prepayment No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | Matches No. |
| `Last Prepmt. Cr. Memo No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | Matches No. |
| `Prepayment No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Prepmt. Cr. Memo No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Prepmt. Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | Matches No. |
| `Purchase Quote No.` | [`Purchase Header`](#purchase-header) | Matches No.; No. = Purchase Quote No. |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Matches Entry No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Archived By` | [`User`](30-platform.md#user) | Matches User Name |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Pay-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Return Shipment No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Last Return Shipment No.` | [`Return Shipment Header`](#return-shipment-header) | Matches No. |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Subc. Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |

## Purchase Line Archive

Lines of archived purchase document versions

> Table number 5110. SQL name: `[COMPANY NAME$Purchase Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purchase Line Archive]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Document Type, Document No., Doc. No. Occurrence, Version No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order) |
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Outstanding Quantity` | Decimal |  | Quantity not yet shipped or received |
| `Qty. to Invoice` | Decimal |  | Quantity to invoice |
| `Qty. to Receive` | Decimal |  | Quantity to receive |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Quantity Disc. %` | Decimal |  | Quantity discount (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Unit Price (LCY)` | Decimal |  | Unit sales price, in local currency |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Job No.` | Code | 20 | Project number |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Outstanding Amount` | Decimal |  | Amount not yet shipped or received |
| `Qty. Rcd. Not Invoiced` | Decimal |  | Quantity received but not invoiced |
| `Amt. Rcd. Not Invoiced` | Decimal |  | Amount received but not invoiced |
| `Quantity Received` | Decimal |  | Quantity received |
| `Quantity Invoiced` | Decimal |  | Quantity that has been invoiced |
| `Receipt No.` | Code | 20 | Posted receipt it refers to |
| `Receipt Line No.` | Integer |  | Line on the posted receipt |
| `Profit %` | Decimal |  | Profit percentage |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Sales Order No.` | Code | 20 | Sales order it is linked to |
| `Sales Order Line No.` | Integer |  | Line number of the sales order |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Entry Point` | Code | 10 | Port or airport the goods enter the country through |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Outstanding Amount (LCY)` | Decimal |  | Outstanding amount, in local currency |
| `Amt. Rcd. Not Invoiced (LCY)` | Decimal |  | Amount received but not invoiced, in local currency |
| `Blanket Order No.` | Code | 20 | Blanket order it was created from |
| `Blanket Order Line No.` | Integer |  | Line number of the blanket order |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `Inv. Disc. Amount to Invoice` | Decimal |  | Invoice discount amount to invoice |
| `VAT Identifier` | Code | 20 | Groups lines that have the same VAT rate |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `Prepayment %` | Decimal |  | Prepayment percentage |
| `Prepmt. Line Amount` | Decimal |  | Prepayment line amount |
| `Prepmt. Amt. Inv.` | Decimal |  | Prepayment line amount invoiced |
| `Prepmt. Amt. Incl. VAT` | Decimal |  | Prepayment amount including VAT |
| `Prepayment Amount` | Decimal |  | Prepayment amount |
| `Prepmt. VAT Base Amt.` | Decimal |  | Prepayment VAT base |
| `Prepayment VAT %` | Decimal |  | Prepayment VAT rate (%) |
| `Prepmt. VAT Calc. Type` | Enum |  | VAT calculation type for prepayments (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Prepayment VAT Identifier` | Code | 20 | Prepayment VAT identifier |
| `Prepayment Tax Area Code` | Code | 20 | Tax area code of the prepayment |
| `Prepayment Tax Liable` | Boolean |  | Prepayment is liable for sales tax |
| `Prepayment Tax Group Code` | Code | 20 | Tax group code of the prepayment |
| `Prepmt Amt to Deduct` | Decimal |  | Prepayment amount to deduct |
| `Prepmt Amt Deducted` | Decimal |  | Prepayment amount deducted |
| `Prepayment Line` | Boolean |  | The line was created for a prepayment |
| `Prepmt. Amount Inv. Incl. VAT` | Decimal |  | Prepayment amount invoiced including VAT |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Pmt. Discount Amount` | Decimal |  | Payment discount amount |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Line Type` | Enum |  | Project line type (0 blank, 1 Budget, 2 Billable, 3 Both Budget and Billable) |
| `Job Unit Price` | Decimal |  | Project unit price |
| `Job Total Price` | Decimal |  | Total project price |
| `Job Line Amount` | Decimal |  | Project line amount |
| `Job Line Discount Amount` | Decimal |  | Project line discount amount |
| `Job Line Discount %` | Decimal |  | Project line discount (%) |
| `Job Unit Price (LCY)` | Decimal |  | Project unit price, in local currency |
| `Job Total Price (LCY)` | Decimal |  | Total project price, in local currency |
| `Job Line Amount (LCY)` | Decimal |  | Project line amount, in local currency |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Project line discount amount, in local currency |
| `Job Currency Factor` | Decimal |  | Project currency factor |
| `Job Currency Code` | Code | 20 | Project currency code |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Job Remaining Qty.` | Decimal |  | Quantity remaining on the project |
| `Job Remaining Qty. (Base)` | Decimal |  | Quantity remaining on the project (in base unit) |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Returns Deferral Start Date` | Date |  | Deferral start date for returns |
| `Version No.` | Integer |  | Number of the archived version |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Outstanding Qty. (Base)` | Decimal |  | Outstanding quantity (in base unit) |
| `Qty. to Invoice (Base)` | Decimal |  | Quantity to invoice (in base unit) |
| `Qty. to Receive (Base)` | Decimal |  | Quantity to receive (in base unit) |
| `Qty. Rcd. Not Invoiced (Base)` | Decimal |  | Quantity received but not invoiced (in base unit) |
| `Qty. Received (Base)` | Decimal |  | Quantity received (in base unit) |
| `Qty. Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `FA Posting Type` | Enum |  | Fixed asset posting type (0 blank, 1 Acquisition Cost, 2 Maintenance, 4 Appreciation) |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Salvage Value` | Decimal |  | Value left at the end of the depreciation |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
| `Depr. Acquisition Cost` | Boolean |  | Depreciate the acquisition cost |
| `Maintenance Code` | Code | 10 | Type of maintenance done |
| `Insurance No.` | Code | 20 | Insurance policy number |
| `Budgeted FA No.` | Code | 20 | Number of the budgeted fixed asset |
| `Duplicate in Depreciation Book` | Code | 10 | Depreciation book to copy to |
| `Use Duplication List` | Boolean |  | Use the copy list |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Special Order` | Boolean |  | Bought for one specific sales order |
| `Special Order Sales No.` | Code | 20 | Sales number of the special order |
| `Special Order Sales Line No.` | Integer |  | Sales line number of the special order |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Completely Received` | Boolean |  | Completely received |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |
| `Lead Time Calculation` | DateFormula |  | Lead time formula |
| `Inbound Whse. Handling Time` | DateFormula |  | Handling time for inbound goods |
| `Planned Receipt Date` | Date |  | Planned receipt date |
| `Order Date` | Date |  | Date the order was placed |
| `Allow Item Charge Assignment` | Boolean |  | Allow item charge assignment |
| `Return Qty. to Ship` | Decimal |  | Return quantity to ship |
| `Return Qty. to Ship (Base)` | Decimal |  | Return quantity to ship (in base unit) |
| `Return Qty. Shipped Not Invd.` | Decimal |  | Return quantity shipped but not invoiced |
| `Ret. Qty. Shpd Not Invd.(Base)` | Decimal |  | Return quantity shipped but not invoiced (in base unit) |
| `Return Shpd. Not Invd.` | Decimal |  | Return amount shipped but not invoiced |
| `Return Shpd. Not Invd. (LCY)` | Decimal |  | Return amount shipped but not invoiced, in local currency |
| `Return Qty. Shipped` | Decimal |  | Return quantity shipped |
| `Return Qty. Shipped (Base)` | Decimal |  | Return quantity shipped (in base unit) |
| `Non-Deductible VAT %` | Decimal |  | Non-deductible VAT rate (%) |
| `Non-Deductible VAT Base` | Decimal |  | Part of the base whose VAT cannot be deducted |
| `Non-Deductible VAT Amount` | Decimal |  | Part of the VAT that cannot be deducted |
| `Non-Deductible VAT Diff.` | Decimal |  | Non-deductible VAT difference |
| `Return Shipment No.` | Code | 20 | Posted return shipment it refers to |
| `Return Shipment Line No.` | Integer |  | Line on the posted return shipment |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `No. of Fixed Asset Cards` | Integer |  | Number of fixed asset cards to create |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `MPS Order` | Boolean |  | Master production schedule order |
| `Planning Flexibility` | Enum |  | Planning flexibility (0 Unlimited, 1 None) |
| `Safety Lead Time` | DateFormula |  | Extra time added to protect against delays |
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Close` | Boolean |  | Close the spend request |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Operation No.` | Code | 10 | Step in the routing |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Finished` | Boolean |  | Finished |
| `Prod. Order Line No.` | Integer |  | Production order line number |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |
| `Subc. Prod. Order No.` | Code | 20 | Production order number (subcontracting); added by Subcontracting |
| `Subc. Prod. Order Line No.` | Integer |  | Production order line number (subcontracting); added by Subcontracting |
| `Subc. Routing No.` | Code | 20 | Routing number (subcontracting); added by Subcontracting |
| `Subc. Rtng Reference No.` | Integer |  | Routing reference number (subcontracting); added by Subcontracting |
| `Subc. Operation No.` | Code | 10 | Operation number for subcontracting; added by Subcontracting |
| `Subc. Work Center No.` | Code | 20 | Number of the subcontracting work center; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Document No.` | [`Purchase Header Archive`](#purchase-header-archive) | Matches No.; Document Type = Document Type; Version No. = Version No. |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Type = Fixed Asset |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Sales Order No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Drop Shipment = true |
| `Sales Order Line No.` | [`Sales Line`](05-satis.md#sales-line) | Matches Line No.; Document No. = Sales Order No.; when Drop Shipment = true |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Purchase Line Archive`](#purchase-line-archive) | Matches Line No.; Document Type = Document Type; Document No. = Document No.; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `Entry Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Blanket Order No.` | [`Purchase Header`](#purchase-header) | Matches No. |
| `Blanket Order Line No.` | [`Purchase Line`](#purchase-line) | Matches Line No.; Document No. = Blanket Order No. |
| `Prepayment Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Prepayment Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Matches Deferral Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Matches Code |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | Matches No. |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No. |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Matches Code |
| `Special Order Sales No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Special Order = true |
| `Special Order Sales Line No.` | [`Sales Line`](05-satis.md#sales-line) | Matches Line No.; Document No. = Special Order Sales No.; when Special Order = true |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | Matches No. |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Prod. Order No. |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Prod. Order No.; Routing No. = Subc. Routing No.; Routing Reference No. = Subc. Rtng Reference No. |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |

## Purch. Comment Line

Comments on purchase documents

> Table number 43. SQL name: `[COMPANY NAME$Purch_ Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purch_ Comment Line]` in NAV (if that version has it).

**Primary key:** `Document Type, No., Document Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order, 6 Receipt, 7 Posted Invoice, 8 Posted Credit Memo, 9 Posted Return Shipment) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |
| `Document Line No.` | Integer |  | Line in the document it belongs to |

## Item Charge Assignment (Purch)

Assignment of item charges (freight, customs) to purchase lines

> Table number 5805. SQL name: `[COMPANY NAME$Item Charge Assignment (Purch)$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Charge Assignment (Purch)]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `Document Type, Document No., Document Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item Charge No.` | Code | 20 | Item charge such as freight or insurance |
| `Item No.` | Code | 20 | Number of the item card |
| `Description` | Text | 100 | Text that describes the record |
| `Qty. to Assign` | Decimal |  | Quantity to assign |
| `Qty. Assigned` | Decimal |  | Quantity assigned |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Amount to Assign` | Decimal |  | Amount to assign |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order, 6 Receipt, 7 Transfer Receipt, 8 Return Shipment, 9 Sales Shipment, 10 Return Receipt) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Applies-to Doc. Line No.` | Integer |  | Line number in the assigned document |
| `Applies-to Doc. Line Amount` | Decimal |  | Amount of the assigned document line |
| `Qty. to Handle` | Decimal |  | Quantity to handle |
| `Amount to Handle` | Decimal |  | Amount to process |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `CO2e to Assign` | Decimal |  | CO2 equivalent to assign; added by Sustainability |
| `CO2e to Handle` | Decimal |  | CO2 equivalent to handle; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Purchase Header`](#purchase-header) | Matches No.; Document Type = Document Type |
| `Document Line No.` | [`Purchase Line`](#purchase-line) | Matches Line No.; Document Type = Document Type; Document No. = Document No. |
| `Item Charge No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No. |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Applies-to Doc. No.` | [`Purchase Header`](#purchase-header) | Matches No.; when Applies-to Doc. Type = Order |
| `Applies-to Doc. No.` | [`Purch. Rcpt. Header`](#purch-rcpt-header) | Matches No.; when Applies-to Doc. Type = Receipt |
| `Applies-to Doc. No.` | [`Return Shipment Header`](#return-shipment-header) | Matches No.; when Applies-to Doc. Type = Return Shipment |
| `Applies-to Doc. Line No.` | [`Purchase Line`](#purchase-line) | Matches Line No.; Document No. = Applies-to Doc. No.; when Applies-to Doc. Type = Order |
| `Applies-to Doc. Line No.` | [`Purch. Rcpt. Line`](#purch-rcpt-line) | Matches Line No.; Document No. = Applies-to Doc. No.; when Applies-to Doc. Type = Receipt |
| `Applies-to Doc. Line No.` | [`Return Shipment Line`](#return-shipment-line) | Matches Line No.; Document No. = Applies-to Doc. No.; when Applies-to Doc. Type = Return Shipment |

## Over-Receipt Code

Rules for receiving more than was ordered

> Table number 8510. SQL name: `[COMPANY NAME$Over-Receipt Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Over-Receipt Code]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Default` | Boolean |  | Used when nothing else is chosen |
| `Over-Receipt Tolerance %` | Decimal |  | Over-receipt tolerance (%) |
| `Required Approval` | Boolean |  | Approval is required |

## Standard Purchase Code

Sets of reusable purchase lines

> Table number 173. SQL name: `[COMPANY NAME$Standard Purchase Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Purchase Code]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Standard Purchase Line

Reusable purchase lines

> Table number 174. SQL name: `[COMPANY NAME$Standard Purchase Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Purchase Line]` in NAV (if that version has it).

**Primary key:** `Standard Purchase Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Standard Purchase Code` | Code | 10 | Standard purchase code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Amount Excl. VAT` | Decimal |  | Amount excluding VAT |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Standard Purchase Code` | [`Standard Purchase Code`](#standard-purchase-code) | Matches Code |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Standard Vendor Purchase Code

Standard purchase line sets linked to vendors

> Table number 175. SQL name: `[COMPANY NAME$Standard Vendor Purchase Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Vendor Purchase Code]` in NAV (if that version has it).

**Primary key:** `Vendor No., Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Insert Rec. Lines On Quotes` | Option |  | Do not copy recurring lines to quotes (0 Manual, 1 Automatic, 2 Always Ask) |
| `Insert Rec. Lines On Orders` | Option |  | Do not copy recurring lines to orders (0 Manual, 1 Automatic, 2 Always Ask) |
| `Insert Rec. Lines On Invoices` | Option |  | Do not copy recurring lines to invoices (0 Manual, 1 Automatic, 2 Always Ask) |
| `Insert Rec. Lines On Cr. Memos` | Option |  | Do not copy recurring lines to credit memos (0 Manual, 1 Automatic, 2 Always Ask) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Code` | [`Standard Purchase Code`](#standard-purchase-code) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Purchase Prepayment %

Prepayment percentages for purchases

> Table number 460. SQL name: `[COMPANY NAME$Purchase Prepayment _$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purchase Prepayment _]` in NAV (if that version has it).

**Primary key:** `Item No., Vendor No., Starting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Prepayment %` | Decimal |  | Prepayment percentage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |

## Purchases & Payables Setup

Purchases and payables setup (single row)

> Table number 312. SQL name: `[COMPANY NAME$Purchases & Payables Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purchases & Payables Setup]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Discount Posting` | Option |  | Rule for posting discounts (0 No Discounts, 1 Invoice Discounts, 2 Line Discounts, 3 All Discounts) |
| `Receipt on Invoice` | Boolean |  | Receive when the invoice is posted |
| `Invoice Rounding` | Boolean |  | Round invoice amounts |
| `Ext. Doc. No. Mandatory` | Boolean |  | External document number is mandatory |
| `Vendor Nos.` | Code | 20 | Number series for vendors |
| `Quote Nos.` | Code | 20 | Number series for quotes |
| `Order Nos.` | Code | 20 | Number series for orders |
| `Invoice Nos.` | Code | 20 | Number series for invoices |
| `Posted Invoice Nos.` | Code | 20 | Number series for posted invoices |
| `Credit Memo Nos.` | Code | 20 | Number series for credit memos |
| `Posted Credit Memo Nos.` | Code | 20 | Number series for posted credit memos |
| `Posted Receipt Nos.` | Code | 20 | Number series for posted receipts |
| `Posted Self-Billing Inv. Nos.` | Code | 20 | Posting number series for self-billing |
| `Blanket Order Nos.` | Code | 20 | Number series for blanket orders |
| `Calc. Inv. Discount` | Boolean |  | Calculate the invoice discount automatically |
| `Appln. between Currencies` | Option |  | Rule for application between currencies (0 None, 1 EMU, 2 All) |
| `Copy Comments Blanket to Order` | Boolean |  | Copy comments from the blanket order to the order |
| `Copy Comments Order to Invoice` | Boolean |  | Copy comments from the order to the invoice |
| `Copy Comments Order to Receipt` | Boolean |  | Copy comments from the order to the receipt |
| `Allow VAT Difference` | Boolean |  | Allow VAT differences |
| `Calc. Inv. Disc. per VAT ID` | Boolean |  | Calculate the invoice discount per VAT identifier |
| `Posted Prepmt. Inv. Nos.` | Code | 20 | Number series for posted prepayment invoices |
| `Posted Prepmt. Cr. Memo Nos.` | Code | 20 | Number series for posted prepayment credit memos |
| `Check Prepmt. when Posting` | Boolean |  | Check prepayments when posting |
| `Prepmt. Auto Update Frequency` | Option |  | How often the prepayment status is updated (0 Never, 1 Daily, 2 Weekly) |
| `Default Posting Date` | Enum |  | Default posting date (0 Work Date, 1 No Date) |
| `Default Qty. to Receive` | Option |  | Default quantity to receive (0 Remainder, 1 Blank) |
| `Post with Job Queue` | Boolean |  | Post with the job queue |
| `Job Queue Category Code` | Code | 10 | Jobs in the same category do not run at the same time |
| `Job Queue Priority for Post` | Integer |  | Priority of the posting job |
| `Post & Print with Job Queue` | Boolean |  | Post and print with the job queue |
| `Job Q. Prio. for Post & Print` | Integer |  | Priority of the post-and-print job |
| `Notify On Success` | Boolean |  | Notify on success |
| `Allow Document Deletion Before` | Date |  | Documents before this date can be deleted |
| `Report Output Type` | Enum |  | Report output type (0 PDF, 3 Print) |
| `Document Default Line Type` | Enum |  | Default line type on documents (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account) |
| `Default G/L Account Quantity` | Boolean |  | Quantity defaults to 1 on G/L account lines |
| `Archive Quotes` | Option |  | Archive quotes (0 Never, 1 Question, 2 Always) |
| `Archive Orders` | Boolean |  | Archive orders |
| `Archive Blanket Orders` | Boolean |  | Archive blanket orders |
| `Archive Return Orders` | Boolean |  | Archive return orders |
| `Ignore Updated Addresses` | Boolean |  | Do not ask about address changes from the card |
| `Create Item from Item No.` | Boolean |  | Create an item card when an item number is entered; to be removed |
| `Copy Vendor Name to Entries` | Boolean |  | Copy the vendor name to entries |
| `Copy Inv. No. To Pmt. Ref.` | Boolean |  | Copy the invoice number to the payment reference |
| `Disable Search by Name` | Boolean |  | Turn off search by name |
| `Allow Multiple Posting Groups` | Boolean |  | Lets one card use more than one posting group |
| `Check Multiple Posting Groups` | Enum |  | Check multiple posting groups |
| `P. Invoice Template Name` | Code | 10 | Journal template for purchase invoices |
| `P. Cr. Memo Template Name` | Code | 10 | Journal template for purchase credit memos |
| `P. Prep. Inv. Template Name` | Code | 10 | Journal template for purchase prepayment invoices |
| `P. Prep. Cr.Memo Template Name` | Code | 10 | Journal template for purchase prepayment credit memos |
| `IC Purch. Invoice Templ. Name` | Code | 10 | Journal template for intercompany purchase invoices |
| `IC Purch. Cr. Memo Templ. Name` | Code | 10 | Journal template for intercompany purchase credit memos |
| `Copy Line Descr. to G/L Entry` | Boolean |  | Copy the line description to the G/L entry |
| `Debit Acc. for Non-Item Lines` | Code | 20 | Debit account for non-inventory lines |
| `Credit Acc. for Non-Item Lines` | Code | 20 | Credit account for non-inventory lines |
| `Auto Post Non-Invt. via Whse.` | Enum |  | Post non-inventory lines with the warehouse document (0 None, 1 Attached/Assigned, 2 All) |
| `Posted Return Shpt. Nos.` | Code | 20 | Number series for posted return shipments |
| `Copy Cmts Ret.Ord. to Ret.Shpt` | Boolean |  | Copy comments from the return order to the return shipment |
| `Copy Cmts Ret.Ord. to Cr. Memo` | Boolean |  | Copy comments from the return order to the credit memo |
| `Return Order Nos.` | Code | 20 | Number series for return orders |
| `Return Shipment on Credit Memo` | Boolean |  | Create a return shipment when a credit memo is posted |
| `Exact Cost Reversing Mandatory` | Boolean |  | Exact cost reversal is mandatory |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Price List Nos.` | Code | 20 | Number series for price lists |
| `Allow Editing Active Price` | Boolean |  | Allow active prices to be edited |
| `Default Price List Code` | Code | 20 | Default price list code |
| `Link Doc. Date To Posting Date` | Boolean |  | Link the document date to the posting date |
| `Posting Date Check on Posting` | Boolean |  | Ask to confirm the posting date when posting |
| `Check Doc. Total Amounts` | Boolean |  | Check document totals |
| `Wthldg. Tax Certificate Nos.` | Code | 20 | Number series for withholding tax certificates; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Vendor Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Quote Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Receipt Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Self-Billing Inv. Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Blanket Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Prepmt. Inv. Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Prepmt. Cr. Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Job Queue Category Code` | [`Job Queue Category`](21-sistem.md#job-queue-category) | Matches Code |
| `P. Invoice Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `P. Cr. Memo Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `P. Prep. Inv. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `P. Prep. Cr.Memo Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `IC Purch. Invoice Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `IC Purch. Cr. Memo Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Debit Acc. for Non-Item Lines` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Credit Acc. for Non-Item Lines` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Posted Return Shpt. Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Return Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Price List Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Default Price List Code` | [`Price List Header`](07-fiyat.md#price-list-header) | Matches Code |
| `Wthldg. Tax Certificate Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Purch. Comment Line Archive

Comments on archived purchase documents

> Table number 5125. SQL name: `[COMPANY NAME$Purch_ Comment Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purch_ Comment Line Archive]` in NAV (if that version has it).

**Primary key:** `Document Type, No., Doc. No. Occurrence, Version No., Document Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order, 6 Receipt, 7 Posted Invoice, 8 Posted Credit Memo, 9 Posted Return Shipment) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Version No.` | Integer |  | Number of the archived version |
