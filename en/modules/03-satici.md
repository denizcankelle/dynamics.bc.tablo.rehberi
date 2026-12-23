# Vendors and Payables

[← Home](../README.md) · [Türkçe](../../moduller/03-satici.md) · 10 tables

| Table | Description |
|---|---|
| [`Vendor`](#vendor) | Vendor (supplier) card |
| [`Vendor Ledger Entry`](#vendor-ledger-entry) | Vendor ledger entries (accounts payable) |
| [`Detailed Vendor Ledg. Entry`](#detailed-vendor-ledg-entry) | Details of vendor ledger entries: initial amount, application, exchange difference, discount |
| [`Vendor Posting Group`](#vendor-posting-group) | Vendor posting groups and their payables accounts |
| [`Alt. Vendor Posting Group`](#alt-vendor-posting-group) | Groups that can be used in place of a vendor group |
| [`Vendor Bank Account`](#vendor-bank-account) | Bank accounts of vendors |
| [`Order Address`](#order-address) | Order addresses of vendors |
| [`Remit Address`](#remit-address) | Remit-to addresses of vendors |
| [`Vendor Invoice Disc.`](#vendor-invoice-disc) | Invoice discount terms for vendors |
| [`Vendor Templ.`](#vendor-templ) | Templates for creating new vendors |

## Vendor

Vendor (supplier) card

> Table number 23. SQL name: `[COMPANY NAME$Vendor$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Vendor]` in NAV (if that version has it).

> The balance (`Balance (LCY)`) is a FlowField and has no SQL column. Sum `Amount (LCY)` in `Detailed Vendor Ledg. Entry`; the program shows it with the opposite sign.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number of the vendor card |
| `Name` | Text | 100 | Name shown for the record |
| `Search Name` | Code | 100 | Alternative name used when searching |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Contact` | Text | 100 | Name of the contact person |
| `Phone No.` | Text | 30 | Phone |
| `Telex No.` | Text | 20 | Telex number (old field) |
| `Our Account No.` | Text | 20 | Our account number with the other party |
| `Territory Code` | Code | 10 | Sales territory it belongs to |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Budgeted Amount` | Decimal |  | Amount planned in the budget |
| `Vendor Posting Group` | Code | 20 | Group that decides the payables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Registration Number` | Text | 50 | Official registration number of the company |
| `Statistics Group` | Integer |  | Group used in statistics |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Fin. Charge Terms Code` | Code | 10 | Finance charge terms code |
| `Purchaser Code` | Code | 20 | Purchaser responsible |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Comment Line |
| `Blocked` | Enum |  | Not allowed to be used in new transactions (0 blank, 1 Payment, 2 All) |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Priority` | Integer |  | Order of importance |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Format Region` | Text | 80 | Region for number and date formats |
| `First Transaction Date` | Date |  | Date of the first transaction; FlowField, not in SQL, calculated from Vendor Ledger Entry |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |
| `Last Date Modified` | Date |  | Date last changed |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Balance` | Decimal |  | Balance; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Balance (LCY)` | Decimal |  | Balance, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Net Change` | Decimal |  | Net change in the period; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Net Change (LCY)` | Decimal |  | Net change in the period, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Purchases (LCY)` | Decimal |  | Purchase amount, in local currency; FlowField, not in SQL, calculated from Vendor Ledger Entry |
| `Inv. Discounts (LCY)` | Decimal |  | Invoice discounts, in local currency; FlowField, not in SQL, calculated from Vendor Ledger Entry |
| `Pmt. Discounts (LCY)` | Decimal |  | Payment discounts, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Balance Due` | Decimal |  | Balance due; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Balance Due (LCY)` | Decimal |  | Balance due, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Payments` | Decimal |  | Payments; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Invoice Amounts` | Decimal |  | Invoice amounts; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Cr. Memo Amounts` | Decimal |  | Amounts of credit memos; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Finance Charge Memo Amounts` | Decimal |  | Amount of finance charge memos; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Payments (LCY)` | Decimal |  | Payments, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Inv. Amounts (LCY)` | Decimal |  | Invoice amounts, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Cr. Memo Amounts (LCY)` | Decimal |  | Amounts of credit memos, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Fin. Charge Memo Amounts (LCY)` | Decimal |  | Amount of finance charge memos, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Outstanding Orders` | Decimal |  | Amount on open orders; FlowField, not in SQL, calculated from Purchase Line |
| `Amt. Rcd. Not Invoiced` | Decimal |  | Amount received but not invoiced; FlowField, not in SQL, calculated from Purchase Line |
| `Application Method` | Enum |  | Application method (0 Manual, 1 Apply to Oldest) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Fax No.` | Text | 30 | Fax |
| `Telex Answer Back` | Text | 20 | Telex answer back code |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `GLN` | Code | 13 | Global Location Number (GLN) |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `EORI Number` | Text | 40 | EORI (customs) number |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Debit Amount (LCY)` | Decimal |  | Debit amount, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Credit Amount (LCY)` | Decimal |  | Credit amount, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `Reminder Amounts` | Decimal |  | Reminder amounts; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Reminder Amounts (LCY)` | Decimal |  | Reminder amounts, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Currency Filter` | Code | 10 | Filter on currencies; FlowFilter, not in SQL |
| `Outstanding Orders (LCY)` | Decimal |  | Amount on open orders, in local currency; FlowField, not in SQL, calculated from Purchase Line |
| `Amt. Rcd. Not Invoiced (LCY)` | Decimal |  | Amount received but not invoiced, in local currency; FlowField, not in SQL, calculated from Purchase Line |
| `Block Payment Tolerance` | Boolean |  | Block payment tolerance |
| `Pmt. Disc. Tolerance (LCY)` | Decimal |  | Payment discount tolerance, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Pmt. Tolerance (LCY)` | Decimal |  | Payment tolerance, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Refunds` | Decimal |  | Refunds; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Refunds (LCY)` | Decimal |  | Refunds, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Other Amounts` | Decimal |  | Other amounts; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Other Amounts (LCY)` | Decimal |  | Other amounts, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Prepayment %` | Decimal |  | Prepayment percentage |
| `Outstanding Invoices` | Decimal |  | Amount of unposted invoices; FlowField, not in SQL, calculated from Purchase Line |
| `Outstanding Invoices (LCY)` | Decimal |  | Amount of unposted invoices, in local currency; FlowField, not in SQL, calculated from Purchase Line |
| `Pay-to No. Of Archived Doc.` | Integer |  | Pay-to vendor: number of archived documents; FlowField, not in SQL, calculated from Purchase Header Archive |
| `Buy-from No. Of Archived Doc.` | Integer |  | Buy-from vendor: number of archived documents; FlowField, not in SQL, calculated from Purchase Header Archive |
| `Partner Type` | Enum |  | Partner type (0 blank, 1 Company, 2 Person) |
| `Intrastat Partner Type` | Enum |  | Intrastat partner type (0 blank, 1 Company, 2 Person) |
| `Exclude from Pmt. Practices` | Boolean |  | Excluded from the payment practices report |
| `Company Size Code` | Code | 20 | Company size code |
| `Image` | Media |  | Image (media) |
| `Privacy Blocked` | Boolean |  | Blocked for privacy reasons |
| `Disable Search by Name` | Boolean |  | Turn off search by name |
| `Creditor No.` | Code | 20 | Number that identifies the vendor in payments |
| `Allow Multiple Posting Groups` | Boolean |  | Lets one card use more than one posting group |
| `Self-Billing Agreement` | Boolean |  | Self-billing agreement |
| `Self-Billing Invoice Nos.` | Code | 20 | Number series for self-billing |
| `Preferred Bank Account Code` | Code | 20 | Code of the preferred bank account |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Cash Flow Payment Terms Code` | Code | 10 | Payment terms code for cash flow |
| `Primary Contact No.` | Code | 20 | Number of the primary contact |
| `Mobile Phone No.` | Text | 30 | Mobile phone |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Lead Time Calculation` | DateFormula |  | Lead time formula |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `No. of Pstd. Receipts` | Integer |  | Number of posted receipts; FlowField, not in SQL, calculated from Purch. Rcpt. Header |
| `No. of Pstd. Invoices` | Integer |  | Number of posted invoices; FlowField, not in SQL, calculated from Purch. Inv. Header |
| `No. of Pstd. Return Shipments` | Integer |  | Number of posted return shipments; FlowField, not in SQL, calculated from Return Shipment Header |
| `No. of Pstd. Credit Memos` | Integer |  | Number of posted credit memos; FlowField, not in SQL, calculated from Purch. Cr. Memo Hdr. |
| `Pay-to No. of Orders` | Integer |  | Pay-to vendor: number of orders; FlowField, not in SQL, calculated from Purchase Header |
| `Pay-to No. of Invoices` | Integer |  | Pay-to vendor: number of invoices; FlowField, not in SQL, calculated from Purchase Header |
| `Pay-to No. of Return Orders` | Integer |  | Pay-to vendor: number of return orders; FlowField, not in SQL, calculated from Purchase Header |
| `Pay-to No. of Credit Memos` | Integer |  | Pay-to vendor: number of credit memos; FlowField, not in SQL, calculated from Purchase Header |
| `Pay-to No. of Pstd. Receipts` | Integer |  | Pay-to vendor: number of posted receipts; FlowField, not in SQL, calculated from Purch. Rcpt. Header |
| `Pay-to No. of Pstd. Invoices` | Integer |  | Pay-to vendor: number of posted invoices; FlowField, not in SQL, calculated from Purch. Inv. Header |
| `Pay-to No. of Pstd. Return S.` | Integer |  | Pay-to vendor: number of posted return shipments; FlowField, not in SQL, calculated from Return Shipment Header |
| `Pay-to No. of Pstd. Cr. Memos` | Integer |  | Pay-to vendor: number of posted credit memos; FlowField, not in SQL, calculated from Purch. Cr. Memo Hdr. |
| `No. of Quotes` | Integer |  | Number of quotes; FlowField, not in SQL, calculated from Purchase Header |
| `No. of Blanket Orders` | Integer |  | Number of blanket orders; FlowField, not in SQL, calculated from Purchase Header |
| `No. of Orders` | Integer |  | Number of orders; FlowField, not in SQL, calculated from Purchase Header |
| `No. of Invoices` | Integer |  | Number of invoices; FlowField, not in SQL, calculated from Purchase Header |
| `No. of Return Orders` | Integer |  | Number of return orders; FlowField, not in SQL, calculated from Purchase Header |
| `No. of Credit Memos` | Integer |  | Number of credit memos; FlowField, not in SQL, calculated from Purchase Header |
| `No. of Order Addresses` | Integer |  | Number of order addresses; FlowField, not in SQL, calculated from Order Address |
| `Pay-to No. of Quotes` | Integer |  | Pay-to vendor: number of quotes; FlowField, not in SQL, calculated from Purchase Header |
| `Pay-to No. of Blanket Orders` | Integer |  | Pay-to vendor: number of blanket orders; FlowField, not in SQL, calculated from Purchase Header |
| `No. of Incoming Documents` | Integer |  | Number of incoming documents; FlowField, not in SQL, calculated from Incoming Document |
| `Base Calendar Code` | Code | 10 | Calendar that defines working days |
| `Document Sending Profile` | Code | 20 | How documents are sent: printer, email, e-document |
| `Validate EU Vat Reg. No.` | Boolean |  | Validate the EU VAT registration number |
| `Copy Buy-from Add. to Qte From` | Enum |  | Where the vendor address on quotes is copied from (0 Company, 1 Person) |
| `Currency Id` | Guid |  | SystemId of the currency |
| `Payment Terms Id` | Guid |  | SystemId of the payment terms |
| `Payment Method Id` | Guid |  | SystemId of the payment method |
| `Over-Receipt Code` | Code | 20 | Rule that allows receiving more than ordered |
| `Receipt on Invoice Policy` | Enum |  | Receipt handling for invoices (0 Manual, 1 Automatic) |
| `Receive E-Document To` | Enum |  | What incoming e-documents are turned into; added by E-Document Core |
| `Use Reg. No. in E-Document` | Boolean |  | Use the registration number in e-documents; added by E-Document Core |
| `Vendor Contracts` | Integer |  | Number of vendor contracts; FlowField, not in SQL, calculated from Vendor Subscription Contract; added by Subscription Billing |
| `Sust. Cert. No.` | Code | 50 | Number of the sustainability certificate; added by Sustainability |
| `Sust. Cert. Name` | Text | 100 | Name of the sustainability certificate; added by Sustainability |
| `Carbon Pricing Paid` | Boolean |  | Carbon price already paid; added by Sustainability |
| `Default Trans. Type` | Code | 10 | Default transaction type (Intrastat); added by Intrastat Core |
| `Default Trans. Type - Return` | Code | 10 | Default transaction type for returns (Intrastat); added by Intrastat Core |
| `Def. Transport Method` | Code | 10 | Default transport method; added by Intrastat Core |
| `Subc. Location Code` | Code | 10 | Location code of the subcontractor; added by Subcontracting |
| `Subc. Linked to Work Center` | Boolean |  | Linked to a subcontracting work center; FlowField, not in SQL, calculated from Work Center; added by Subcontracting |
| `Subc. Work Center No.` | Code | 20 | Number of the subcontracting work center; added by Subcontracting |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |
| `Withholding Tax Reg. ID` | Text | 20 | Withholding tax registration ID; added by Withholding Tax |
| `Withholding Tax Liable` | Boolean |  | Subject to withholding tax; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Territory Code` | [`Territory`](20-genel.md#territory) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](#vendor-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](02-musteri.md#finance-charge-terms) | Matches Code |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Invoice Disc. Code` | [`Vendor`](#vendor) | Matches No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Pay-to Vendor No.` | [`Vendor`](#vendor) | Matches No. |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Self-Billing Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Preferred Bank Account Code` | [`Vendor Bank Account`](#vendor-bank-account) | Matches Code; Vendor No. = No. |
| `Cash Flow Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Primary Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Base Calendar Code` | [`Base Calendar`](20-genel.md#base-calendar) | Matches Code |
| `Document Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Matches Code |
| `Currency Id` | [`Currency`](01-finans.md#currency) | Matches SystemId |
| `Payment Terms Id` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches SystemId |
| `Payment Method Id` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches SystemId |
| `Over-Receipt Code` | [`Over-Receipt Code`](06-satinalma.md#over-receipt-code) | Matches Code |
| `Sust. Cert. No.` | [`Sustainability Certificate`](27-surdurulebilirlik.md#sustainability-certificate) | Matches No. |
| `Default Trans. Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Default Trans. Type - Return` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Def. Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Subc. Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No.; Subcontractor No. = No. |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |

## Vendor Ledger Entry

Vendor ledger entries (accounts payable)

> Table number 25. SQL name: `[COMPANY NAME$Vendor Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Vendor Ledger Entry]` in NAV (if that version has it).

> Amounts owed to the vendor are negative; payments to the vendor are positive.

> Amount and remaining amount are FlowFields. In SQL, calculate them from `Detailed Vendor Ledg. Entry`.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Payment Practices `$64977288-facd-4b48-aaaa-bb0e288edfb3`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Vendor Name` | Text | 100 | Vendor name |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Remaining Amount` | Decimal |  | Amount that is still open; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Original Amt. (LCY)` | Decimal |  | Original amount, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Remaining Amt. (LCY)` | Decimal |  | Remaining amount, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Amount (LCY)` | Decimal |  | Amount, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Purchase (LCY)` | Decimal |  | Purchase amount, in local currency |
| `Inv. Discount (LCY)` | Decimal |  | Invoice discount, in local currency |
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `Vendor Posting Group` | Code | 20 | Group that decides the payables account |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Purchaser Code` | Code | 20 | Purchaser responsible |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Open` | Boolean |  | Whether it is open |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Original Pmt. Disc. Possible` | Decimal |  | Original possible payment discount |
| `Pmt. Disc. Rcd.(LCY)` | Decimal |  | Payment discount received, in local currency |
| `Orig. Pmt. Disc. Possible(LCY)` | Decimal |  | Payment discount originally possible, in local currency |
| `Positive` | Boolean |  | Whether the amount is positive |
| `Closed by Entry No.` | Integer |  | Number of the entry that closed it |
| `Closed at Date` | Date |  | Closing date |
| `Closed by Amount` | Decimal |  | Amount applied |
| `Applies-to ID` | Code | 50 | Application mark (entries with the same value are applied together) |
| `Journal Templ. Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Closed by Amount (LCY)` | Decimal |  | Amount applied, in local currency |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Debit Amount (LCY)` | Decimal |  | Debit amount, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Credit Amount (LCY)` | Decimal |  | Credit amount, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Closed by Currency Code` | Code | 10 | Currency of the closing entry |
| `Closed by Currency Amount` | Decimal |  | Amount in the currency of the closing entry |
| `Adjusted Currency Factor` | Decimal |  | Adjusted exchange rate factor |
| `Original Currency Factor` | Decimal |  | Original currency factor |
| `Original Amount` | Decimal |  | Amount when the entry was created; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Remaining Pmt. Disc. Possible` | Decimal |  | Remaining possible payment discount |
| `Pmt. Disc. Tolerance Date` | Date |  | Payment discount tolerance date |
| `Max. Payment Tolerance` | Decimal |  | Maximum payment tolerance |
| `Accepted Payment Tolerance` | Decimal |  | Accepted payment tolerance |
| `Accepted Pmt. Disc. Tolerance` | Boolean |  | Payment discount tolerance was accepted |
| `Pmt. Tolerance (LCY)` | Decimal |  | Payment tolerance, in local currency |
| `Amount to Apply` | Decimal |  | Amount to apply |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Applying Entry` | Boolean |  | Entry that closed it |
| `Reversed` | Boolean |  | The entry has been reversed |
| `Reversed by Entry No.` | Integer |  | Number of the entry that reverses this one |
| `Reversed Entry No.` | Integer |  | Number of the entry that was reversed |
| `Prepayment` | Boolean |  | Prepayment (advance) |
| `G/L Register No.` | Integer |  | Number of the G/L register |
| `Creditor No.` | Code | 20 | Number that identifies the vendor in payments |
| `Payment Reference` | Code | 50 | Reference text or number for the payment |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Applies-to Ext. Doc. No.` | Code | 35 | External number of the document to apply to |
| `Invoice Received Date` | Date |  | Date the invoice was received |
| `Recipient Bank Account` | Code | 20 | Recipient's bank account |
| `Message to Recipient` | Text | 140 | Message to the recipient |
| `Exported to Payment File` | Boolean |  | Exported to a payment file |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Remit-to Code` | Code | 20 | Remit-to address: code |
| `Dispute Status` | Code | 10 | Whether the invoice is disputed |
| `Recurring Billing` | Boolean |  | Created by subscription billing; added by Subscription Billing |
| `SCF Payment Date` | Date |  | Supply chain finance payment date; added by Payment Practices |
| `Rem. Amt for Withholding Tax` | Decimal |  | Remaining amount for withholding tax; added by Withholding Tax |
| `WHT Rem. Amt` | Decimal |  | Remaining amount for withholding tax; added by Withholding Tax |
| `Withholding Tax Amount` | Decimal |  | Withholding tax amount; FlowField, not in SQL, calculated from Withholding Tax Entry; added by Withholding Tax |
| `Withholding Tax Amount (LCY)` | Decimal |  | Withholding tax amount, in local currency; FlowField, not in SQL, calculated from Withholding Tax Entry; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Vendor No.` | [`Vendor`](#vendor) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Buy-from Vendor No.` | [`Vendor`](#vendor) | Matches No. |
| `Vendor Posting Group` | [`Vendor Posting Group`](#vendor-posting-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Closed by Entry No.` | [`Vendor Ledger Entry`](#vendor-ledger-entry) | Matches Entry No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Transaction No.` | [`G/L Transaction`](01-finans.md#gl-transaction) | Matches No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Closed by Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Reversed by Entry No.` | [`Vendor Ledger Entry`](#vendor-ledger-entry) | Matches Entry No. |
| `Reversed Entry No.` | [`Vendor Ledger Entry`](#vendor-ledger-entry) | Matches Entry No. |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | Matches No. |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Recipient Bank Account` | [`Vendor Bank Account`](#vendor-bank-account) | Matches Code; Vendor No. = Vendor No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Remit-to Code` | [`Remit Address`](#remit-address) | Matches Code; Vendor No. = Vendor No. |

## Detailed Vendor Ledg. Entry

Details of vendor ledger entries: initial amount, application, exchange difference, discount

> Table number 380. SQL name: `[COMPANY NAME$Detailed Vendor Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Detailed Vendor Ledg_ Entry]` in NAV (if that version has it).

> Rows with `Ledger Entry Amount` = 1 give the amount of the main entry; the sum of all rows gives the remaining amount.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Vendor Ledger Entry No.` | Integer |  | Vendor ledger entry number |
| `Entry Type` | Enum |  | Detail type (code list: Entry Type) |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Debit Amount (LCY)` | Decimal |  | Debit amount, in local currency |
| `Credit Amount (LCY)` | Decimal |  | Credit amount, in local currency |
| `Initial Entry Due Date` | Date |  | Due date of the initial entry |
| `Initial Entry Global Dim. 1` | Code | 20 | Global dimension 1 of the initial entry |
| `Initial Entry Global Dim. 2` | Code | 20 | Global dimension 2 of the initial entry |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Initial Document Type` | Enum |  | Document type of the initial entry (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applied Vend. Ledger Entry No.` | Integer |  | Number of the applied vendor entry |
| `Unapplied` | Boolean |  | Unapplied |
| `Unapplied by Entry No.` | Integer |  | Number of the entry that undid the application |
| `Remaining Pmt. Disc. Possible` | Decimal |  | Remaining possible payment discount |
| `Max. Payment Tolerance` | Decimal |  | Maximum payment tolerance |
| `Tax Jurisdiction Code` | Code | 10 | Authority the sales tax is paid to |
| `Application No.` | Integer |  | Application number |
| `Ledger Entry Amount` | Boolean |  | Included in the amount of the main entry |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Exch. Rate Adjmt. Reg. No.` | Integer |  | Number of the exchange rate adjustment register |
| `G/L Register No.` | Integer |  | Number of the G/L register |
| `Excluded from calculation` | Boolean |  | Excluded from the calculation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Vendor Ledger Entry No.` | [`Vendor Ledger Entry`](#vendor-ledger-entry) | Matches Entry No. |
| `Vendor No.` | [`Vendor`](#vendor) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Transaction No.` | [`G/L Transaction`](01-finans.md#gl-transaction) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Initial Entry Global Dim. 1` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Initial Entry Global Dim. 2` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Unapplied by Entry No.` | [`Detailed Vendor Ledg. Entry`](#detailed-vendor-ledg-entry) | Matches Entry No. |
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](17-kdv-vergi.md#tax-jurisdiction) | Matches Code |
| `Posting Group` | [`Vendor Posting Group`](#vendor-posting-group) | Matches Code |
| `Exch. Rate Adjmt. Reg. No.` | [`Exch. Rate Adjmt. Reg.`](01-finans.md#exch-rate-adjmt-reg) | Matches No. |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | Matches No. |

## Vendor Posting Group

Vendor posting groups and their payables accounts

> Table number 93. SQL name: `[COMPANY NAME$Vendor Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Vendor Posting Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Payables Account` | Code | 20 | Payables account |
| `Service Charge Acc.` | Code | 20 | Account for service charges |
| `Payment Disc. Debit Acc.` | Code | 20 | Debit account for payment discounts |
| `Invoice Rounding Account` | Code | 20 | Account for invoice rounding |
| `Debit Curr. Appln. Rndg. Acc.` | Code | 20 | Debit account for application rounding of currency amounts |
| `Credit Curr. Appln. Rndg. Acc.` | Code | 20 | Credit account for application rounding of currency amounts |
| `Debit Rounding Account` | Code | 20 | Debit account for rounding |
| `Credit Rounding Account` | Code | 20 | Credit account for rounding |
| `Payment Disc. Credit Acc.` | Code | 20 | Credit account for payment discounts |
| `Payment Tolerance Debit Acc.` | Code | 20 | Debit account for payment tolerance |
| `Payment Tolerance Credit Acc.` | Code | 20 | Credit account for payment tolerance |
| `Description` | Text | 100 | Text that describes the record |
| `View All Accounts on Lookup` | Boolean |  | Show all accounts in lookups |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Payables Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Service Charge Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Payment Disc. Debit Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Invoice Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Debit Curr. Appln. Rndg. Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Credit Curr. Appln. Rndg. Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Debit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Credit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Payment Disc. Credit Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Payment Tolerance Debit Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Payment Tolerance Credit Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Alt. Vendor Posting Group

Groups that can be used in place of a vendor group

> Table number 961. SQL name: `[COMPANY NAME$Alt_ Vendor Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Alt_ Vendor Posting Group]` in NAV (if that version has it).

**Primary key:** `Vendor Posting Group, Alt. Vendor Posting Group`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Vendor Posting Group` | Code | 20 | Group that decides the payables account |
| `Alt. Vendor Posting Group` | Code | 20 | Alternative vendor posting group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Vendor Posting Group` | [`Vendor Posting Group`](#vendor-posting-group) | Matches Code |
| `Alt. Vendor Posting Group` | [`Vendor Posting Group`](#vendor-posting-group) | Matches Code |

## Vendor Bank Account

Bank accounts of vendors

> Table number 288. SQL name: `[COMPANY NAME$Vendor Bank Account$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Vendor Bank Account]` in NAV (if that version has it).

**Primary key:** `Vendor No., Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Post Code` | Code | 20 | Postal code |
| `Contact` | Text | 100 | Name of the contact person |
| `Phone No.` | Text | 30 | Phone |
| `Telex No.` | Text | 20 | Telex number (old field) |
| `Bank Branch No.` | Text | 20 | Bank branch code |
| `Bank Account No.` | Text | 30 | Number of the bank account |
| `Transit No.` | Text | 20 | Transit number |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `County` | Text | 30 | County or state |
| `Fax No.` | Text | 30 | Fax |
| `Telex Answer Back` | Text | 20 | Telex answer back code |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `IBAN` | Code | 50 | IBAN |
| `SWIFT Code` | Code | 20 | International bank code (BIC) |
| `Bank Clearing Code` | Text | 50 | Bank clearing code |
| `Bank Clearing Standard` | Text | 50 | Bank clearing standard |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Vendor No.` | [`Vendor`](#vendor) | Matches No. |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `SWIFT Code` | [`SWIFT Code`](04-banka-odeme.md#swift-code) | Matches Code |
| `Bank Clearing Standard` | [`Bank Clearing Standard`](04-banka-odeme.md#bank-clearing-standard) | Matches Code |

## Order Address

Order addresses of vendors

> Table number 224. SQL name: `[COMPANY NAME$Order Address$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Order Address]` in NAV (if that version has it).

**Primary key:** `Vendor No., Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Contact` | Text | 100 | Name of the contact person |
| `Phone No.` | Text | 30 | Phone |
| `Telex No.` | Text | 30 | Telex number (old field) |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Last Date Modified` | Date |  | Date last changed |
| `Fax No.` | Text | 30 | Fax |
| `Telex Answer Back` | Text | 20 | Telex answer back code |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Vendor No.` | [`Vendor`](#vendor) | Matches No. |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |

## Remit Address

Remit-to addresses of vendors

> Table number 2224. SQL name: `[COMPANY NAME$Remit Address$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Remit Address]` in NAV (if that version has it).

**Primary key:** `Code, Vendor No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Contact` | Text | 100 | Name of the contact person |
| `Phone No.` | Text | 30 | Phone |
| `Default` | Boolean |  | Used when nothing else is chosen |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Fax No.` | Text | 30 | Fax |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Vendor No.` | [`Vendor`](#vendor) | Matches No. |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |

## Vendor Invoice Disc.

Invoice discount terms for vendors

> Table number 24. SQL name: `[COMPANY NAME$Vendor Invoice Disc_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Vendor Invoice Disc_]` in NAV (if that version has it).

**Primary key:** `Code, Currency Code, Minimum Amount`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Minimum Amount` | Decimal |  | Minimum amount |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Service Charge` | Decimal |  | Service charge |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Vendor Templ.

Templates for creating new vendors

> Table number 1383. SQL name: `[COMPANY NAME$Vendor Templ_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Vendor Templ_]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Phone No.` | Text | 30 | Phone |
| `Telex No.` | Text | 20 | Telex number (old field) |
| `Our Account No.` | Text | 20 | Our account number with the other party |
| `Territory Code` | Code | 10 | Sales territory it belongs to |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Budgeted Amount` | Decimal |  | Amount planned in the budget |
| `Vendor Posting Group` | Code | 20 | Group that decides the payables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Statistics Group` | Integer |  | Group used in statistics |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Fin. Charge Terms Code` | Code | 10 | Finance charge terms code |
| `Purchaser Code` | Code | 20 | Purchaser responsible |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Blocked` | Enum |  | Not allowed to be used in new transactions (0 blank, 1 Payment, 2 All) |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Priority` | Integer |  | Order of importance |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Application Method` | Enum |  | Application method (0 Manual, 1 Apply to Oldest) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Fax No.` | Text | 30 | Fax |
| `Telex Answer Back` | Text | 20 | Telex answer back code |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `GLN` | Code | 13 | Global Location Number (GLN) |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `EORI Number` | Text | 40 | EORI (customs) number |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Block Payment Tolerance` | Boolean |  | Block payment tolerance |
| `Prepayment %` | Decimal |  | Prepayment percentage |
| `Privacy Blocked` | Boolean |  | Blocked for privacy reasons |
| `Disable Search by Name` | Boolean |  | Turn off search by name |
| `Creditor No.` | Code | 20 | Number that identifies the vendor in payments |
| `Cash Flow Payment Terms Code` | Code | 10 | Payment terms code for cash flow |
| `Partner Type` | Enum |  | Partner type (0 blank, 1 Company, 2 Person) |
| `Intrastat Partner Type` | Enum |  | Intrastat partner type (0 blank, 1 Company, 2 Person) |
| `Contact Type` | Enum |  | Contact type (0 Company, 1 Person) |
| `Mobile Phone No.` | Text | 30 | Mobile phone |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Base Calendar Code` | Code | 10 | Calendar that defines working days |
| `Document Sending Profile` | Code | 20 | How documents are sent: printer, email, e-document |
| `Validate EU Vat Reg. No.` | Boolean |  | Validate the EU VAT registration number |
| `Copy Buy-from Add. to Qte From` | Enum |  | Where the vendor address on quotes is copied from (0 Company, 1 Person) |
| `Over-Receipt Code` | Code | 20 | Rule that allows receiving more than ordered |
| `Receive E-Document To` | Enum |  | What incoming e-documents are turned into; added by E-Document Core |
| `Default Trans. Type` | Code | 10 | Default transaction type (Intrastat); added by Intrastat Core |
| `Default Trans. Type - Return` | Code | 10 | Default transaction type for returns (Intrastat); added by Intrastat Core |
| `Def. Transport Method` | Code | 10 | Default transport method; added by Intrastat Core |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Territory Code` | [`Territory`](20-genel.md#territory) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](#vendor-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](02-musteri.md#finance-charge-terms) | Matches Code |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Invoice Disc. Code` | [`Vendor`](#vendor) | Matches No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Pay-to Vendor No.` | [`Vendor`](#vendor) | Matches No. |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Cash Flow Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Base Calendar Code` | [`Base Calendar`](20-genel.md#base-calendar) | Matches Code |
| `Document Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Matches Code |
| `Over-Receipt Code` | [`Over-Receipt Code`](06-satinalma.md#over-receipt-code) | Matches Code |
| `Default Trans. Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Default Trans. Type - Return` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Def. Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |
