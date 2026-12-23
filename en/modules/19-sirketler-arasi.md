# Intercompany Transactions and Consolidation

[← Home](../README.md) · [Türkçe](../../moduller/19-sirketler-arasi.md) · 44 tables

| Table | Description |
|---|---|
| [`IC Partner`](#ic-partner) | Intercompany partners |
| [`IC Setup`](#ic-setup) | Intercompany setup (single row) |
| [`IC G/L Account`](#ic-gl-account) | Shared intercompany chart of accounts |
| [`IC Dimension`](#ic-dimension) | Intercompany dimensions |
| [`IC Dimension Value`](#ic-dimension-value) | Intercompany dimension values |
| [`IC Bank Account`](#ic-bank-account) | Bank accounts of intercompany partners |
| [`IC Inbox Transaction`](#ic-inbox-transaction) | Intercompany inbox transactions |
| [`IC Outbox Transaction`](#ic-outbox-transaction) | Intercompany outbox transactions |
| [`IC Inbox Jnl. Line`](#ic-inbox-jnl-line) | Journal lines in the inbox |
| [`IC Outbox Jnl. Line`](#ic-outbox-jnl-line) | Journal lines in the outbox |
| [`IC Inbox Sales Header`](#ic-inbox-sales-header) | Sales document headers in the inbox |
| [`IC Inbox Sales Line`](#ic-inbox-sales-line) | Sales document lines in the inbox |
| [`IC Inbox Purchase Header`](#ic-inbox-purchase-header) | Purchase document headers in the inbox |
| [`IC Inbox Purchase Line`](#ic-inbox-purchase-line) | Purchase document lines in the inbox |
| [`IC Outbox Sales Header`](#ic-outbox-sales-header) | Sales document headers in the outbox |
| [`IC Outbox Sales Line`](#ic-outbox-sales-line) | Sales document lines in the outbox |
| [`IC Outbox Purchase Header`](#ic-outbox-purchase-header) | Purchase document headers in the outbox |
| [`IC Outbox Purchase Line`](#ic-outbox-purchase-line) | Purchase document lines in the outbox |
| [`Handled IC Inbox Trans.`](#handled-ic-inbox-trans) | Handled inbox transactions |
| [`Handled IC Outbox Trans.`](#handled-ic-outbox-trans) | Handled outbox transactions |
| [`Business Unit`](#business-unit) | Business units (companies) that are consolidated |
| [`Consolidation Account`](#consolidation-account) | Accounts used in consolidation |
| [`Handled IC Inbox Jnl. Line`](#handled-ic-inbox-jnl-line) | Journal lines in the handled inbox |
| [`Handled IC Inbox Sales Header`](#handled-ic-inbox-sales-header) | Sales document headers in the handled inbox |
| [`Handled IC Inbox Sales Line`](#handled-ic-inbox-sales-line) | Sales document lines in the handled inbox |
| [`Handled IC Inbox Purch. Header`](#handled-ic-inbox-purch-header) | Purchase document headers in the handled inbox |
| [`Handled IC Inbox Purch. Line`](#handled-ic-inbox-purch-line) | Purchase document lines in the handled inbox |
| [`Handled IC Outbox Jnl. Line`](#handled-ic-outbox-jnl-line) | Journal lines in the handled outbox |
| [`Handled IC Outbox Sales Header`](#handled-ic-outbox-sales-header) | Sales document headers in the handled outbox |
| [`Handled IC Outbox Sales Line`](#handled-ic-outbox-sales-line) | Sales document lines in the handled outbox |
| [`Handled IC Outbox Purch. Hdr`](#handled-ic-outbox-purch-hdr) | Purchase document headers in the handled outbox |
| [`Handled IC Outbox Purch. Line`](#handled-ic-outbox-purch-line) | Purchase document lines in the handled outbox |
| [`IC Comment Line`](#ic-comment-line) | Comments on intercompany transactions |
| [`IC Document Dimension`](#ic-document-dimension) | Dimensions of intercompany documents |
| [`IC Inbox/Outbox Jnl. Line Dim.`](#ic-inboxoutbox-jnl-line-dim) | Dimensions of intercompany journal lines |
| [`IC Incoming Notification`](#ic-incoming-notification) | Notifications of transactions from a partner in another environment |
| [`IC Outgoing Notification`](#ic-outgoing-notification) | Notifications of transactions sent to a partner in another environment |
| [`IC API Log`](#ic-api-log) | Log of intercompany API requests |
| [`Business Unit Information`](#business-unit-information) | Contact details of business units |
| [`Business Unit Setup`](#business-unit-setup) | Companies to consolidate |
| [`Consolidation Setup`](#consolidation-setup) | Settings for consolidation through the API (single row) |
| [`Consolidation Process`](#consolidation-process) | Consolidation runs |
| [`Bus. Unit In Cons. Process`](#bus-unit-in-cons-process) | Business units in a consolidation run |
| [`Consolidation Log Entry`](#consolidation-log-entry) | Log of API requests made during consolidation |

## IC Partner

Intercompany partners

> Table number 413. SQL name: `[COMPANY NAME$IC Partner$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Partner]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Inbox Type` | Enum |  | Inbox type (0 File Location, 1 Database, 2 Email, 3 No IC Transfer) |
| `Inbox Details` | Text | 250 | Inbox details |
| `Receivables Account` | Code | 20 | Receivables account |
| `Payables Account` | Code | 20 | Payables account |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Comment Line |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Outbound Sales Item No. Type` | Enum |  | Type of item number to use in sales (0 Order, 1 Common Item No., 2 Item Reference) |
| `Outbound Purch. Item No. Type` | Enum |  | Type of item number to use in purchasing (0 Order, 1 Common Item No., 2 Item Reference, 3 Vendor Item No.) |
| `Cost Distribution in LCY` | Boolean |  | Allocate the cost in local currency |
| `Auto. Accept Transactions` | Boolean |  | Accept transactions automatically |
| `Data Exchange Type` | Enum |  | Data exchange type (0 Database, 1 API) |
| `Connection Url Key` | Guid |  | Storage key of the connection address |
| `Company Id Key` | Guid |  | Storage key of the company ID |
| `Client Id Key` | Guid |  | Storage key of the client ID |
| `Client Secret Key` | Guid |  | Storage key of the client secret |
| `Redirect Url key` | Guid |  | Storage key of the redirect address |
| `Token Key` | Guid |  | Storage key of the access token |
| `Token Expiration Time` | DateTime |  | Time the access token expires |
| `Token Endpoint Key` | Guid |  | Storage key of the token address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Inbox Details` | [`Company`](30-platform.md#company) | Matches Name |
| `Receivables Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Payables Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |

## IC Setup

Intercompany setup (single row)

> Table number 443. SQL name: `[COMPANY NAME$IC Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Inbox Type` | Option |  | Type of our own inbox (0 File Location, 1 Database) |
| `IC Inbox Details` | Text | 250 | Details of our own inbox |
| `Auto. Send Transactions` | Boolean |  | Send transactions automatically |
| `Default IC Gen. Jnl. Template` | Code | 10 | Default journal template |
| `Default IC Gen. Jnl. Batch` | Code | 10 | Default journal batch |
| `Partner Code for Acc. Syn.` | Code | 20 | Partner used to synchronize accounts |
| `Transaction Notifications` | Boolean |  | Transaction notifications |
| `Log API Requests` | Boolean |  | Write API requests to the log |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Default IC Gen. Jnl. Template` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Default IC Gen. Jnl. Batch` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Matches Name; Journal Template Name = Default IC Gen. Jnl. Template |
| `Partner Code for Acc. Syn.` | [`IC Partner`](#ic-partner) | Matches Code |

## IC G/L Account

Shared intercompany chart of accounts

> Table number 410. SQL name: `[COMPANY NAME$IC G_L Account$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC G_L Account]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Account Type` | Enum |  | Account type (0 Posting, 1 Heading, 2 Total, 3 Begin-Total, 4 End-Total) |
| `Income/Balance` | Enum |  | Income statement or balance sheet account (0 Income Statement, 1 Balance Sheet) |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Map-to G/L Acc. No.` | Code | 20 | Mapped G/L account number |
| `Indentation` | Integer |  | Indentation level |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Map-to G/L Acc. No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## IC Dimension

Intercompany dimensions

> Table number 411. SQL name: `[COMPANY NAME$IC Dimension$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Dimension]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 30 | Name shown for the record |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Map-to Dimension Code` | Code | 20 | Code of the mapped dimension |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Map-to Dimension Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |

## IC Dimension Value

Intercompany dimension values

> Table number 412. SQL name: `[COMPANY NAME$IC Dimension Value$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Dimension Value]` in NAV (if that version has it).

**Primary key:** `Dimension Code, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Dimension Code` | Code | 20 | Dimension it refers to, such as department |
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Dimension Value Type` | Option |  | Type of the dimension value (0 Standard, 1 Heading, 2 Total, 3 Begin-Total, 4 End-Total) |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Map-to Dimension Code` | Code | 20 | Code of the mapped dimension |
| `Map-to Dimension Value Code` | Code | 20 | Code of the mapped dimension value |
| `Indentation` | Integer |  | Indentation level |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Dimension Code` | [`IC Dimension`](#ic-dimension) | Matches Code |
| `Map-to Dimension Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |
| `Map-to Dimension Value Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Dimension Code = Map-to Dimension Code |

## IC Bank Account

Bank accounts of intercompany partners

> Table number 422. SQL name: `[COMPANY NAME$IC Bank Account$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Bank Account]` in NAV (if that version has it).

**Primary key:** `No., IC Partner Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Name` | Text | 100 | Name shown for the record |
| `Bank Account No.` | Text | 30 | Number of the bank account |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `IBAN` | Code | 50 | IBAN |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## IC Inbox Transaction

Intercompany inbox transactions

> Table number 418. SQL name: `[COMPANY NAME$IC Inbox Transaction$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Inbox Transaction]` in NAV (if that version has it).

**Primary key:** `Transaction No., IC Partner Code, Transaction Source, Document Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Source Type` | Enum |  | Type of record it comes from (0 Journal, 1 Sales Document, 2 Purchase Document); to be removed |
| `IC Source Type` | Enum |  | Intercompany source type (0 Journal, 1 Sales Document, 2 Purchase Document) |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Refund, 5 Order, 6 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Transaction Source` | Option |  | Source of the transaction (0 Returned by Partner, 1 Created by Partner) |
| `Document Date` | Date |  | Date on the document itself |
| `Line Action` | Option |  | Line action (0 No Action, 1 Accept, 2 Return to IC Partner, 3 Cancel) |
| `Original Document No.` | Code | 20 | First document number |
| `Source Line No.` | Integer |  | Line number in the source |
| `IC Account Type` | Enum |  | Intercompany account type (0 G/L Account, 1 Bank Account) |
| `IC Account No.` | Code | 20 | Intercompany account number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## IC Outbox Transaction

Intercompany outbox transactions

> Table number 414. SQL name: `[COMPANY NAME$IC Outbox Transaction$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Outbox Transaction]` in NAV (if that version has it).

**Primary key:** `Transaction No., IC Partner Code, Transaction Source, Document Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Source Type` | Enum |  | Intercompany source type (0 Journal, 1 Sales Document, 2 Purchase Document) |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Refund, 5 Order, 6 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected by Current Company, 1 Created by Current Company) |
| `Document Date` | Date |  | Date on the document itself |
| `Line Action` | Option |  | Line action (0 No Action, 1 Send to IC Partner, 2 Return to Inbox, 3 Cancel) |
| `Source Line No.` | Integer |  | Line number in the source |
| `IC Account Type` | Enum |  | Intercompany account type (0 G/L Account, 1 Bank Account) |
| `IC Account No.` | Code | 20 | Intercompany account number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## IC Inbox Jnl. Line

Journal lines in the inbox

> Table number 419. SQL name: `[COMPANY NAME$IC Inbox Jnl_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Inbox Jnl_ Line]` in NAV (if that version has it).

**Primary key:** `Transaction No., IC Partner Code, Transaction Source, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Account Type` | Option |  | Account type (0 G/L Account, 1 Customer, 2 Vendor, 3 IC Partner, 4 Bank Account) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Description` | Text | 100 | Text that describes the record |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Payment Discount Date` | Date |  | Payment discount date |
| `Quantity` | Decimal |  | Number of units |
| `Transaction Source` | Option |  | Source of the transaction (0 Returned by Partner, 1 Created by Partner) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |
| `Account No.` | [`IC G/L Account`](#ic-gl-account) | Matches No.; when Account Type = G/L Account |
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Account No.` | [`IC Partner`](#ic-partner) | Matches Code; when Account Type = IC Partner |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Account Type = Bank Account |

## IC Outbox Jnl. Line

Journal lines in the outbox

> Table number 415. SQL name: `[COMPANY NAME$IC Outbox Jnl_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Outbox Jnl_ Line]` in NAV (if that version has it).

**Primary key:** `Transaction No., IC Partner Code, Transaction Source, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Account Type` | Option |  | Account type (0 G/L Account, 1 Customer, 2 Vendor, 3 IC Partner, 4 Bank Account) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Description` | Text | 100 | Text that describes the record |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Payment Discount Date` | Date |  | Payment discount date |
| `Quantity` | Decimal |  | Number of units |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected by Current Company, 1 Created by Current Company) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |
| `Account No.` | [`IC G/L Account`](#ic-gl-account) | Matches No.; when Account Type = G/L Account |
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Account No.` | [`IC Partner`](#ic-partner) | Matches Code; when Account Type = IC Partner |
| `Account No.` | [`IC Bank Account`](#ic-bank-account) | Matches the key; when Account Type = Bank Account |

## IC Inbox Sales Header

Sales document headers in the inbox

> Table number 434. SQL name: `[COMPANY NAME$IC Inbox Sales Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Inbox Sales Header]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Order, 2 Invoice, 3 Credit Memo, 5 Return Order) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `No.` | Code | 20 | Number that identifies the record |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Returned by Partner, 1 Created by Partner) |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## IC Inbox Sales Line

Sales document lines in the inbox

> Table number 435. SQL name: `[COMPANY NAME$IC Inbox Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Inbox Sales Line]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Order, 1 Invoice, 2 Credit Memo, 3 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Unit Price` | Decimal |  | Unit sales price |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Job No.` | Code | 20 | Project number |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Returned by Partner, 1 Created by Partner) |
| `Item Ref.` | Option |  | Item reference (0 Local Item No., 1 Cross Reference, 2 Vendor Item No.) |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when IC Partner Ref. Type = blank |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | Matches No.; when IC Partner Ref. Type = G/L Account |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | Matches No.; when IC Partner Ref. Type = Item |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when IC Partner Ref. Type = Charge (Item) |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## IC Inbox Purchase Header

Purchase document headers in the inbox

> Table number 436. SQL name: `[COMPANY NAME$IC Inbox Purchase Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Inbox Purchase Header]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Order, 2 Invoice, 3 Credit Memo, 5 Return Order) |
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `No.` | Code | 20 | Number that identifies the record |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Vendor Order No.` | Code | 35 | Order number of the vendor |
| `Vendor Invoice No.` | Code | 35 | Invoice number of the vendor |
| `Vendor Cr. Memo No.` | Code | 35 | Credit memo number of the vendor |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Document Date` | Date |  | Date on the document itself |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Returned by Partner, 1 Created by Partner) |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## IC Inbox Purchase Line

Purchase document lines in the inbox

> Table number 437. SQL name: `[COMPANY NAME$IC Inbox Purchase Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Inbox Purchase Line]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Order, 1 Invoice, 2 Credit Memo, 3 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Job No.` | Code | 20 | Project number |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Receipt No.` | Code | 20 | Posted receipt it refers to |
| `Receipt Line No.` | Integer |  | Line on the posted receipt |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Returned by Partner, 1 Created by Partner) |
| `Item Ref.` | Option |  | Item reference (0 Local Item No., 1 Cross Reference, 2 Vendor Item No.) |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |
| `Return Shipment No.` | Code | 20 | Posted return shipment it refers to |
| `Return Shipment Line No.` | Integer |  | Line on the posted return shipment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when IC Partner Ref. Type = blank |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | Matches No.; when IC Partner Ref. Type = G/L Account |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | Matches No.; when IC Partner Ref. Type = Item |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when IC Partner Ref. Type = Charge (Item) |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## IC Outbox Sales Header

Sales document headers in the outbox

> Table number 426. SQL name: `[COMPANY NAME$IC Outbox Sales Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Outbox Sales Header]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Order, 2 Invoice, 3 Credit Memo, 5 Return Order) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `No.` | Code | 20 | Number that identifies the record |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected by Current Company, 1 Created by Current Company) |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## IC Outbox Sales Line

Sales document lines in the outbox

> Table number 427. SQL name: `[COMPANY NAME$IC Outbox Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Outbox Sales Line]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Order, 1 Invoice, 2 Credit Memo, 3 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Unit Price` | Decimal |  | Unit sales price |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Job No.` | Code | 20 | Project number |
| `Shipment No.` | Code | 20 | Posted shipment it refers to |
| `Shipment Line No.` | Integer |  | Line on the posted shipment |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected by Current Company, 1 Created by Current Company) |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |
| `Return Receipt No.` | Code | 20 | Posted return receipt it refers to |
| `Return Receipt Line No.` | Integer |  | Line on the posted return receipt |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when IC Partner Ref. Type = blank |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | Matches No.; when IC Partner Ref. Type = G/L Account |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | Matches No.; when IC Partner Ref. Type = Item |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when IC Partner Ref. Type = Charge (Item) |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## IC Outbox Purchase Header

Purchase document headers in the outbox

> Table number 428. SQL name: `[COMPANY NAME$IC Outbox Purchase Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Outbox Purchase Header]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Order, 2 Invoice, 3 Credit Memo, 5 Return Order) |
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `No.` | Code | 20 | Number that identifies the record |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Vendor Invoice No.` | Code | 35 | Invoice number of the vendor |
| `Vendor Cr. Memo No.` | Code | 35 | Credit memo number of the vendor |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Document Date` | Date |  | Date on the document itself |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected by Current Company, 1 Created by Current Company) |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## IC Outbox Purchase Line

Purchase document lines in the outbox

> Table number 429. SQL name: `[COMPANY NAME$IC Outbox Purchase Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Outbox Purchase Line]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Order, 1 Invoice, 2 Credit Memo, 3 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Job No.` | Code | 20 | Project number |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected by Current Company, 1 Created by Current Company) |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when IC Partner Ref. Type = blank |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | Matches No.; when IC Partner Ref. Type = G/L Account |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | Matches No.; when IC Partner Ref. Type = Item |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when IC Partner Ref. Type = Charge (Item) |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## Handled IC Inbox Trans.

Handled inbox transactions

> Table number 420. SQL name: `[COMPANY NAME$Handled IC Inbox Trans_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Handled IC Inbox Trans_]` in NAV (if that version has it).

**Primary key:** `Transaction No., IC Partner Code, Transaction Source, Document Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Source Type` | Enum |  | Type of record it comes from (0 Journal, 1 Sales Document, 2 Purchase Document); to be removed |
| `IC Source Type` | Enum |  | Intercompany source type (0 Journal, 1 Sales Document, 2 Purchase Document) |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Refund, 5 Order, 6 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Transaction Source` | Option |  | Source of the transaction (0 Returned by Partner, 1 Created by Partner) |
| `Document Date` | Date |  | Date on the document itself |
| `Status` | Option |  | Stage the record is in (0 Accepted, 1 Posted, 2 blank, 3 Returned to IC Partner, 4 Cancelled) |
| `Source Line No.` | Integer |  | Line number in the source |
| `IC Account Type` | Enum |  | Intercompany account type (0 G/L Account, 1 Bank Account) |
| `IC Account No.` | Code | 20 | Intercompany account number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## Handled IC Outbox Trans.

Handled outbox transactions

> Table number 416. SQL name: `[COMPANY NAME$Handled IC Outbox Trans_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Handled IC Outbox Trans_]` in NAV (if that version has it).

**Primary key:** `Transaction No., IC Partner Code, Transaction Source`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Source Type` | Enum |  | Type of record it comes from (0 Journal, 1 Sales Document, 2 Purchase Document); to be removed |
| `IC Source Type` | Enum |  | Intercompany source type (0 Journal, 1 Sales Document, 2 Purchase Document) |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Refund, 5 Order, 6 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected by Current Company, 1 Created by Current Company) |
| `Document Date` | Date |  | Date on the document itself |
| `Status` | Option |  | Stage the record is in (0 Sent to IC Partner, 1 Rejection Sent to IC Partner, 2 Cancelled) |
| `Source Line No.` | Integer |  | Line number in the source |
| `IC Account Type` | Enum |  | Intercompany account type (0 G/L Account, 1 Bank Account) |
| `IC Account No.` | Code | 20 | Intercompany account number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## Business Unit

Business units (companies) that are consolidated

> Table number 220. SQL name: `[COMPANY NAME$Business Unit$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Business Unit]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Consolidate` | Boolean |  | Include in the consolidation |
| `Consolidation %` | Decimal |  | Consolidation percentage |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Income Currency Factor` | Decimal |  | Income statement exchange rate factor |
| `Balance Currency Factor` | Decimal |  | Balance sheet exchange rate factor |
| `Exch. Rate Losses Acc.` | Code | 20 | Account for exchange losses |
| `Exch. Rate Gains Acc.` | Code | 20 | Account for exchange gains |
| `Residual Account` | Code | 20 | Account for residual differences |
| `Last Balance Currency Factor` | Decimal |  | Last balance sheet currency factor |
| `Name` | Text | 100 | Name shown for the record |
| `Company Name` | Text | 30 | Name of the company the record belongs to |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Comp. Exch. Rate Gains Acc.` | Code | 20 | Account for composite exchange gains |
| `Comp. Exch. Rate Losses Acc.` | Code | 20 | Account for composite exchange losses |
| `Equity Exch. Rate Gains Acc.` | Code | 20 | Account for equity exchange rate gains |
| `Equity Exch. Rate Losses Acc.` | Code | 20 | Account for equity exchange rate losses |
| `Minority Exch. Rate Gains Acc.` | Code | 20 | Account for minority interest exchange gains |
| `Minority Exch. Rate Losses Acc` | Code | 20 | Account for minority interest exchange losses |
| `Currency Exchange Rate Table` | Option |  | Exchange rate table to use (0 Local, 1 Business Unit) |
| `Data Source` | Option |  | Data source (0 Local Curr. (LCY), 1 Add. Rep. Curr. (ACY)) |
| `File Format` | Enum |  | File format (0 Version 4.00 or Later (.xml), 1 Version 3.70 or Earlier (.txt)) |
| `Last Run` | Date |  | Date last run |
| `Default Data Import Method` | Option |  | Default method for getting data (0 Database, 1 API) |
| `BC API URL` | Text | 2048 | Address of the Business Central API data is read from |
| `AAD Tenant ID` | Guid |  | Microsoft Entra tenant ID |
| `External Company Id` | Guid |  | GUID of the external company |
| `External Company Name` | Text | 1024 | Name of the external company |
| `Log Requests` | Boolean |  | Write requests to the log |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Exch. Rate Losses Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Residual Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Company Name` | [`Company`](30-platform.md#company) | Matches Name |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Comp. Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Comp. Exch. Rate Losses Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Equity Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Equity Exch. Rate Losses Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Minority Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Minority Exch. Rate Losses Acc` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Consolidation Account

Accounts used in consolidation

> Table number 1829. SQL name: `[COMPANY NAME$Consolidation Account$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Consolidation Account]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Income/Balance` | Enum |  | Income statement or balance sheet account (0 Income Statement, 1 Balance Sheet) |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Direct Posting` | Boolean |  | Whether direct posting is allowed |

## Handled IC Inbox Jnl. Line

Journal lines in the handled inbox

> Table number 421. SQL name: `[COMPANY NAME$Handled IC Inbox Jnl_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Handled IC Inbox Jnl_ Line]` in NAV (if that version has it).

**Primary key:** `Transaction No., IC Partner Code, Transaction Source, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Account Type` | Option |  | Account type (0 G/L Account, 1 Customer, 2 Vendor, 3 IC Partner, 4 Bank Account) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Description` | Text | 100 | Text that describes the record |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Payment Discount Date` | Date |  | Payment discount date |
| `Quantity` | Decimal |  | Number of units |
| `Transaction Source` | Option |  | Source of the transaction (0 Returned by Partner, 1 Created by Partner) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |
| `Account No.` | [`IC G/L Account`](#ic-gl-account) | Matches No.; when Account Type = G/L Account |
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Account No.` | [`IC Partner`](#ic-partner) | Matches Code; when Account Type = IC Partner |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Account Type = Bank Account |

## Handled IC Inbox Sales Header

Sales document headers in the handled inbox

> Table number 438. SQL name: `[COMPANY NAME$Handled IC Inbox Sales Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Handled IC Inbox Sales Header]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Order, 2 Invoice, 3 Credit Memo, 5 Return Order) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `No.` | Code | 20 | Number that identifies the record |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Returned by Partner, 1 Created by Partner) |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## Handled IC Inbox Sales Line

Sales document lines in the handled inbox

> Table number 439. SQL name: `[COMPANY NAME$Handled IC Inbox Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Handled IC Inbox Sales Line]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Order, 1 Invoice, 2 Credit Memo, 3 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Unit Price` | Decimal |  | Unit sales price |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Job No.` | Code | 20 | Project number |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Returned by Partner, 1 Created by Partner) |
| `Item Ref.` | Option |  | Item reference (0 Local Item No., 1 Cross Reference, 2 Vendor Item No.) |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when IC Partner Ref. Type = blank |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | Matches No.; when IC Partner Ref. Type = G/L Account |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | Matches No.; when IC Partner Ref. Type = Item |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when IC Partner Ref. Type = Charge (Item) |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## Handled IC Inbox Purch. Header

Purchase document headers in the handled inbox

> Table number 440. SQL name: `[COMPANY NAME$Handled IC Inbox Purch_ Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Handled IC Inbox Purch_ Header]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Order, 2 Invoice, 3 Credit Memo, 5 Return Order) |
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `No.` | Code | 20 | Number that identifies the record |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Vendor Order No.` | Code | 35 | Order number of the vendor |
| `Vendor Invoice No.` | Code | 35 | Invoice number of the vendor |
| `Vendor Cr. Memo No.` | Code | 35 | Credit memo number of the vendor |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Document Date` | Date |  | Date on the document itself |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Returned by Partner, 1 Created by Partner) |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## Handled IC Inbox Purch. Line

Purchase document lines in the handled inbox

> Table number 441. SQL name: `[COMPANY NAME$Handled IC Inbox Purch_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Handled IC Inbox Purch_ Line]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Order, 1 Invoice, 2 Credit Memo, 3 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Job No.` | Code | 20 | Project number |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Receipt No.` | Code | 20 | Posted receipt it refers to |
| `Receipt Line No.` | Integer |  | Line on the posted receipt |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Returned by Partner, 1 Created by Partner) |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |
| `Return Shipment No.` | Code | 20 | Posted return shipment it refers to |
| `Return Shipment Line No.` | Integer |  | Line on the posted return shipment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when IC Partner Ref. Type = blank |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | Matches No.; when IC Partner Ref. Type = G/L Account |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | Matches No.; when IC Partner Ref. Type = Item |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when IC Partner Ref. Type = Charge (Item) |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## Handled IC Outbox Jnl. Line

Journal lines in the handled outbox

> Table number 417. SQL name: `[COMPANY NAME$Handled IC Outbox Jnl_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Handled IC Outbox Jnl_ Line]` in NAV (if that version has it).

**Primary key:** `Transaction No., IC Partner Code, Transaction Source, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Account Type` | Option |  | Account type (0 G/L Account, 1 Customer, 2 Vendor, 3 IC Partner, 4 Bank Account) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Description` | Text | 100 | Text that describes the record |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Payment Discount Date` | Date |  | Payment discount date |
| `Quantity` | Decimal |  | Number of units |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected by Current Company, 1 Created by Current Company) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |
| `Account No.` | [`IC G/L Account`](#ic-gl-account) | Matches No.; when Account Type = G/L Account |
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Account No.` | [`IC Partner`](#ic-partner) | Matches Code; when Account Type = IC Partner |
| `Account No.` | [`IC Bank Account`](#ic-bank-account) | Matches the key; when Account Type = Bank Account |

## Handled IC Outbox Sales Header

Sales document headers in the handled outbox

> Table number 430. SQL name: `[COMPANY NAME$Handled IC Outbox Sales Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Handled IC Outbox Sales Header]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Order, 2 Invoice, 3 Credit Memo, 5 Return Order) |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `No.` | Code | 20 | Number that identifies the record |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected by Current Company, 1 Created by Current Company) |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## Handled IC Outbox Sales Line

Sales document lines in the handled outbox

> Table number 431. SQL name: `[COMPANY NAME$Handled IC Outbox Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Handled IC Outbox Sales Line]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Order, 1 Invoice, 2 Credit Memo, 3 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Unit Price` | Decimal |  | Unit sales price |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Job No.` | Code | 20 | Project number |
| `Shipment No.` | Code | 20 | Posted shipment it refers to |
| `Shipment Line No.` | Integer |  | Line on the posted shipment |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected by Current Company, 1 Created by Current Company) |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |
| `Return Receipt No.` | Code | 20 | Posted return receipt it refers to |
| `Return Receipt Line No.` | Integer |  | Line on the posted return receipt |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when IC Partner Ref. Type = blank |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | Matches No.; when IC Partner Ref. Type = G/L Account |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | Matches No.; when IC Partner Ref. Type = Item |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when IC Partner Ref. Type = Charge (Item) |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## Handled IC Outbox Purch. Hdr

Purchase document headers in the handled outbox

> Table number 432. SQL name: `[COMPANY NAME$Handled IC Outbox Purch_ Hdr$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Handled IC Outbox Purch_ Hdr]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Order, 2 Invoice, 3 Credit Memo, 5 Return Order) |
| `Buy-from Vendor No.` | Code | 20 | Number of the vendor the order was placed with |
| `No.` | Code | 20 | Number that identifies the record |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Vendor Invoice No.` | Code | 35 | Invoice number of the vendor |
| `Vendor Cr. Memo No.` | Code | 35 | Credit memo number of the vendor |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Document Date` | Date |  | Date on the document itself |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected by Current Company, 1 Created by Current Company) |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## Handled IC Outbox Purch. Line

Purchase document lines in the handled outbox

> Table number 433. SQL name: `[COMPANY NAME$Handled IC Outbox Purch_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Handled IC Outbox Purch_ Line]` in NAV (if that version has it).

**Primary key:** `IC Transaction No., IC Partner Code, Transaction Source, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Order, 1 Invoice, 2 Credit Memo, 3 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Job No.` | Code | 20 | Project number |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `IC Partner Ref. Type` | Enum |  | Reference type of the intercompany partner (0 blank, 1 G/L Account, 2 Item, 5 Charge (Item), 6 Cross Reference, 7 Common Item No., 8 Vendor Item No.) |
| `IC Partner Reference` | Code | 20 | Reference of the intercompany partner |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Transaction No.` | Integer |  | Intercompany transaction number |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected by Current Company, 1 Created by Current Company) |
| `IC Item Reference No.` | Code | 50 | Intercompany item reference number |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Requested Receipt Date` | Date |  | Receipt date asked of the vendor |
| `Promised Receipt Date` | Date |  | Receipt date promised by the vendor |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when IC Partner Ref. Type = blank |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | Matches No.; when IC Partner Ref. Type = G/L Account |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | Matches No.; when IC Partner Ref. Type = Item |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when IC Partner Ref. Type = Charge (Item) |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## IC Comment Line

Comments on intercompany transactions

> Table number 424. SQL name: `[COMPANY NAME$IC Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Comment Line]` in NAV (if that version has it).

**Primary key:** `Table Name, Transaction No., IC Partner Code, Transaction Source, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Name` | Option |  | Name of the table referred to (0 IC Inbox Transaction, 1 IC Outbox Transaction, 2 Handled IC Inbox Transaction, 3 Handled IC Outbox Transaction) |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Comment` | Text | 50 | Free text comment |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected, 1 Created) |
| `Created By IC Partner Code` | Code | 20 | Code of the partner who wrote the comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |

## IC Document Dimension

Dimensions of intercompany documents

> Table number 442. SQL name: `[COMPANY NAME$IC Document Dimension$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Document Dimension]` in NAV (if that version has it).

**Primary key:** `Table ID, Transaction No., IC Partner Code, Transaction Source, Line No., Dimension Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected by Current Company, 1 Created by Current Company) |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Dimension Code` | Code | 20 | Dimension it refers to, such as department |
| `Dimension Value Code` | Code | 20 | Value chosen for the dimension |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |
| `Dimension Code` | [`IC Dimension`](#ic-dimension) | Matches Code |
| `Dimension Value Code` | [`IC Dimension Value`](#ic-dimension-value) | Matches Code; Dimension Code = Dimension Code |

## IC Inbox/Outbox Jnl. Line Dim.

Dimensions of intercompany journal lines

> Table number 423. SQL name: `[COMPANY NAME$IC Inbox_Outbox Jnl_ Line Dim_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Inbox_Outbox Jnl_ Line Dim_]` in NAV (if that version has it).

**Primary key:** `Table ID, Transaction No., IC Partner Code, Transaction Source, Line No., Dimension Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Dimension Code` | Code | 20 | Dimension it refers to, such as department |
| `Dimension Value Code` | Code | 20 | Value chosen for the dimension |
| `Transaction Source` | Option |  | Source of the transaction (0 Rejected, 1 Created) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Matches Code |
| `Dimension Code` | [`IC Dimension`](#ic-dimension) | Matches Code |
| `Dimension Value Code` | [`IC Dimension Value`](#ic-dimension-value) | Matches Code; Dimension Code = Dimension Code |

## IC Incoming Notification

Notifications of transactions from a partner in another environment

> Table number 613. SQL name: `[COMPANY NAME$IC Incoming Notification$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Incoming Notification]` in NAV (if that version has it).

**Primary key:** `Operation ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Operation ID` | Guid |  | ID of the operation (GUID) |
| `Source IC Partner Code` | Code | 20 | Partner code of the source |
| `Target IC Partner Code` | Code | 20 | Code of the target partner |
| `Notified DateTime` | DateTime |  | Time of the notification |
| `Status` | Option |  | Stage the record is in (0 Created, 1 Failed, 2 Processed, 3 Scheduled for deletion failed) |
| `Error Message` | Blob |  | Text of the error that occurred |

## IC Outgoing Notification

Notifications of transactions sent to a partner in another environment

> Table number 612. SQL name: `[COMPANY NAME$IC Outgoing Notification$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC Outgoing Notification]` in NAV (if that version has it).

**Primary key:** `Operation ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Operation ID` | Guid |  | ID of the operation (GUID) |
| `Source IC Partner Code` | Code | 20 | Partner code of the source |
| `Target IC Partner Code` | Code | 20 | Code of the target partner |
| `Notified DateTime` | DateTime |  | Time of the notification |
| `Status` | Option |  | Stage the record is in (0 Created, 1 Failed, 2 Notified, 3 Scheduled for deletion, 4 Scheduled for deletion failed) |
| `Error Message` | Blob |  | Text of the error that occurred |

## IC API Log

Log of intercompany API requests

> Table number 444. SQL name: `[COMPANY NAME$IC API Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$IC API Log]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | BigInteger |  | Running number that identifies the entry |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Direction` | Option |  | Direction (0 Outgoing, 1 Incoming) |
| `Method` | Text | 10 | HTTP method |
| `Request URI` | Blob |  | Request address |
| `Request URI Preview` | Text | 250 | Preview of the request address |
| `Request Body` | Blob |  | Request body |
| `Response Body` | Blob |  | Response body |
| `Status Code` | Integer |  | Code that shows the stage or result |

## Business Unit Information

Contact details of business units

> Table number 1828. SQL name: `[COMPANY NAME$Business Unit Information$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Business Unit Information]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 30 | Name shown for the record |
| `Company Name` | Text | 30 | Name of the company the record belongs to |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Exchange Rate Table` | Option |  | Exchange rate table to use (0 Local, 1 Business Unit) |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Exch. Rate Gains Acc.` | Code | 20 | Account for exchange gains |
| `Exch. Rate Losses Acc.` | Code | 20 | Account for exchange losses |
| `Residual Account` | Code | 20 | Account for residual differences |
| `Comp. Exch. Rate Gains Acc.` | Code | 20 | Account for composite exchange gains |
| `Comp. Exch. Rate Losses Acc.` | Code | 20 | Account for composite exchange losses |
| `Equity Exch. Rate Gains Acc.` | Code | 20 | Account for equity exchange rate gains |
| `Equity Exch. Rate Losses Acc.` | Code | 20 | Account for equity exchange rate losses |
| `Minority Exch. Rate Gains Acc.` | Code | 20 | Account for minority interest exchange gains |
| `Minority Exch. Rate Losses Acc` | Code | 20 | Account for minority interest exchange losses |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Residual Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Comp. Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Comp. Exch. Rate Losses Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Equity Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Equity Exch. Rate Losses Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Minority Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Minority Exch. Rate Losses Acc` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Business Unit Setup

Companies to consolidate

> Table number 1827. SQL name: `[COMPANY NAME$Business Unit Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Business Unit Setup]` in NAV (if that version has it).

**Primary key:** `Company Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Company Name` | Text | 30 | Name of the company the record belongs to |
| `Include` | Boolean |  | Include |
| `Completed` | Boolean |  | Completed |

## Consolidation Setup

Settings for consolidation through the API (single row)

> Table number 1833. SQL name: `[COMPANY NAME$Consolidation Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Consolidation Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `MaxAttempts429` | Integer |  | Maximum attempts after a 429 response |
| `WaitMsRetries` | Integer |  | Wait between attempts (milliseconds) |
| `PageSize` | Integer |  | Number of records to fetch per request |
| `MaxAttempts` | Integer |  | Maximum number of attempts |

## Consolidation Process

Consolidation runs

> Table number 1830. SQL name: `[COMPANY NAME$Consolidation Process$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Consolidation Process]` in NAV (if that version has it).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Integer |  | Running number that identifies the entry |
| `Status` | Option |  | Stage the record is in (0 Not Started, 1 In Progress, 2 Failed, 3 Completed) |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Parent Currency Code` | Code | 10 | Currency code of the parent company |
| `Dimensions to Transfer` | Text | 250 | Dimensions to transfer |
| `Error` | Text | 2048 | Text of the error that occurred |

## Bus. Unit In Cons. Process

Business units in a consolidation run

> Table number 1831. SQL name: `[COMPANY NAME$Bus_ Unit In Cons_ Process$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bus_ Unit In Cons_ Process]` in NAV (if that version has it).

**Primary key:** `Consolidation Process Id, Business Unit Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Consolidation Process Id` | Integer |  | Number of the consolidation run |
| `Business Unit Code` | Code | 20 | Business unit (company) in the consolidation |
| `Default Data Import Method` | Option |  | Default method for getting data (0 Database, 1 API); FlowField, not in SQL, calculated from Business Unit |
| `Status` | Option |  | Stage the record is in (0 Not started, 1 Importing data, 2 Consolidating, 3 Finished, 4 Error) |
| `Average Exchange Rate` | Decimal |  | Average rate |
| `Closing Exchange Rate` | Decimal |  | Closing rate |
| `Last Closing Exchange Rate` | Decimal |  | Previous closing rate |
| `Currency Exchange Rate Table` | Option |  | Exchange rate table to use (0 Local, 1 Business Unit) |
| `Starting Date` | Date |  | First day it is valid or takes place; FlowField, not in SQL, calculated from Consolidation Process |
| `Ending Date` | Date |  | Last day it is valid or takes place; FlowField, not in SQL, calculated from Consolidation Process |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Consolidation Process Id` | [`Consolidation Process`](#consolidation-process) | Matches Id |
| `Business Unit Code` | [`Business Unit`](#business-unit) | Matches Code |

## Consolidation Log Entry

Log of API requests made during consolidation

> Table number 1834. SQL name: `[COMPANY NAME$Consolidation Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Consolidation Log Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | BigInteger |  | Running number that identifies the entry |
| `Request URI` | Blob |  | Request address |
| `Response` | Blob |  | Response returned by the API |
| `Status Code` | Integer |  | Code that shows the stage or result |
| `Request URI Preview` | Text | 50 | Preview of the request address |
