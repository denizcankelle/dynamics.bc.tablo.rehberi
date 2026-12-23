# Most Used Tables and Codes

[← Home](../README.md) · [Türkçe](../../bc/tablolar.md)

## Where to start

| What you are looking for | Table |
|---|---|
| Chart of accounts, general ledger entries | [`G/L Account`](../modules/01-finans.md#gl-account), [`G/L Entry`](../modules/01-finans.md#gl-entry) |
| Customer card and entries | [`Customer`](../modules/02-musteri.md#customer), [`Cust. Ledger Entry`](../modules/02-musteri.md#cust-ledger-entry), [`Detailed Cust. Ledg. Entry`](../modules/02-musteri.md#detailed-cust-ledg-entry) |
| Vendor card and entries | [`Vendor`](../modules/03-satici.md#vendor), [`Vendor Ledger Entry`](../modules/03-satici.md#vendor-ledger-entry), [`Detailed Vendor Ledg. Entry`](../modules/03-satici.md#detailed-vendor-ledg-entry) |
| Bank and cash | [`Bank Account`](../modules/04-banka-odeme.md#bank-account), [`Bank Account Ledger Entry`](../modules/04-banka-odeme.md#bank-account-ledger-entry) |
| Open quotes, orders and draft invoices (sales) | [`Sales Header`](../modules/05-satis.md#sales-header), [`Sales Line`](../modules/05-satis.md#sales-line) |
| Posted sales invoice | [`Sales Invoice Header`](../modules/05-satis.md#sales-invoice-header), [`Sales Invoice Line`](../modules/05-satis.md#sales-invoice-line) |
| Sales return (credit memo) | [`Sales Cr.Memo Header`](../modules/05-satis.md#sales-crmemo-header), [`Sales Cr.Memo Line`](../modules/05-satis.md#sales-crmemo-line) |
| Delivery note (shipment) | [`Sales Shipment Header`](../modules/05-satis.md#sales-shipment-header), [`Sales Shipment Line`](../modules/05-satis.md#sales-shipment-line) |
| Open purchase documents | [`Purchase Header`](../modules/06-satinalma.md#purchase-header), [`Purchase Line`](../modules/06-satinalma.md#purchase-line) |
| Posted purchase invoice, goods receipt | [`Purch. Inv. Header`](../modules/06-satinalma.md#purch-inv-header), [`Purch. Inv. Line`](../modules/06-satinalma.md#purch-inv-line), [`Purch. Rcpt. Header`](../modules/06-satinalma.md#purch-rcpt-header), [`Purch. Rcpt. Line`](../modules/06-satinalma.md#purch-rcpt-line) |
| Item card | [`Item`](../modules/08-stok.md#item), [`Item Variant`](../modules/08-stok.md#item-variant), [`Item Unit of Measure`](../modules/08-stok.md#item-unit-of-measure) |
| Barcode | [`Item Reference`](../modules/08-stok.md#item-reference), also [`Item`](../modules/08-stok.md#item) `GTIN` |
| Stock movements and cost | [`Item Ledger Entry`](../modules/08-stok.md#item-ledger-entry), [`Value Entry`](../modules/08-stok.md#value-entry) |
| Warehouse, bin | [`Location`](../modules/08-stok.md#location), [`Bin`](../modules/09-depo.md#bin), [`Warehouse Entry`](../modules/09-depo.md#warehouse-entry) |
| Serial and lot numbers | [`Reservation Entry`](../modules/11-planlama.md#reservation-entry) (open documents), [`Item Ledger Entry`](../modules/08-stok.md#item-ledger-entry) (posted) |
| Prices and discounts | [`Price List Header`](../modules/07-fiyat.md#price-list-header), [`Price List Line`](../modules/07-fiyat.md#price-list-line) |
| Production | [`Production Order`](../modules/10-uretim.md#production-order), [`Prod. Order Line`](../modules/10-uretim.md#prod-order-line), [`Prod. Order Component`](../modules/10-uretim.md#prod-order-component) |
| BOM and routing | [`Production BOM Header`](../modules/10-uretim.md#production-bom-header), [`Production BOM Line`](../modules/10-uretim.md#production-bom-line), [`Routing Header`](../modules/10-uretim.md#routing-header), [`Routing Line`](../modules/10-uretim.md#routing-line) |
| Project | [`Job`](../modules/12-proje-kaynak.md#job), [`Job Task`](../modules/12-proje-kaynak.md#job-task), [`Job Ledger Entry`](../modules/12-proje-kaynak.md#job-ledger-entry) |
| Fixed assets | [`Fixed Asset`](../modules/13-duran-varlik.md#fixed-asset), [`FA Depreciation Book`](../modules/13-duran-varlik.md#fa-depreciation-book), [`FA Ledger Entry`](../modules/13-duran-varlik.md#fa-ledger-entry) |
| VAT | [`VAT Entry`](../modules/17-kdv-vergi.md#vat-entry), [`VAT Posting Setup`](../modules/17-kdv-vergi.md#vat-posting-setup) |
| Dimensions | [`Dimension Set Entry`](../modules/01-finans.md#dimension-set-entry), [`Dimension Value`](../modules/01-finans.md#dimension-value), [`Default Dimension`](../modules/01-finans.md#default-dimension) |
| Exchange rates | [`Currency Exchange Rate`](../modules/01-finans.md#currency-exchange-rate) |
| Which setup decides the G/L account? | [`General Posting Setup`](../modules/01-finans.md#general-posting-setup), [`Customer Posting Group`](../modules/02-musteri.md#customer-posting-group), [`Vendor Posting Group`](../modules/03-satici.md#vendor-posting-group), [`Inventory Posting Setup`](../modules/08-stok.md#inventory-posting-setup), [`VAT Posting Setup`](../modules/17-kdv-vergi.md#vat-posting-setup) |
| Who changed it and when? | [`Change Log Entry`](../modules/21-sistem.md#change-log-entry) |
| Approvals and workflows | [`Approval Entry`](../modules/21-sistem.md#approval-entry), [`Posted Approval Entry`](../modules/21-sistem.md#posted-approval-entry), [`Workflow`](../modules/21-sistem.md#workflow), [`Workflow Step`](../modules/21-sistem.md#workflow-step) |
| Background jobs and their errors | [`Job Queue Entry`](../modules/21-sistem.md#job-queue-entry), [`Job Queue Log Entry`](../modules/21-sistem.md#job-queue-log-entry) |
| Service | [`Service Header`](../modules/15-servis.md#service-header), [`Service Item Line`](../modules/15-servis.md#service-item-line), [`Service Item`](../modules/15-servis.md#service-item), [`Service Contract Header`](../modules/15-servis.md#service-contract-header) |
| Intercompany transactions | [`IC Inbox Transaction`](../modules/19-sirketler-arasi.md#ic-inbox-transaction), [`IC Outbox Transaction`](../modules/19-sirketler-arasi.md#ic-outbox-transaction), [`Handled IC Inbox Trans.`](../modules/19-sirketler-arasi.md#handled-ic-inbox-trans), [`IC Partner`](../modules/19-sirketler-arasi.md#ic-partner) |
| Budgets and financial reports | [`G/L Budget Entry`](../modules/01-finans.md#gl-budget-entry), [`Financial Report`](../modules/01-finans.md#financial-report), [`Acc. Schedule Line`](../modules/01-finans.md#acc-schedule-line), [`Column Layout`](../modules/01-finans.md#column-layout) |
| Cost accounting, cash flow | [`Cost Entry`](../modules/18-maliyet-nakit.md#cost-entry), [`Cost Type`](../modules/18-maliyet-nakit.md#cost-type), [`Cash Flow Forecast Entry`](../modules/18-maliyet-nakit.md#cash-flow-forecast-entry) |
| E-documents | [`E-Document`](../modules/22-e-belge.md#e-document), [`E-Document Service Status`](../modules/22-e-belge.md#e-document-service-status), [`E-Document Purchase Header`](../modules/22-e-belge.md#e-document-purchase-header) |
| Attachments, notes and links | [`Document Attachment`](../modules/21-sistem.md#document-attachment), [`Record Link`](../modules/30-platform.md#record-link) |
| Users and their permissions | [`User`](../modules/30-platform.md#user), [`Access Control`](../modules/30-platform.md#access-control), [`User Setup`](../modules/21-sistem.md#user-setup) |

Official extensions (only if installed):

| What you are looking for | Table |
|---|---|
| Shopify orders and products | [`Shpfy Order Header`](../modules/24-shopify.md#shpfy-order-header), [`Shpfy Order Line`](../modules/24-shopify.md#shpfy-order-line), [`Shpfy Product`](../modules/24-shopify.md#shpfy-product), [`Shpfy Variant`](../modules/24-shopify.md#shpfy-variant) |
| Subscriptions and contracts | [`Subscription Header`](../modules/25-abonelik.md#subscription-header), [`Subscription Line`](../modules/25-abonelik.md#subscription-line), [`Customer Subscription Contract`](../modules/25-abonelik.md#customer-subscription-contract), [`Billing Line`](../modules/25-abonelik.md#billing-line) |
| Quality inspections | [`Qlty. Inspection Header`](../modules/26-kalite.md#qlty-inspection-header), [`Qlty. Inspection Line`](../modules/26-kalite.md#qlty-inspection-line), [`Qlty. Test`](../modules/26-kalite.md#qlty-test) |
| Emissions and carbon | [`Sustainability Ledger Entry`](../modules/27-surdurulebilirlik.md#sustainability-ledger-entry), [`Sustainability Account`](../modules/27-surdurulebilirlik.md#sustainability-account) |
| Employee expenses | [`Expense`](../modules/28-masraf.md#expense), [`Expense Report Header`](../modules/28-masraf.md#expense-report-header), [`Posted Expense Report Header`](../modules/28-masraf.md#posted-expense-report-header) |
| Withholding tax | [`Withholding Tax Entry`](../modules/29-diger-eklentiler.md#withholding-tax-entry), [`Withholding Tax Posting Setup`](../modules/29-diger-eklentiler.md#withholding-tax-posting-setup) |
| Work in process at subcontractors | [`Subcontractor WIP Ledger Entry`](../modules/29-diger-eklentiler.md#subcontractor-wip-ledger-entry), [`Subcontractor Price`](../modules/29-diger-eklentiler.md#subcontractor-price) |

## What happens when a document is posted

Business Central keeps open documents and posted documents in different tables.

1. The order is created in `Sales Header` and `Sales Line`.
2. When it is shipped, `Sales Shipment Header/Line` and `Item Ledger Entry` are created.
3. When it is invoiced, `Sales Invoice Header/Line`, `Cust. Ledger Entry`, `Detailed Cust. Ledg. Entry`, `VAT Entry`, `Value Entry` and `G/L Entry` are created.
4. A fully invoiced order is deleted from `Sales Header`.

Payments and vouchers first wait in `Gen. Journal Line`; posting moves them to the ledger entry tables.

## Table and field names in SQL

The name in the program and the name in SQL are not the same. The SQL name has three parts with `$` between them: company name, table name and app ID.

```
[COMPANY NAME$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972]
```

| Version | Customer table | Fields an extension adds to Customer |
|---|---|---|
| NAV and Business Central 14 (older, C/AL base) | `[COMPANY NAME$Customer]` | In the table itself or `[COMPANY NAME$Customer$<extension ID>]` |
| Business Central 15-22 | `[COMPANY NAME$Customer$437dbf0e-…]` | A separate table for each extension: `[COMPANY NAME$Customer$<extension ID>]` |
| Business Central 23-28 | `[COMPANY NAME$Customer$437dbf0e-…]` | One table for all extensions: `[COMPANY NAME$Customer$437dbf0e-…$ext]` |
| Business Central 29 and later | `[COMPANY NAME$Customer$437dbf0e-…]` | In the same table; there is no `$ext` table |

- In the `$ext` table, and in the main table from version 29, an extension column is named `Field Name$<extension ID>`.
- Join the `$ext` table on the primary key of the main table. The separate extension tables of older versions work the same way.
- Fields that an app adds to its own table (such as the production and service fields of the Base Application) have been in the main table since version 24.
- Tables shared by all companies have no company name.

Platform tables (such as `User` and `Company`) have plain names: `[User]`.

App IDs are the same in every installation:

| App | ID | Tables in this guide |
|---|---|---|
| Base Application | `437dbf0e-84ff-417a-965d-ed2bb9650972` | Most of them |
| Business Foundation | `f3552374-a1f2-4356-848e-196002525837` | `No. Series`, `No. Series Line`, `No. Series Relationship`, `Source Code`, `Source Code Setup`, `Reason Code`, `Return Reason`, `No. Series Tenant` |
| System Application | `63ca2fa4-4f03-4f2b-a480-172fef340d3f` | `Language`, `Email Message`, `Email Outbox`, `Sent Email`, `Email Scenario`, `Email Recipient`, `Retention Period`, `Retention Policy Setup`, `Retention Policy Setup Line`, `Email Message Attachment`, `Email Related Record`, `Email Error`, `Email Retry`, `Email Inbox`, `Email Rate Limit`, `Email View Policy`, `Email Scenario Attachments`, `User Login`, `User Plan`, `Plan`, `Default Permission Set In Plan`, `Custom Permission Set In Plan`, `Security Group`, `Cue Setup`, `Word Template`, `Word Template Field`, `Word Templates Table`, `Word Templates Related Table`, `Translation`, `Recurrence Schedule`, `Retention Policy Log Entry`, `Retention Policy Allowed Table`, `Table Information Cache`, `Upgrade Tags`, `Persistent Blob`, `File Scenario`, `Tenant Web Service OData`, `Tenant Web Service Columns`, `Tenant Web Service Filter` |
| E-Document Core | `e1d97edc-c239-46b4-8d84-6368bdf67c8b` | [Electronic Documents](../modules/22-e-belge.md) |
| E-Document Connector - Continia | `31ef535a-1182-4354-98e8-e0e66a587055` | `Continia Connection Setup`, `Continia Participation`, `Continia Activated Net. Prof.`, `Continia Network Profile` and 1 more table |
| E-Document Connector - Pagero | `d852a468-263e-49e5-bfda-f09e33342b89` | `E-Doc. Ext. Connection Setup` |
| E-Document Connector - SignUp | `b56171bd-9a8e-47ad-a527-99f476d5af83` | `SignUp Connection Setup`, `SignUp Metadata Profile` |
| E-Document Connector - Logiq | `f4a198ad-cd8c-44bb-aff1-814e0e28ab79` | `Logiq Connection Setup`, `Logiq Connection User Setup` |
| E-Document Connector - B2Brouter | `b4305a63-f987-425b-8520-ca9ccf7b22b6` | `B2Brouter Setup` |
| E-Document Connector - FORNAV | `0addc017-80c4-40ad-bac6-5852f4fc4c55` | `ForNAV Peppol Setup`, `ForNAV Incoming E-Document` |
| E-Document Connector - Avalara | `f35c56a6-7c5f-4dbe-89c4-fef5145d00f4` | `Connection Setup`, `Activation Header`, `Activation Mandate` |
| E-Document Connector - Microsoft 365 | `ec6b3b0e-f983-408b-8476-bafb4368ecbc` | `OneDrive Setup`, `Outlook Setup`, `Sharepoint Setup` |
| Shopify Connector | `ec255f57-31d0-4ca2-b751-f2fa7c745abb` | [Shopify Connector](../modules/24-shopify.md) |
| Subscription Billing | `3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c` | [Subscription and Contract Billing](../modules/25-abonelik.md) |
| Quality Management | `bc7b3891-f61b-4883-bbb3-384cdef88bec` | [Quality Management](../modules/26-kalite.md) |
| Sustainability | `b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af` | [Sustainability](../modules/27-surdurulebilirlik.md) |
| Expense Agent | `66efe10c-8033-403b-a86d-77c0887178ba` | [Employee Expenses](../modules/28-masraf.md) |
| Withholding Tax | `c31ee575-3fc7-4388-98ee-d75aa2fc5f87` | `Withholding Tax Entry`, `Withholding Tax Posting Setup`, `Withholding Tax Group`, `Withholding Tax Group Line` and 4 more tables |
| Intrastat Core | `70912191-3c4c-49fc-a1de-bc6ea1ac9da6` | `Intrastat Report Header`, `Intrastat Report Line`, `Intrastat Report Setup`, `Intrastat Report Checklist` |
| Service Declaration | `e2ae191d-8829-44c3-a373-3749a2742d4d` | `Service Declaration Header`, `Service Declaration Line`, `Service Declaration Setup`, `Service Transaction Type` |
| Statistical Accounts | `ea130081-c669-460f-a5f4-5dde14f03131` | `Statistical Account`, `Statistical Ledger Entry`, `Statistical Acc. Journal Batch`, `Statistical Acc. Journal Line` |
| Subcontracting | `1f32a50d-0057-4b95-b5df-cc04d7e89470` | `Subcontractor Price`, `Subcontractor WIP Ledger Entry`, `Subc. Prod. Rtng. Comment`, `Subc. Routing Comment Line` and 1 more table |
| Bank Deposits | `7a129d06-5fd6-4fb6-b82b-0bf539c779d0` | `Bank Deposit Header`, `Posted Bank Deposit Header`, `Posted Bank Deposit Line`, `Bank Acc. Comment Line` |
| Payment Practices | `64977288-facd-4b48-aaaa-bb0e288edfb3` | `Payment Practice Header`, `Payment Practice Line`, `Payment Practice Data`, `Payment Period` |
| Automatic Account Codes | `639580c8-7356-11ed-a1eb-0242ac120002` | `Automatic Account Header`, `Automatic Account Line` |
| Enforced Digital Vouchers | `e2ae191d-8829-44c3-a373-3749a2742d4e` | `Digital Voucher Setup`, `Digital Voucher Entry Setup`, `Voucher Entry Source Code` |
| Review General Ledger Entries | `87990153-0e35-4e5d-ba61-2e93077d1699` | `G/L Entry Review Log`, `G/L Entry Review Setup` |
| Excise Taxes | `a7bd3b4e-5469-4185-88b5-06745dd4c153` | `Excise Tax Type`, `Excise Tax Rate`, `Excise Tax Item/FA Rate`, `Item Excise Tax` and 1 more table |
| VAT Group Management | `c50a4bf0-db51-4ad2-88d5-fe2287da0eb8` | `VAT Group Calculation` |
| Data Archive | `7819d79d-feea-4f09-bbed-5bbaca4bf323` | `Data Archive`, `Data Archive Table`, `Data Archive Media Field` |
| Master Data Management | `a01864f8-9c3f-42f6-8328-8d7be1ce3e20` | `Master Data Management Setup`, `Master Data Mgt. Coupling`, `Master Data Mgt. Subscriber`, `Master Data Full Synch. R. Ln.` |
| Audit File Export | `a41b0c3e-bf1c-4c97-ad1b-b430a3933ada` | `Audit File Export Header`, `Audit File Export Line`, `Audit File`, `Audit File Export Setup` and 6 more tables |
| Transactions and Receipts Storage | `12fe63f9-1931-4404-be38-abfc46a2298d` | `Transaction Storage Setup`, `Transact. Storage Task Entry`, `Transact. Storage Table Entry` |
| Power BI Report embeddings for Dynamics 365 Business Central | `e4e86220-cac0-4ec3-b853-7c2fa610399d` | `PowerBI Reports Setup`, `PowerBI Flat Dim. Set Entry`, `Account Category`, `Working Day` |
| Data Search | `ac14293f-1eb7-4a7b-9936-b280da31970b` | `Data Search Setup (Table)`, `Data Search Setup (Field)` |
| Sales and Inventory Forecast | `c526b3e9-b8ca-4683-81ba-fcd5f6b1472a` | `MS - Sales Forecast`, `MS - Sales Forecast Parameter`, `MS - Sales Forecast Setup` |
| Payment Links to PayPal | `d09fa965-9a2a-424d-b704-69f3b54ed0ce` | `MS - PayPal Standard Account`, `MS - PayPal Standard Template`, `MS - PayPal Transaction` |
| PEPPOL | `e1966889-b5fb-4fda-a84c-ea71b590e1a9` | `PEPPOL 3.0 Setup` |
| Email Logging Using Graph API | `114e4e19-182b-42e2-b5a9-91d8b8ee8ce1` | `Email Logging Setup` |
| Company Hub | `c512d720-63b9-4b26-b062-a0c09b4ed322` | `COHUB Enviroment`, `COHUB Company Endpoint`, `COHUB Group`, `COHUB User Task` |

This list is for version 29. If you cannot find a table in an older version, look for the same name with the Base Application ID; Microsoft has moved some tables to separate apps over time.

### Special characters

The characters `. " \ / ' % ] [` in company, table and field names become `_` in SQL. Spaces, parentheses, `&`, `-` and `$` stay as they are, so write the names in square brackets.

| In the program | In SQL |
|---|---|
| `Cust. Ledger Entry` | `Cust_ Ledger Entry` |
| `G/L Entry` | `G_L Entry` |
| `No.` | `No_` |
| `VAT %` | `VAT _` |
| `Amount (LCY)` | `Amount (LCY)` |
| `CRONUS International Ltd.` | `CRONUS International Ltd_` |

The list is a database setting: `SELECT invalididentifierchars FROM [$ndo$dbproperty]`. NAV 2009 and earlier did not replace `%`.

### Fields that do not exist in SQL

- **FlowField:** You see it on the screen but it is calculated and has no column in SQL. Customer balance, stock on hand and invoice totals are examples. The guide marks these fields "FlowField, not in SQL" and names the table they are calculated from.
- **FlowFilter:** It only filters the calculation (such as `Date Filter`) and stores no value. It does not exist in SQL.

### System columns in every table

| Column | Meaning |
|---|---|
| `timestamp` | SQL row version, not a date |
| `$systemId` | GUID of the record; this is the `id` in the API |
| `$systemCreatedAt`, `$systemCreatedBy` | Time the record was created (UTC) and GUID of the user |
| `$systemModifiedAt`, `$systemModifiedBy` | Time of the last change (UTC) and GUID of the user |

The created and modified columns came with version 17 and may be blank in older records.

### Data types

| In the program | In SQL | Note |
|---|---|---|
| Code, Text | nvarchar | Code is always upper case. An empty value is `''`, not NULL |
| Integer, BigInteger | int, bigint | |
| Decimal | decimal(38,20) | |
| Boolean | tinyint | 0 no, 1 yes |
| Option, Enum | int | Meanings are below and in the field descriptions |
| Date | datetime | A blank date is `1753-01-01`; a closing date is 23:59:59 on the same day |
| Time | datetime | Only the time part matters |
| DateTime | datetime | Stored in UTC; convert it to your time zone (Turkey is UTC+3) |
| Guid | uniqueidentifier | |
| Blob | image | May be compressed, so you may not be able to read it directly in SQL |
| Media, MediaSet | uniqueidentifier | The content is in system tables |

## Dimensions (Dimension Set)

All dimensions of a record are combined under one number: `Dimension Set ID`. Records with the same combination of dimensions share the same number.

- Get the dimension values from [`Dimension Set Entry`](../modules/01-finans.md#dimension-set-entry) with `Dimension Set ID` and `Dimension Code`.
- `0` means no dimensions and has no row in the table; use `LEFT JOIN`.
- The two global dimensions are also stored on the record, in `Global Dimension 1 Code` and `Global Dimension 2 Code`.
- Shortcut dimensions 3 to 8 are FlowFields in the ledger entry tables and do not exist in SQL.
- [`General Ledger Setup`](../modules/01-finans.md#general-ledger-setup) shows which dimension has which position.

```sql
SELECT g.[Entry No_], s.[Dimension Code], s.[Dimension Value Code]
FROM dbo.[CRONUS$G_L Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] g
LEFT JOIN dbo.[CRONUS$Dimension Set Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] s
  ON s.[Dimension Set ID] = g.[Dimension Set ID];
```

## Reading data in the cloud (SaaS) version

You cannot connect to the Business Central Online database with SQL. The way Microsoft supports for reading data is the API.

```
https://api.businesscentral.dynamics.com/v2.0/<environment>/api/v2.0/companies(<company id>)/customers?$select=number,displayName&$top=20
```

| Data | API endpoint | Underlying table |
|---|---|---|
| Customers | `customers` | `Customer` |
| Vendors | `vendors` | `Vendor` |
| Items | `items` | `Item` |
| Chart of accounts | `accounts` | `G/L Account` |
| G/L entries | `generalLedgerEntries` | `G/L Entry` |
| Item ledger entries | `itemLedgerEntries` | `Item Ledger Entry` |
| Bank accounts | `bankAccounts` | `Bank Account` |
| Project | `projects` | `Job` |
| Sales shipments | `salesShipments` | `Sales Shipment Header` |
| Purchase receipts | `purchaseReceipts` | `Purch. Rcpt. Header` |
| Sales orders and invoices | `salesOrders`, `salesInvoices` | `Sales Header`, `Sales Invoice Header` |
| Purchase orders and invoices | `purchaseOrders`, `purchaseInvoices` | `Purchase Header`, `Purch. Inv. Header` |

- For fields and tables missing from the standard API, write a custom API page or API query in AL.
- Pages and queries can also be published as OData v4 on the "Web Services" page.
- The API and OData can return FlowFields already calculated, so you do not have to add them up yourself.
- To get only changed records, filter on `lastModifiedDateTime`.
- For a full copy, export a BACPAC file from the admin center and import it into your own SQL Server. The queries in this guide run on that copy.
- The API returns option fields as names, not numbers; the lists below have both.

## Code lists

Option and Enum fields are stored as numbers in SQL. Extensions can add new values to Enums; if you see a number that is not in the list, check the extension.

### Sales and purchase document type

[`Sales Header`](../modules/05-satis.md#sales-header) `Document Type`, [`Sales Line`](../modules/05-satis.md#sales-line) `Document Type`, [`Purchase Header`](../modules/06-satinalma.md#purchase-header) `Document Type`, [`Purchase Line`](../modules/06-satinalma.md#purchase-line) `Document Type`

| Code | Meaning |
|---|---|
| `0` | Quote |
| `1` | Order |
| `2` | Invoice |
| `3` | Credit Memo |
| `4` | Blanket Order |
| `5` | Return Order |

### Status of an open document

[`Sales Header`](../modules/05-satis.md#sales-header) `Status`, [`Purchase Header`](../modules/06-satinalma.md#purchase-header) `Status`

| Code | Meaning |
|---|---|
| `0` | Open |
| `1` | Released |
| `2` | Pending Approval |
| `3` | Pending Prepayment |

### Document line type

[`Sales Line`](../modules/05-satis.md#sales-line) `Type`, [`Sales Invoice Line`](../modules/05-satis.md#sales-invoice-line) `Type`, [`Purchase Line`](../modules/06-satinalma.md#purchase-line) `Type`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | G/L Account |
| `2` | Item |
| `3` | Resource |
| `4` | Fixed Asset |
| `5` | Charge (Item) |
| `10` | Allocation Account |
| `8000` | Subscription |

### Document type of a ledger entry

[`Cust. Ledger Entry`](../modules/02-musteri.md#cust-ledger-entry) `Document Type`, [`Vendor Ledger Entry`](../modules/03-satici.md#vendor-ledger-entry) `Document Type`, [`G/L Entry`](../modules/01-finans.md#gl-entry) `Document Type`, [`Gen. Journal Line`](../modules/01-finans.md#gen-journal-line) `Document Type`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | Payment |
| `2` | Invoice |
| `3` | Credit Memo |
| `4` | Finance Charge Memo |
| `5` | Reminder |
| `6` | Refund |

### Customer and vendor detail type (Entry Type)

[`Detailed Cust. Ledg. Entry`](../modules/02-musteri.md#detailed-cust-ledg-entry) `Entry Type`, [`Detailed Vendor Ledg. Entry`](../modules/03-satici.md#detailed-vendor-ledg-entry) `Entry Type`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | Initial Entry |
| `2` | Application |
| `3` | Unrealized Loss |
| `4` | Unrealized Gain |
| `5` | Realized Loss |
| `6` | Realized Gain |
| `7` | Payment Discount |
| `8` | Payment Discount (VAT Excl.) |
| `9` | Payment Discount (VAT Adjustment) |
| `10` | Appln. Rounding |
| `11` | Correction of Remaining Amount |
| `12` | Payment Tolerance |
| `13` | Payment Discount Tolerance |
| `14` | Payment Tolerance (VAT Excl.) |
| `15` | Payment Tolerance (VAT Adjustment) |
| `16` | Payment Discount Tolerance (VAT Excl.) |
| `17` | Payment Discount Tolerance (VAT Adjustment) |

### Item ledger entry type

[`Item Ledger Entry`](../modules/08-stok.md#item-ledger-entry) `Entry Type`, [`Value Entry`](../modules/08-stok.md#value-entry) `Item Ledger Entry Type`. `7` is not used

| Code | Meaning |
|---|---|
| `0` | Purchase |
| `1` | Sale |
| `2` | Positive Adjmt. |
| `3` | Negative Adjmt. |
| `4` | Transfer |
| `5` | Consumption |
| `6` | Output |
| `7` | (blank) |
| `8` | Assembly Consumption |
| `9` | Assembly Output |

### Document type of an item ledger entry

[`Item Ledger Entry`](../modules/08-stok.md#item-ledger-entry) `Document Type`, [`Value Entry`](../modules/08-stok.md#value-entry) `Document Type`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | Sales Shipment |
| `2` | Sales Invoice |
| `3` | Sales Return Receipt |
| `4` | Sales Credit Memo |
| `5` | Purchase Receipt |
| `6` | Purchase Invoice |
| `7` | Purchase Return Shipment |
| `8` | Purchase Credit Memo |
| `9` | Transfer Shipment |
| `10` | Transfer Receipt |
| `11` | Service Shipment |
| `12` | Service Invoice |
| `13` | Service Credit Memo |
| `14` | Posted Assembly |
| `19` | Inventory Receipt |
| `20` | Inventory Shipment |
| `21` | Direct Transfer |

### Value entry type

[`Value Entry`](../modules/08-stok.md#value-entry) `Entry Type`

| Code | Meaning |
|---|---|
| `0` | Direct Cost |
| `1` | Revaluation |
| `2` | Rounding |
| `3` | Indirect Cost |
| `4` | Variance |
| `5` | Total |
| `10` | Direct Cost - Non Inventory |

### Item type

[`Item`](../modules/08-stok.md#item) `Type`

| Code | Meaning |
|---|---|
| `0` | Inventory |
| `1` | Service |
| `2` | Non-Inventory |

### Costing method

[`Item`](../modules/08-stok.md#item) `Costing Method`

| Code | Meaning |
|---|---|
| `0` | FIFO |
| `1` | LIFO |
| `2` | Specific |
| `3` | Average |
| `4` | Standard |

### Replenishment system

[`Item`](../modules/08-stok.md#item) `Replenishment System`

| Code | Meaning |
|---|---|
| `0` | Purchase |
| `1` | Prod. Order |
| `2` | Transfer |
| `3` | Assembly |
| `4` | (blank) |

### Reordering policy

[`Item`](../modules/08-stok.md#item) `Reordering Policy`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | Fixed Reorder Qty. |
| `2` | Maximum Qty. |
| `3` | Order |
| `4` | Lot-for-Lot |

### Item reference type

[`Item Reference`](../modules/08-stok.md#item-reference) `Reference Type`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | Customer |
| `2` | Vendor |
| `3` | Bar Code |

### G/L account type

[`G/L Account`](../modules/01-finans.md#gl-account) `Account Type`

| Code | Meaning |
|---|---|
| `0` | Posting |
| `1` | Heading |
| `2` | Total |
| `3` | Begin-Total |
| `4` | End-Total |

### Income statement or balance sheet

[`G/L Account`](../modules/01-finans.md#gl-account) `Income/Balance`

| Code | Meaning |
|---|---|
| `0` | Income Statement |
| `1` | Balance Sheet |

### Account type (journal and balancing account)

[`Gen. Journal Line`](../modules/01-finans.md#gen-journal-line) `Account Type`, [`G/L Entry`](../modules/01-finans.md#gl-entry) `Bal. Account Type`

| Code | Meaning |
|---|---|
| `0` | G/L Account |
| `1` | Customer |
| `2` | Vendor |
| `3` | Bank Account |
| `4` | Fixed Asset |
| `5` | IC Partner |
| `6` | Employee |
| `10` | Allocation Account |

### General posting type

[`G/L Entry`](../modules/01-finans.md#gl-entry) `Gen. Posting Type`, [`VAT Entry`](../modules/17-kdv-vergi.md#vat-entry) `Type`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | Purchase |
| `2` | Sale |
| `3` | Settlement |

### VAT calculation type

[`VAT Posting Setup`](../modules/17-kdv-vergi.md#vat-posting-setup) `VAT Calculation Type`, [`VAT Entry`](../modules/17-kdv-vergi.md#vat-entry) `VAT Calculation Type`

| Code | Meaning |
|---|---|
| `0` | Normal VAT |
| `1` | Reverse Charge VAT |
| `2` | Full VAT |
| `3` | Sales Tax |
| `4` | No Taxable VAT |

### Customer blocking

[`Customer`](../modules/02-musteri.md#customer) `Blocked`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | Ship |
| `2` | Invoice |
| `3` | All |

### Vendor blocking

[`Vendor`](../modules/03-satici.md#vendor) `Blocked`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | Payment |
| `2` | All |

### Price source

[`Price List Line`](../modules/07-fiyat.md#price-list-line) `Source Type`

| Code | Meaning |
|---|---|
| `0` | (All) |
| `10` | All Customers |
| `11` | Customer |
| `12` | Customer Price Group |
| `13` | Customer Disc. Group |
| `20` | All Vendors |
| `21` | Vendor |
| `30` | All Projects |
| `31` | Project |
| `32` | Project Task |
| `50` | Campaign |
| `51` | Contact |

### Priced product

[`Price List Line`](../modules/07-fiyat.md#price-list-line) `Asset Type`

| Code | Meaning |
|---|---|
| `0` | (All) |
| `10` | Item |
| `20` | Item Discount Group |
| `30` | Resource |
| `40` | Resource Group |
| `50` | Service Cost |
| `60` | G/L Account |

### Price list status

[`Price List Header`](../modules/07-fiyat.md#price-list-header) `Status`, [`Price List Line`](../modules/07-fiyat.md#price-list-line) `Status`

| Code | Meaning |
|---|---|
| `0` | Draft |
| `1` | Active |
| `2` | Inactive |

### Production order status

[`Production Order`](../modules/10-uretim.md#production-order) `Status`, [`Prod. Order Line`](../modules/10-uretim.md#prod-order-line) `Status`

| Code | Meaning |
|---|---|
| `0` | Simulated |
| `1` | Planned |
| `2` | Firm Planned |
| `3` | Released |
| `4` | Finished |

### Reservation status

[`Reservation Entry`](../modules/11-planlama.md#reservation-entry) `Reservation Status`

| Code | Meaning |
|---|---|
| `0` | Reservation |
| `1` | Tracking |
| `2` | Surplus |
| `3` | Prospect |

### Warehouse entry type

[`Warehouse Entry`](../modules/09-depo.md#warehouse-entry) `Entry Type`

| Code | Meaning |
|---|---|
| `0` | Negative Adjmt. |
| `1` | Positive Adjmt. |
| `2` | Movement |

### Fixed asset posting type

[`FA Ledger Entry`](../modules/13-duran-varlik.md#fa-ledger-entry) `FA Posting Type`

| Code | Meaning |
|---|---|
| `0` | Acquisition Cost |
| `1` | Depreciation |
| `2` | Write-Down |
| `3` | Appreciation |
| `4` | Custom 1 |
| `5` | Custom 2 |
| `6` | Proceeds on Disposal |
| `7` | Salvage Value |
| `8` | Gain/Loss |
| `9` | Book Value on Disposal |
| `11` | Bonus Depreciation |
| `14` | Derogatory |

### Project status

[`Job`](../modules/12-proje-kaynak.md#job) `Status`

| Code | Meaning |
|---|---|
| `0` | Planning |
| `1` | Quote |
| `2` | Open |
| `3` | Completed |

### Project line type

[`Job Ledger Entry`](../modules/12-proje-kaynak.md#job-ledger-entry) `Line Type`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | Budget |
| `2` | Billable |
| `3` | Both Budget and Billable |

### Table a contact is linked to

[`Contact Business Relation`](../modules/16-crm.md#contact-business-relation) `Link to Table`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | Customer |
| `2` | Vendor |
| `3` | Bank Account |
| `4` | Employee |

### Dimension value posting rule

[`Default Dimension`](../modules/01-finans.md#default-dimension) `Value Posting`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | Code Mandatory |
| `2` | Same Code |
| `3` | No Code |

### Approval status

[`Approval Entry`](../modules/21-sistem.md#approval-entry) `Status`

| Code | Meaning |
|---|---|
| `0` | Created |
| `1` | Open |
| `2` | Canceled |
| `3` | Rejected |
| `4` | Approved |
| `5` | (blank) |

### Service order status

[`Service Header`](../modules/15-servis.md#service-header) `Status`

| Code | Meaning |
|---|---|
| `0` | Pending |
| `1` | In Process |
| `2` | Finished |
| `3` | On Hold |

### Subscription partner

[`Subscription Line`](../modules/25-abonelik.md#subscription-line) `Partner`, [`Billing Line`](../modules/25-abonelik.md#billing-line) `Partner`

| Code | Meaning |
|---|---|
| `0` | Customer |
| `1` | Vendor |

### Quality result category

[`Qlty. Inspection Result`](../modules/26-kalite.md#qlty-inspection-result) `Result Category`

| Code | Meaning |
|---|---|
| `0` | Uncategorized |
| `1` | Acceptable |
| `2` | Not acceptable |

### Shopify order payment status

[`Shpfy Order Header`](../modules/24-shopify.md#shpfy-order-header) `Financial Status`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | Pending |
| `2` | Authorized |
| `3` | Partially Paid |
| `4` | Paid |
| `5` | Partially Refunded |
| `6` | Refunded |
| `7` | Voided |
| `8` | Expired |
| `99` | Unknown |

### Shopify order fulfillment status

[`Shpfy Order Header`](../modules/24-shopify.md#shpfy-order-header) `Fulfillment Status`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `2` | Fulfilled |
| `3` | In Progress |
| `4` | Open |
| `5` | Pending Fulfillment |
| `6` | Restocked |
| `7` | Unfulfilled |
| `8` | Partially Fulfilled |
| `9` | On Hold |
| `10` | Scheduled |
| `11` | Request Declined |

### Emission scope

[`Sustain. Account Category`](../modules/27-surdurulebilirlik.md#sustain-account-category) `Emission Scope`

| Code | Meaning |
|---|---|
| `0` | (blank) |
| `1` | Scope 1 |
| `2` | Scope 2 |
| `3` | Scope 3 |
| `4` | Water/Waste |
| `5` | Out of Scope |

### Source document fields

`Reservation Entry` and the warehouse tables show the source document by its table number (`Source Type`):

| ID | Table |
|---|---|
| `37` | [`Sales Line`](../modules/05-satis.md#sales-line) |
| `39` | [`Purchase Line`](../modules/06-satinalma.md#purchase-line) |
| `83` | [`Item Journal Line`](../modules/08-stok.md#item-journal-line) |
| `5741` | [`Transfer Line`](../modules/08-stok.md#transfer-line) |
| `5406` | [`Prod. Order Line`](../modules/10-uretim.md#prod-order-line) |
| `5407` | [`Prod. Order Component`](../modules/10-uretim.md#prod-order-component) |
| `900` | [`Assembly Header`](../modules/10-uretim.md#assembly-header) |
| `901` | [`Assembly Line`](../modules/10-uretim.md#assembly-line) |
| `1003` | [`Job Planning Line`](../modules/12-proje-kaynak.md#job-planning-line) |
| `5902` | [`Service Line`](../modules/15-servis.md#service-line) |
| `246` | [`Requisition Line`](../modules/11-planlama.md#requisition-line) |
