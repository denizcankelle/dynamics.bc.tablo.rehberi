# Sales

[← Home](../README.md) · [Türkçe](../../moduller/05-satis.md) · 22 tables

| Table | Description |
|---|---|
| [`Sales Header`](#sales-header) | Headers of open sales documents: quote, order, invoice, return, credit memo |
| [`Sales Line`](#sales-line) | Lines of open sales documents |
| [`Sales Shipment Header`](#sales-shipment-header) | Posted sales shipment (delivery note) headers |
| [`Sales Shipment Line`](#sales-shipment-line) | Posted sales shipment (delivery note) lines |
| [`Sales Invoice Header`](#sales-invoice-header) | Posted sales invoice headers |
| [`Sales Invoice Line`](#sales-invoice-line) | Posted sales invoice lines |
| [`Sales Cr.Memo Header`](#sales-crmemo-header) | Posted sales credit memo headers |
| [`Sales Cr.Memo Line`](#sales-crmemo-line) | Posted sales credit memo lines |
| [`Return Receipt Header`](#return-receipt-header) | Posted return receipt headers (customer returns) |
| [`Return Receipt Line`](#return-receipt-line) | Posted return receipt lines (customer returns) |
| [`Sales Header Archive`](#sales-header-archive) | Headers of archived sales document versions |
| [`Sales Line Archive`](#sales-line-archive) | Lines of archived sales document versions |
| [`Sales Comment Line`](#sales-comment-line) | Comments on sales documents |
| [`Item Charge Assignment (Sales)`](#item-charge-assignment-sales) | Assignment of item charges to sales lines |
| [`Standard Sales Code`](#standard-sales-code) | Sets of reusable sales lines |
| [`Standard Sales Line`](#standard-sales-line) | Reusable sales lines |
| [`Standard Customer Sales Code`](#standard-customer-sales-code) | Standard sales line sets linked to customers |
| [`Sales Prepayment %`](#sales-prepayment-) | Prepayment percentages for sales |
| [`Sales & Receivables Setup`](#sales--receivables-setup) | Sales and receivables setup (single row) |
| [`Cancelled Document`](#cancelled-document) | Link between a canceled document and the document that cancels it |
| [`Sales Comment Line Archive`](#sales-comment-line-archive) | Comments on archived sales documents |
| [`Returns-Related Document`](#returns-related-document) | Documents created together in a return |

## Sales Header

Headers of open sales documents: quote, order, invoice, return, credit memo

> Table number 36. SQL name: `[COMPANY NAME$Sales Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Header]` in NAV (if that version has it).

> Only open documents are here. When a document is fully posted, the row is deleted; the invoice goes to `Sales Invoice Header` and the shipment to `Sales Shipment Header`.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; E-Document Connector - Avalara `$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4`.

**Primary key:** `Document Type, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `No.` | Code | 20 | Number of the document the record belongs to |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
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
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Order Class` | Code | 10 | Order class |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Sales Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Recalculate Invoice Disc.` | Boolean |  | Invoice discount must be recalculated; FlowField, not in SQL, calculated from Sales Line |
| `Ship` | Boolean |  | Ship (posting option) |
| `Invoice` | Boolean |  | Invoice (posting option) |
| `Print Posted Documents` | Boolean |  | Print posted documents |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Sales Line |
| `Amount Including VAT` | Decimal |  | Total with VAT added; FlowField, not in SQL, calculated from Sales Line |
| `Shipping No.` | Code | 20 | Number of the shipment to be created |
| `Posting No.` | Code | 20 | Number of the posted document to be created |
| `Last Shipping No.` | Code | 20 | Last shipment number |
| `Last Posting No.` | Code | 20 | Number of the last posted document |
| `Prepayment No.` | Code | 20 | Prepayment invoice number |
| `Last Prepayment No.` | Code | 20 | Last prepayment invoice number |
| `Prepmt. Cr. Memo No.` | Code | 20 | Prepayment credit memo number |
| `Last Prepmt. Cr. Memo No.` | Code | 20 | Last prepayment credit memo number |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Combine Shipments` | Boolean |  | Combine shipments in one invoice |
| `Registration Number` | Text | 50 | Official registration number of the company |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name |
| `Sell-to Customer Name 2` | Text | 50 | Sell-to customer: second line of the customer name |
| `Sell-to Address` | Text | 100 | Sell-to customer: street address |
| `Sell-to Address 2` | Text | 50 | Sell-to customer: second address line |
| `Sell-to City` | Text | 30 | Sell-to customer: city |
| `Sell-to Contact` | Text | 100 | Sell-to customer: contact |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Sell-to Post Code` | Code | 20 | Sell-to customer: postal code |
| `Sell-to County` | Text | 30 | Sell-to customer: county or state |
| `Sell-to Country/Region Code` | Code | 10 | Sell-to customer: country/region code |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Package Tracking No.` | Text | 50 | Tracking number |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Shipping No. Series` | Code | 20 | Number series for shipments |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `Applies-to ID` | Code | 50 | Application mark (entries with the same value are applied together) |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Released, 2 Pending Approval, 3 Pending Prepayment) |
| `Invoice Discount Calculation` | Option |  | How the invoice discount is calculated (0 None, 1 %, 2 Amount) |
| `Invoice Discount Value` | Decimal |  | Value of the invoice discount |
| `Send IC Document` | Boolean |  | Send the intercompany document |
| `IC Status` | Enum |  | Intercompany status (0 New, 1 Pending, 2 Sent) |
| `Sell-to IC Partner Code` | Code | 20 | Sell-to customer: intercompany partner code |
| `Bill-to IC Partner Code` | Code | 20 | Bill-to customer: intercompany partner code |
| `IC Reference Document No.` | Code | 20 | Intercompany reference document number |
| `IC Direction` | Enum |  | Intercompany direction (0 Outgoing, 1 Incoming) |
| `Prepayment %` | Decimal |  | Prepayment percentage |
| `Prepayment No. Series` | Code | 20 | Number series for prepayments |
| `Compress Prepayment` | Boolean |  | Combine prepayment lines |
| `Prepayment Due Date` | Date |  | Due date of the prepayment |
| `Prepmt. Cr. Memo No. Series` | Code | 20 | Number series for prepayment credit memos |
| `Prepmt. Posting Description` | Text | 100 | Posting description of the prepayment |
| `Prepmt. Pmt. Discount Date` | Date |  | Payment discount date of the prepayment |
| `Prepmt. Payment Terms Code` | Code | 10 | Payment terms code of the prepayment |
| `Prepmt. Payment Discount %` | Decimal |  | Payment discount on the prepayment (%) |
| `Quote No.` | Code | 20 | Quote it was created from |
| `Quote Valid Until Date` | Date |  | Date the quote is valid until |
| `Quote Sent to Customer` | DateTime |  | Time the quote was sent to the customer |
| `Quote Accepted` | Boolean |  | Quote was accepted |
| `Quote Accepted Date` | Date |  | Date the quote was accepted |
| `Job Queue Status` | Enum |  | Job queue status (0 blank, 1 Scheduled for Posting, 2 Error, 3 Posting) |
| `Job Queue Entry ID` | Guid |  | Job queue entry |
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `Incoming Document Entry No.` | Integer |  | Entry number of the incoming document |
| `Alt. VAT Registration No.` | Boolean |  | An alternative VAT registration number is used |
| `Alt. Gen. Bus Posting Group` | Boolean |  | An alternative general business posting group is used |
| `Alt. VAT Bus Posting Group` | Boolean |  | An alternative VAT business posting group is used |
| `IsTest` | Boolean |  | Test document |
| `Sell-to Phone No.` | Text | 30 | Sell-to customer: phone |
| `Sell-to E-Mail` | Text | 80 | Sell-to customer: email address |
| `Journal Templ. Name` | Code | 10 | Name of the journal template |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Rcvd.-from Count./Region Code` | Code | 10 | Country/region code where it was received |
| `Last Email Sent Time` | DateTime |  | Time the last email was sent; FlowField, not in SQL, calculated from Email Related Record |
| `Last Email Sent Message Id` | Guid |  | Message number of the last email; FlowField, not in SQL, calculated from Email Related Record |
| `Work Description` | Blob |  | Description of the work printed on the document |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Amt. Ship. Not Inv. (LCY)` | Decimal |  | Amount shipped but not invoiced, in local currency; FlowField, not in SQL, calculated from Sales Line |
| `Amt. Ship. Not Inv. (LCY) Base` | Decimal |  | Amount shipped but not invoiced, in local currency (excluding VAT); FlowField, not in SQL, calculated from Sales Line |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Payment Service Set ID` | Integer |  | Number of the payment service set |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Direct Debit Mandate ID` | Code | 35 | Direct debit mandate number |
| `Invoice Discount Amount` | Decimal |  | Invoice discount amount; FlowField, not in SQL, calculated from Sales Line |
| `No. of Archived Versions` | Integer |  | Number of archived versions; FlowField, not in SQL, calculated from Sales Header Archive |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Sell-to Contact No.` | Code | 20 | Number of the contact that placed the order |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Opportunity No.` | Code | 20 | Sales opportunity it is linked to |
| `Sell-to Customer Templ. Code` | Code | 20 | Sell-to customer: customer template code |
| `Bill-to Customer Templ. Code` | Code | 20 | Bill-to customer: customer template code |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Shipped Not Invoiced` | Boolean |  | Has lines that are shipped but not invoiced; FlowField, not in SQL, calculated from Sales Line |
| `Completely Shipped` | Boolean |  | Everything has been shipped; FlowField, not in SQL, calculated from Sales Line |
| `Posting from Whse. Ref.` | Integer |  | Posted from the warehouse |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Shipped` | Boolean |  | Shipped; FlowField, not in SQL, calculated from Sales Line |
| `Last Shipment Date` | Date |  | Last shipment date; FlowField, not in SQL, calculated from Sales Shipment Header |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Outbound Whse. Handling Time` | DateFormula |  | Handling time for outbound goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Late Order Shipping` | Boolean |  | Has late shipments; FlowField, not in SQL, calculated from Sales Line |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Receive` | Boolean |  | Receive (posting option) |
| `Return Receipt No.` | Code | 20 | Posted return receipt it refers to |
| `Return Receipt No. Series` | Code | 20 | Number series for return receipts |
| `Last Return Receipt No.` | Code | 20 | Last return receipt number |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Get Shipment Used` | Boolean |  | Get Shipment Lines was used |
| `Assigned User ID` | Code | 50 | Assigned user |
| `E-Document Link` | Guid |  | SystemId of the linked e-document; added by E-Document Core |
| `Shpfy Order Id` | BigInteger |  | Order ID in Shopify; added by Shopify Connector |
| `Shpfy Order No.` | Code | 50 | Shopify order number; added by Shopify Connector |
| `Shpfy Refund Id` | BigInteger |  | Shopify refund ID; added by Shopify Connector |
| `Recurring Billing` | Boolean |  | Created by subscription billing; added by Subscription Billing |
| `Sub. Contract Detail Overview` | Enum |  | Contract details added to the invoice (0 None, 1 Without prices, 2 Complete); added by Subscription Billing |
| `Auto Contract Billing` | Boolean |  | Permission to run automatic contract billing; added by Subscription Billing |
| `Sustainability Lines Exist` | Boolean |  | Has sustainability lines; FlowField, not in SQL, calculated from Sales Line; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; FlowField, not in SQL, calculated from Sales Line; added by Sustainability |
| `Posted Total CO2e` | Decimal |  | Total CO2 equivalent posted; FlowField, not in SQL, calculated from Sales Line; added by Sustainability |
| `Total EPR Fee` | Decimal |  | Total extended producer responsibility fee; FlowField, not in SQL, calculated from Sales Line; added by Sustainability |
| `Posted Total EPR Fee` | Decimal |  | Total extended producer responsibility fee posted; FlowField, not in SQL, calculated from Sales Line; added by Sustainability |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Avalara Doc. ID` | Text | 50 | Avalara document ID; added by E-Document Connector - Avalara |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Bill-to Country/Region Code = '' |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Ship-to Country/Region Code = '' |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Last Shipping No.` | [`Sales Shipment Header`](#sales-shipment-header) | Matches No. |
| `Last Posting No.` | [`Sales Invoice Header`](#sales-invoice-header) | Matches No. |
| `Last Prepayment No.` | [`Sales Invoice Header`](#sales-invoice-header) | Matches No. |
| `Last Prepmt. Cr. Memo No.` | [`Sales Cr.Memo Header`](#sales-crmemo-header) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Sell-to Country/Region Code = '' |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Sell-to Country/Region Code = '' |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Ship-to Country/Region Code = '' |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Shipping No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Sell-to IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Bill-to IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Prepayment No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Prepmt. Cr. Memo No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Prepmt. Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Matches Entry No. |
| `Journal Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Rcvd.-from Count./Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | Matches ID; Customer No. = Bill-to Customer No. |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Opportunity No.` | [`Opportunity`](16-crm.md#opportunity) | Matches No.; Contact No. = Sell-to Contact No.; when Document Type ≠ Order |
| `Sell-to Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Matches Code |
| `Bill-to Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Return Receipt No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Last Return Receipt No.` | [`Return Receipt Header`](#return-receipt-header) | Matches No. |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Avalara Doc. ID` | [`E-Document`](22-e-belge.md#e-document) | Matches Avalara Document Id |

## Sales Line

Lines of open sales documents

> Table number 37. SQL name: `[COMPANY NAME$Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Line]` in NAV (if that version has it).

> The open quantity is in `Outstanding Quantity`. `Quantity` is the total quantity ordered.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Primary key:** `Document Type, Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account, 8000 Subscription) |
| `No.` | Code | 20 | Number of the item, account or resource (depending on Type) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Outstanding Quantity` | Decimal |  | Quantity not yet shipped or received |
| `Qty. to Invoice` | Decimal |  | Quantity to invoice |
| `Qty. to Ship` | Decimal |  | Quantity to ship |
| `Unit Price` | Decimal |  | Unit sales price |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Job No.` | Code | 20 | Project number |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Recalculate Invoice Disc.` | Boolean |  | Invoice discount must be recalculated |
| `Outstanding Amount` | Decimal |  | Amount not yet shipped or received |
| `Qty. Shipped Not Invoiced` | Decimal |  | Quantity shipped but not invoiced |
| `Shipped Not Invoiced` | Decimal |  | Amount shipped but not invoiced |
| `Quantity Shipped` | Decimal |  | Quantity shipped so far |
| `Quantity Invoiced` | Decimal |  | Quantity that has been invoiced |
| `Shipment No.` | Code | 20 | Posted shipment it refers to |
| `Shipment Line No.` | Integer |  | Line on the posted shipment |
| `Profit %` | Decimal |  | Profit percentage |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Purchase Order No.` | Code | 20 | Purchase order it is linked to |
| `Purch. Order Line No.` | Integer |  | Line number of the purchase order |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Category` | Code | 10 | Tax category |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Outstanding Amount (LCY)` | Decimal |  | Outstanding amount, in local currency |
| `Shipped Not Invoiced (LCY)` | Decimal |  | Amount shipped but not invoiced, in local currency |
| `Shipped Not Inv. (LCY) No VAT` | Decimal |  | Amount shipped but not invoiced, in local currency (excluding VAT) |
| `Reserved Quantity` | Decimal |  | Reserved quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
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
| `Pmt. Discount Amount` | Decimal |  | Payment discount amount |
| `Prepmt. Pmt. Discount Amount` | Decimal |  | Payment discount amount of the prepayment |
| `Line Discount Calculation` | Option |  | How the line discount is calculated (0 None, 1 %, 2 Amount) |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Qty. to Assemble to Order` | Decimal |  | Assemble-to-order quantity |
| `Qty. to Asm. to Order (Base)` | Decimal |  | Assemble-to-order quantity (in base unit) |
| `ATO Whse. Outstanding Qty.` | Decimal |  | Assemble-to-order quantity outstanding in the warehouse; FlowField, not in SQL, calculated from Warehouse Shipment Line |
| `ATO Whse. Outstd. Qty. (Base)` | Decimal |  | Assemble-to-order quantity outstanding in the warehouse (in base unit); FlowField, not in SQL, calculated from Warehouse Shipment Line |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Contract Entry No.` | Integer |  | Project contract entry number |
| `Posting Date` | Date |  | Date the entry is posted on; FlowField, not in SQL, calculated from Sales Header |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Returns Deferral Start Date` | Date |  | Deferral start date for returns |
| `Selected Alloc. Account No.` | Code | 20 | Selected allocation account |
| `Alloc. Acc. Modified by User` | Boolean |  | Allocation was changed by the user; FlowField, not in SQL, calculated from Alloc. Acc. Manual Override |
| `Allocation Account No.` | Code | 20 | Number of the allocation account |
| `Alloc. Sales Line SystemId` | Guid |  | SystemId of the allocated sales line |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Planned` | Boolean |  | Created by planning |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Outstanding Qty. (Base)` | Decimal |  | Outstanding quantity (in base unit) |
| `Qty. to Invoice (Base)` | Decimal |  | Quantity to invoice (in base unit) |
| `Qty. to Ship (Base)` | Decimal |  | Quantity to ship (in base unit) |
| `Qty. Shipped Not Invd. (Base)` | Decimal |  | Quantity shipped but not invoiced (in base unit) |
| `Qty. Shipped (Base)` | Decimal |  | Quantity shipped (in base unit) |
| `Qty. Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
| `Duplicate in Depreciation Book` | Code | 10 | Depreciation book to copy to |
| `Use Duplication List` | Boolean |  | Use the copy list |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Out-of-Stock Substitution` | Boolean |  | Substituted because the item was not available |
| `Substitution Available` | Boolean |  | Has a substitute; FlowField, not in SQL, calculated from Item Substitution |
| `Originally Ordered No.` | Code | 20 | Item number ordered originally |
| `Originally Ordered Var. Code` | Code | 10 | Variant code ordered originally |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Special Order` | Boolean |  | Bought for one specific sales order |
| `Special Order Purchase No.` | Code | 20 | Purchase number of the special order |
| `Special Order Purch. Line No.` | Integer |  | Purchase line number of the special order |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Whse. Outstanding Qty.` | Decimal |  | Quantity outstanding on warehouse documents; FlowField, not in SQL, calculated from Warehouse Shipment Line |
| `Whse. Outstanding Qty. (Base)` | Decimal |  | Quantity outstanding on warehouse documents (in base unit); FlowField, not in SQL, calculated from Warehouse Shipment Line |
| `Completely Shipped` | Boolean |  | Everything has been shipped |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Outbound Whse. Handling Time` | DateFormula |  | Handling time for outbound goods |
| `Planned Delivery Date` | Date |  | Date the goods are planned to reach the customer |
| `Planned Shipment Date` | Date |  | Planned shipment date |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Allow Item Charge Assignment` | Boolean |  | Allow item charge assignment |
| `Qty. to Assign` | Decimal |  | Quantity to assign; FlowField, not in SQL, calculated from Document Type |
| `Qty. Assigned` | Decimal |  | Quantity assigned; FlowField, not in SQL, calculated from Document Type |
| `Return Qty. to Receive` | Decimal |  | Return quantity to receive |
| `Return Qty. to Receive (Base)` | Decimal |  | Return quantity to receive (in base unit) |
| `Return Qty. Rcd. Not Invd.` | Decimal |  | Return quantity received but not invoiced |
| `Ret. Qty. Rcd. Not Invd.(Base)` | Decimal |  | Return quantity received but not invoiced (in base unit) |
| `Return Rcd. Not Invd.` | Decimal |  | Return amount received but not invoiced |
| `Return Rcd. Not Invd. (LCY)` | Decimal |  | Return amount received but not invoiced, in local currency |
| `Return Qty. Received` | Decimal |  | Return quantity received |
| `Return Qty. Received (Base)` | Decimal |  | Return quantity received (in base unit) |
| `Appl.-from Item Entry` | Integer |  | Number of the source item entry (for the cost on returns) |
| `Item Charge Qty. to Handle` | Decimal |  | Item charge quantity to handle; FlowField, not in SQL, calculated from Document Type |
| `BOM Item No.` | Code | 20 | Item number of the parent BOM it belongs to |
| `Return Receipt No.` | Code | 20 | Posted return receipt it refers to |
| `Return Receipt Line No.` | Integer |  | Line on the posted return receipt |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Copied From Posted Doc.` | Boolean |  | Copied from a posted document |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Subtype` | Option |  | Subtype (0 blank, 1 Item - Inventory, 2 Item - Service, 3 Comment) |
| `Price description` | Text | 80 | Price description |
| `Attached Doc Count` | Integer |  | Number of attached documents; FlowField, not in SQL, calculated from Document Attachment |
| `Attached Lines Count` | Integer |  | Number of linked lines; FlowField, not in SQL, calculated from Sales Line |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name; FlowField, not in SQL, calculated from Customer |
| `Shpfy Order Line Id` | BigInteger |  | Shopify order line ID; added by Shopify Connector |
| `Shpfy Order No.` | Code | 50 | Shopify order number; added by Shopify Connector |
| `Shpfy Refund Id` | BigInteger |  | Shopify refund ID; added by Shopify Connector |
| `Shpfy Refund Line Id` | BigInteger |  | Shopify refund line ID; added by Shopify Connector |
| `Shpfy Refund Shipping Line Id` | BigInteger |  | Shopify refund shipping line ID; added by Shopify Connector |
| `Recurring Billing from` | Date |  | Start of the billed period; added by Subscription Billing |
| `Recurring Billing to` | Date |  | End of the billed period; added by Subscription Billing |
| `Subscription Option` | Enum |  | How the item is used in subscriptions; FlowField, not in SQL, calculated from Item; added by Subscription Billing |
| `Discount` | Boolean |  | Discount line; added by Subscription Billing |
| `Exclude from Doc. Total` | Boolean |  | Leave out of the document total; added by Subscription Billing |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Posted Total CO2e` | Decimal |  | Total CO2 equivalent posted; added by Sustainability |
| `EPR Fee Per Unit` | Decimal |  | Extended producer responsibility fee per unit; added by Sustainability |
| `Total EPR Fee` | Decimal |  | Total extended producer responsibility fee; added by Sustainability |
| `Posted Total EPR Fee` | Decimal |  | Total extended producer responsibility fee posted; added by Sustainability |
| `Posted Exp. Report No.` | Code | 20 | Posted expense report number; added by Expense Agent |
| `Posted Exp. Report Line No.` | Integer |  | Line number of the posted expense report; added by Expense Agent |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Automatic Account Group` | Code | 10 | Automatic account group; added by Automatic Account Codes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Document No.` | [`Sales Header`](#sales-header) | Matches No.; Document Type = Document Type |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account; when System-Created Entry = false |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item; when Document Type ≠ Credit Memo & ≠ Return Order |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Type = Fixed Asset |
| `Description` | [`G/L Account`](01-finans.md#gl-account) | Matches Name; when Type = G/L Account; when System-Created Entry = false |
| `Description` | [`Item`](08-stok.md#item) | Matches Description; when Type = Item; when Document Type ≠ Credit Memo & ≠ Return Order |
| `Description` | [`Resource`](12-proje-kaynak.md#resource) | Matches Name; when Type = Resource |
| `Description` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches Description; when Type = Fixed Asset |
| `Description` | [`Item Charge`](08-stok.md#item-charge) | Matches Description; when Type = Charge (Item) |
| `Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Description; when Type ≠ blank |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Purchase Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No.; when Drop Shipment = true |
| `Purch. Order Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Matches Line No.; Document No. = Purchase Order No.; when Drop Shipment = true |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Sales Line`](#sales-line) | Matches Line No.; Document Type = Document Type; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Blanket Order No.` | [`Sales Header`](#sales-header) | Matches No. |
| `Blanket Order Line No.` | [`Sales Line`](#sales-line) | Matches Line No.; Document No. = Blanket Order No. |
| `Prepayment Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Prepayment Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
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
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Originally Ordered No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `Originally Ordered Var. Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Originally Ordered No.; when Type = Item |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Matches Code |
| `Special Order Purchase No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No.; when Special Order = true |
| `Special Order Purch. Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Matches Line No.; Document No. = Special Order Purchase No.; when Special Order = true |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `BOM Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Posted Exp. Report No.` | [`Posted Expense Report Header`](28-masraf.md#posted-expense-report-header) | Matches No. |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | Matches No. |

## Sales Shipment Header

Posted sales shipment (delivery note) headers

> Table number 110. SQL name: `[COMPANY NAME$Sales Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Shipment Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `No.` | Code | 20 | Posted shipment it refers to |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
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
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Sales Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name |
| `Sell-to Customer Name 2` | Text | 50 | Sell-to customer: second line of the customer name |
| `Sell-to Address` | Text | 100 | Sell-to customer: street address |
| `Sell-to Address 2` | Text | 50 | Sell-to customer: second address line |
| `Sell-to City` | Text | 30 | Sell-to customer: city |
| `Sell-to Contact` | Text | 100 | Sell-to customer: contact |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Sell-to Post Code` | Code | 20 | Sell-to customer: postal code |
| `Sell-to County` | Text | 30 | Sell-to customer: county or state |
| `Sell-to Country/Region Code` | Code | 10 | Sell-to customer: country/region code |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Package Tracking No.` | Text | 50 | Tracking number |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Order No. Series` | Code | 20 | Number series for orders |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Quote No.` | Code | 20 | Quote it was created from |
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `Sell-to Phone No.` | Text | 30 | Sell-to customer: phone |
| `Sell-to E-Mail` | Text | 80 | Sell-to customer: email address |
| `Work Description` | Blob |  | Description of the work printed on the document |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Sell-to Contact No.` | Code | 20 | Number of the contact that placed the order |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Opportunity No.` | Code | 20 | Sales opportunity it is linked to |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Outbound Whse. Handling Time` | DateFormula |  | Handling time for outbound goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Customer Id` | Guid |  | SystemId of the customer |
| `Bill-to Customer Id` | Guid |  | Bill-to customer: SystemId of the customer |
| `Shpfy Order Id` | BigInteger |  | Order ID in Shopify; added by Shopify Connector |
| `Shpfy Order No.` | Code | 50 | Shopify order number; added by Shopify Connector |
| `Shpfy Fulfillment Id` | BigInteger |  | Shopify fulfillment ID; added by Shopify Connector |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Order No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Opportunity No.` | [`Opportunity`](16-crm.md#opportunity) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Customer Id` | [`Customer`](02-musteri.md#customer) | Matches SystemId |
| `Bill-to Customer Id` | [`Customer`](02-musteri.md#customer) | Matches SystemId |

## Sales Shipment Line

Posted sales shipment (delivery note) lines

> Table number 111. SQL name: `[COMPANY NAME$Sales Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Shipment Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account, 8000 Subscription) |
| `No.` | Code | 20 | Number of the item, account or resource (depending on Type) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Unit Price` | Decimal |  | Unit sales price |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Item Shpt. Entry No.` | Integer |  | Number of the item entry for the shipment |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Job No.` | Code | 20 | Project number |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Qty. Shipped Not Invoiced` | Decimal |  | Quantity shipped but not invoiced |
| `Quantity Invoiced` | Decimal |  | Quantity that has been invoiced |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Purchase Order No.` | Code | 20 | Purchase order it is linked to |
| `Purch. Order Line No.` | Integer |  | Line number of the purchase order |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Currency Code` | Code | 10 | Currency code (blank: local currency); FlowField, not in SQL, calculated from Sales Shipment Header |
| `Blanket Order No.` | Code | 20 | Blanket order it was created from |
| `Blanket Order Line No.` | Integer |  | Line number of the blanket order |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `Posting Date` | Date |  | Date the entry is posted on |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Authorized for Credit Card` | Boolean |  | Authorized to use a credit card |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Contract Entry No.` | Integer |  | Project contract entry number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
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
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Outbound Whse. Handling Time` | DateFormula |  | Handling time for outbound goods |
| `Planned Delivery Date` | Date |  | Date the goods are planned to reach the customer |
| `Planned Shipment Date` | Date |  | Planned shipment date |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Your Reference` | Text | 35 | The other party's reference |
| `Appl.-from Item Entry` | Integer |  | Number of the source item entry (for the cost on returns) |
| `Item Charge Base Amount` | Decimal |  | Base amount for item charges |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Document Id` | Guid |  | SystemId of the document |
| `Shpfy Order Line Id` | BigInteger |  | Shopify order line ID; added by Shopify Connector |
| `Shpfy Order No.` | Code | 50 | Shopify order number; added by Shopify Connector |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `EPR Fee per Unit` | Decimal |  | Extended producer responsibility fee per unit; added by Sustainability |
| `Total EPR Fee` | Decimal |  | Total extended producer responsibility fee; added by Sustainability |
| `Posted Exp. Report No.` | Code | 20 | Posted expense report number; added by Expense Agent |
| `Posted Exp. Report Line No.` | Integer |  | Line number of the posted expense report; added by Expense Agent |
| `Automatic Account Group` | Code | 10 | Automatic account group; added by Automatic Account Codes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Document No.` | [`Sales Shipment Header`](#sales-shipment-header) | Matches No. |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Type = Fixed Asset |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Sales Shipment Line`](#sales-shipment-line) | Matches Line No.; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Blanket Order No.` | [`Sales Header`](#sales-header) | Matches No. |
| `Blanket Order Line No.` | [`Sales Line`](#sales-line) | Matches Line No.; Document No. = Blanket Order No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code; when Type = Item |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Posted Exp. Report No.` | [`Expense Report Header`](28-masraf.md#expense-report-header) | Matches No. |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | Matches No. |

## Sales Invoice Header

Posted sales invoice headers

> Table number 112. SQL name: `[COMPANY NAME$Sales Invoice Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Invoice Header]` in NAV (if that version has it).

> Document totals (`Amount`, `Amount Including VAT`) are FlowFields: sum `Sales Invoice Line`.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `No.` | Code | 20 | Invoice number |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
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
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Sales Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Sales Invoice Line |
| `Amount Including VAT` | Decimal |  | Total with VAT added; FlowField, not in SQL, calculated from Sales Invoice Line |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Registration Number` | Text | 50 | Official registration number of the company |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name |
| `Sell-to Customer Name 2` | Text | 50 | Sell-to customer: second line of the customer name |
| `Sell-to Address` | Text | 100 | Sell-to customer: street address |
| `Sell-to Address 2` | Text | 50 | Sell-to customer: second address line |
| `Sell-to City` | Text | 30 | Sell-to customer: city |
| `Sell-to Contact` | Text | 100 | Sell-to customer: contact |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Sell-to Post Code` | Code | 20 | Sell-to customer: postal code |
| `Sell-to County` | Text | 30 | Sell-to customer: county or state |
| `Sell-to Country/Region Code` | Code | 10 | Sell-to customer: country/region code |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Package Tracking No.` | Text | 50 | Tracking number |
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
| `Invoice Discount Calculation` | Option |  | How the invoice discount is calculated (0 None, 1 %, 2 Amount) |
| `Invoice Discount Value` | Decimal |  | Value of the invoice discount |
| `Prepayment No. Series` | Code | 20 | Number series for prepayments |
| `Prepayment Invoice` | Boolean |  | Prepayment invoice |
| `Prepayment Order No.` | Code | 20 | Order number of the prepayment |
| `Quote No.` | Code | 20 | Quote it was created from |
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `Alt. VAT Registration No.` | Boolean |  | An alternative VAT registration number is used |
| `Alt. Gen. Bus Posting Group` | Boolean |  | An alternative general business posting group is used |
| `Alt. VAT Bus Posting Group` | Boolean |  | An alternative VAT business posting group is used |
| `Sell-to Phone No.` | Text | 30 | Sell-to customer: phone |
| `Sell-to E-Mail` | Text | 80 | Sell-to customer: email address |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Payment Reference` | Code | 50 | Reference text or number for the payment |
| `Last Email Sent Time` | DateTime |  | Time the last email was sent; FlowField, not in SQL, calculated from Email Related Record |
| `Last Email Sent Message Id` | Guid |  | Message number of the last email; FlowField, not in SQL, calculated from Email Related Record |
| `Work Description` | Blob |  | Description of the work printed on the document |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Payment Service Set ID` | Integer |  | Number of the payment service set |
| `Document Exchange Identifier` | Text | 50 | Document exchange identifier |
| `Document Exchange Status` | Enum |  | Document exchange status (0 Not Sent, 1 Sent to Document Exchange Service, 2 Delivered to Recipient, 3 Delivery Failed, 4 Pending Connection to Recipient) |
| `Doc. Exch. Original Identifier` | Text | 50 | Original document exchange identifier |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Direct Debit Mandate ID` | Code | 35 | Direct debit mandate number |
| `Closed` | Boolean |  | No longer open for processing; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Remaining Amount` | Decimal |  | Amount that is still open; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Cust. Ledger Entry No.` | Integer |  | Customer ledger entry number |
| `Invoice Discount Amount` | Decimal |  | Invoice discount amount; FlowField, not in SQL, calculated from Sales Invoice Line |
| `Cancelled` | Boolean |  | The document has been canceled; FlowField, not in SQL, calculated from Cancelled Document |
| `Corrective` | Boolean |  | Correction document; FlowField, not in SQL, calculated from Cancelled Document |
| `Reversed` | Boolean |  | The entry has been reversed; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Dispute Status` | Code | 10 | Whether the invoice is disputed |
| `Promised Pay Date` | Date |  | Promised payment date |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Sell-to Contact No.` | Code | 20 | Number of the contact that placed the order |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Opportunity No.` | Code | 20 | Sales opportunity it is linked to |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Get Shipment Used` | Boolean |  | Get Shipment Lines was used |
| `Draft Invoice SystemId` | Guid |  | SystemId of the draft invoice |
| `Dispute Status Id` | Guid |  | Dispute status record |
| `QR Code Image` | MediaSet |  | QR code image; added by E-Document Core |
| `QR Code Base64` | Blob |  | QR code (Base64 text); added by E-Document Core |
| `Shpfy Order Id` | BigInteger |  | Order ID in Shopify; added by Shopify Connector |
| `Shpfy Order No.` | Code | 50 | Shopify order number; added by Shopify Connector |
| `Recurring Billing` | Boolean |  | Created by subscription billing; added by Subscription Billing |
| `Sub. Contract Detail Overview` | Enum |  | Contract details added to the invoice (0 None, 1 Without prices, 2 Complete); added by Subscription Billing |
| `Auto Contract Billing` | Boolean |  | Permission to run automatic contract billing; added by Subscription Billing |
| `Sustainability Lines Exist` | Boolean |  | Has sustainability lines; FlowField, not in SQL, calculated from Sales Invoice Line; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; FlowField, not in SQL, calculated from Sustainability Value Entry; added by Sustainability |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Order No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Prepayment No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | Matches ID; Customer No. = Bill-to Customer No. |
| `Cust. Ledger Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Matches Entry No. |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Opportunity No.` | [`Opportunity`](16-crm.md#opportunity) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |

## Sales Invoice Line

Posted sales invoice lines

> Table number 113. SQL name: `[COMPANY NAME$Sales Invoice Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Invoice Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account, 8000 Subscription) |
| `No.` | Code | 20 | Number of the item, account or resource (depending on Type) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Unit Price` | Decimal |  | Unit sales price |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Job No.` | Code | 20 | Project number |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Shipment No.` | Code | 20 | Posted shipment it refers to |
| `Shipment Line No.` | Integer |  | Line on the posted shipment |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Category` | Code | 10 | Tax category |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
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
| `Line Discount Calculation` | Option |  | How the line discount is calculated (0 None, 1 %, 2 Amount) |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Contract Entry No.` | Integer |  | Project contract entry number |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Allocation Account No.` | Code | 20 | Number of the allocation account |
| `Alloc. Sales Line SystemId` | Guid |  | SystemId of the allocated sales line |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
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
| `Appl.-from Item Entry` | Integer |  | Number of the source item entry (for the cost on returns) |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Price description` | Text | 80 | Price description |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name; FlowField, not in SQL, calculated from Customer |
| `Shpfy Order Line Id` | BigInteger |  | Shopify order line ID; added by Shopify Connector |
| `Shpfy Order No.` | Code | 50 | Shopify order number; added by Shopify Connector |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to; added by Subscription Billing |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract; added by Subscription Billing |
| `Recurring Billing from` | Date |  | Start of the billed period; added by Subscription Billing |
| `Recurring Billing to` | Date |  | End of the billed period; added by Subscription Billing |
| `Discount` | Boolean |  | Discount line; added by Subscription Billing |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `EPR Fee per Unit` | Decimal |  | Extended producer responsibility fee per unit; added by Sustainability |
| `Total EPR Fee` | Decimal |  | Total extended producer responsibility fee; added by Sustainability |
| `EPR Reported` | Boolean |  | Included in the extended producer responsibility report; added by Sustainability |
| `Posted Exp. Report No.` | Code | 20 | Posted expense report number; added by Expense Agent |
| `Posted Exp. Report Line No.` | Integer |  | Line number of the posted expense report; added by Expense Agent |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Automatic Account Group` | Code | 10 | Automatic account group; added by Automatic Account Codes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Document No.` | [`Sales Invoice Header`](#sales-invoice-header) | Matches No. |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Type = Fixed Asset |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Sales Invoice Line`](#sales-invoice-line) | Matches Line No.; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Blanket Order No.` | [`Sales Header`](#sales-header) | Matches No. |
| `Blanket Order Line No.` | [`Sales Line`](#sales-line) | Matches Line No.; Document No. = Blanket Order No. |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Matches Deferral Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code; when Type = Item |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Subscription Contract No.` | [`Customer Subscription Contract`](25-abonelik.md#customer-subscription-contract) | Matches No. |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](25-abonelik.md#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Posted Exp. Report No.` | [`Expense Report Header`](28-masraf.md#expense-report-header) | Matches No. |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | Matches No. |

## Sales Cr.Memo Header

Posted sales credit memo headers

> Table number 114. SQL name: `[COMPANY NAME$Sales Cr_Memo Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Cr_Memo Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; E-Document Connector - Avalara `$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `No.` | Code | 20 | Credit memo number |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Sales Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Sales Cr.Memo Line |
| `Amount Including VAT` | Decimal |  | Total with VAT added; FlowField, not in SQL, calculated from Sales Cr.Memo Line |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Registration Number` | Text | 50 | Official registration number of the company |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name |
| `Sell-to Customer Name 2` | Text | 50 | Sell-to customer: second line of the customer name |
| `Sell-to Address` | Text | 100 | Sell-to customer: street address |
| `Sell-to Address 2` | Text | 50 | Sell-to customer: second address line |
| `Sell-to City` | Text | 30 | Sell-to customer: city |
| `Sell-to Contact` | Text | 100 | Sell-to customer: contact |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Sell-to Post Code` | Code | 20 | Sell-to customer: postal code |
| `Sell-to County` | Text | 30 | Sell-to customer: county or state |
| `Sell-to Country/Region Code` | Code | 10 | Sell-to customer: country/region code |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Package Tracking No.` | Text | 50 | Tracking number |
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
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `Alt. VAT Registration No.` | Boolean |  | An alternative VAT registration number is used |
| `Alt. Gen. Bus Posting Group` | Boolean |  | An alternative general business posting group is used |
| `Alt. VAT Bus Posting Group` | Boolean |  | An alternative VAT business posting group is used |
| `Sell-to Phone No.` | Text | 30 | Sell-to customer: phone |
| `Sell-to E-Mail` | Text | 80 | Sell-to customer: email address |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Rcvd.-from Count./Region Code` | Code | 10 | Country/region code where it was received |
| `Work Description` | Blob |  | Description of the work printed on the document |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Document Exchange Identifier` | Text | 50 | Document exchange identifier |
| `Document Exchange Status` | Enum |  | Document exchange status (0 Not Sent, 1 Sent to Document Exchange Service, 2 Delivered to Recipient, 3 Delivery Failed, 4 Pending Connection to Recipient) |
| `Doc. Exch. Original Identifier` | Text | 50 | Original document exchange identifier |
| `Paid` | Boolean |  | Paid; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Remaining Amount` | Decimal |  | Amount that is still open; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Cust. Ledger Entry No.` | Integer |  | Customer ledger entry number |
| `Invoice Discount Amount` | Decimal |  | Invoice discount amount; FlowField, not in SQL, calculated from Sales Cr.Memo Line |
| `Cancelled` | Boolean |  | The document has been canceled; FlowField, not in SQL, calculated from Cancelled Document |
| `Corrective` | Boolean |  | Correction document; FlowField, not in SQL, calculated from Cancelled Document |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Sell-to Contact No.` | Code | 20 | Number of the contact that placed the order |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Opportunity No.` | Code | 20 | Sales opportunity it is linked to |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Return Order No.` | Code | 20 | Return order it belongs to |
| `Return Order No. Series` | Code | 20 | Number series for return orders |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Get Return Receipt Used` | Boolean |  | Get Return Receipt Lines was used |
| `Draft Cr. Memo SystemId` | Guid |  | SystemId of the draft credit memo |
| `QR Code Image` | MediaSet |  | QR code image; added by E-Document Core |
| `QR Code Base64` | Blob |  | QR code (Base64 text); added by E-Document Core |
| `Shpfy Refund Id` | BigInteger |  | Shopify refund ID; added by Shopify Connector |
| `Recurring Billing` | Boolean |  | Created by subscription billing; added by Subscription Billing |
| `Sub. Contract Detail Overview` | Enum |  | Contract details added to the invoice (0 None, 1 Without prices, 2 Complete); added by Subscription Billing |
| `Auto Contract Billing` | Boolean |  | Permission to run automatic contract billing; added by Subscription Billing |
| `Sustainability Lines Exist` | Boolean |  | Has sustainability lines; FlowField, not in SQL, calculated from Sales Cr.Memo Line; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; FlowField, not in SQL, calculated from Sustainability Value Entry; added by Sustainability |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Avalara Doc. ID` | Text | 50 | Avalara document ID; added by E-Document Connector - Avalara |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Prepmt. Cr. Memo No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Rcvd.-from Count./Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Cust. Ledger Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Matches Entry No. |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Opportunity No.` | [`Opportunity`](16-crm.md#opportunity) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Return Order No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Shpfy Refund Id` | [`Shpfy Refund Header`](24-shopify.md#shpfy-refund-header) | Matches Refund Id |

## Sales Cr.Memo Line

Posted sales credit memo lines

> Table number 115. SQL name: `[COMPANY NAME$Sales Cr_Memo Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Cr_Memo Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account, 8000 Subscription) |
| `No.` | Code | 20 | Number of the item, account or resource (depending on Type) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Unit Price` | Decimal |  | Unit sales price |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Job No.` | Code | 20 | Project number |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Category` | Code | 10 | Tax category |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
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
| `Line Discount Calculation` | Option |  | How the line discount is calculated (0 None, 1 %, 2 Amount) |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Contract Entry No.` | Integer |  | Project contract entry number |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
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
| `Appl.-from Item Entry` | Integer |  | Number of the source item entry (for the cost on returns) |
| `Return Receipt No.` | Code | 20 | Posted return receipt it refers to |
| `Return Receipt Line No.` | Integer |  | Line on the posted return receipt |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name; FlowField, not in SQL, calculated from Customer |
| `Shpfy Refund Id` | BigInteger |  | Shopify refund ID; added by Shopify Connector |
| `Shpfy Refund Line Id` | BigInteger |  | Shopify refund line ID; added by Shopify Connector |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to; added by Subscription Billing |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract; added by Subscription Billing |
| `Recurring Billing from` | Date |  | Start of the billed period; added by Subscription Billing |
| `Recurring Billing to` | Date |  | End of the billed period; added by Subscription Billing |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `EPR Fee per Unit` | Decimal |  | Extended producer responsibility fee per unit; added by Sustainability |
| `Total EPR Fee` | Decimal |  | Total extended producer responsibility fee; added by Sustainability |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Automatic Account Group` | Code | 10 | Automatic account group; added by Automatic Account Codes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Document No.` | [`Sales Cr.Memo Header`](#sales-crmemo-header) | Matches No. |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Type = Fixed Asset |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Sales Cr.Memo Line`](#sales-crmemo-line) | Matches Line No.; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Blanket Order No.` | [`Sales Header`](#sales-header) | Matches No. |
| `Blanket Order Line No.` | [`Sales Line`](#sales-line) | Matches Line No.; Document No. = Blanket Order No. |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Matches Deferral Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code; when Type = Item |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Shpfy Refund Id` | [`Shpfy Refund Header`](24-shopify.md#shpfy-refund-header) | Matches Refund Id |
| `Subscription Contract No.` | [`Customer Subscription Contract`](25-abonelik.md#customer-subscription-contract) | Matches No. |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](25-abonelik.md#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | Matches No. |

## Return Receipt Header

Posted return receipt headers (customer returns)

> Table number 6660. SQL name: `[COMPANY NAME$Return Receipt Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Return Receipt Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `No.` | Code | 20 | Number that identifies the record |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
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
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Sales Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name |
| `Sell-to Customer Name 2` | Text | 50 | Sell-to customer: second line of the customer name |
| `Sell-to Address` | Text | 100 | Sell-to customer: street address |
| `Sell-to Address 2` | Text | 50 | Sell-to customer: second address line |
| `Sell-to City` | Text | 30 | Sell-to customer: city |
| `Sell-to Contact` | Text | 100 | Sell-to customer: contact |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Sell-to Post Code` | Code | 20 | Sell-to customer: postal code |
| `Sell-to County` | Text | 30 | Sell-to customer: county or state |
| `Sell-to Country/Region Code` | Code | 10 | Sell-to customer: country/region code |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Package Tracking No.` | Text | 50 | Tracking number |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Rcvd.-from Count./Region Code` | Code | 10 | Country/region code where it was received |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Sell-to Contact No.` | Code | 20 | Number of the contact that placed the order |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Opportunity No.` | Code | 20 | Sales opportunity it is linked to |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Warehouse Handling Time` | DateFormula |  | Warehouse handling time |
| `Late Order Shipping` | Boolean |  | Has late shipments |
| `Return Order No.` | Code | 20 | Return order it belongs to |
| `Return Order No. Series` | Code | 20 | Number series for return orders |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Shpfy Refund Id` | BigInteger |  | Shopify refund ID; added by Shopify Connector |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Bill-to Country/Region Code = '' |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Ship-to Country/Region Code = '' |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Sell-to Country/Region Code = '' |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Bill-to Country/Region Code = '' |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Sell-to Country/Region Code = '' |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Ship-to Country/Region Code = '' |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Rcvd.-from Count./Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Opportunity No.` | [`Opportunity`](16-crm.md#opportunity) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Return Order No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Shpfy Refund Id` | [`Shpfy Refund Header`](24-shopify.md#shpfy-refund-header) | Matches Refund Id |

## Return Receipt Line

Posted return receipt lines (customer returns)

> Table number 6661. SQL name: `[COMPANY NAME$Return Receipt Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Return Receipt Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account, 8000 Subscription) |
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Unit Price` | Decimal |  | Unit sales price |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Item Rcpt. Entry No.` | Integer |  | Number of the item ledger entry for the receipt |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Job No.` | Code | 20 | Project number |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Quantity Invoiced` | Decimal |  | Quantity that has been invoiced |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Currency Code` | Code | 10 | Currency code (blank: local currency); FlowField, not in SQL, calculated from Return Receipt Header |
| `Blanket Order No.` | Code | 20 | Blanket order it was created from |
| `Blanket Order Line No.` | Integer |  | Line number of the blanket order |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Posting Date` | Date |  | Date the entry is posted on |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Contract Entry No.` | Integer |  | Project contract entry number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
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
| `Return Qty. Rcd. Not Invd.` | Decimal |  | Return quantity received but not invoiced |
| `Appl.-from Item Entry` | Integer |  | Number of the source item entry (for the cost on returns) |
| `Item Charge Base Amount` | Decimal |  | Base amount for item charges |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Return Order No.` | Code | 20 | Return order it belongs to |
| `Return Order Line No.` | Integer |  | Return order line number |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name; FlowField, not in SQL, calculated from Customer |
| `Shpfy Refund Id` | BigInteger |  | Shopify refund ID; added by Shopify Connector |
| `Shpfy Refund Line Id` | BigInteger |  | Shopify refund line ID; added by Shopify Connector |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `EPR Fee per Unit` | Decimal |  | Extended producer responsibility fee per unit; added by Sustainability |
| `Total EPR Fee` | Decimal |  | Total extended producer responsibility fee; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Document No.` | [`Return Receipt Header`](#return-receipt-header) | Matches No. |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Type = Fixed Asset |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Return Receipt Line`](#return-receipt-line) | Matches Line No.; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Blanket Order No.` | [`Sales Header`](#sales-header) | Matches No. |
| `Blanket Order Line No.` | [`Sales Line`](#sales-line) | Matches Line No.; Document No. = Blanket Order No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code; when Type = Item |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Shpfy Refund Id` | [`Shpfy Refund Header`](24-shopify.md#shpfy-refund-header) | Matches Refund Id |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |

## Sales Header Archive

Headers of archived sales document versions

> Table number 5107. SQL name: `[COMPANY NAME$Sales Header Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Header Archive]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`.

**Primary key:** `Document Type, No., Doc. No. Occurrence, Version No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `No.` | Code | 20 | Number that identifies the record |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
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
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Price Group Code` | Code | 10 | Price group code |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Cust./Item Disc. Gr.` | Code | 20 | Customer/item discount group |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Order Class` | Code | 10 | Order class |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Sales Comment Line Archive |
| `No. Printed` | Integer |  | Number of times printed |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Ship` | Boolean |  | Ship (posting option) |
| `Invoice` | Boolean |  | Invoice (posting option) |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Sales Line Archive |
| `Amount Including VAT` | Decimal |  | Total with VAT added; FlowField, not in SQL, calculated from Sales Line Archive |
| `Shipping No.` | Code | 20 | Number of the shipment to be created |
| `Posting No.` | Code | 20 | Number of the posted document to be created |
| `Last Shipping No.` | Code | 20 | Last shipment number |
| `Last Posting No.` | Code | 20 | Number of the last posted document |
| `Prepayment No.` | Code | 20 | Prepayment invoice number |
| `Last Prepayment No.` | Code | 20 | Last prepayment invoice number |
| `Prepmt. Cr. Memo No.` | Code | 20 | Prepayment credit memo number |
| `Last Prepmt. Cr. Memo No.` | Code | 20 | Last prepayment credit memo number |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Combine Shipments` | Boolean |  | Combine shipments in one invoice |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name |
| `Sell-to Customer Name 2` | Text | 50 | Sell-to customer: second line of the customer name |
| `Sell-to Address` | Text | 100 | Sell-to customer: street address |
| `Sell-to Address 2` | Text | 50 | Sell-to customer: second address line |
| `Sell-to City` | Text | 30 | Sell-to customer: city |
| `Sell-to Contact` | Text | 100 | Sell-to customer: contact |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Sell-to Post Code` | Code | 20 | Sell-to customer: postal code |
| `Sell-to County` | Text | 30 | Sell-to customer: county or state |
| `Sell-to Country/Region Code` | Code | 10 | Sell-to customer: country/region code |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Package Tracking No.` | Text | 50 | Tracking number |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Shipping No. Series` | Code | 20 | Number series for shipments |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `Applies-to ID` | Code | 50 | Application mark (entries with the same value are applied together) |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Released, 2 Pending Approval, 3 Pending Prepayment) |
| `Invoice Discount Calculation` | Option |  | How the invoice discount is calculated (0 None, 1 %, 2 Amount) |
| `Invoice Discount Value` | Decimal |  | Value of the invoice discount |
| `Send IC Document` | Boolean |  | Send the intercompany document |
| `IC Status` | Enum |  | Intercompany status (0 New, 1 Pending, 2 Sent) |
| `Sell-to IC Partner Code` | Code | 20 | Sell-to customer: intercompany partner code |
| `Bill-to IC Partner Code` | Code | 20 | Bill-to customer: intercompany partner code |
| `IC Reference Document No.` | Code | 20 | Intercompany reference document number |
| `IC Direction` | Enum |  | Intercompany direction (0 Outgoing, 1 Incoming) |
| `Prepayment %` | Decimal |  | Prepayment percentage |
| `Prepayment No. Series` | Code | 20 | Number series for prepayments |
| `Compress Prepayment` | Boolean |  | Combine prepayment lines |
| `Prepayment Due Date` | Date |  | Due date of the prepayment |
| `Prepmt. Cr. Memo No. Series` | Code | 20 | Number series for prepayment credit memos |
| `Prepmt. Posting Description` | Text | 100 | Posting description of the prepayment |
| `Prepmt. Pmt. Discount Date` | Date |  | Payment discount date of the prepayment |
| `Prepmt. Payment Terms Code` | Code | 10 | Payment terms code of the prepayment |
| `Prepmt. Payment Discount %` | Decimal |  | Payment discount on the prepayment (%) |
| `No. of Archived Versions` | Integer |  | Number of archived versions; FlowField, not in SQL, calculated from Sales Header Archive |
| `Sales Quote No.` | Code | 20 | Sales quote number |
| `Quote Valid Until Date` | Date |  | Date the quote is valid until |
| `Quote Sent to Customer` | DateTime |  | Time the quote was sent to the customer |
| `Quote Accepted` | Boolean |  | Quote was accepted |
| `Quote Accepted Date` | Date |  | Date the quote was accepted |
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `Incoming Document Entry No.` | Integer |  | Entry number of the incoming document |
| `Sell-to Phone No.` | Text | 30 | Sell-to customer: phone |
| `Sell-to E-Mail` | Text | 80 | Sell-to customer: email address |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Rcvd.-from Count./Region Code` | Code | 10 | Country/region code where it was received |
| `Work Description` | Blob |  | Description of the work printed on the document |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Source Doc. Exists` | Boolean |  | Source document still exists; FlowField, not in SQL, calculated from Sales Header |
| `Last Archived Date` | DateTime |  | Date last archived; FlowField, not in SQL, calculated from Sales Header Archive |
| `Interaction Exist` | Boolean |  | Has logged interactions |
| `Time Archived` | Time |  | Time archived |
| `Date Archived` | Date |  | Date archived |
| `Archived By` | Code | 50 | User who archived it |
| `Version No.` | Integer |  | Number of the archived version |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Sell-to Contact No.` | Code | 20 | Number of the contact that placed the order |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Opportunity No.` | Code | 20 | Sales opportunity it is linked to |
| `Sell-to Customer Templ. Code` | Code | 20 | Sell-to customer: customer template code |
| `Bill-to Customer Templ. Code` | Code | 20 | Bill-to customer: customer template code |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Completely Shipped` | Boolean |  | Everything has been shipped; FlowField, not in SQL, calculated from Sales Line Archive |
| `Posting from Whse. Ref.` | Integer |  | Posted from the warehouse |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Outbound Whse. Handling Time` | DateFormula |  | Handling time for outbound goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Late Order Shipping` | Boolean |  | Has late shipments; FlowField, not in SQL, calculated from Sales Line Archive |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Receive` | Boolean |  | Receive (posting option) |
| `Return Receipt No.` | Code | 20 | Posted return receipt it refers to |
| `Return Receipt No. Series` | Code | 20 | Number series for return receipts |
| `Last Return Receipt No.` | Code | 20 | Last return receipt number |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Get Shipment Used` | Boolean |  | Get Shipment Lines was used |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Shpfy Order Id` | BigInteger |  | Order ID in Shopify; added by Shopify Connector |
| `Shpfy Order No.` | Code | 50 | Shopify order number; added by Shopify Connector |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Price Group Code` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Cust./Item Disc. Gr.` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Last Shipping No.` | [`Sales Shipment Header`](#sales-shipment-header) | Matches No. |
| `Last Posting No.` | [`Sales Invoice Header`](#sales-invoice-header) | Matches No. |
| `Last Prepayment No.` | [`Sales Invoice Header`](#sales-invoice-header) | Matches No. |
| `Last Prepmt. Cr. Memo No.` | [`Sales Invoice Header`](#sales-invoice-header) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Shipping No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Sell-to IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Bill-to IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Prepayment No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Prepmt. Cr. Memo No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Prepmt. Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Sales Quote No.` | [`Sales Header`](#sales-header) | Matches No.; No. = Sales Quote No. |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Matches Entry No. |
| `Rcvd.-from Count./Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Archived By` | [`User`](30-platform.md#user) | Matches User Name |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Opportunity No.` | [`Opportunity`](16-crm.md#opportunity) | Matches No.; Contact No. = Sell-to Contact No. |
| `Sell-to Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Matches Code |
| `Bill-to Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Return Receipt No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Last Return Receipt No.` | [`Return Receipt Header`](#return-receipt-header) | Matches No. |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |

## Sales Line Archive

Lines of archived sales document versions

> Table number 5108. SQL name: `[COMPANY NAME$Sales Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Line Archive]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`.

**Primary key:** `Document Type, Document No., Doc. No. Occurrence, Version No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account, 8000 Subscription) |
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Quantity Disc. Code` | Code | 20 | Quantity discount code |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Outstanding Quantity` | Decimal |  | Quantity not yet shipped or received |
| `Qty. to Invoice` | Decimal |  | Quantity to invoice |
| `Qty. to Ship` | Decimal |  | Quantity to ship |
| `Unit Price` | Decimal |  | Unit sales price |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Quantity Disc. %` | Decimal |  | Quantity discount (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Price Group Code` | Code | 10 | Price group code |
| `Allow Quantity Disc.` | Boolean |  | Allow quantity discount |
| `Job No.` | Code | 20 | Project number |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Cust./Item Disc. %` | Decimal |  | Customer/item discount (%) |
| `Outstanding Amount` | Decimal |  | Amount not yet shipped or received |
| `Qty. Shipped Not Invoiced` | Decimal |  | Quantity shipped but not invoiced |
| `Shipped Not Invoiced` | Decimal |  | Amount shipped but not invoiced |
| `Quantity Shipped` | Decimal |  | Quantity shipped so far |
| `Quantity Invoiced` | Decimal |  | Quantity that has been invoiced |
| `Shipment No.` | Code | 20 | Posted shipment it refers to |
| `Shipment Line No.` | Integer |  | Line on the posted shipment |
| `Profit %` | Decimal |  | Profit percentage |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Purchase Order No.` | Code | 20 | Purchase order it is linked to |
| `Purch. Order Line No.` | Integer |  | Line number of the purchase order |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Outstanding Amount (LCY)` | Decimal |  | Outstanding amount, in local currency |
| `Shipped Not Invoiced (LCY)` | Decimal |  | Amount shipped but not invoiced, in local currency |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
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
| `Job Contract Entry No.` | Integer |  | Project contract entry number |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Returns Deferral Start Date` | Date |  | Deferral start date for returns |
| `Version No.` | Integer |  | Number of the archived version |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Planned` | Boolean |  | Created by planning |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Outstanding Qty. (Base)` | Decimal |  | Outstanding quantity (in base unit) |
| `Qty. to Invoice (Base)` | Decimal |  | Quantity to invoice (in base unit) |
| `Qty. to Ship (Base)` | Decimal |  | Quantity to ship (in base unit) |
| `Qty. Shipped Not Invd. (Base)` | Decimal |  | Quantity shipped but not invoiced (in base unit) |
| `Qty. Shipped (Base)` | Decimal |  | Quantity shipped (in base unit) |
| `Qty. Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
| `Duplicate in Depreciation Book` | Code | 10 | Depreciation book to copy to |
| `Use Duplication List` | Boolean |  | Use the copy list |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Out-of-Stock Substitution` | Boolean |  | Substituted because the item was not available |
| `Substitution Available` | Boolean |  | Has a substitute; FlowField, not in SQL, calculated from Item Substitution |
| `Originally Ordered No.` | Code | 20 | Item number ordered originally |
| `Originally Ordered Var. Code` | Code | 10 | Variant code ordered originally |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Special Order` | Boolean |  | Bought for one specific sales order |
| `Special Order Purchase No.` | Code | 20 | Purchase number of the special order |
| `Special Order Purch. Line No.` | Integer |  | Purchase line number of the special order |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Completely Shipped` | Boolean |  | Everything has been shipped |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Outbound Whse. Handling Time` | DateFormula |  | Handling time for outbound goods |
| `Planned Delivery Date` | Date |  | Date the goods are planned to reach the customer |
| `Planned Shipment Date` | Date |  | Planned shipment date |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Allow Item Charge Assignment` | Boolean |  | Allow item charge assignment |
| `Return Qty. to Receive` | Decimal |  | Return quantity to receive |
| `Return Qty. to Receive (Base)` | Decimal |  | Return quantity to receive (in base unit) |
| `Return Qty. Rcd. Not Invd.` | Decimal |  | Return quantity received but not invoiced |
| `Ret. Qty. Rcd. Not Invd.(Base)` | Decimal |  | Return quantity received but not invoiced (in base unit) |
| `Return Amt. Rcd. Not Invd.` | Decimal |  | Return amount received but not invoiced |
| `Ret. Amt. Rcd. Not Invd. (LCY)` | Decimal |  | Return amount received but not invoiced, in local currency |
| `Return Qty. Received` | Decimal |  | Return quantity received |
| `Return Qty. Received (Base)` | Decimal |  | Return quantity received (in base unit) |
| `Appl.-from Item Entry` | Integer |  | Number of the source item entry (for the cost on returns) |
| `BOM Item No.` | Code | 20 | Item number of the parent BOM it belongs to |
| `Return Receipt No.` | Code | 20 | Posted return receipt it refers to |
| `Return Receipt Line No.` | Integer |  | Line on the posted return receipt |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Service Contract No.` | Code | 20 | Service contract it belongs to |
| `Service Order No.` | Code | 20 | Service order it belongs to |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Appl.-to Service Entry` | Integer |  | Number of the service entry to apply to |
| `Service Item Line No.` | Integer |  | Line number of the service item |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Service price adjustment group code |
| `Shpfy Order Line Id` | BigInteger |  | Shopify order line ID; added by Shopify Connector |
| `Shpfy Order No.` | Code | 50 | Shopify order number; added by Shopify Connector |
| `Exclude from Doc. Total` | Boolean |  | Leave out of the document total; added by Subscription Billing |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Document No.` | [`Sales Header Archive`](#sales-header-archive) | Matches No.; Document Type = Document Type; Version No. = Version No. |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Type = Fixed Asset |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Price Group Code` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Purchase Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No.; when Drop Shipment = true |
| `Purch. Order Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Matches Line No.; Document No. = Purchase Order No.; when Drop Shipment = true |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Sales Line Archive`](#sales-line-archive) | Matches Line No.; Document Type = Document Type; Document No. = Document No.; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Blanket Order No.` | [`Sales Header`](#sales-header) | Matches No. |
| `Blanket Order Line No.` | [`Sales Line`](#sales-line) | Matches Line No.; Document No. = Blanket Order No. |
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
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Originally Ordered No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `Originally Ordered Var. Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Originally Ordered No.; when Type = Item |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Matches Code |
| `Special Order Purchase No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No.; when Special Order = true |
| `Special Order Purch. Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Matches Line No.; Document No. = Special Order Purchase No.; when Special Order = true |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `BOM Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Service Contract No.` | [`Service Contract Header`](15-servis.md#service-contract-header) | Matches Contract No.; Customer No. = Sell-to Customer No.; Bill-to Customer No. = Bill-to Customer No. |
| `Service Item No.` | [`Service Item`](15-servis.md#service-item) | Matches No.; Customer No. = Sell-to Customer No. |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](15-servis.md#service-price-adjustment-group) | Matches Code |

## Sales Comment Line

Comments on sales documents

> Table number 44. SQL name: `[COMPANY NAME$Sales Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Comment Line]` in NAV (if that version has it).

**Primary key:** `Document Type, No., Document Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order, 6 Shipment, 7 Posted Invoice, 8 Posted Credit Memo, 9 Posted Return Receipt) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |
| `Document Line No.` | Integer |  | Line in the document it belongs to |

## Item Charge Assignment (Sales)

Assignment of item charges to sales lines

> Table number 5809. SQL name: `[COMPANY NAME$Item Charge Assignment (Sales)$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Charge Assignment (Sales)]` in NAV (if that version has it).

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
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order, 6 Shipment, 7 Return Receipt) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Applies-to Doc. Line No.` | Integer |  | Line number in the assigned document |
| `Applies-to Doc. Line Amount` | Decimal |  | Amount of the assigned document line |
| `Qty. to Handle` | Decimal |  | Quantity to handle |
| `Amount to Handle` | Decimal |  | Amount to process |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Sales Header`](#sales-header) | Matches No.; Document Type = Document Type |
| `Document Line No.` | [`Sales Line`](#sales-line) | Matches Line No.; Document Type = Document Type; Document No. = Document No. |
| `Item Charge No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No. |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Applies-to Doc. No.` | [`Sales Header`](#sales-header) | Matches No.; when Applies-to Doc. Type = Order |
| `Applies-to Doc. No.` | [`Sales Shipment Header`](#sales-shipment-header) | Matches No.; when Applies-to Doc. Type = Shipment |
| `Applies-to Doc. No.` | [`Return Receipt Header`](#return-receipt-header) | Matches No.; when Applies-to Doc. Type = Return Receipt |
| `Applies-to Doc. Line No.` | [`Sales Line`](#sales-line) | Matches Line No.; Document No. = Applies-to Doc. No.; when Applies-to Doc. Type = Order |
| `Applies-to Doc. Line No.` | [`Sales Shipment Line`](#sales-shipment-line) | Matches Line No.; Document No. = Applies-to Doc. No.; when Applies-to Doc. Type = Shipment |
| `Applies-to Doc. Line No.` | [`Return Receipt Line`](#return-receipt-line) | Matches Line No.; Document No. = Applies-to Doc. No.; when Applies-to Doc. Type = Return Receipt |

## Standard Sales Code

Sets of reusable sales lines

> Table number 170. SQL name: `[COMPANY NAME$Standard Sales Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Sales Code]` in NAV (if that version has it).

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

## Standard Sales Line

Reusable sales lines

> Table number 171. SQL name: `[COMPANY NAME$Standard Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Sales Line]` in NAV (if that version has it).

**Primary key:** `Standard Sales Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Standard Sales Code` | Code | 10 | Standard sales code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account, 8000 Subscription) |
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
| `Standard Sales Code` | [`Standard Sales Code`](#standard-sales-code) | Matches Code |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Standard Customer Sales Code

Standard sales line sets linked to customers

> Table number 172. SQL name: `[COMPANY NAME$Standard Customer Sales Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Customer Sales Code]` in NAV (if that version has it).

**Primary key:** `Customer No., Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Customer No.` | Code | 20 | Number of the customer card |
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Valid From Date` | Date |  | Valid from |
| `Valid To date` | Date |  | Valid to |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Direct Debit Mandate ID` | Code | 35 | Direct debit mandate number |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Insert Rec. Lines On Quotes` | Option |  | Do not copy recurring lines to quotes (0 Manual, 1 Automatic, 2 Always Ask) |
| `Insert Rec. Lines On Orders` | Option |  | Do not copy recurring lines to orders (0 Manual, 1 Automatic, 2 Always Ask) |
| `Insert Rec. Lines On Invoices` | Option |  | Do not copy recurring lines to invoices (0 Manual, 1 Automatic, 2 Always Ask) |
| `Insert Rec. Lines On Cr. Memos` | Option |  | Do not copy recurring lines to credit memos (0 Manual, 1 Automatic, 2 Always Ask) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Code` | [`Standard Sales Code`](#standard-sales-code) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | Matches ID; Customer No. = Customer No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Sales Prepayment %

Prepayment percentages for sales

> Table number 459. SQL name: `[COMPANY NAME$Sales Prepayment _$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Prepayment _]` in NAV (if that version has it).

**Primary key:** `Item No., Sales Type, Sales Code, Starting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Sales Type` | Option |  | Sales type (0 Customer, 1 Customer Price Group, 2 All Customers) |
| `Sales Code` | Code | 20 | Sales code |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Prepayment %` | Decimal |  | Prepayment percentage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Sales Code` | [`Customer`](02-musteri.md#customer) | Matches No.; when Sales Type = Customer |
| `Sales Code` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code; when Sales Type = Customer Price Group |

## Sales & Receivables Setup

Sales and receivables setup (single row)

> Table number 311. SQL name: `[COMPANY NAME$Sales & Receivables Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales & Receivables Setup]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Bank Deposits `$7a129d06-5fd6-4fb6-b82b-0bf539c779d0`.

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Discount Posting` | Option |  | Rule for posting discounts (0 No Discounts, 1 Invoice Discounts, 2 Line Discounts, 3 All Discounts) |
| `Credit Warnings` | Option |  | Credit limit warnings (0 Both Warnings, 1 Credit Limit, 2 Overdue Balance, 3 No Warning) |
| `Stockout Warning` | Boolean |  | Stockout warning |
| `Shipment on Invoice` | Boolean |  | Create a shipment when an invoice is posted |
| `Invoice Rounding` | Boolean |  | Round invoice amounts |
| `Ext. Doc. No. Mandatory` | Boolean |  | External document number is mandatory |
| `Customer Nos.` | Code | 20 | Number series for customers |
| `Quote Nos.` | Code | 20 | Number series for quotes |
| `Order Nos.` | Code | 20 | Number series for orders |
| `Invoice Nos.` | Code | 20 | Number series for invoices |
| `Posted Invoice Nos.` | Code | 20 | Number series for posted invoices |
| `Credit Memo Nos.` | Code | 20 | Number series for credit memos |
| `Posted Credit Memo Nos.` | Code | 20 | Number series for posted credit memos |
| `Posted Shipment Nos.` | Code | 20 | Number series for posted shipments |
| `Reminder Nos.` | Code | 20 | Number series for reminders |
| `Issued Reminder Nos.` | Code | 20 | Number series for issued reminders |
| `Fin. Chrg. Memo Nos.` | Code | 20 | Number series for finance charge memos |
| `Issued Fin. Chrg. M. Nos.` | Code | 20 | Number series for issued finance charge memos |
| `Posted Prepmt. Inv. Nos.` | Code | 20 | Number series for posted prepayment invoices |
| `Posted Prepmt. Cr. Memo Nos.` | Code | 20 | Number series for posted prepayment credit memos |
| `Blanket Order Nos.` | Code | 20 | Number series for blanket orders |
| `Calc. Inv. Discount` | Boolean |  | Calculate the invoice discount automatically |
| `Appln. between Currencies` | Option |  | Rule for application between currencies (0 None, 1 EMU, 2 All) |
| `Copy Comments Blanket to Order` | Boolean |  | Copy comments from the blanket order to the order |
| `Copy Comments Order to Invoice` | Boolean |  | Copy comments from the order to the invoice |
| `Copy Comments Order to Shpt.` | Boolean |  | Copy comments from the order to the shipment |
| `Allow VAT Difference` | Boolean |  | Allow VAT differences |
| `Calc. Inv. Disc. per VAT ID` | Boolean |  | Calculate the invoice discount per VAT identifier |
| `Logo Position on Documents` | Option |  | Position of the logo on documents (0 No Logo, 1 Left, 2 Center, 3 Right) |
| `Check Prepmt. when Posting` | Boolean |  | Check prepayments when posting |
| `Prepmt. Auto Update Frequency` | Option |  | How often the prepayment status is updated (0 Never, 1 Daily, 2 Weekly) |
| `Default Posting Date` | Enum |  | Default posting date (0 Work Date, 1 No Date) |
| `Default Quantity to Ship` | Option |  | Default quantity to ship (0 Remainder, 1 Blank) |
| `Post with Job Queue` | Boolean |  | Post with the job queue |
| `Job Queue Category Code` | Code | 10 | Jobs in the same category do not run at the same time |
| `Job Queue Priority for Post` | Integer |  | Priority of the posting job |
| `Post & Print with Job Queue` | Boolean |  | Post and print with the job queue |
| `Job Q. Prio. for Post & Print` | Integer |  | Priority of the post-and-print job |
| `Notify On Success` | Boolean |  | Notify on success |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | VAT business posting group used for the price |
| `Direct Debit Mandate Nos.` | Code | 20 | Number series for direct debit mandates |
| `Allow Document Deletion Before` | Date |  | Documents before this date can be deleted |
| `Report Output Type` | Enum |  | Report output type (0 PDF, 3 Print) |
| `Document Default Line Type` | Enum |  | Default line type on documents (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account, 8000 Subscription) |
| `Default Item Quantity` | Boolean |  | Quantity defaults to 1 |
| `Create Item from Description` | Boolean |  | Create an item card when a description is entered |
| `Archive Quotes` | Option |  | Archive quotes (0 Never, 1 Question, 2 Always) |
| `Archive Orders` | Boolean |  | Archive orders |
| `Archive Blanket Orders` | Boolean |  | Archive blanket orders |
| `Archive Return Orders` | Boolean |  | Archive return orders |
| `Default G/L Account Quantity` | Boolean |  | Quantity defaults to 1 on G/L account lines |
| `Create Item from Item No.` | Boolean |  | Create an item card when an item number is entered; to be removed |
| `Copy Customer Name to Entries` | Boolean |  | Copy the customer name to entries |
| `Ignore Updated Addresses` | Boolean |  | Do not ask about address changes from the card |
| `Skip Manual Reservation` | Boolean |  | Skip manual reservations |
| `Disable Search by Name` | Boolean |  | Turn off search by name |
| `Allow Multiple Posting Groups` | Boolean |  | Lets one card use more than one posting group |
| `Check Multiple Posting Groups` | Enum |  | Check multiple posting groups |
| `Quote Validity Calculation` | DateFormula |  | Quote validity period |
| `S. Invoice Template Name` | Code | 10 | Journal template for sales invoices |
| `S. Cr. Memo Template Name` | Code | 10 | Journal template for sales credit memos |
| `S. Prep. Inv. Template Name` | Code | 10 | Journal template for sales prepayment invoices |
| `S. Prep. Cr.Memo Template Name` | Code | 10 | Journal template for sales prepayment credit memos |
| `IC Sales Invoice Template Name` | Code | 10 | Journal template for intercompany sales invoices |
| `IC Sales Cr. Memo Templ. Name` | Code | 10 | Journal template for intercompany sales credit memos |
| `Fin. Charge Jnl. Template Name` | Code | 10 | Journal template for finance charges |
| `Reminder Journal Template Name` | Code | 10 | Journal template for reminders |
| `Reminder Journal Batch Name` | Code | 10 | Journal batch for reminders |
| `Copy Line Descr. to G/L Entry` | Boolean |  | Copy the line description to the G/L entry |
| `Fin. Charge Jnl. Batch Name` | Code | 10 | Journal batch for finance charges |
| `Canceled Issued Reminder Nos.` | Code | 20 | Number series for canceled reminders |
| `Canc. Iss. Fin. Ch. Mem. Nos.` | Code | 20 | Number series for canceled finance charge memos |
| `Write-in Product Type` | Option |  | Line type for an item that was typed in freely (0 Item, 1 Resource) |
| `Write-in Product No.` | Code | 20 | Number of an item that was typed in freely |
| `Auto Post Non-Invt. via Whse.` | Enum |  | Post non-inventory lines with the warehouse document (0 None, 1 Attached/Assigned, 2 All) |
| `Posted Return Receipt Nos.` | Code | 20 | Number series for posted return receipts |
| `Copy Cmts Ret.Ord. to Ret.Rcpt` | Boolean |  | Copy comments from the return order to the return receipt |
| `Copy Cmts Ret.Ord. to Cr. Memo` | Boolean |  | Copy comments from the return order to the credit memo |
| `Return Order Nos.` | Code | 20 | Number series for return orders |
| `Return Receipt on Credit Memo` | Boolean |  | Create a return receipt when a credit memo is posted |
| `Exact Cost Reversing Mandatory` | Boolean |  | Exact cost reversal is mandatory |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Price List Nos.` | Code | 20 | Number series for price lists |
| `Allow Editing Active Price` | Boolean |  | Allow active prices to be edited |
| `Default Price List Code` | Code | 20 | Default price list code |
| `Use Customized Lookup` | Boolean |  | Use customized lookup pages |
| `Customer Group Dimension Code` | Code | 20 | Dimension code of the customer group |
| `Salesperson Dimension Code` | Code | 20 | Dimension code of the salesperson |
| `Freight G/L Acc. No.` | Code | 20 | G/L account number for freight |
| `Link Doc. Date To Posting Date` | Boolean |  | Link the document date to the posting date |
| `Posting Date Check on Posting` | Boolean |  | Ask to confirm the posting date when posting |
| `Bank Deposit Nos.` | Code | 20 | Number series for bank deposits; added by Bank Deposits |
| `Post Bank Deposits as Lump Sum` | Boolean |  | Post the bank deposit as a lump sum; added by Bank Deposits |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Quote Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Shipment Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Reminder Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Issued Reminder Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Fin. Chrg. Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Issued Fin. Chrg. M. Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Prepmt. Inv. Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Prepmt. Cr. Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Blanket Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Job Queue Category Code` | [`Job Queue Category`](21-sistem.md#job-queue-category) | Matches Code |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Direct Debit Mandate Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `S. Invoice Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `S. Cr. Memo Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `S. Prep. Inv. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `S. Prep. Cr.Memo Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `IC Sales Invoice Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `IC Sales Cr. Memo Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Fin. Charge Jnl. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Reminder Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Reminder Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Matches Name; Journal Template Name = Reminder Journal Template Name; when Reminder Journal Template Name ≠ '' |
| `Fin. Charge Jnl. Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Matches Name; Journal Template Name = Fin. Charge Jnl. Template Name; when Fin. Charge Jnl. Template Name ≠ '' |
| `Canceled Issued Reminder Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Canc. Iss. Fin. Ch. Mem. Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Write-in Product No.` | [`Item`](08-stok.md#item) | Matches No.; when Write-in Product Type = Item |
| `Write-in Product No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Write-in Product Type = Resource |
| `Posted Return Receipt Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Return Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Price List Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Default Price List Code` | [`Price List Header`](07-fiyat.md#price-list-header) | Matches Code |
| `Customer Group Dimension Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |
| `Salesperson Dimension Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |
| `Freight G/L Acc. No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Bank Deposit Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Cancelled Document

Link between a canceled document and the document that cancels it

> Table number 1900. SQL name: `[COMPANY NAME$Cancelled Document$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cancelled Document]` in NAV (if that version has it).

**Primary key:** `Source ID, Cancelled Doc. No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Source ID` | Integer |  | Number of the source table |
| `Cancelled Doc. No.` | Code | 20 | Number of the canceled document |
| `Cancelled By Doc. No.` | Code | 20 | Number of the canceling document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Cancelled Doc. No.` | [`Sales Invoice Header`](#sales-invoice-header) | Matches No.; when Source ID = 112 |
| `Cancelled Doc. No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | Matches No.; when Source ID = 122 |
| `Cancelled Doc. No.` | [`Sales Cr.Memo Header`](#sales-crmemo-header) | Matches No.; when Source ID = 114 |
| `Cancelled Doc. No.` | [`Purch. Cr. Memo Hdr.`](06-satinalma.md#purch-cr-memo-hdr) | Matches No.; when Source ID = 124 |
| `Cancelled By Doc. No.` | [`Sales Invoice Header`](#sales-invoice-header) | Matches No.; when Source ID = 114 |
| `Cancelled By Doc. No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | Matches No.; when Source ID = 124 |
| `Cancelled By Doc. No.` | [`Sales Cr.Memo Header`](#sales-crmemo-header) | Matches No.; when Source ID = 112 |
| `Cancelled By Doc. No.` | [`Purch. Cr. Memo Hdr.`](06-satinalma.md#purch-cr-memo-hdr) | Matches No.; when Source ID = 122 |

## Sales Comment Line Archive

Comments on archived sales documents

> Table number 5126. SQL name: `[COMPANY NAME$Sales Comment Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Comment Line Archive]` in NAV (if that version has it).

**Primary key:** `Document Type, No., Doc. No. Occurrence, Version No., Document Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order, 6 Shipment, 7 Posted Invoice, 8 Posted Credit Memo, 9 Posted Return Receipt) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Version No.` | Integer |  | Number of the archived version |

## Returns-Related Document

Documents created together in a return

> Table number 6670. SQL name: `[COMPANY NAME$Returns-Related Document$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Returns-Related Document]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Document Type` | Enum |  | Type of document the record belongs to (0 Sales Order, 1 Sales Invoice, 2 Sales Return Order, 3 Sales Credit Memo, 4 Purchase Order, 5 Purchase Invoice, 6 Purchase Return Order, 7 Purchase Credit Memo) |
| `No.` | Code | 20 | Number that identifies the record |
