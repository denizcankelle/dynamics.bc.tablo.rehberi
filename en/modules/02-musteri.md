# Customers and Receivables

[← Home](../README.md) · [Türkçe](../../moduller/02-musteri.md) · 44 tables

| Table | Description |
|---|---|
| [`Customer`](#customer) | Customer card |
| [`Cust. Ledger Entry`](#cust-ledger-entry) | Customer ledger entries (accounts receivable) |
| [`Detailed Cust. Ledg. Entry`](#detailed-cust-ledg-entry) | Details of customer ledger entries: initial amount, application, exchange difference, discount |
| [`Customer Posting Group`](#customer-posting-group) | Customer posting groups and their receivables accounts |
| [`Alt. Customer Posting Group`](#alt-customer-posting-group) | Groups that can be used in place of a customer group |
| [`Customer Bank Account`](#customer-bank-account) | Bank accounts of customers |
| [`Ship-to Address`](#ship-to-address) | Ship-to addresses of customers |
| [`Customer Templ.`](#customer-templ) | Templates for creating new customers |
| [`Cust. Invoice Disc.`](#cust-invoice-disc) | Invoice discount terms for customers |
| [`Payment Terms`](#payment-terms) | Payment terms (due date and payment discount) |
| [`Payment Term Translation`](#payment-term-translation) | Translations of payment terms descriptions |
| [`Reminder Terms`](#reminder-terms) | Reminder terms (payment reminders) |
| [`Reminder Level`](#reminder-level) | Reminder levels |
| [`Reminder Text`](#reminder-text) | Texts of reminder letters |
| [`Reminder Header`](#reminder-header) | Draft reminder headers |
| [`Reminder Line`](#reminder-line) | Draft reminder lines |
| [`Issued Reminder Header`](#issued-reminder-header) | Issued reminder headers |
| [`Issued Reminder Line`](#issued-reminder-line) | Issued reminder lines |
| [`Reminder/Fin. Charge Entry`](#reminderfin-charge-entry) | History of reminders and finance charges applied to customer entries |
| [`Finance Charge Terms`](#finance-charge-terms) | Finance charge terms |
| [`Finance Charge Interest Rate`](#finance-charge-interest-rate) | Finance charge interest rates by date |
| [`Finance Charge Memo Header`](#finance-charge-memo-header) | Draft finance charge memo headers |
| [`Finance Charge Memo Line`](#finance-charge-memo-line) | Draft finance charge memo lines |
| [`Issued Fin. Charge Memo Header`](#issued-fin-charge-memo-header) | Issued finance charge memo headers |
| [`Issued Fin. Charge Memo Line`](#issued-fin-charge-memo-line) | Issued finance charge memo lines |
| [`Additional Fee Setup`](#additional-fee-setup) | Graduated additional fees by reminder level |
| [`Currency for Reminder Level`](#currency-for-reminder-level) | Additional fees of a reminder level by currency |
| [`Currency for Fin. Charge Terms`](#currency-for-fin-charge-terms) | Additional fees of finance charge terms by currency |
| [`Reminder Terms Translation`](#reminder-terms-translation) | Translations of reminder terms texts |
| [`Finance Charge Text`](#finance-charge-text) | Beginning and ending texts of finance charge memos |
| [`Reminder Comment Line`](#reminder-comment-line) | Comments on reminders |
| [`Fin. Charge Comment Line`](#fin-charge-comment-line) | Comments on finance charge memos |
| [`Reminder Attachment Text`](#reminder-attachment-text) | Texts of reminder letters (by language) |
| [`Reminder Attachment Text Line`](#reminder-attachment-text-line) | Lines of reminder letters |
| [`Reminder Email Text`](#reminder-email-text) | Texts of reminder emails (by language) |
| [`Reminder Action Group`](#reminder-action-group) | Reminder automations |
| [`Reminder Action`](#reminder-action) | Steps of a reminder automation (create, issue, send) |
| [`Create Reminders Setup`](#create-reminders-setup) | Settings of the step that creates reminders |
| [`Issue Reminders Setup`](#issue-reminders-setup) | Settings of the step that issues reminders |
| [`Send Reminders Setup`](#send-reminders-setup) | Settings of the step that sends reminders |
| [`Reminder Action Group Log`](#reminder-action-group-log) | Run log of reminder automations |
| [`Reminder Action Log`](#reminder-action-log) | Log of reminder automation steps |
| [`Reminder Automation Error`](#reminder-automation-error) | Errors of reminder automations |
| [`Line Fee Note on Report Hist.`](#line-fee-note-on-report-hist) | History of the line fee notes printed on invoices |

## Customer

Customer card

> Table number 18. SQL name: `[COMPANY NAME$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Customer]` in NAV (if that version has it).

> The balance (`Balance (LCY)`) is a FlowField and has no SQL column. Sum `Amount (LCY)` in `Detailed Cust. Ledg. Entry` to get it.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number of the customer card |
| `Name` | Text | 100 | Name shown for the record |
| `Search Name` | Code | 100 | Alternative name used when searching |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Contact` | Text | 100 | Name of the contact person |
| `Phone No.` | Text | 30 | Phone |
| `Telex No.` | Text | 20 | Telex number (old field) |
| `Document Sending Profile` | Code | 20 | How documents are sent: printer, email, e-document |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Our Account No.` | Text | 20 | Our account number with the other party |
| `Territory Code` | Code | 10 | Sales territory it belongs to |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Chain Name` | Code | 10 | Chain name |
| `Budgeted Amount` | Decimal |  | Amount planned in the budget |
| `Credit Limit (LCY)` | Decimal |  | Credit limit, in local currency |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Registration Number` | Text | 50 | Official registration number of the company |
| `Statistics Group` | Integer |  | Group used in statistics |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Fin. Charge Terms Code` | Code | 10 | Finance charge terms code |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Place of Export` | Code | 20 | Place of export |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Collection Method` | Code | 20 | Collection method |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Comment Line |
| `Blocked` | Enum |  | Not allowed to be used in new transactions (0 blank, 1 Ship, 2 Invoice, 3 All) |
| `Invoice Copies` | Integer |  | Number of invoice copies; to be removed |
| `Last Statement No.` | Integer |  | Number of the last statement |
| `Print Statements` | Boolean |  | Whether statements are printed |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Priority` | Integer |  | Order of importance |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Format Region` | Text | 80 | Region for number and date formats |
| `First Transaction Date` | Date |  | Date of the first transaction; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |
| `Last Date Modified` | Date |  | Date last changed |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Balance` | Decimal |  | Balance; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Balance (LCY)` | Decimal |  | Balance, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Net Change` | Decimal |  | Net change in the period; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Net Change (LCY)` | Decimal |  | Net change in the period, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Sales (LCY)` | Decimal |  | Sales amount, in local currency; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Profit (LCY)` | Decimal |  | Profit, in local currency; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Inv. Discounts (LCY)` | Decimal |  | Invoice discounts, in local currency; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Pmt. Discounts (LCY)` | Decimal |  | Payment discounts, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Balance Due` | Decimal |  | Balance due; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Balance Due (LCY)` | Decimal |  | Balance due, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Payments` | Decimal |  | Payments; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Invoice Amounts` | Decimal |  | Invoice amounts; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Cr. Memo Amounts` | Decimal |  | Amounts of credit memos; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Finance Charge Memo Amounts` | Decimal |  | Amount of finance charge memos; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Payments (LCY)` | Decimal |  | Payments, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Inv. Amounts (LCY)` | Decimal |  | Invoice amounts, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Cr. Memo Amounts (LCY)` | Decimal |  | Amounts of credit memos, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Fin. Charge Memo Amounts (LCY)` | Decimal |  | Amount of finance charge memos, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Outstanding Orders` | Decimal |  | Amount on open orders; FlowField, not in SQL, calculated from Sales Line |
| `Shipped Not Invoiced` | Decimal |  | Amount shipped but not invoiced; FlowField, not in SQL, calculated from Sales Line |
| `Application Method` | Enum |  | Application method (0 Manual, 1 Apply to Oldest) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Fax No.` | Text | 30 | Fax |
| `Telex Answer Back` | Text | 20 | Telex answer back code |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Combine Shipments` | Boolean |  | Combine shipments in one invoice |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `GLN` | Code | 13 | Global Location Number (GLN) |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `EORI Number` | Text | 40 | EORI (customs) number |
| `Use GLN in Electronic Document` | Boolean |  | Use the GLN in electronic documents |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Debit Amount (LCY)` | Decimal |  | Debit amount, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Credit Amount (LCY)` | Decimal |  | Credit amount, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `Reminder Terms Code` | Code | 10 | Terms that decide when reminders are sent |
| `Reminder Amounts` | Decimal |  | Reminder amounts; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Reminder Amounts (LCY)` | Decimal |  | Reminder amounts, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Currency Filter` | Code | 10 | Filter on currencies; FlowFilter, not in SQL |
| `Outstanding Orders (LCY)` | Decimal |  | Amount on open orders, in local currency; FlowField, not in SQL, calculated from Sales Line |
| `Shipped Not Invoiced (LCY)` | Decimal |  | Amount shipped but not invoiced, in local currency; FlowField, not in SQL, calculated from Sales Line |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `Block Payment Tolerance` | Boolean |  | Block payment tolerance |
| `Pmt. Disc. Tolerance (LCY)` | Decimal |  | Payment discount tolerance, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Pmt. Tolerance (LCY)` | Decimal |  | Payment tolerance, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Refunds` | Decimal |  | Refunds; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Refunds (LCY)` | Decimal |  | Refunds, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Other Amounts` | Decimal |  | Other amounts; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Other Amounts (LCY)` | Decimal |  | Other amounts, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Prepayment %` | Decimal |  | Prepayment percentage |
| `Outstanding Invoices (LCY)` | Decimal |  | Amount of unposted invoices, in local currency; FlowField, not in SQL, calculated from Sales Line |
| `Outstanding Invoices` | Decimal |  | Amount of unposted invoices; FlowField, not in SQL, calculated from Sales Line |
| `Bill-to No. Of Archived Doc.` | Integer |  | Bill-to customer: number of archived documents; FlowField, not in SQL, calculated from Sales Header Archive |
| `Sell-to No. Of Archived Doc.` | Integer |  | Sell-to customer: number of archived documents; FlowField, not in SQL, calculated from Sales Header Archive |
| `Partner Type` | Enum |  | Partner type (0 blank, 1 Company, 2 Person) |
| `Intrastat Partner Type` | Enum |  | Intrastat partner type (0 blank, 1 Company, 2 Person) |
| `Exclude from Pmt. Practices` | Boolean |  | Excluded from the payment practices report |
| `Image` | Media |  | Image (media) |
| `Privacy Blocked` | Boolean |  | Blocked for privacy reasons |
| `Disable Search by Name` | Boolean |  | Turn off search by name |
| `Allow Multiple Posting Groups` | Boolean |  | Lets one card use more than one posting group |
| `Preferred Bank Account Code` | Code | 20 | Code of the preferred bank account |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Cash Flow Payment Terms Code` | Code | 10 | Payment terms code for cash flow |
| `Primary Contact No.` | Code | 20 | Number of the primary contact |
| `Contact Type` | Enum |  | Contact type (0 Company, 1 Person) |
| `Mobile Phone No.` | Text | 30 | Mobile phone |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `No. of Quotes` | Integer |  | Number of quotes; FlowField, not in SQL, calculated from Sales Header |
| `No. of Blanket Orders` | Integer |  | Number of blanket orders; FlowField, not in SQL, calculated from Sales Header |
| `No. of Orders` | Integer |  | Number of orders; FlowField, not in SQL, calculated from Sales Header |
| `No. of Invoices` | Integer |  | Number of invoices; FlowField, not in SQL, calculated from Sales Header |
| `No. of Return Orders` | Integer |  | Number of return orders; FlowField, not in SQL, calculated from Sales Header |
| `No. of Credit Memos` | Integer |  | Number of credit memos; FlowField, not in SQL, calculated from Sales Header |
| `No. of Pstd. Shipments` | Integer |  | Number of posted shipments; FlowField, not in SQL, calculated from Sales Shipment Header |
| `No. of Pstd. Invoices` | Integer |  | Number of posted invoices; FlowField, not in SQL, calculated from Sales Invoice Header |
| `No. of Pstd. Return Receipts` | Integer |  | Number of posted return receipts; FlowField, not in SQL, calculated from Return Receipt Header |
| `No. of Pstd. Credit Memos` | Integer |  | Number of posted credit memos; FlowField, not in SQL, calculated from Sales Cr.Memo Header |
| `No. of Ship-to Addresses` | Integer |  | Number of ship-to addresses; FlowField, not in SQL, calculated from Ship-to Address |
| `Bill-To No. of Quotes` | Integer |  | Number of quotes as bill-to customer; FlowField, not in SQL, calculated from Sales Header |
| `Bill-To No. of Blanket Orders` | Integer |  | Number of blanket orders as bill-to customer; FlowField, not in SQL, calculated from Sales Header |
| `Bill-To No. of Orders` | Integer |  | Number of orders as bill-to customer; FlowField, not in SQL, calculated from Sales Header |
| `Bill-To No. of Invoices` | Integer |  | Number of invoices as bill-to customer; FlowField, not in SQL, calculated from Sales Header |
| `Bill-To No. of Return Orders` | Integer |  | Number of return orders as bill-to customer; FlowField, not in SQL, calculated from Sales Header |
| `Bill-To No. of Credit Memos` | Integer |  | Number of credit memos as bill-to customer; FlowField, not in SQL, calculated from Sales Header |
| `Bill-To No. of Pstd. Shipments` | Integer |  | Number of posted shipments as bill-to customer; FlowField, not in SQL, calculated from Sales Shipment Header |
| `Bill-To No. of Pstd. Invoices` | Integer |  | Number of posted invoices as bill-to customer; FlowField, not in SQL, calculated from Sales Invoice Header |
| `Bill-To No. of Pstd. Return R.` | Integer |  | Number of posted return receipts as bill-to customer; FlowField, not in SQL, calculated from Return Receipt Header |
| `Bill-To No. of Pstd. Cr. Memos` | Integer |  | Number of posted credit memos as bill-to customer; FlowField, not in SQL, calculated from Sales Cr.Memo Header |
| `Base Calendar Code` | Code | 10 | Calendar that defines working days |
| `Copy Sell-to Addr. to Qte From` | Enum |  | Where the customer address on quotes is copied from (0 Company, 1 Person) |
| `Validate EU Vat Reg. No.` | Boolean |  | Validate the EU VAT registration number |
| `Currency Id` | Guid |  | SystemId of the currency |
| `Payment Terms Id` | Guid |  | SystemId of the payment terms |
| `Shipment Method Id` | Guid |  | SystemId of the shipment method |
| `Payment Method Id` | Guid |  | SystemId of the payment method |
| `Tax Area ID` | Guid |  | SystemId of the tax area |
| `Contact ID` | Guid |  | SystemId of the contact |
| `Contact Graph Id` | Text | 250 | Microsoft Graph ID of the contact |
| `Service Zone Code` | Code | 10 | Geographic service area |
| `Contract Gain/Loss Amount` | Decimal |  | Contract gain/loss amount; FlowField, not in SQL, calculated from Contract Gain/Loss Entry |
| `Ship-to Filter` | Code | 10 | Ship-to address: filter; FlowFilter, not in SQL |
| `Outstanding Serv. Orders (LCY)` | Decimal |  | Open service orders, in local currency; FlowField, not in SQL, calculated from Service Line |
| `Serv Shipped Not Invoiced(LCY)` | Decimal |  | Service shipped but not invoiced, in local currency; FlowField, not in SQL, calculated from Service Line |
| `Outstanding Serv.Invoices(LCY)` | Decimal |  | Unposted service invoices, in local currency; FlowField, not in SQL, calculated from Service Line |
| `Combine Service Shipments` | Boolean |  | Combine service shipments in one invoice |
| `Use Reg. No. in E-Document` | Boolean |  | Use the registration number in e-documents; added by E-Document Core |
| `Cust. Subscription Contracts` | Integer |  | Number of customer subscription contracts; FlowField, not in SQL, calculated from Customer Subscription Contract; added by Subscription Billing |
| `Default Trans. Type` | Code | 10 | Default transaction type (Intrastat); added by Intrastat Core |
| `Default Trans. Type - Return` | Code | 10 | Default transaction type for returns (Intrastat); added by Intrastat Core |
| `Def. Transport Method` | Code | 10 | Default transport method; added by Intrastat Core |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Document Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Matches Code |
| `Ship-to Code` | [`Ship-to Address`](#ship-to-address) | Matches Code; Customer No. = No. |
| `Territory Code` | [`Territory`](20-genel.md#territory) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Payment Terms Code` | [`Payment Terms`](#payment-terms) | Matches Code |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Invoice Disc. Code` | [`Customer`](#customer) | Matches No. |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](#customer) | Matches No. |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Preferred Bank Account Code` | [`Customer Bank Account`](#customer-bank-account) | Matches Code; Customer No. = No. |
| `Cash Flow Payment Terms Code` | [`Payment Terms`](#payment-terms) | Matches Code |
| `Primary Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Base Calendar Code` | [`Base Calendar`](20-genel.md#base-calendar) | Matches Code |
| `Currency Id` | [`Currency`](01-finans.md#currency) | Matches SystemId |
| `Payment Terms Id` | [`Payment Terms`](#payment-terms) | Matches SystemId |
| `Shipment Method Id` | [`Shipment Method`](20-genel.md#shipment-method) | Matches SystemId |
| `Payment Method Id` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches SystemId |
| `Service Zone Code` | [`Service Zone`](15-servis.md#service-zone) | Matches Code |
| `Default Trans. Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Default Trans. Type - Return` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Def. Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |

## Cust. Ledger Entry

Customer ledger entries (accounts receivable)

> Table number 21. SQL name: `[COMPANY NAME$Cust_ Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cust_ Ledger Entry]` in NAV (if that version has it).

> Amount and remaining amount (`Amount (LCY)`, `Remaining Amt. (LCY)`) are FlowFields. In SQL, calculate them from `Detailed Cust. Ledg. Entry`.

> Debits are positive and credits negative: invoices are positive, payments and credit memos negative.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Late Payment Prediction `$3d5b2137-efeb-4014-8489-41d37f8fd4c3`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Customer Name` | Text | 100 | Customer name |
| `Your Reference` | Text | 35 | The other party's reference |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Remaining Amount` | Decimal |  | Amount that is still open; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Original Amt. (LCY)` | Decimal |  | Original amount, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Remaining Amt. (LCY)` | Decimal |  | Remaining amount, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Amount (LCY)` | Decimal |  | Amount, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Sales (LCY)` | Decimal |  | Sales amount, in local currency |
| `Profit (LCY)` | Decimal |  | Profit, in local currency |
| `Inv. Discount (LCY)` | Decimal |  | Invoice discount, in local currency |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Open` | Boolean |  | Whether it is open |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Original Pmt. Disc. Possible` | Decimal |  | Original possible payment discount |
| `Pmt. Disc. Given (LCY)` | Decimal |  | Payment discount given, in local currency |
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
| `Debit Amount` | Decimal |  | Amount if the entry is a debit; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Debit Amount (LCY)` | Decimal |  | Debit amount, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Credit Amount (LCY)` | Decimal |  | Credit amount, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Calculate Interest` | Boolean |  | Calculate interest |
| `Closing Interest Calculated` | Boolean |  | Closing interest has been calculated |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Closed by Currency Code` | Code | 10 | Currency of the closing entry |
| `Closed by Currency Amount` | Decimal |  | Amount in the currency of the closing entry |
| `Adjusted Currency Factor` | Decimal |  | Adjusted exchange rate factor |
| `Original Currency Factor` | Decimal |  | Original currency factor |
| `Original Amount` | Decimal |  | Amount when the entry was created; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Remaining Pmt. Disc. Possible` | Decimal |  | Remaining possible payment discount |
| `Pmt. Disc. Tolerance Date` | Date |  | Payment discount tolerance date |
| `Max. Payment Tolerance` | Decimal |  | Maximum payment tolerance |
| `Last Issued Reminder Level` | Integer |  | Last reminder level sent |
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
| `Payment Reference` | Code | 50 | Reference text or number for the payment |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Applies-to Ext. Doc. No.` | Code | 35 | External number of the document to apply to |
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
| `Direct Debit Mandate ID` | Code | 35 | Direct debit mandate number |
| `Dispute Status` | Code | 10 | Whether the invoice is disputed |
| `Promised Pay Date` | Date |  | Promised payment date |
| `Shpfy Transaction Id` | BigInteger |  | Shopify payment transaction ID; added by Shopify Connector |
| `Recurring Billing` | Boolean |  | Created by subscription billing; added by Subscription Billing |
| `Payment Prediction` | Option |  | Payment prediction (on time or late); added by Late Payment Prediction |
| `Prediction Confidence` | Option |  | Confidence level of the prediction (0 blank, 1 Low, 2 Medium, 3 High); added by Late Payment Prediction |
| `Prediction Confidence %` | Decimal |  | Confidence percentage of the prediction; added by Late Payment Prediction |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](#customer) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Sell-to Customer No.` | [`Customer`](#customer) | Matches No. |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Closed by Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Matches Entry No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Transaction No.` | [`G/L Transaction`](01-finans.md#gl-transaction) | Matches No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Closed by Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Reversed by Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Matches Entry No. |
| `Reversed Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Matches Entry No. |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | Matches No. |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Recipient Bank Account` | [`Customer Bank Account`](#customer-bank-account) | Matches Code; Customer No. = Customer No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | Matches ID; Customer No. = Customer No. |

## Detailed Cust. Ledg. Entry

Details of customer ledger entries: initial amount, application, exchange difference, discount

> Table number 379. SQL name: `[COMPANY NAME$Detailed Cust_ Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Detailed Cust_ Ledg_ Entry]` in NAV (if that version has it).

> Rows with `Ledger Entry Amount` = 1 give the amount of the main entry; the sum of all rows gives the remaining amount.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Cust. Ledger Entry No.` | Integer |  | Customer ledger entry number |
| `Entry Type` | Enum |  | Detail type (code list: Entry Type) |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Customer No.` | Code | 20 | Number of the customer card |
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
| `Applied Cust. Ledger Entry No.` | Integer |  | Number of the applied customer entry |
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
| `Cust. Ledger Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Matches Entry No. |
| `Customer No.` | [`Customer`](#customer) | Matches No. |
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
| `Unapplied by Entry No.` | [`Detailed Cust. Ledg. Entry`](#detailed-cust-ledg-entry) | Matches Entry No. |
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](17-kdv-vergi.md#tax-jurisdiction) | Matches Code |
| `Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Matches Code |
| `Exch. Rate Adjmt. Reg. No.` | [`Exch. Rate Adjmt. Reg.`](01-finans.md#exch-rate-adjmt-reg) | Matches No. |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | Matches No. |

## Customer Posting Group

Customer posting groups and their receivables accounts

> Table number 92. SQL name: `[COMPANY NAME$Customer Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Customer Posting Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Receivables Account` | Code | 20 | Receivables account |
| `Service Charge Acc.` | Code | 20 | Account for service charges |
| `Payment Disc. Debit Acc.` | Code | 20 | Debit account for payment discounts |
| `Invoice Rounding Account` | Code | 20 | Account for invoice rounding |
| `Additional Fee Account` | Code | 20 | Account for additional fees |
| `Interest Account` | Code | 20 | Account for interest |
| `Debit Curr. Appln. Rndg. Acc.` | Code | 20 | Debit account for application rounding of currency amounts |
| `Credit Curr. Appln. Rndg. Acc.` | Code | 20 | Credit account for application rounding of currency amounts |
| `Debit Rounding Account` | Code | 20 | Debit account for rounding |
| `Credit Rounding Account` | Code | 20 | Credit account for rounding |
| `Payment Disc. Credit Acc.` | Code | 20 | Credit account for payment discounts |
| `Payment Tolerance Debit Acc.` | Code | 20 | Debit account for payment tolerance |
| `Payment Tolerance Credit Acc.` | Code | 20 | Credit account for payment tolerance |
| `Add. Fee per Line Account` | Code | 20 | Account for the additional fee per line |
| `Description` | Text | 100 | Text that describes the record |
| `View All Accounts on Lookup` | Boolean |  | Show all accounts in lookups |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Receivables Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Service Charge Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Payment Disc. Debit Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Invoice Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Additional Fee Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Interest Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Debit Curr. Appln. Rndg. Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Credit Curr. Appln. Rndg. Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Debit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Credit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Payment Disc. Credit Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Payment Tolerance Debit Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Payment Tolerance Credit Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Add. Fee per Line Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Alt. Customer Posting Group

Groups that can be used in place of a customer group

> Table number 960. SQL name: `[COMPANY NAME$Alt_ Customer Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Alt_ Customer Posting Group]` in NAV (if that version has it).

**Primary key:** `Customer Posting Group, Alt. Customer Posting Group`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Alt. Customer Posting Group` | Code | 20 | Alternative customer posting group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Matches Code |
| `Alt. Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Matches Code |

## Customer Bank Account

Bank accounts of customers

> Table number 287. SQL name: `[COMPANY NAME$Customer Bank Account$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Customer Bank Account]` in NAV (if that version has it).

**Primary key:** `Customer No., Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Customer No.` | Code | 20 | Number of the customer card |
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
| `Customer No.` | [`Customer`](#customer) | Matches No. |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `SWIFT Code` | [`SWIFT Code`](04-banka-odeme.md#swift-code) | Matches Code |
| `Bank Clearing Standard` | [`Bank Clearing Standard`](04-banka-odeme.md#bank-clearing-standard) | Matches Code |

## Ship-to Address

Ship-to addresses of customers

> Table number 222. SQL name: `[COMPANY NAME$Ship-to Address$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Ship-to Address]` in NAV (if that version has it).

**Primary key:** `Customer No., Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Customer No.` | Code | 20 | Number of the customer card |
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Contact` | Text | 100 | Name of the contact person |
| `Phone No.` | Text | 30 | Phone |
| `Telex No.` | Text | 30 | Telex number (old field) |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Place of Export` | Code | 20 | Place of export |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Last Date Modified` | Date |  | Date last changed |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Fax No.` | Text | 30 | Fax |
| `Telex Answer Back` | Text | 20 | Telex answer back code |
| `GLN` | Code | 13 | Global Location Number (GLN) |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Service Zone Code` | Code | 10 | Geographic service area |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](#customer) | Matches No. |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Service Zone Code` | [`Service Zone`](15-servis.md#service-zone) | Matches Code |

## Customer Templ.

Templates for creating new customers

> Table number 1381. SQL name: `[COMPANY NAME$Customer Templ_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Customer Templ_]` in NAV (if that version has it).

> Older versions used the `Customer Template` table.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`.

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
| `Document Sending Profile` | Code | 20 | How documents are sent: printer, email, e-document |
| `Our Account No.` | Text | 20 | Our account number with the other party |
| `Territory Code` | Code | 10 | Sales territory it belongs to |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Chain Name` | Code | 10 | Chain name |
| `Budgeted Amount` | Decimal |  | Amount planned in the budget |
| `Credit Limit (LCY)` | Decimal |  | Credit limit, in local currency |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Statistics Group` | Integer |  | Group used in statistics |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Fin. Charge Terms Code` | Code | 10 | Finance charge terms code |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Place of Export` | Code | 20 | Place of export |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Collection Method` | Code | 20 | Collection method |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Blocked` | Enum |  | Not allowed to be used in new transactions (0 blank, 1 Ship, 2 Invoice, 3 All) |
| `Print Statements` | Boolean |  | Whether statements are printed |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Application Method` | Enum |  | Application method (0 Manual, 1 Apply to Oldest) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Fax No.` | Text | 30 | Fax |
| `Telex Answer Back` | Text | 20 | Telex answer back code |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Combine Shipments` | Boolean |  | Combine shipments in one invoice |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `GLN` | Code | 13 | Global Location Number (GLN) |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `EORI Number` | Text | 40 | EORI (customs) number |
| `Use GLN in Electronic Document` | Boolean |  | Use the GLN in electronic documents |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `Reminder Terms Code` | Code | 10 | Terms that decide when reminders are sent |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `Block Payment Tolerance` | Boolean |  | Block payment tolerance |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Prepayment %` | Decimal |  | Prepayment percentage |
| `Partner Type` | Enum |  | Partner type (0 blank, 1 Company, 2 Person) |
| `Intrastat Partner Type` | Enum |  | Intrastat partner type (0 blank, 1 Company, 2 Person) |
| `Privacy Blocked` | Boolean |  | Blocked for privacy reasons |
| `Disable Search by Name` | Boolean |  | Turn off search by name |
| `Allow Multiple Posting Groups` | Boolean |  | Lets one card use more than one posting group |
| `Cash Flow Payment Terms Code` | Code | 10 | Payment terms code for cash flow |
| `Contact Type` | Enum |  | Contact type (0 Company, 1 Person) |
| `Mobile Phone No.` | Text | 30 | Mobile phone |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Base Calendar Code` | Code | 10 | Calendar that defines working days |
| `Copy Sell-to Addr. to Qte From` | Enum |  | Where the customer address on quotes is copied from (0 Company, 1 Person) |
| `Validate EU Vat Reg. No.` | Boolean |  | Validate the EU VAT registration number |
| `Service Zone Code` | Code | 10 | Geographic service area |
| `Combine Service Shipments` | Boolean |  | Combine service shipments in one invoice |
| `Default Trans. Type` | Code | 10 | Default transaction type (Intrastat); added by Intrastat Core |
| `Default Trans. Type - Return` | Code | 10 | Default transaction type for returns (Intrastat); added by Intrastat Core |
| `Def. Transport Method` | Code | 10 | Default transport method; added by Intrastat Core |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Matches Code |
| `Territory Code` | [`Territory`](20-genel.md#territory) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Payment Terms Code` | [`Payment Terms`](#payment-terms) | Matches Code |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Invoice Disc. Code` | [`Customer`](#customer) | Matches No. |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](#customer) | Matches No. |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Cash Flow Payment Terms Code` | [`Payment Terms`](#payment-terms) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Base Calendar Code` | [`Base Calendar`](20-genel.md#base-calendar) | Matches Code |
| `Service Zone Code` | [`Service Zone`](15-servis.md#service-zone) | Matches Code |
| `Default Trans. Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Default Trans. Type - Return` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Def. Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |

## Cust. Invoice Disc.

Invoice discount terms for customers

> Table number 19. SQL name: `[COMPANY NAME$Cust_ Invoice Disc_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cust_ Invoice Disc_]` in NAV (if that version has it).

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

## Payment Terms

Payment terms (due date and payment discount)

> Table number 3. SQL name: `[COMPANY NAME$Payment Terms$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Payment Terms]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Due Date Calculation` | DateFormula |  | Formula for the due date |
| `Discount Date Calculation` | DateFormula |  | Formula for the discount date |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Description` | Text | 100 | Text that describes the record |
| `Calc. Pmt. Disc. on Cr. Memos` | Boolean |  | Calculate the payment discount on credit memos as well |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |

## Payment Term Translation

Translations of payment terms descriptions

> Table number 462. SQL name: `[COMPANY NAME$Payment Term Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Payment Term Translation]` in NAV (if that version has it).

**Primary key:** `Payment Term, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Payment Term` | Code | 10 | Payment terms |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Payment Term` | [`Payment Terms`](#payment-terms) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Reminder Terms

Reminder terms (payment reminders)

> Table number 292. SQL name: `[COMPANY NAME$Reminder Terms$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Terms]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Post Interest` | Boolean |  | Post the interest |
| `Post Additional Fee` | Boolean |  | Post the additional fee |
| `Max. No. of Reminders` | Integer |  | Maximum number of reminders |
| `Minimum Amount (LCY)` | Decimal |  | Minimum amount, in local currency |
| `Post Add. Fee per Line` | Boolean |  | Post the additional fee per line |
| `Note About Line Fee on Report` | Text | 150 | Report note about the line fee |
| `Reminder Attachment Text` | Guid |  | Text of the reminder attachment |
| `Reminder Email Text` | Guid |  | Text of the reminder email |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Reminder Attachment Text` | [`Reminder Attachment Text`](#reminder-attachment-text) | Matches Id |
| `Reminder Email Text` | [`Reminder Email Text`](#reminder-email-text) | Matches Id |

## Reminder Level

Reminder levels

> Table number 293. SQL name: `[COMPANY NAME$Reminder Level$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Level]` in NAV (if that version has it).

**Primary key:** `Reminder Terms Code, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Reminder Terms Code` | Code | 10 | Terms that decide when reminders are sent |
| `No.` | Integer |  | Number that identifies the record |
| `Grace Period` | DateFormula |  | Grace period |
| `Additional Fee (LCY)` | Decimal |  | Additional fee, in local currency |
| `Calculate Interest` | Boolean |  | Calculate interest |
| `Due Date Calculation` | DateFormula |  | Formula for the due date |
| `Add. Fee per Line Amount (LCY)` | Decimal |  | Amount of the additional fee per line, in local currency |
| `Add. Fee per Line Description` | Text | 100 | Description of the additional fee per line |
| `Add. Fee Calculation Type` | Option |  | How the additional fee is calculated (0 Fixed, 1 Single Dynamic, 2 Accumulated Dynamic) |
| `Reminder Attachment Text` | Guid |  | Text of the reminder attachment |
| `Reminder Email Text` | Guid |  | Text of the reminder email |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Matches Code |
| `Reminder Attachment Text` | [`Reminder Attachment Text`](#reminder-attachment-text) | Matches Id |
| `Reminder Email Text` | [`Reminder Email Text`](#reminder-email-text) | Matches Id |

## Reminder Text

Texts of reminder letters

> Table number 294. SQL name: `[COMPANY NAME$Reminder Text$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Text]` in NAV (if that version has it).

**Primary key:** `Reminder Terms Code, Reminder Level, Position, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Reminder Terms Code` | Code | 10 | Terms that decide when reminders are sent |
| `Reminder Level` | Integer |  | Reminder level |
| `Position` | Enum |  | Position of the text (0 Beginning, 1 Ending, 2 Email Body) |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Text` | Text | 100 | Content of the text line |
| `Email Text` | Blob |  | Email text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Matches Code |
| `Reminder Level` | [`Reminder Level`](#reminder-level) | Matches No.; Reminder Terms Code = Reminder Terms Code |

## Reminder Header

Draft reminder headers

> Table number 295. SQL name: `[COMPANY NAME$Reminder Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `Post Code` | Code | 20 | Postal code |
| `City` | Text | 30 | City in the address |
| `County` | Text | 30 | County or state |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Contact` | Text | 100 | Name of the contact person |
| `Your Reference` | Text | 35 | The other party's reference |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Date` | Date |  | Date on the document itself |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Reminder Terms Code` | Code | 10 | Terms that decide when reminders are sent |
| `Fin. Charge Terms Code` | Code | 10 | Finance charge terms code |
| `Post Interest` | Boolean |  | Post the interest |
| `Post Additional Fee` | Boolean |  | Post the additional fee |
| `Reminder Level` | Integer |  | Reminder level |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Reminder Comment Line |
| `Remaining Amount` | Decimal |  | Amount that is still open; FlowField, not in SQL, calculated from Reminder Line |
| `Interest Amount` | Decimal |  | Interest amount; FlowField, not in SQL, calculated from Reminder Line |
| `Additional Fee` | Decimal |  | Additional fee; FlowField, not in SQL, calculated from Reminder Line |
| `VAT Amount` | Decimal |  | Amount of VAT; FlowField, not in SQL, calculated from Reminder Line |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Issuing No. Series` | Code | 20 | Number series for issued documents |
| `Issuing No.` | Code | 20 | Number of the issued document |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Use Header Level` | Boolean |  | Use the reminder level of the header |
| `Add. Fee per Line` | Decimal |  | Additional fee per line; FlowField, not in SQL, calculated from Reminder Line |
| `Post Add. Fee per Line` | Boolean |  | Post the additional fee per line |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Email Text` | Blob |  | Email text |
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Reminder Automation Code` | Code | 50 | Reminder automation code |
| `Assigned User ID` | Code | 50 | Assigned user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](#customer) | Matches No. |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Matches Code |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Matches Code |
| `Reminder Level` | [`Reminder Level`](#reminder-level) | Matches No.; Reminder Terms Code = Reminder Terms Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Issuing No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Reminder Automation Code` | [`Reminder Action Group`](#reminder-action-group) | Matches Code |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |

## Reminder Line

Draft reminder lines

> Table number 296. SQL name: `[COMPANY NAME$Reminder Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Line]` in NAV (if that version has it).

**Primary key:** `Reminder No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Reminder No.` | Code | 20 | Reminder number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Customer Ledger Entry, 3 Line Fee) |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `No. of Reminders` | Integer |  | Number of reminders |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Date` | Date |  | Date on the document itself |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Original Amount` | Decimal |  | Amount when the entry was created |
| `Remaining Amount` | Decimal |  | Amount that is still open |
| `No.` | Code | 20 | Number that identifies the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Interest Rate` | Decimal |  | Interest rate as a percentage |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT %` | Decimal |  | VAT rate (%) |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `VAT Identifier` | Code | 20 | Groups lines that have the same VAT rate |
| `Line Type` | Enum |  | Line type (0 Reminder Line, 1 Not Due, 2 Beginning Text, 3 Ending Text, 4 Rounding, 5 On Hold, 6 Additional Fee, 7 Line Fee) |
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `Applies-to Document Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Document No.` | Code | 20 | Number of the document to apply to |
| `Detailed Interest Rates Entry` | Boolean |  | Detailed interest rate line |
| `System-Created Entry` | Boolean |  | Created by the system |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Reminder No.` | [`Reminder Header`](#reminder-header) | Matches No. |
| `Attached to Line No.` | [`Reminder Line`](#reminder-line) | Matches Line No.; Reminder No. = Reminder No. |
| `Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Matches Entry No. |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code |

## Issued Reminder Header

Issued reminder headers

> Table number 297. SQL name: `[COMPANY NAME$Issued Reminder Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Issued Reminder Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `Post Code` | Code | 20 | Postal code |
| `City` | Text | 30 | City in the address |
| `County` | Text | 30 | County or state |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Contact` | Text | 100 | Name of the contact person |
| `Your Reference` | Text | 35 | The other party's reference |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Date` | Date |  | Date on the document itself |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Reminder Terms Code` | Code | 10 | Terms that decide when reminders are sent |
| `Fin. Charge Terms Code` | Code | 10 | Finance charge terms code |
| `Interest Posted` | Boolean |  | Interest has been posted |
| `Additional Fee Posted` | Boolean |  | Additional fee has been posted |
| `Reminder Level` | Integer |  | Reminder level |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Reminder Comment Line |
| `Remaining Amount` | Decimal |  | Amount that is still open; FlowField, not in SQL, calculated from Issued Reminder Line |
| `Interest Amount` | Decimal |  | Interest amount; FlowField, not in SQL, calculated from Issued Reminder Line |
| `Additional Fee` | Decimal |  | Additional fee; FlowField, not in SQL, calculated from Issued Reminder Line |
| `VAT Amount` | Decimal |  | Amount of VAT; FlowField, not in SQL, calculated from Issued Reminder Line |
| `No. Printed` | Integer |  | Number of times printed |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Pre-Assigned No. Series` | Code | 20 | Number series of the draft document |
| `Pre-Assigned No.` | Code | 20 | Number of the draft document |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Add. Fee per Line` | Decimal |  | Additional fee per line; FlowField, not in SQL, calculated from Issued Reminder Line |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Canceled` | Boolean |  | The document has been canceled |
| `Canceled By` | Code | 50 | User who canceled it |
| `Canceled Date` | Date |  | Cancellation date |
| `Canceled By Document No.` | Code | 20 | Number of the canceling document |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Email Text` | Blob |  | Email text |
| `Sent For Current Level` | Boolean |  | Sent for this level |
| `Last Email Sent Date Time` | DateTime |  | Time the last email was sent |
| `Total Email Sent Count` | Integer |  | Total number of emails sent |
| `Last Level Email Sent Count` | Integer |  | Number of emails sent at the last level |
| `Email Sent Level` | Integer |  | Level at which the email was sent |
| `Failed Email Outbox Entry No.` | BigInteger |  | Entry number of the email that failed to send |
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Reminder Automation Code` | Code | 50 | Reminder automation code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](#customer) | Matches No. |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Matches Code |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Matches Code |
| `Reminder Level` | [`Reminder Level`](#reminder-level) | Matches No.; Reminder Terms Code = Reminder Terms Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Canceled By` | [`User`](30-platform.md#user) | Matches User Name |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Reminder Automation Code` | [`Reminder Action Group`](#reminder-action-group) | Matches Code |

## Issued Reminder Line

Issued reminder lines

> Table number 298. SQL name: `[COMPANY NAME$Issued Reminder Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Issued Reminder Line]` in NAV (if that version has it).

**Primary key:** `Reminder No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Reminder No.` | Code | 20 | Reminder number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Customer Ledger Entry, 3 Line Fee) |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `No. of Reminders` | Integer |  | Number of reminders |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Date` | Date |  | Date on the document itself |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Original Amount` | Decimal |  | Amount when the entry was created |
| `Remaining Amount` | Decimal |  | Amount that is still open |
| `No.` | Code | 20 | Number that identifies the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Interest Rate` | Decimal |  | Interest rate as a percentage |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT %` | Decimal |  | VAT rate (%) |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `VAT Identifier` | Code | 20 | Groups lines that have the same VAT rate |
| `Line Type` | Enum |  | Line type (0 Reminder Line, 1 Not Due, 2 Beginning Text, 3 Ending Text, 4 Rounding, 5 On Hold, 6 Additional Fee, 7 Line Fee) |
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `Applies-To Document Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-To Document No.` | Code | 20 | Number of the document to apply to |
| `Detailed Interest Rates Entry` | Boolean |  | Detailed interest rate line |
| `Canceled` | Boolean |  | The document has been canceled |
| `System-Created Entry` | Boolean |  | Created by the system |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Reminder No.` | [`Issued Reminder Header`](#issued-reminder-header) | Matches No. |
| `Attached to Line No.` | [`Issued Reminder Line`](#issued-reminder-line) | Matches Line No.; Reminder No. = Reminder No. |
| `Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Matches Entry No. |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code |

## Reminder/Fin. Charge Entry

History of reminders and finance charges applied to customer entries

> Table number 300. SQL name: `[COMPANY NAME$Reminder_Fin_ Charge Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder_Fin_ Charge Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Type` | Enum |  | Kind of record (0 Reminder, 1 Finance Charge Memo) |
| `No.` | Code | 20 | Number that identifies the record |
| `Reminder Level` | Integer |  | Reminder level |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Date` | Date |  | Date on the document itself |
| `Interest Posted` | Boolean |  | Interest has been posted |
| `Interest Amount` | Decimal |  | Interest amount |
| `Customer Entry No.` | Integer |  | Customer ledger entry number |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Remaining Amount` | Decimal |  | Amount that is still open |
| `Customer No.` | Code | 20 | Number of the customer card |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Canceled` | Boolean |  | The document has been canceled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Issued Reminder Header`](#issued-reminder-header) | Matches No.; when Type = Reminder |
| `No.` | [`Issued Fin. Charge Memo Header`](#issued-fin-charge-memo-header) | Matches No.; when Type = Finance Charge Memo |
| `Customer Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Matches Entry No. |
| `Customer No.` | [`Customer`](#customer) | Matches No. |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Finance Charge Terms

Finance charge terms

> Table number 5. SQL name: `[COMPANY NAME$Finance Charge Terms$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Finance Charge Terms]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Interest Rate` | Decimal |  | Interest rate as a percentage |
| `Minimum Amount (LCY)` | Decimal |  | Minimum amount, in local currency |
| `Additional Fee (LCY)` | Decimal |  | Additional fee, in local currency |
| `Description` | Text | 100 | Text that describes the record |
| `Interest Calculation Method` | Enum |  | How interest is calculated (0 Average Daily Balance, 1 Balance Due) |
| `Interest Period (Days)` | Integer |  | Interest period (days) |
| `Grace Period` | DateFormula |  | Grace period |
| `Due Date Calculation` | DateFormula |  | Formula for the due date |
| `Interest Calculation` | Option |  | What interest is calculated on (0 Open Entries, 1 Closed Entries, 2 All Entries) |
| `Post Interest` | Boolean |  | Post the interest |
| `Post Additional Fee` | Boolean |  | Post the additional fee |
| `Line Description` | Text | 100 | Line description |
| `Add. Line Fee in Interest` | Boolean |  | Include line fees in interest |
| `Detailed Lines Description` | Text | 100 | Description of the detail line |

## Finance Charge Interest Rate

Finance charge interest rates by date

> Table number 572. SQL name: `[COMPANY NAME$Finance Charge Interest Rate$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Finance Charge Interest Rate]` in NAV (if that version has it).

**Primary key:** `Fin. Charge Terms Code, Start Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Fin. Charge Terms Code` | Code | 10 | Finance charge terms code |
| `Start Date` | Date |  | First day it is valid or takes place |
| `Interest Rate` | Decimal |  | Interest rate as a percentage |
| `Interest Period (Days)` | Integer |  | Interest period (days) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Matches Code |

## Finance Charge Memo Header

Draft finance charge memo headers

> Table number 302. SQL name: `[COMPANY NAME$Finance Charge Memo Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Finance Charge Memo Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `Post Code` | Code | 20 | Postal code |
| `City` | Text | 30 | City in the address |
| `County` | Text | 30 | County or state |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Contact` | Text | 100 | Name of the contact person |
| `Your Reference` | Text | 35 | The other party's reference |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Date` | Date |  | Date on the document itself |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Fin. Charge Terms Code` | Code | 10 | Finance charge terms code |
| `Post Interest` | Boolean |  | Post the interest |
| `Post Additional Fee` | Boolean |  | Post the additional fee |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Fin. Charge Comment Line |
| `Remaining Amount` | Decimal |  | Amount that is still open; FlowField, not in SQL, calculated from Finance Charge Memo Line |
| `Interest Amount` | Decimal |  | Interest amount; FlowField, not in SQL, calculated from Finance Charge Memo Line |
| `Additional Fee` | Decimal |  | Additional fee; FlowField, not in SQL, calculated from Finance Charge Memo Line |
| `VAT Amount` | Decimal |  | Amount of VAT; FlowField, not in SQL, calculated from Finance Charge Memo Line |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Issuing No. Series` | Code | 20 | Number series for issued documents |
| `Issuing No.` | Code | 20 | Number of the issued document |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Assigned User ID` | Code | 50 | Assigned user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](#customer) | Matches No. |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Issuing No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |

## Finance Charge Memo Line

Draft finance charge memo lines

> Table number 303. SQL name: `[COMPANY NAME$Finance Charge Memo Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Finance Charge Memo Line]` in NAV (if that version has it).

**Primary key:** `Finance Charge Memo No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Finance Charge Memo No.` | Code | 20 | Finance charge memo number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Type` | Option |  | Kind of record (0 blank, 1 G/L Account, 2 Customer Ledger Entry) |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Date` | Date |  | Date on the document itself |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Original Amount` | Decimal |  | Amount when the entry was created |
| `Remaining Amount` | Decimal |  | Amount that is still open |
| `No.` | Code | 20 | Number that identifies the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Interest Rate` | Decimal |  | Interest rate as a percentage |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT %` | Decimal |  | VAT rate (%) |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `VAT Identifier` | Code | 20 | Groups lines that have the same VAT rate |
| `Line Type` | Option |  | Line type (0 Finance Charge Memo Line, 1 Beginning Text, 2 Ending Text, 3 Rounding) |
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `Detailed Interest Rates Entry` | Boolean |  | Detailed interest rate line |
| `System-Created Entry` | Boolean |  | Created by the system |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Finance Charge Memo No.` | [`Finance Charge Memo Header`](#finance-charge-memo-header) | Matches No. |
| `Attached to Line No.` | [`Finance Charge Memo Line`](#finance-charge-memo-line) | Matches Line No.; Finance Charge Memo No. = Finance Charge Memo No. |
| `Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Matches Entry No. |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code |

## Issued Fin. Charge Memo Header

Issued finance charge memo headers

> Table number 304. SQL name: `[COMPANY NAME$Issued Fin_ Charge Memo Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Issued Fin_ Charge Memo Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `Post Code` | Code | 20 | Postal code |
| `City` | Text | 30 | City in the address |
| `County` | Text | 30 | County or state |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Contact` | Text | 100 | Name of the contact person |
| `Your Reference` | Text | 35 | The other party's reference |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Date` | Date |  | Date on the document itself |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Fin. Charge Terms Code` | Code | 10 | Finance charge terms code |
| `Interest Posted` | Boolean |  | Interest has been posted |
| `Additional Fee Posted` | Boolean |  | Additional fee has been posted |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Fin. Charge Comment Line |
| `Remaining Amount` | Decimal |  | Amount that is still open; FlowField, not in SQL, calculated from Issued Fin. Charge Memo Line |
| `Interest Amount` | Decimal |  | Interest amount; FlowField, not in SQL, calculated from Issued Fin. Charge Memo Line |
| `Additional Fee` | Decimal |  | Additional fee; FlowField, not in SQL, calculated from Issued Fin. Charge Memo Line |
| `VAT Amount` | Decimal |  | Amount of VAT; FlowField, not in SQL, calculated from Issued Fin. Charge Memo Line |
| `No. Printed` | Integer |  | Number of times printed |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Pre-Assigned No. Series` | Code | 20 | Number series of the draft document |
| `Pre-Assigned No.` | Code | 20 | Number of the draft document |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Canceled` | Boolean |  | The document has been canceled |
| `Canceled By` | Code | 50 | User who canceled it |
| `Canceled Date` | Date |  | Cancellation date |
| `Canceled By Document No.` | Code | 20 | Number of the canceling document |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](#customer) | Matches No. |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Canceled By` | [`User`](30-platform.md#user) | Matches User Name |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Issued Fin. Charge Memo Line

Issued finance charge memo lines

> Table number 305. SQL name: `[COMPANY NAME$Issued Fin_ Charge Memo Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Issued Fin_ Charge Memo Line]` in NAV (if that version has it).

**Primary key:** `Finance Charge Memo No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Finance Charge Memo No.` | Code | 20 | Finance charge memo number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Type` | Option |  | Kind of record (0 blank, 1 G/L Account, 2 Customer Ledger Entry) |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Date` | Date |  | Date on the document itself |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Original Amount` | Decimal |  | Amount when the entry was created |
| `Remaining Amount` | Decimal |  | Amount that is still open |
| `No.` | Code | 20 | Number that identifies the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Interest Rate` | Decimal |  | Interest rate as a percentage |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT %` | Decimal |  | VAT rate (%) |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `VAT Identifier` | Code | 20 | Groups lines that have the same VAT rate |
| `Line Type` | Option |  | Line type (0 Finance Charge Memo Line, 1 Beginning Text, 2 Ending Text, 3 Rounding) |
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `Detailed Interest Rates Entry` | Boolean |  | Detailed interest rate line |
| `System-Created Entry` | Boolean |  | Created by the system |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Finance Charge Memo No.` | [`Issued Fin. Charge Memo Header`](#issued-fin-charge-memo-header) | Matches No. |
| `Attached to Line No.` | [`Issued Fin. Charge Memo Line`](#issued-fin-charge-memo-line) | Matches Line No.; Finance Charge Memo No. = Finance Charge Memo No. |
| `Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Matches Entry No. |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code |

## Additional Fee Setup

Graduated additional fees by reminder level

> Table number 1050. SQL name: `[COMPANY NAME$Additional Fee Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Additional Fee Setup]` in NAV (if that version has it).

**Primary key:** `Reminder Terms Code, Reminder Level No., Charge Per Line, Currency Code, Threshold Remaining Amount`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Charge Per Line` | Boolean |  | Whether the fee is per line |
| `Reminder Terms Code` | Code | 10 | Terms that decide when reminders are sent |
| `Reminder Level No.` | Integer |  | Reminder level number |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Threshold Remaining Amount` | Decimal |  | Remaining amount from which the fee applies |
| `Additional Fee Amount` | Decimal |  | Amount of the additional fee |
| `Additional Fee %` | Decimal |  | Additional fee percentage |
| `Min. Additional Fee Amount` | Decimal |  | Minimum additional fee |
| `Max. Additional Fee Amount` | Decimal |  | Maximum additional fee |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Matches Code |
| `Reminder Level No.` | [`Reminder Level`](#reminder-level) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Currency for Reminder Level

Additional fees of a reminder level by currency

> Table number 329. SQL name: `[COMPANY NAME$Currency for Reminder Level$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Currency for Reminder Level]` in NAV (if that version has it).

**Primary key:** `Reminder Terms Code, No., Currency Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Reminder Terms Code` | Code | 10 | Terms that decide when reminders are sent |
| `No.` | Integer |  | Number that identifies the record |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Additional Fee` | Decimal |  | Additional fee |
| `Add. Fee per Line` | Decimal |  | Additional fee per line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Currency for Fin. Charge Terms

Additional fees of finance charge terms by currency

> Table number 328. SQL name: `[COMPANY NAME$Currency for Fin_ Charge Terms$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Currency for Fin_ Charge Terms]` in NAV (if that version has it).

**Primary key:** `Fin. Charge Terms Code, Currency Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Fin. Charge Terms Code` | Code | 10 | Finance charge terms code |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Additional Fee` | Decimal |  | Additional fee |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Reminder Terms Translation

Translations of reminder terms texts

> Table number 1052. SQL name: `[COMPANY NAME$Reminder Terms Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Terms Translation]` in NAV (if that version has it).

**Primary key:** `Reminder Terms Code, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Reminder Terms Code` | Code | 10 | Terms that decide when reminders are sent |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Note About Line Fee on Report` | Text | 150 | Report note about the line fee |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Finance Charge Text

Beginning and ending texts of finance charge memos

> Table number 301. SQL name: `[COMPANY NAME$Finance Charge Text$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Finance Charge Text]` in NAV (if that version has it).

**Primary key:** `Fin. Charge Terms Code, Position, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Fin. Charge Terms Code` | Code | 10 | Finance charge terms code |
| `Position` | Option |  | Position of the text (0 Beginning, 1 Ending) |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Text` | Text | 100 | Content of the text line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Matches Code |

## Reminder Comment Line

Comments on reminders

> Table number 299. SQL name: `[COMPANY NAME$Reminder Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Comment Line]` in NAV (if that version has it).

**Primary key:** `Type, No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Enum |  | Kind of record (0 Reminder, 1 Issued Reminder) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Reminder Header`](#reminder-header) | Matches No.; when Type = Reminder |
| `No.` | [`Issued Reminder Header`](#issued-reminder-header) | Matches No.; when Type = Issued Reminder |

## Fin. Charge Comment Line

Comments on finance charge memos

> Table number 306. SQL name: `[COMPANY NAME$Fin_ Charge Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Fin_ Charge Comment Line]` in NAV (if that version has it).

**Primary key:** `Type, No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Option |  | Kind of record (0 Finance Charge Memo, 1 Issued Finance Charge Memo) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Finance Charge Memo Header`](#finance-charge-memo-header) | Matches No.; when Type = Finance Charge Memo |
| `No.` | [`Issued Fin. Charge Memo Header`](#issued-fin-charge-memo-header) | Matches No.; when Type = Issued Finance Charge Memo |

## Reminder Attachment Text

Texts of reminder letters (by language)

> Table number 502. SQL name: `[COMPANY NAME$Reminder Attachment Text$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Attachment Text]` in NAV (if that version has it).

**Primary key:** `Id, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Guid |  | Record ID (GUID) |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Source Type` | Enum |  | Type of record it comes from (0 Reminder Term, 1 Reminder Level) |
| `File Name` | Text | 100 | Name of the file with its extension |
| `Beginning Line` | Text | 100 | Beginning line; to be removed |
| `Inline Fee Description` | Text | 100 | Description of the line fee |
| `Ending Line` | Text | 100 | Ending line; to be removed |
| `Beginning Lines` | Boolean |  | Beginning lines; FlowField, not in SQL, calculated from Reminder Attachment Text Line |
| `Ending Lines` | Boolean |  | Ending lines; FlowField, not in SQL, calculated from Reminder Attachment Text Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Reminder Attachment Text Line

Lines of reminder letters

> Table number 504. SQL name: `[COMPANY NAME$Reminder Attachment Text Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Attachment Text Line]` in NAV (if that version has it).

**Primary key:** `Id, Language Code, Position, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Guid |  | Record ID (GUID) |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Position` | Option |  | Position of the text (0 blank, 1 Ending Line) |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Text` | Text | 100 | Content of the text line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Reminder Email Text

Texts of reminder emails (by language)

> Table number 503. SQL name: `[COMPANY NAME$Reminder Email Text$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Email Text]` in NAV (if that version has it).

**Primary key:** `Id, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Guid |  | Record ID (GUID) |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Source Type` | Enum |  | Type of record it comes from (0 Reminder Term, 1 Reminder Level) |
| `Subject` | Text | 128 | Subject line of the message |
| `Greeting` | Text | 128 | Greeting text |
| `Body Text` | Blob |  | Email body |
| `Closing` | Text | 128 | Closing text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Reminder Action Group

Reminder automations

> Table number 6751. SQL name: `[COMPANY NAME$Reminder Action Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Action Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 50 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Schedule` | Enum |  | Schedule (0 Manual, 1 Weekly, 2 Monthly, 3 Custom schedule) |
| `Start DateTime` | DateTime |  | Start date and time |
| `Next Run Date Formula` | DateFormula |  | Formula for the next run date |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Reminder Terms` | Blob |  | Reminder terms |

## Reminder Action

Steps of a reminder automation (create, issue, send)

> Table number 6750. SQL name: `[COMPANY NAME$Reminder Action$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Action]` in NAV (if that version has it).

**Primary key:** `Reminder Action Group Code, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Enum |  | Kind of record (0 Create Reminder, 1 Issue Reminder, 2 Send Reminder) |
| `Reminder Action Group Code` | Code | 50 | Reminder action group code |
| `Code` | Code | 50 | Short code that identifies the record |
| `Order` | Integer |  | Position in the order |
| `Stop on Error` | Boolean |  | Stop on error |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Reminder Action Group Code` | [`Reminder Action Group`](#reminder-action-group) | Matches Code |

## Create Reminders Setup

Settings of the step that creates reminders

> Table number 6757. SQL name: `[COMPANY NAME$Create Reminders Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Create Reminders Setup]` in NAV (if that version has it).

**Primary key:** `Code, Action Group Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 50 | Short code that identifies the record |
| `Action Group Code` | Code | 50 | Action group code |
| `Description` | Text | 50 | Text that describes the record |
| `Only Overdue Amount Entries` | Boolean |  | Overdue entries only |
| `Include Entries On Hold` | Boolean |  | Include entries on hold |
| `Set Header Level to all Lines` | Boolean |  | Apply the header level to all lines |
| `Customer Filter` | Blob |  | Filter on customers |
| `Ledger Entries Filter` | Blob |  | Filter on the entries reminders are created for |
| `Issue Fee Ledg. Entries Filter` | Blob |  | Filter on the entries that are charged a fee |

## Issue Reminders Setup

Settings of the step that issues reminders

> Table number 6756. SQL name: `[COMPANY NAME$Issue Reminders Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Issue Reminders Setup]` in NAV (if that version has it).

**Primary key:** `Code, Action Group Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 50 | Short code that identifies the record |
| `Action Group Code` | Code | 50 | Action group code |
| `Description` | Text | 50 | Text that describes the record |
| `Replace Posting Date` | Option |  | Replace the posting date (0 blank, 1 Use date from reminder, 2 Use Workdate) |
| `Replace Posting Date formula` | DateFormula |  | New posting date formula |
| `Replace VAT Date` | Option |  | Change the VAT date (0 blank, 1 Use date from reminder, 2 Use Workdate) |
| `Replace VAT Date formula` | DateFormula |  | New VAT date formula |
| `Reminder Filter` | Blob |  | Filter on reminders |
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |

## Send Reminders Setup

Settings of the step that sends reminders

> Table number 6755. SQL name: `[COMPANY NAME$Send Reminders Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Send Reminders Setup]` in NAV (if that version has it).

**Primary key:** `Code, Action Group Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 50 | Short code that identifies the record |
| `Action Group Code` | Code | 50 | Action group code |
| `Description` | Text | 50 | Text that describes the record |
| `Send by Email` | Boolean |  | Send by email |
| `Print` | Boolean |  | Print |
| `Use Document Sending Profile` | Boolean |  | Use the document sending profile |
| `Log Interaction` | Boolean |  | Log an interaction |
| `Show Amounts Not Due` | Boolean |  | Show amounts that are not due |
| `Show Multiple Interest Rates` | Boolean |  | Show multiple interest rates |
| `Attach Invoice Documents` | Option |  | Attach the invoice documents (0 No, 1 Overdue only, 2 All) |
| `Send Multiple Times Per Level` | Boolean |  | Send several at the same level |
| `Minimum Time Between Sending` | Duration |  | Minimum time between two sendings |
| `Reminder Filter` | Blob |  | Filter on reminders |

## Reminder Action Group Log

Run log of reminder automations

> Table number 6753. SQL name: `[COMPANY NAME$Reminder Action Group Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Action Group Log]` in NAV (if that version has it).

**Primary key:** `Run Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Run Id` | Integer |  | Run number |
| `Reminder Action Group ID` | Code | 50 | Reminder action group |
| `Status` | Enum |  | Stage the record is in (0 blank, 1 Running, 2 Failed, 3 Completed) |
| `Last Step ID` | Integer |  | Last step completed |
| `Number of Errors` | Integer |  | Number of errors; FlowField, not in SQL, calculated from Reminder Action Log; to be removed |
| `Started On` | DateTime |  | Time started |
| `Completed On` | DateTime |  | End date and time |

## Reminder Action Log

Log of reminder automation steps

> Table number 6752. SQL name: `[COMPANY NAME$Reminder Action Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Action Log]` in NAV (if that version has it).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Integer |  | Running number that identifies the entry |
| `Run Id` | Integer |  | Run number |
| `Reminder Action Group ID` | Code | 50 | Reminder action group |
| `Reminder Action ID` | Code | 50 | Reminder action code |
| `Total Records Processed` | Integer |  | Total number of records processed |
| `Total Errors` | Integer |  | Total number of errors; to be removed |
| `Last Record Processed` | RecordId |  | Last record processed |
| `Status` | Enum |  | Stage the record is in (0 blank, 1 Running, 2 Failed, 3 Completed) |
| `Status summary` | Text | 1024 | Status summary |
| `Details` | Blob |  | Details |
| `JobQueueID` | Guid |  | Job queue entry |

## Reminder Automation Error

Errors of reminder automations

> Table number 6754. SQL name: `[COMPANY NAME$Reminder Automation Error$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reminder Automation Error]` in NAV (if that version has it).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Integer |  | Running number that identifies the entry |
| `ReminderActionId` | Code | 50 | Reminder action code |
| `Error Text` | Blob |  | Text of the error that occurred |
| `Error Call Stack` | Blob |  | Code path that led to the error |
| `Error Text Short` | Text | 1024 | Short error text |
| `Run Id` | Integer |  | Run number |
| `Error Type` | Enum |  | Error type (1 Create Reminder failed, 2 Issue Reminder failed, 3 Send Reminder failed, 4 Email Reminder failed, 5 Print Reminder failed) |
| `Reminder Action Group Code` | Code | 50 | Reminder action group code |
| `Dismissed` | Boolean |  | Dismissed |

## Line Fee Note on Report Hist.

History of the line fee notes printed on invoices

> Table number 1053. SQL name: `[COMPANY NAME$Line Fee Note on Report Hist_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Line Fee Note on Report Hist_]` in NAV (if that version has it).

**Primary key:** `Cust. Ledger Entry No, Due Date, Language Code, Reminder Terms Code, Reminder Level No`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Cust. Ledger Entry No` | Integer |  | Customer ledger entry number |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Reminder Terms Code` | Code | 10 | Terms that decide when reminders are sent |
| `Reminder Level No` | Integer |  | Reminder level number |
| `ReportText` | Text | 200 | Text printed on the report |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Cust. Ledger Entry No` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Matches Entry No.; Entry No. = Cust. Ledger Entry No |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
