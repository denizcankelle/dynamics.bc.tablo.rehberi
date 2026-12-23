# Subscription and Contract Billing

[← Home](../README.md) · [Türkçe](../../moduller/25-abonelik.md) · 40 tables

| Table | Description |
|---|---|
| [`Field Translation`](#field-translation) | Translations of contract fields |
| [`Subscription Contract Setup`](#subscription-contract-setup) | Subscription setup (single row) |
| [`Subscription Contract Type`](#subscription-contract-type) | Subscription contract types |
| [`Billing Line`](#billing-line) | Periods to be billed (billing proposal lines) |
| [`Billing Line Archive`](#billing-line-archive) | Periods that have been billed |
| [`Billing Template`](#billing-template) | Templates for billing proposals |
| [`Contract Billing Err. Log`](#contract-billing-err-log) | Errors in automatic billing |
| [`Price Update Template`](#price-update-template) | Price update templates |
| [`Sub. Contr. Price Update Line`](#sub-contr-price-update-line) | Proposal lines for updating prices in bulk |
| [`Planned Subscription Line`](#planned-subscription-line) | Changes to subscription lines planned for a later date |
| [`Sub. Contract Renewal Line`](#sub-contract-renewal-line) | Contract lines to renew |
| [`Sub. Contr. Analysis Entry`](#sub-contr-analysis-entry) | Contract analysis entries (MRR and cost) |
| [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Customer subscription contract lines |
| [`Customer Subscription Contract`](#customer-subscription-contract) | Customer subscription contracts |
| [`Cust. Sub. Contract Deferral`](#cust-sub-contract-deferral) | Deferred revenue of customer contracts |
| [`Vend. Sub. Contract Deferral`](#vend-sub-contract-deferral) | Deferred expenses of vendor contracts |
| [`Imported Cust. Sub. Contract`](#imported-cust-sub-contract) | Imported customer contracts |
| [`Imported Subscription Header`](#imported-subscription-header) | Imported subscriptions |
| [`Imported Subscription Line`](#imported-subscription-line) | Imported subscription lines |
| [`Sales Sub. Line Archive`](#sales-sub-line-archive) | Subscription lines of archived sales documents |
| [`Sales Subscription Line`](#sales-subscription-line) | Subscription lines linked to a sales line |
| [`Item Subscription Package`](#item-subscription-package) | Subscription packages linked to an item |
| [`Item Templ. Sub. Package`](#item-templ-sub-package) | Subscription packages linked to an item template |
| [`Sub. Package Line Template`](#sub-package-line-template) | Line templates for subscription packages |
| [`Subscription Line`](#subscription-line) | Subscription lines (price, period, contract) |
| [`Subscription Line Archive`](#subscription-line-archive) | Previous versions of subscription lines |
| [`Subscription Package`](#subscription-package) | Subscription packages |
| [`Subscription Package Line`](#subscription-package-line) | Lines of a subscription package |
| [`Subscription Header`](#subscription-header) | Subscriptions (products or services supplied to a customer) |
| [`Generic Import Settings`](#generic-import-settings) | Settings for importing usage data |
| [`Usage Data Billing`](#usage-data-billing) | Usage data to be billed |
| [`Usage Data Blob`](#usage-data-blob) | Imported usage files |
| [`Usage Data Generic Import`](#usage-data-generic-import) | Usage lines read from a file |
| [`Usage Data Import`](#usage-data-import) | Imports of usage data |
| [`Usage Data Supp. Customer`](#usage-data-supp-customer) | Customers at the supplier and what they are matched to |
| [`Usage Data Supp. Subscription`](#usage-data-supp-subscription) | Subscriptions at the supplier and what they are matched to |
| [`Usage Data Supplier`](#usage-data-supplier) | Suppliers of usage data |
| [`Usage Data Supplier Reference`](#usage-data-supplier-reference) | Supplier references for customers, subscriptions and products |
| [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Vendor subscription contract lines |
| [`Vendor Subscription Contract`](#vendor-subscription-contract) | Vendor subscription contracts |

## Field Translation

Translations of contract fields

> Table number 8000. SQL name: `[COMPANY NAME$Field Translation$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Table ID, Field No., Language Code, Source SystemId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `Field No.` | Integer |  | Number of the field in its table |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Source SystemId` | Guid |  | SystemId of the source record |
| `Translation` | Text | 250 | Translation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Subscription Contract Setup

Subscription setup (single row)

> Table number 8051. SQL name: `[COMPANY NAME$Subscription Contract Setup$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Cust. Sub. Contract Nos.` | Code | 20 | Number series for customer subscription contracts |
| `Vend. Sub. Contract Nos.` | Code | 20 | Number series for vendor subscription contracts |
| `Subscription Header No.` | Code | 20 | Number series for subscriptions |
| `Aut. Insert C. Contr. DimValue` | Boolean |  | Create a dimension value for each customer contract |
| `Sub. Line Start Date Inv. Pick` | Enum |  | Start date of the subscription line for inventory picks (0 Shipment Date, 1 Posting Date) |
| `Overdue Date Formula` | DateFormula |  | Date formula for overdue lines |
| `Contract Invoice Description` | Enum |  | Line description on the contract invoice (0 blank, 1 Subscription, 2 Subscription Line, 3 Customer Reference, 4 Serial No., 5 Billing Period, 6 Primary attribute) |
| `Contract Invoice Add. Line 1` | Enum |  | Additional line 1 on the contract invoice (0 blank, 1 Subscription, 2 Subscription Line, 3 Customer Reference, 4 Serial No., 5 Billing Period, 6 Primary attribute) |
| `Contract Invoice Add. Line 2` | Enum |  | Additional line 2 on the contract invoice (0 blank, 1 Subscription, 2 Subscription Line, 3 Customer Reference, 4 Serial No., 5 Billing Period, 6 Primary attribute) |
| `Contract Invoice Add. Line 3` | Enum |  | Additional line 3 on the contract invoice (0 blank, 1 Subscription, 2 Subscription Line, 3 Customer Reference, 4 Serial No., 5 Billing Period, 6 Primary attribute) |
| `Contract Invoice Add. Line 4` | Enum |  | Additional line 4 on the contract invoice (0 blank, 1 Subscription, 2 Subscription Line, 3 Customer Reference, 4 Serial No., 5 Billing Period, 6 Primary attribute) |
| `Contract Invoice Add. Line 5` | Enum |  | Additional line 5 on the contract invoice (0 blank, 1 Subscription, 2 Subscription Line, 3 Customer Reference, 4 Serial No., 5 Billing Period, 6 Primary attribute) |
| `Origin Name collective Invoice` | Enum |  | Source of the name used on collective invoices (0 None, 1 Sell-to Customer, 2 Ship-to Address, 3 Both) |
| `Dimension Code Cust. Contr.` | Code | 20 | Code of the customer contract dimension |
| `Invoice Desc. (Surcharge)` | Enum |  | Invoice description of the additional fee line (0 Product Name (default), 1 Subscription Line) |
| `Default Period Calculation` | Enum |  | Default period calculation method (0 Align to Start of Month, 1 Align to End of Month) |
| `Default Billing Base Period` | DateFormula |  | Default billing base period |
| `Default Billing Rhythm` | DateFormula |  | Default billing rhythm |
| `Def. Rel. Jnl. Template Name` | Code | 10 | Template of the deferral release journal |
| `Def. Rel. Jnl. Batch Name` | Code | 10 | Batch of the deferral release journal |
| `Create Contract Deferrals` | Enum |  | Create contract deferrals (0 Contract-dependent, 1 Yes, 2 No) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Cust. Sub. Contract Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Vend. Sub. Contract Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Subscription Header No.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Code Cust. Contr.` | [`Dimension`](01-finans.md#dimension) | Matches Code |
| `Def. Rel. Jnl. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Def. Rel. Jnl. Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Matches Name; Journal Template Name = Def. Rel. Jnl. Template Name; when Def. Rel. Jnl. Template Name ≠ '' |

## Subscription Contract Type

Subscription contract types

> Table number 8053. SQL name: `[COMPANY NAME$Subscription Contract Type$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 50 | Text that describes the record |
| `HarmonizedBillingCustContracts` | Boolean |  | Common billing period in customer contracts |
| `Def. Without Contr. Deferrals` | Boolean |  | Do not create deferrals by default; to be removed |
| `Create Contract Deferrals` | Boolean |  | Create contract deferrals |
| `Allow Diff. Curr. in Vend. UD` | Boolean |  | Allow a different currency in vendor usage data |
| `Allow Diff. Curr. in Cust. UD` | Boolean |  | Allow a different currency in customer usage data |

## Billing Line

Periods to be billed (billing proposal lines)

> Table number 8061. SQL name: `[COMPANY NAME$Billing Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Partner No.` | Code | 20 | Number of the customer or vendor |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract |
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Subscription Line Entry No.` | Integer |  | Entry number of the subscription line |
| `Subscription Description` | Text | 100 | Description of the subscription; FlowField, not in SQL, calculated from Subscription Header |
| `Subscription Line Description` | Text | 100 | Description of the subscription line |
| `Subscription Line Start Date` | Date |  | Start date of the subscription line |
| `Subscription Line End Date` | Date |  | End date of the subscription line |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Discount` | Boolean |  | Discount line |
| `Service Object Quantity` | Decimal |  | Quantity of the subscription |
| `Billing from` | Date |  | Start of the billed period |
| `Billing to` | Date |  | End of the billed period |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Billing Rhythm` | DateFormula |  | Billing rhythm (how often it is billed) |
| `Update Required` | Boolean |  | Update is required |
| `Document Type` | Enum |  | Type of document the record belongs to (0 None, 1 Invoice, 2 Credit Memo) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Unit Price` | Decimal |  | Unit sales price |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Correction Document Type` | Enum |  | Type of the document being corrected (0 None, 1 Invoice, 2 Credit Memo) |
| `Correction Document No.` | Code | 20 | Number of the document being corrected |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Billing Reference Date Changed` | Boolean |  | Billing reference date was changed |
| `Billing Error Log Entry No.` | Integer |  | Number of the billing error log entry |
| `Billing Template Code` | Code | 20 | Billing template code |
| `Currency Code` | Code | 20 | Currency code (blank: local currency) |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Indent` | Integer |  | Indentation |
| `Detail Overview` | Enum |  | Level of detail shown (0 None, 1 Without prices, 2 Complete) |
| `Rebilling` | Boolean |  | Rebilling |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Partner No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Partner = Customer |
| `Partner No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Partner = Vendor |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | Matches No.; when Partner = Customer |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | Matches No.; when Partner = Vendor |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Customer |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Vendor |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Subscription Line Entry No.` | [`Subscription Line`](#subscription-line) | Matches Entry No. |
| `Document No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Document Type = Invoice; when Partner = Customer |
| `Document No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No.; when Document Type = Credit Memo; when Partner = Vendor |
| `Correction Document No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | Matches No.; when Correction Document Type = Invoice; when Partner = Customer |
| `Correction Document No.` | [`Sales Cr.Memo Header`](05-satis.md#sales-crmemo-header) | Matches No.; when Correction Document Type = Credit Memo; when Partner = Customer |
| `Correction Document No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | Matches No.; when Correction Document Type = Invoice; when Partner = Vendor |
| `Correction Document No.` | [`Purch. Cr. Memo Hdr.`](06-satinalma.md#purch-cr-memo-hdr) | Matches No.; when Correction Document Type = Credit Memo; when Partner = Vendor |
| `Document Line No.` | [`Sales Line`](05-satis.md#sales-line) | Matches Line No.; Document No. = Document No.; when Partner = Customer; when Document Type = Invoice |
| `Document Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Matches Line No.; Document No. = Document No.; when Partner = Vendor; when Document Type = Invoice |
| `Billing Template Code` | [`Billing Template`](#billing-template) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Billing Line Archive

Periods that have been billed

> Table number 8064. SQL name: `[COMPANY NAME$Billing Line Archive$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Partner No.` | Code | 20 | Number of the customer or vendor |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract |
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Subscription Line Entry No.` | Integer |  | Entry number of the subscription line |
| `Subscription Description` | Text | 100 | Description of the subscription; FlowField, not in SQL, calculated from Subscription Header |
| `Subscription Line Description` | Text | 100 | Description of the subscription line |
| `Subscription Line Start Date` | Date |  | Start date of the subscription line |
| `Subscription Line End Date` | Date |  | End date of the subscription line |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Discount` | Boolean |  | Discount line |
| `Service Object Quantity` | Decimal |  | Quantity of the subscription |
| `Billing from` | Date |  | Start of the billed period |
| `Billing to` | Date |  | End of the billed period |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Billing Rhythm` | DateFormula |  | Billing rhythm (how often it is billed) |
| `Document Type` | Enum |  | Type of document the record belongs to (0 None, 1 Invoice, 2 Credit Memo) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Unit Price` | Decimal |  | Unit sales price |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Correction Document Type` | Enum |  | Type of the document being corrected (0 None, 1 Invoice, 2 Credit Memo) |
| `Correction Document No.` | Code | 20 | Number of the document being corrected |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Billing Reference Date Changed` | Boolean |  | Billing reference date was changed |
| `Billing Template Code` | Code | 20 | Billing template code |
| `Currency Code` | Code | 20 | Currency code (blank: local currency) |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Partner No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Partner = Customer |
| `Partner No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Partner = Vendor |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | Matches No.; when Partner = Customer |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Customer |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Vendor |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Document No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | Matches No.; when Document Type = Invoice; when Partner = Customer |
| `Document No.` | [`Sales Cr.Memo Header`](05-satis.md#sales-crmemo-header) | Matches No.; when Document Type = Credit Memo; when Partner = Customer |
| `Document No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | Matches No.; when Document Type = Invoice; when Partner = Vendor |
| `Document No.` | [`Purch. Cr. Memo Hdr.`](06-satinalma.md#purch-cr-memo-hdr) | Matches No.; when Document Type = Credit Memo; when Partner = Vendor |
| `Correction Document No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | Matches No.; when Correction Document Type = Invoice; when Partner = Customer |
| `Correction Document No.` | [`Sales Cr.Memo Header`](05-satis.md#sales-crmemo-header) | Matches No.; when Correction Document Type = Credit Memo; when Partner = Customer |
| `Correction Document No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | Matches No.; when Correction Document Type = Invoice; when Partner = Vendor |
| `Correction Document No.` | [`Purch. Cr. Memo Hdr.`](06-satinalma.md#purch-cr-memo-hdr) | Matches No.; when Correction Document Type = Credit Memo; when Partner = Vendor |
| `Document Line No.` | [`Sales Line`](05-satis.md#sales-line) | Matches Line No.; Document No. = Document No.; when Partner = Customer; when Document Type = Invoice |
| `Document Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Matches Line No.; Document No. = Document No.; when Partner = Vendor; when Document Type = Invoice |
| `Billing Template Code` | [`Billing Template`](#billing-template) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Billing Template

Templates for billing proposals

> Table number 8060. SQL name: `[COMPANY NAME$Billing Template$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 80 | Text that describes the record |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Billing Date Formula` | DateFormula |  | Billing date formula |
| `Billing to Date Formula` | DateFormula |  | Formula for the end of billing |
| `My Suggestions Only` | Boolean |  | Only my suggestions |
| `Group by` | Enum |  | Grouped by (0 None, 1 Contract, 2 Contract Partner) |
| `Filter` | Blob |  | Filter |
| `Posting Date Formula` | DateFormula |  | Posting date formula |
| `Document Date Formula` | DateFormula |  | Document date formula |
| `Customer Document per` | Enum |  | How customer documents are grouped (0 Contract, 1 Contract Partner (Sell-to Customer), 2 Invoice recipient (Bill-To Customer)) |
| `Automation` | Enum |  | Automatic billing (0 None, 1 Create Billing Proposal and Documents) |
| `Minutes between runs` | Integer |  | Minutes between runs |
| `Batch Recurrent Job Id` | Guid |  | ID of the batch sending job |
| `Batch Rec. Job Description` | Text | 250 | Description of the recurring job; FlowField, not in SQL, calculated from Job Queue Entry |

## Contract Billing Err. Log

Errors in automatic billing

> Table number 8022. SQL name: `[COMPANY NAME$Contract Billing Err_ Log$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Billing Template Code` | Code | 20 | Billing template code |
| `Error Text` | Text | 250 | Text of the error that occurred |
| `Subscription` | Code | 20 | Subscription |
| `Subscription Entry No.` | Integer |  | Entry number of the subscription line |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Contract Line No.` | Integer |  | Contract line number |
| `Contract Type` | Code | 20 | Contract type (quote or contract) |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Salesperson Code` | Code | 20 | Salesperson responsible |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Billing Template Code` | [`Billing Template`](#billing-template) | Matches Code |
| `Subscription` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Subscription Entry No.` | [`Subscription Line`](#subscription-line) | Matches Entry No. |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | Matches No. |
| `Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No. |
| `Contract Type` | [`Subscription Contract Type`](#subscription-contract-type) | Matches Code |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |

## Price Update Template

Price update templates

> Table number 8003. SQL name: `[COMPANY NAME$Price Update Template$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 80 | Text that describes the record |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Subscription Contract Filter` | Blob |  | Filter on subscription contracts |
| `Subscription Line Filter` | Blob |  | Filter on subscription lines |
| `Subscription Filter` | Blob |  | Filter on subscriptions |
| `Price Update Method` | Enum |  | How prices are updated (0 Calculation Base by %, 1 Price by %, 2 Recent Item Prices) |
| `Update Value %` | Decimal |  | Update percentage |
| `Perform Update on Formula` | DateFormula |  | Formula for the application date |
| `InclContrLinesUpToDateFormula` | DateFormula |  | Formula for the end date of the lines to cover |
| `Price Binding Period` | DateFormula |  | How long the price stays fixed |
| `Group by` | Enum |  | Grouped by (0 None, 1 Contract, 2 Contract Partner) |

## Sub. Contr. Price Update Line

Proposal lines for updating prices in bulk

> Table number 8004. SQL name: `[COMPANY NAME$Sub_ Contr_ Price Update Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Subscription Line Entry No.` | Integer |  | Entry number of the subscription line |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Partner No.` | Code | 20 | Number of the customer or vendor |
| `Partner Name` | Text | 100 | Name of the customer or vendor |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Sub. Contract Description` | Text | 100 | Contract description |
| `Subscription Description` | Text | 100 | Description of the subscription |
| `Subscription Line Description` | Text | 100 | Description of the subscription line |
| `Old Price` | Decimal |  | Old price |
| `New Price` | Decimal |  | New price |
| `Additional Amount` | Decimal |  | Additional amount |
| `Old Amount` | Decimal |  | Old amount |
| `New Amount` | Decimal |  | New amount |
| `Old Calculation Base` | Decimal |  | Previous calculation base |
| `New Calculation Base` | Decimal |  | New calculation base |
| `Old Calculation Base %` | Decimal |  | Previous calculation base percentage |
| `New Calculation Base %` | Decimal |  | New calculation base percentage |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Quantity` | Decimal |  | Number of units |
| `Next Price Update` | Date |  | Next price update date |
| `Perform Update On` | Date |  | Date it applies to |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Indent` | Integer |  | Indentation |
| `Price Update Template Code` | Code | 20 | Price update template code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Price Update Template Code` | [`Price Update Template`](#price-update-template) | Matches Code |

## Planned Subscription Line

Changes to subscription lines planned for a later date

> Table number 8002. SQL name: `[COMPANY NAME$Planned Subscription Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Subscription Package Code` | Code | 20 | Code of the subscription package |
| `Template` | Code | 20 | Template it is based on |
| `Description` | Text | 100 | Text that describes the record |
| `Subscription Line Start Date` | Date |  | Start date of the subscription line |
| `Subscription Line End Date` | Date |  | End date of the subscription line |
| `Next Billing Date` | Date |  | Date the next bill covers from |
| `Calculation Base Amount` | Decimal |  | Amount the price is calculated from |
| `Calculation Base %` | Decimal |  | Percentage taken of the base (%) |
| `Price` | Decimal |  | Price of one unit |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Billing Base Period` | DateFormula |  | Period the amount covers |
| `Invoicing via` | Enum |  | Invoiced through (0 Sales, 1 Subscription Contract) |
| `Invoicing Item No.` | Code | 20 | Item number to use on the invoice |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Notice Period` | DateFormula |  | Notice needed to cancel the contract |
| `Initial Term` | DateFormula |  | Minimum length of the contract at the start |
| `Extension Term` | DateFormula |  | Length of each automatic extension |
| `Billing Rhythm` | DateFormula |  | Billing rhythm (how often it is billed) |
| `Cancellation Possible Until` | Date |  | Last date it can be canceled |
| `Term Until` | Date |  | End of the term |
| `Subscription Customer No.` | Code | 20 | Customer of the subscription; FlowField, not in SQL, calculated from Subscription Header |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Price (LCY)` | Decimal |  | Price, in local currency |
| `Discount Amount (LCY)` | Decimal |  | Discount amount, in local currency |
| `Service Amount (LCY)` | Decimal |  | Subscription amount, in local currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Currency Factor Date` | Date |  | Date the exchange rate was taken from |
| `Calculation Base Amount (LCY)` | Decimal |  | Calculation base amount, in local currency |
| `Next Price Update` | Date |  | Next price update date |
| `Type Of Update` | Enum |  | Update type (0 None, 1 Contract Renewal, 2 Price Update) |
| `Perform Update On` | Date |  | Date it applies to |
| `Price Binding Period` | DateFormula |  | How long the price stays fixed |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Sales Quote No.` | Code | 20 | Sales quote number |
| `Sales Quote Line No.` | Integer |  | Line number of the sales quote |
| `Sales Order No.` | Code | 20 | Sales order it is linked to |
| `Sales Order Line No.` | Integer |  | Line number of the sales order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Matches Code |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Matches Code |
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | Matches No.; Sell-to Customer No. = Subscription Customer No.; when Partner = Customer |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | Matches No.; when Partner = Vendor |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Customer |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Vendor |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Sales Quote No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; No. = Sales Quote No. |
| `Sales Order No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; No. = Sales Order No. |

## Sub. Contract Renewal Line

Contract lines to renew

> Table number 8001. SQL name: `[COMPANY NAME$Sub_ Contract Renewal Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Subscription Line Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Subscription Line Entry No.` | Integer |  | Entry number of the subscription line |
| `Linked to Sub. Line Entry No.` | Integer |  | Linked subscription line |
| `Linked to Sub. Contract No.` | Code | 20 | Number of the linked contract |
| `Linked to Sub. Contr. Line No.` | Integer |  | Line number in the linked contract |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract |
| `Error Message` | Text | 500 | Text of the error that occurred |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor); FlowField, not in SQL, calculated from Subscription Line |
| `Subscription t Description` | Text | 100 | Description of the subscription; FlowField, not in SQL, calculated from Subscription Header |
| `Subscription Line Description` | Text | 100 | Description of the subscription line; FlowField, not in SQL, calculated from Subscription Line |
| `Subscription Line Start Date` | Date |  | Start date of the subscription line; FlowField, not in SQL, calculated from Subscription Line |
| `Subscription Line End Date` | Date |  | End date of the subscription line; FlowField, not in SQL, calculated from Subscription Line |
| `Price` | Decimal |  | Price of one unit; FlowField, not in SQL, calculated from Subscription Line |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Subscription Line |
| `Billing Rhythm` | DateFormula |  | Billing rhythm (how often it is billed); FlowField, not in SQL, calculated from Subscription Line |
| `Planned Sub. Line exists` | Boolean |  | Has planned lines; FlowField, not in SQL, calculated from Planned Subscription Line |
| `Currency Code` | Code | 10 | Currency code (blank: local currency); FlowField, not in SQL, calculated from Subscription Line |
| `Agreed Sub. Line Start Date` | Date |  | Agreed starting date |
| `Renewal Term` | DateFormula |  | Renewal term |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Subscription Line Entry No.` | [`Subscription Line`](#subscription-line) | Matches Entry No. |
| `Linked to Sub. Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | Matches No. |
| `Linked to Sub. Contr. Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Linked to Sub. Contract No. |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | Matches No.; when Partner = Customer |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | Matches No.; when Partner = Vendor |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Customer |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Vendor |

## Sub. Contr. Analysis Entry

Contract analysis entries (MRR and cost)

> Table number 8019. SQL name: `[COMPANY NAME$Sub_ Contr_ Analysis Entry$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Subscription Package Code` | Code | 20 | Code of the subscription package |
| `Template` | Code | 20 | Template it is based on |
| `Description` | Text | 100 | Text that describes the record |
| `Subscription Line Start Date` | Date |  | Start date of the subscription line |
| `Subscription Line End Date` | Date |  | End date of the subscription line |
| `Next Billing Date` | Date |  | Date the next bill covers from |
| `Calculation Base Amount` | Decimal |  | Amount the price is calculated from |
| `Calculation Base %` | Decimal |  | Percentage taken of the base (%) |
| `Price` | Decimal |  | Price of one unit |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Billing Base Period` | DateFormula |  | Period the amount covers |
| `Invoicing Item No.` | Code | 20 | Item number to use on the invoice |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Notice Period` | DateFormula |  | Notice needed to cancel the contract |
| `Initial Term` | DateFormula |  | Minimum length of the contract at the start |
| `Extension Term` | DateFormula |  | Length of each automatic extension |
| `Billing Rhythm` | DateFormula |  | Billing rhythm (how often it is billed) |
| `Cancellation Possible Until` | Date |  | Last date it can be canceled |
| `Term Until` | Date |  | End of the term |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract |
| `Price (LCY)` | Decimal |  | Price, in local currency |
| `Discount Amount (LCY)` | Decimal |  | Discount amount, in local currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Currency Factor Date` | Date |  | Date the exchange rate was taken from |
| `Calculation Base Amount (LCY)` | Decimal |  | Calculation base amount, in local currency |
| `Discount` | Boolean |  | Discount line |
| `Quantity` | Decimal |  | Number of units |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Renewal Term` | DateFormula |  | Renewal term |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Analysis Date` | Date |  | Analysis date |
| `Monthly Recurr. Revenue (LCY)` | Decimal |  | Monthly recurring revenue (MRR), in local currency |
| `Monthly Recurring Cost (LCY)` | Decimal |  | Monthly recurring cost, in local currency |
| `Subscription Line Entry No.` | Integer |  | Entry number of the subscription line |
| `Partner No.` | Code | 20 | Number of the customer or vendor |
| `Usage Based Billing` | Boolean |  | Billed by actual usage |
| `Sub. Header Source Type` | Enum |  | Source type of the subscription (item or G/L account) (0 Item, 1 G/L Account) |
| `Sub. Header Source No.` | Code | 20 | Source number of the subscription (item or G/L account) |
| `Service Object Item No.` | Code | 20 | Item number of the subscription; to be removed |
| `Subscription Description` | Text | 100 | Description of the subscription |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Matches Code |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Matches Code |
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | Matches No.; Sell-to Customer No. = Partner No.; when Partner = Customer |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | Matches No.; when Partner = Vendor |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Customer |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Vendor |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Partner No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Partner = Customer |
| `Partner No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Partner = Vendor |

## Cust. Sub. Contract Line

Customer subscription contract lines

> Table number 8062. SQL name: `[COMPANY NAME$Cust_ Sub_ Contract Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Subscription Contract No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Contract Line Type` | Enum |  | Contract line type (0 Comment, 1 Subscription Line, 10 Item, 20 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Subscription Line Entry No.` | Integer |  | Entry number of the subscription line |
| `Subscription Description` | Text | 100 | Description of the subscription |
| `Subscription Line Description` | Text | 100 | Description of the subscription line |
| `Closed` | Boolean |  | No longer open for processing |
| `Service Object Quantity` | Decimal |  | Quantity of the subscription; FlowField, not in SQL, calculated from Subscription Header |
| `Planned Sub. Line exists` | Boolean |  | Has planned lines; FlowField, not in SQL, calculated from Planned Subscription Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | Matches No. |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Contract Line Type = Item |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Contract Line Type = G/L Account |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Subscription Line Entry No.` | [`Subscription Line`](#subscription-line) | Matches Entry No. |

## Customer Subscription Contract

Customer subscription contracts

> Table number 8052. SQL name: `[COMPANY NAME$Customer Subscription Contract$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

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
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `DefaultExcludeFromPriceUpdate` | Boolean |  | Exclude new lines from price updates |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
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
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Sell-to Phone No.` | Text | 30 | Sell-to customer: phone |
| `Sell-to E-Mail` | Text | 80 | Sell-to customer: email address |
| `Description` | Blob |  | Text that describes the record |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Sell-to Contact No.` | Code | 20 | Number of the contact that placed the order |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Create Contract Deferrals` | Boolean |  | Create contract deferrals |
| `Without Contract Deferrals` | Boolean |  | Do not create deferrals; to be removed |
| `Detail Overview` | Enum |  | Level of detail shown (0 None, 1 Without prices, 2 Complete) |
| `Billing Rhythm Filter` | DateFormula |  | Filter on billing rhythm; FlowFilter, not in SQL |
| `Dimension from Job No.` | Code | 20 | Project the dimensions are taken from |
| `Billing Base Date` | Date |  | Date billing starts |
| `Default Billing Rhythm` | DateFormula |  | Default billing rhythm |
| `Next Billing From` | Date |  | Start of the next billing |
| `Next Billing To` | Date |  | End of the next billing |
| `Contractor Name in coll. Inv.` | Boolean |  | Write the contractor name on collective invoices |
| `Recipient Name in coll. Inv.` | Boolean |  | Write the recipient name on collective invoices |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Active` | Boolean |  | In use at the moment |
| `Contract Type` | Code | 10 | Contract type code |
| `Description Preview` | Text | 100 | Preview of the description |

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
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Sell-to Country/Region Code = '' |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Sell-to Country/Region Code = '' |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Ship-to Country/Region Code = '' |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Dimension from Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; Bill-to Customer No. = Bill-to Customer No. |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Contract Type` | [`Subscription Contract Type`](#subscription-contract-type) | Matches Code |

## Cust. Sub. Contract Deferral

Deferred revenue of customer contracts

> Table number 8066. SQL name: `[COMPANY NAME$Cust_ Sub_ Contract Deferral$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Document Type` | Enum |  | Type of document the record belongs to (0 None, 1 Invoice, 2 Credit Memo) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Subscription Contract Type` | Code | 10 | Type of subscription contract |
| `Released` | Boolean |  | Released |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Customer No.` | Code | 20 | Number of the customer card |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Deferral Base Amount` | Decimal |  | Deferred base amount |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Document Posting Date` | Date |  | Posting date of the document |
| `Release Posting Date` | Date |  | Posting date the deferral was released on |
| `G/L Entry No.` | Integer |  | Entry in the general ledger |
| `Number of Days` | Integer |  | Number of days |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract |
| `Subscription Description` | Text | 100 | Description of the subscription |
| `Subscription Line Description` | Text | 100 | Description of the subscription line |
| `Discount` | Boolean |  | Discount line |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | Matches No. |
| `Subscription Contract Type` | [`Subscription Contract Type`](#subscription-contract-type) | Matches Code |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No. |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No. |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Vend. Sub. Contract Deferral

Deferred expenses of vendor contracts

> Table number 8072. SQL name: `[COMPANY NAME$Vend_ Sub_ Contract Deferral$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Document Type` | Enum |  | Type of document the record belongs to (0 None, 1 Invoice, 2 Credit Memo) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Subscription Contract Type` | Code | 10 | Type of subscription contract |
| `Released` | Boolean |  | Released |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Deferral Base Amount` | Decimal |  | Deferred base amount |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Pay-to Vendor No.` | Code | 20 | Number of the vendor that is paid |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Document Posting Date` | Date |  | Posting date of the document |
| `Release Posting Date` | Date |  | Posting date the deferral was released on |
| `G/L Entry No.` | Integer |  | Entry in the general ledger |
| `Number of Days` | Integer |  | Number of days |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract |
| `Subscription Description` | Text | 100 | Description of the subscription |
| `Subscription Line Description` | Text | 100 | Description of the subscription line |
| `Discount` | Boolean |  | Discount line |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | Matches No. |
| `Subscription Contract Type` | [`Subscription Contract Type`](#subscription-contract-type) | Matches Code |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No. |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Matches Line No. |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Imported Cust. Sub. Contract

Imported customer contracts

> Table number 8010. SQL name: `[COMPANY NAME$Imported Cust_ Sub_ Contract$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Sell-to Contact No.` | Code | 20 | Number of the contact that placed the order |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Subscription Contract Type` | Code | 10 | Type of subscription contract |
| `Description` | Text | 200 | Text that describes the record |
| `Your Reference` | Text | 35 | The other party's reference |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Without Contract Deferrals` | Boolean |  | Do not create deferrals; to be removed |
| `Detail Overview` | Enum |  | Level of detail shown (0 None, 1 Without prices, 2 Complete) |
| `Dimension from Job No.` | Code | 20 | Project the dimensions are taken from |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Contract created` | Boolean |  | Contract has been created |
| `Error Text` | Text | 250 | Text of the error that occurred |
| `Processed by` | Code | 50 | User who processed it |
| `Processed at` | DateTime |  | Date and time processed |
| `Create Contract Deferrals` | Boolean |  | Create contract deferrals |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Subscription Contract Type` | [`Subscription Contract Type`](#subscription-contract-type) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Dimension from Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; Bill-to Customer No. = Bill-to Customer No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Processed by` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |

## Imported Subscription Header

Imported subscriptions

> Table number 8008. SQL name: `[COMPANY NAME$Imported Subscription Header$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Subscription Header No.` | Code | 20 | Subscription number |
| `End-User Customer No.` | Code | 20 | Number of the end-user customer |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Item No.` | Code | 20 | Number of the item card |
| `Description` | Text | 100 | Text that describes the record |
| `Customer Reference` | Text | 35 | Customer reference |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Version` | Text | 100 | Product version |
| `Key` | Text | 100 | Key to use |
| `Provision Start Date` | Date |  | Provision start date |
| `Provision End Date` | Date |  | Provision end date |
| `End-User Contact No.` | Code | 20 | Contact number of the end user |
| `Unit of Measure` | Code | 10 | Unit the quantity is in |
| `Quantity (Decimal)` | Decimal |  | Quantity (with decimals) |
| `Subscription Header created` | Boolean |  | Subscription has been created |
| `Error Text` | Text | 250 | Text of the error that occurred |
| `Processed by` | Code | 50 | User who processed it |
| `Processed at` | DateTime |  | Date and time processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `End-User Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = End-User Customer No. |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `End-User Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Processed by` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |

## Imported Subscription Line

Imported subscription lines

> Table number 8009. SQL name: `[COMPANY NAME$Imported Subscription Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Subscription Line Entry No.` | Integer |  | Entry number of the subscription line |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract |
| `Sub. Contract Line Type` | Enum |  | Contract line type (0 Comment, 1 Subscription Line, 10 Item, 20 G/L Account) |
| `Subscription Package Code` | Code | 20 | Code of the subscription package |
| `Template Code` | Code | 20 | Template it is based on |
| `Description` | Text | 100 | Text that describes the record |
| `Subscription Line Start Date` | Date |  | Start date of the subscription line |
| `Subscription Line End Date` | Date |  | End date of the subscription line |
| `Next Billing Date` | Date |  | Date the next bill covers from |
| `Calculation Base Amount` | Decimal |  | Amount the price is calculated from |
| `Calculation Base %` | Decimal |  | Percentage taken of the base (%) |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Billing Base Period` | DateFormula |  | Period the amount covers |
| `Invoicing via` | Enum |  | Invoiced through (0 Sales, 1 Subscription Contract) |
| `Invoicing Item No.` | Code | 20 | Item number to use on the invoice |
| `Notice Period` | DateFormula |  | Notice needed to cancel the contract |
| `Initial Term` | DateFormula |  | Minimum length of the contract at the start |
| `Extension Term` | DateFormula |  | Length of each automatic extension |
| `Billing Rhythm` | DateFormula |  | Billing rhythm (how often it is billed) |
| `Discount Amount (LCY)` | Decimal |  | Discount amount, in local currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Currency Factor Date` | Date |  | Date the exchange rate was taken from |
| `Calculation Base Amount (LCY)` | Decimal |  | Calculation base amount, in local currency |
| `Quantity` | Decimal |  | Number of units; FlowField, not in SQL, calculated from Subscription Header |
| `Next Price Update` | Date |  | Next price update date |
| `Exclude from Price Update` | Boolean |  | Excluded from price updates |
| `Create Contract Deferrals` | Enum |  | Create contract deferrals (0 Contract-dependent, 1 Yes, 2 No) |
| `Subscription Line created` | Boolean |  | Subscription line has been created |
| `Error Text` | Text | 250 | Text of the error that occurred |
| `Processed by` | Code | 50 | User who processed it |
| `Processed at` | DateTime |  | Date and time processed |
| `Sub. Contract Line created` | Boolean |  | Contract line has been created |
| `Usage Based Billing` | Boolean |  | Billed by actual usage |
| `Usage Based Pricing` | Enum |  | Pricing method for usage-based billing (0 None, 1 Usage Quantity, 2 Fixed Quantity, 3 Unit Cost Surcharge) |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Surcharge on the unit cost (%) |
| `Supplier Reference Entry No.` | Integer |  | Entry number of the supplier reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | Matches No.; when Partner = Customer |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | Matches No.; when Partner = Vendor |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Customer |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Vendor |
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Matches Code |
| `Template Code` | [`Sub. Package Line Template`](#sub-package-line-template) | Matches Code |
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Processed by` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Supplier Reference Entry No.` | [`Usage Data Supplier Reference`](#usage-data-supplier-reference) | Matches Entry No. |

## Sales Sub. Line Archive

Subscription lines of archived sales documents

> Table number 8069. SQL name: `[COMPANY NAME$Sales Sub_ Line Archive$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Version No.` | Integer |  | Number of the archived version |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Item No.` | Code | 20 | Number of the item card |
| `Item Description` | Text | 100 | Item description; FlowField, not in SQL, calculated from Item |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Description` | Text | 100 | Text that describes the record |
| `Calculation Base Type` | Enum |  | Calculation base type (0 Item Price, 1 Document Price, 2 Document Price And Discount) |
| `Calculation Base Amount` | Decimal |  | Amount the price is calculated from |
| `Calculation Base %` | Decimal |  | Percentage taken of the base (%) |
| `Price` | Decimal |  | Price of one unit |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Sub. Line Start Formula` | DateFormula |  | Start date formula of the subscription line |
| `Agreed Sub. Line Start Date` | Date |  | Agreed starting date |
| `Initial Term` | DateFormula |  | Minimum length of the contract at the start |
| `Notice Period` | DateFormula |  | Notice needed to cancel the contract |
| `Extension Term` | DateFormula |  | Length of each automatic extension |
| `Billing Base Period` | DateFormula |  | Period the amount covers |
| `Billing Rhythm` | DateFormula |  | Billing rhythm (how often it is billed) |
| `Invoicing via` | Enum |  | Invoiced through (0 Sales, 1 Subscription Contract) |
| `Template` | Code | 20 | Template it is based on |
| `Package Code` | Code | 20 | Configuration package it belongs to |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Linked to No.` | Code | 20 | Number of the linked document |
| `Linked to Line No.` | Integer |  | Line number in the linked document |
| `Process` | Enum |  | Process (0 No Contract Assigned, 1 Contract Assigned, 2 Contract Renewal) |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Usage Based Billing` | Boolean |  | Billed by actual usage |
| `Usage Based Pricing` | Enum |  | Pricing method for usage-based billing (0 None, 1 Usage Quantity, 2 Fixed Quantity, 3 Unit Cost Surcharge) |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Surcharge on the unit cost (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Sales Header Archive`](05-satis.md#sales-header-archive) | Matches No.; Document Type = Document Type |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Matches Code |
| `Package Code` | [`Subscription Package`](#subscription-package) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |

## Sales Subscription Line

Subscription lines linked to a sales line

> Table number 8068. SQL name: `[COMPANY NAME$Sales Subscription Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Item Description` | Text | 100 | Item description; FlowField, not in SQL, calculated from Sales Line |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Description` | Text | 100 | Text that describes the record |
| `Calculation Base Type` | Enum |  | Calculation base type (0 Item Price, 1 Document Price, 2 Document Price And Discount) |
| `Calculation Base Amount` | Decimal |  | Amount the price is calculated from |
| `Calculation Base %` | Decimal |  | Percentage taken of the base (%) |
| `Price` | Decimal |  | Price of one unit |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Sub. Line Start Formula` | DateFormula |  | Start date formula of the subscription line |
| `Agreed Sub. Line Start Date` | Date |  | Agreed starting date |
| `Initial Term` | DateFormula |  | Minimum length of the contract at the start |
| `Notice Period` | DateFormula |  | Notice needed to cancel the contract |
| `Extension Term` | DateFormula |  | Length of each automatic extension |
| `Billing Base Period` | DateFormula |  | Period the amount covers |
| `Billing Rhythm` | DateFormula |  | Billing rhythm (how often it is billed) |
| `Invoicing via` | Enum |  | Invoiced through (0 Sales, 1 Subscription Contract) |
| `Template` | Code | 20 | Template it is based on |
| `Subscription Package Code` | Code | 20 | Code of the subscription package |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Discount` | Boolean |  | Discount line |
| `Create Contract Deferrals` | Enum |  | Create contract deferrals (0 Contract-dependent, 1 Yes, 2 No) |
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Subscription Line Entry No.` | Integer |  | Entry number of the subscription line |
| `Price Binding Period` | DateFormula |  | How long the price stays fixed |
| `Period Calculation` | Enum |  | How periods are calculated (0 Align to Start of Month, 1 Align to End of Month) |
| `Linked to No.` | Code | 20 | Number of the linked document |
| `Linked to Line No.` | Integer |  | Line number in the linked document |
| `Process` | Enum |  | Process (0 No Contract Assigned, 1 Contract Assigned, 2 Contract Renewal) |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency); FlowField, not in SQL, calculated from Sales Header |
| `Usage Based Billing` | Boolean |  | Billed by actual usage |
| `Usage Based Pricing` | Enum |  | Pricing method for usage-based billing (0 None, 1 Usage Quantity, 2 Fixed Quantity, 3 Unit Cost Surcharge) |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Surcharge on the unit cost (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; Document Type = Document Type |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Matches Code |
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Subscription Line Entry No.` | [`Subscription Line`](#subscription-line) | Matches Entry No. |

## Item Subscription Package

Subscription packages linked to an item

> Table number 8058. SQL name: `[COMPANY NAME$Item Subscription Package$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Item No., Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record; FlowField, not in SQL, calculated from Subscription Package |
| `Standard` | Boolean |  | Standard package |
| `Price Group` | Code | 10 | Price group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Code` | [`Subscription Package`](#subscription-package) | Matches Code |
| `Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |

## Item Templ. Sub. Package

Subscription packages linked to an item template

> Table number 8005. SQL name: `[COMPANY NAME$Item Templ_ Sub_ Package$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Item Template Code, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item Template Code` | Code | 20 | Item template code |
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record; FlowField, not in SQL, calculated from Subscription Package |
| `Standard` | Boolean |  | Standard package |
| `Price Group` | Code | 10 | Price group; FlowField, not in SQL, calculated from Subscription Package |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`Subscription Package`](#subscription-package) | Matches Code |

## Sub. Package Line Template

Line templates for subscription packages

> Table number 8054. SQL name: `[COMPANY NAME$Sub_ Package Line Template$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Invoicing via` | Enum |  | Invoiced through (0 Sales, 1 Subscription Contract) |
| `Invoicing Item No.` | Code | 20 | Item number to use on the invoice |
| `Calculation Base Type` | Enum |  | Calculation base type (0 Item Price, 1 Document Price, 2 Document Price And Discount) |
| `Calculation Base %` | Decimal |  | Percentage taken of the base (%) |
| `Billing Base Period` | DateFormula |  | Period the amount covers |
| `Discount` | Boolean |  | Discount line |
| `Create Contract Deferrals` | Enum |  | Create contract deferrals (0 Contract-dependent, 1 Yes, 2 No) |
| `Usage Based Billing` | Boolean |  | Billed by actual usage |
| `Usage Based Pricing` | Enum |  | Pricing method for usage-based billing (0 None, 1 Usage Quantity, 2 Fixed Quantity, 3 Unit Cost Surcharge) |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Surcharge on the unit cost (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | Matches No. |

## Subscription Line

Subscription lines (price, period, contract)

> Table number 8059. SQL name: `[COMPANY NAME$Subscription Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Subscription Package Code` | Code | 20 | Code of the subscription package |
| `Template` | Code | 20 | Template it is based on |
| `Description` | Text | 100 | Text that describes the record |
| `Subscription Line Start Date` | Date |  | Start date of the subscription line |
| `Subscription Line End Date` | Date |  | End date of the subscription line |
| `Next Billing Date` | Date |  | Date the next bill covers from |
| `Calculation Base Amount` | Decimal |  | Amount the price is calculated from |
| `Calculation Base %` | Decimal |  | Percentage taken of the base (%) |
| `Price` | Decimal |  | Price of one unit |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Billing Base Period` | DateFormula |  | Period the amount covers |
| `Invoicing via` | Enum |  | Invoiced through (0 Sales, 1 Subscription Contract) |
| `Invoicing Item No.` | Code | 20 | Item number to use on the invoice |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Notice Period` | DateFormula |  | Notice needed to cancel the contract |
| `Initial Term` | DateFormula |  | Minimum length of the contract at the start |
| `Extension Term` | DateFormula |  | Length of each automatic extension |
| `Billing Rhythm` | DateFormula |  | Billing rhythm (how often it is billed) |
| `Cancellation Possible Until` | Date |  | Last date it can be canceled |
| `Term Until` | Date |  | End of the term |
| `Sub. Header Customer No.` | Code | 20 | Customer number of the subscription; FlowField, not in SQL, calculated from Subscription Header |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Price (LCY)` | Decimal |  | Price, in local currency |
| `Discount Amount (LCY)` | Decimal |  | Discount amount, in local currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Currency Factor Date` | Date |  | Date the exchange rate was taken from |
| `Calculation Base Amount (LCY)` | Decimal |  | Calculation base amount, in local currency |
| `Discount` | Boolean |  | Discount line |
| `Quantity` | Decimal |  | Number of units; FlowField, not in SQL, calculated from Subscription Header |
| `Create Contract Deferrals` | Enum |  | Create contract deferrals (0 Contract-dependent, 1 Yes, 2 No) |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Next Price Update` | Date |  | Next price update date |
| `Exclude from Price Update` | Boolean |  | Excluded from price updates |
| `Price Binding Period` | DateFormula |  | How long the price stays fixed |
| `Period Calculation` | Enum |  | How periods are calculated (0 Align to Start of Month, 1 Align to End of Month) |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on); FlowField, not in SQL, calculated from Subscription Header |
| `Closed` | Boolean |  | No longer open for processing |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Planned Sub. Line exists` | Boolean |  | Has planned lines; FlowField, not in SQL, calculated from Planned Subscription Line |
| `Renewal Term` | DateFormula |  | Renewal term |
| `Selected` | Boolean |  | Marked by the user |
| `Indent` | Integer |  | Indentation |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Usage Based Billing` | Boolean |  | Billed by actual usage |
| `Usage Based Pricing` | Enum |  | Pricing method for usage-based billing (0 None, 1 Usage Quantity, 2 Fixed Quantity, 3 Unit Cost Surcharge) |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Surcharge on the unit cost (%) |
| `Supplier Reference Entry No.` | Integer |  | Entry number of the supplier reference |
| `Created in Contract line` | Boolean |  | Created in a contract line |
| `Source Type` | Enum |  | Type of record it comes from (0 Item, 1 G/L Account); FlowField, not in SQL, calculated from Subscription Header |
| `Source No.` | Code | 20 | Number of the source or resource; FlowField, not in SQL, calculated from Subscription Header |
| `Item No.` | Code | 20 | Number of the item card; FlowField, not in SQL, calculated from Subscription Header; to be removed |
| `Subscription Description` | Text | 100 | Description of the subscription; FlowField, not in SQL, calculated from Subscription Header |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Matches Code |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Matches Code |
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | Matches No.; Sell-to Customer No. = Sub. Header Customer No.; when Partner = Customer |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | Matches No.; when Partner = Vendor |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Customer |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Vendor |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Supplier Reference Entry No.` | [`Usage Data Supplier Reference`](#usage-data-supplier-reference) | Matches Entry No. |

## Subscription Line Archive

Previous versions of subscription lines

> Table number 8073. SQL name: `[COMPANY NAME$Subscription Line Archive$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Original Entry No.` | Integer |  | Number of the original entry |
| `Subscription Package Code` | Code | 20 | Code of the subscription package |
| `Template` | Code | 20 | Template it is based on |
| `Description` | Text | 100 | Text that describes the record |
| `Subscription Line Start Date` | Date |  | Start date of the subscription line |
| `Subscription Line End Date` | Date |  | End date of the subscription line |
| `Next Billing Date` | Date |  | Date the next bill covers from |
| `Calculation Base Amount` | Decimal |  | Amount the price is calculated from |
| `Calculation Base %` | Decimal |  | Percentage taken of the base (%) |
| `Price` | Decimal |  | Price of one unit |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Billing Base Period` | DateFormula |  | Period the amount covers |
| `Invoicing via` | Enum |  | Invoiced through (0 Sales, 1 Subscription Contract) |
| `Invoicing Item No.` | Code | 20 | Item number to use on the invoice |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Notice Period` | DateFormula |  | Notice needed to cancel the contract |
| `Initial Term` | DateFormula |  | Minimum length of the contract at the start |
| `Extension Term` | DateFormula |  | Length of each automatic extension |
| `Billing Rhythm` | DateFormula |  | Billing rhythm (how often it is billed) |
| `Cancellation Possible Until` | Date |  | Last date it can be canceled |
| `Term Until` | Date |  | End of the term |
| `Sub. Header Customer No.` | Code | 20 | Customer number of the subscription; FlowField, not in SQL, calculated from Subscription Header |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Price (LCY)` | Decimal |  | Price, in local currency |
| `Discount Amount (LCY)` | Decimal |  | Discount amount, in local currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Currency Factor Date` | Date |  | Date the exchange rate was taken from |
| `Calculation Base Amount (LCY)` | Decimal |  | Calculation base amount, in local currency |
| `Discount` | Boolean |  | Discount line |
| `Serial No. (Sub. Header)` | Code | 50 | Serial number of the subscription |
| `Quantity (Sub. Header)` | Decimal |  | Quantity on the subscription |
| `Next Price Update` | Date |  | Next price update date |
| `Type Of Update` | Enum |  | Update type (0 None, 1 Contract Renewal, 2 Price Update) |
| `Perform Update On` | Date |  | Date it applies to |
| `Variant Code (Sub. Header)` | Code | 10 | Variant code of the subscription |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Closed` | Boolean |  | No longer open for processing |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Usage Based Billing` | Boolean |  | Billed by actual usage |
| `Usage Based Pricing` | Enum |  | Pricing method for usage-based billing (0 None, 1 Usage Quantity, 2 Fixed Quantity, 3 Unit Cost Surcharge) |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Surcharge on the unit cost (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Matches Code |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Matches Code |
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | Matches No.; Sell-to Customer No. = Sub. Header Customer No.; when Partner = Customer |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | Matches No.; when Partner = Vendor |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Customer |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Vendor |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Subscription Package

Subscription packages

> Table number 8055. SQL name: `[COMPANY NAME$Subscription Package$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Price Group` | Code | 10 | Price group |
| `Selected` | Boolean |  | Marked by the user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |

## Subscription Package Line

Lines of a subscription package

> Table number 8056. SQL name: `[COMPANY NAME$Subscription Package Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Subscription Package Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Subscription Package Code` | Code | 20 | Code of the subscription package |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Template` | Code | 20 | Template it is based on |
| `Description` | Text | 100 | Text that describes the record |
| `Invoicing via` | Enum |  | Invoiced through (0 Sales, 1 Subscription Contract) |
| `Invoicing Item No.` | Code | 20 | Item number to use on the invoice |
| `Calculation Base Type` | Enum |  | Calculation base type (0 Item Price, 1 Document Price, 2 Document Price And Discount) |
| `Calculation Base %` | Decimal |  | Percentage taken of the base (%) |
| `Billing Base Period` | DateFormula |  | Period the amount covers |
| `Billing Rhythm` | DateFormula |  | Billing rhythm (how often it is billed) |
| `Sub. Line Start Formula` | DateFormula |  | Start date formula of the subscription line |
| `Initial Term` | DateFormula |  | Minimum length of the contract at the start |
| `Notice Period` | DateFormula |  | Notice needed to cancel the contract |
| `Extension Term` | DateFormula |  | Length of each automatic extension |
| `Discount` | Boolean |  | Discount line |
| `Price Binding Period` | DateFormula |  | How long the price stays fixed |
| `Create Contract Deferrals` | Enum |  | Create contract deferrals (0 Contract-dependent, 1 Yes, 2 No) |
| `Period Calculation` | Enum |  | How periods are calculated (0 Align to Start of Month, 1 Align to End of Month) |
| `Usage Based Billing` | Boolean |  | Billed by actual usage |
| `Usage Based Pricing` | Enum |  | Pricing method for usage-based billing (0 None, 1 Usage Quantity, 2 Fixed Quantity, 3 Unit Cost Surcharge) |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Surcharge on the unit cost (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Package Code` | [`Subscription Package`](#subscription-package) | Matches Code |
| `Template` | [`Sub. Package Line Template`](#sub-package-line-template) | Matches Code |
| `Invoicing Item No.` | [`Item`](08-stok.md#item) | Matches No. |

## Subscription Header

Subscriptions (products or services supplied to a customer)

> Table number 8057. SQL name: `[COMPANY NAME$Subscription Header$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `End-User Customer No.` | Code | 20 | Number of the end-user customer |
| `No.` | Code | 20 | Number that identifies the record |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Item No.` | Code | 20 | Number of the item card; to be removed |
| `Description` | Text | 100 | Text that describes the record |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Version` | Text | 100 | Product version |
| `Key` | Text | 100 | License or product key |
| `Provision Start Date` | Date |  | Provision start date |
| `Provision End Date` | Date |  | Provision end date |
| `Quantity` | Decimal |  | Number of units |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Type` | Enum |  | Kind of record (0 Item, 1 G/L Account) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Created in Contract line` | Boolean |  | Created in a contract line |
| `End-User Customer Name` | Text | 100 | Name of the end-user customer |
| `End-User Customer Name 2` | Text | 50 | Second line of the end-user customer name |
| `End-User Address` | Text | 100 | Address of the end user |
| `End-User Address 2` | Text | 50 | Second line of the end user's address |
| `End-User City` | Text | 30 | City of the end user |
| `End-User Contact` | Text | 100 | Contact of the end user |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `End-User Post Code` | Code | 20 | Postal code of the end user |
| `End-User County` | Text | 30 | County or state of the end user |
| `End-User Country/Region Code` | Code | 10 | Country/region code of the end user |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Customer Reference` | Text | 35 | Customer reference |
| `Archived Sub. Lines exist` | Boolean |  | Has archived lines; FlowField, not in SQL, calculated from Subscription Line Archive |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `End-User Phone No.` | Text | 30 | Phone of the end user |
| `End-User E-Mail` | Text | 80 | Email of the end user |
| `End-User Fax No.` | Text | 30 | Fax of the end user |
| `Planned Sub. Lines exist` | Boolean |  | Has planned lines; FlowField, not in SQL, calculated from Planned Subscription Line |
| `End-User Contact No.` | Code | 20 | Contact number of the end user |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Unit of Measure` | Code | 10 | Unit the quantity is in |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Vendor Name` | Text | 100 | Vendor name |
| `Vendor Name 2` | Text | 50 | Second line of the vendor name |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Manufacturer Code` | Code | 10 | Manufacturer code |
| `Manufacturer Name` | Text | 50 | Name of the manufacturer |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Sales Order No.` | Code | 20 | Sales order it is linked to |
| `Item Ledger Entry No.` | Integer |  | Item ledger entry it belongs to |
| `Last Sales Invoice No.` | Code | 20 | Last sales invoice number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `End-User Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Bill-to Country/Region Code = '' |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = End-User Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Ship-to Country/Region Code = '' |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Source No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `Source No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `End-User Customer Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `End-User City` | [`Post Code`](20-genel.md#post-code) | Matches City; when End-User Country/Region Code = '' |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `End-User Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when End-User Country/Region Code = '' |
| `End-User Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Ship-to Country/Region Code = '' |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Source No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `End-User Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Source No.; when Type = Item |
| `Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code; when Type = G/L Account |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Vendor Name` | [`Vendor`](03-satici.md#vendor) | Matches Name |
| `Manufacturer Code` | [`Manufacturer`](08-stok.md#manufacturer) | Matches Code |
| `Manufacturer Name` | [`Manufacturer`](08-stok.md#manufacturer) | Matches Name |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Matches Entry No. |

## Generic Import Settings

Settings for importing usage data

> Table number 8017. SQL name: `[COMPANY NAME$Generic Import Settings$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Usage Data Supplier No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Usage Data Supplier No.` | Code | 20 | Number of the usage data supplier |
| `Data Exchange Definition` | Code | 20 | Data exchange definition |
| `Create Customers` | Boolean |  | Create customers automatically |
| `Create Supplier Subscriptions` | Boolean |  | Create supplier subscriptions |
| `Additional Processing` | Enum |  | App that does the additional processing |
| `Process without UsageDataBlobs` | Boolean |  | Process without a file |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Usage Data Supplier No.` | [`Usage Data Supplier`](#usage-data-supplier) | Matches No. |
| `Data Exchange Definition` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Matches Code |

## Usage Data Billing

Usage data to be billed

> Table number 8006. SQL name: `[COMPANY NAME$Usage Data Billing$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Usage Data Import Entry No.` | Integer |  | Number of the usage data import |
| `Supplier No.` | Code | 20 | Supplier of the usage data |
| `Partner` | Enum |  | Partner (0 Customer, 1 Vendor) |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Subscription Contract Line No.` | Integer |  | Line number in the subscription contract |
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Subscription Description` | Text | 100 | Description of the subscription; FlowField, not in SQL, calculated from Subscription Header |
| `Subscription Line Entry No.` | Integer |  | Entry number of the subscription line |
| `Subscription Line Description` | Text | 100 | Description of the subscription line |
| `Processing Status` | Enum |  | Processing stage (0 None, 1 Ok, 2 Error, 3 Closed) |
| `Processing Date` | Date |  | Processing date |
| `Processing Time` | Time |  | Time processed |
| `Reason (Preview)` | Text | 80 | Preview of the error cause |
| `Reason` | Blob |  | Explanation of why it happened |
| `Charge Start Date` | Date |  | Starting date of the charged period |
| `Charge Start Time` | Time |  | Starting time of the charged period; to be removed |
| `Charge End Date` | Date |  | Ending date of the charged period |
| `Charge End Time` | Time |  | Ending time of the charged period; to be removed |
| `Charged Period (Days)` | Decimal |  | Days charged |
| `Charged Period (Hours)` | Decimal |  | Hours charged; to be removed |
| `Quantity` | Decimal |  | Number of units |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Cost Amount` | Decimal |  | Total cost of the quantity |
| `Unit Price` | Decimal |  | Unit sales price |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Usage Base Pricing` | Enum |  | Pricing method for usage-based billing (0 None, 1 Usage Quantity, 2 Fixed Quantity, 3 Unit Cost Surcharge) |
| `Pricing Unit Cost Surcharge %` | Decimal |  | Surcharge on the unit cost (%) |
| `Billing Line Entry No.` | Integer |  | Entry number of the billing line |
| `Document Type` | Enum |  | Type of document the record belongs to (0 None, 1 Invoice, 2 Credit Memo, 3 Posted Invoice, 4 Posted Credit Memo) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Rebilling` | Boolean |  | Rebilling |
| `Product ID` | Text | 80 | Product ID |
| `Product Name` | Text | 100 | Product name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Contract No.` | [`Customer Subscription Contract`](#customer-subscription-contract) | Matches No.; when Partner = Customer |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | Matches No.; when Partner = Vendor |
| `Subscription Contract Line No.` | [`Cust. Sub. Contract Line`](#cust-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Customer |
| `Subscription Contract Line No.` | [`Vend. Sub. Contract Line`](#vend-sub-contract-line) | Matches Line No.; Subscription Contract No. = Subscription Contract No.; when Partner = Vendor |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Billing Line Entry No.` | [`Billing Line`](#billing-line) | Matches Entry No.; when Partner = Customer; when Document Type = None |
| `Billing Line Entry No.` | [`Billing Line Archive`](#billing-line-archive) | Matches Entry No.; Document No. = Document No.; when Partner = Customer; when Document Type = Posted Invoice |
| `Document No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Partner = Customer; when Document Type = Invoice |
| `Document No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | Matches No.; when Partner = Customer; when Document Type = Posted Invoice |
| `Document No.` | [`Sales Cr.Memo Header`](05-satis.md#sales-crmemo-header) | Matches No.; when Partner = Customer; when Document Type = Posted Credit Memo |
| `Document No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No.; when Partner = Vendor; when Document Type = Invoice |
| `Document No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | Matches No.; when Partner = Vendor; when Document Type = Posted Invoice |
| `Document No.` | [`Purch. Cr. Memo Hdr.`](06-satinalma.md#purch-cr-memo-hdr) | Matches No.; when Partner = Vendor; when Document Type = Posted Credit Memo |
| `Document Line No.` | [`Sales Line`](05-satis.md#sales-line) | Matches Line No.; Document No. = Document No.; when Partner = Customer; when Document Type = Invoice |
| `Document Line No.` | [`Sales Invoice Line`](05-satis.md#sales-invoice-line) | Matches Line No.; Document No. = Document No.; when Partner = Customer; when Document Type = Posted Invoice |
| `Document Line No.` | [`Sales Cr.Memo Line`](05-satis.md#sales-crmemo-line) | Matches Line No.; Document No. = Document No.; when Partner = Customer; when Document Type = Posted Credit Memo |
| `Document Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Matches Line No.; Document No. = Document No.; when Partner = Vendor; when Document Type = Invoice |
| `Document Line No.` | [`Purch. Inv. Line`](06-satinalma.md#purch-inv-line) | Matches Line No.; Document No. = Document No.; when Partner = Vendor; when Document Type = Posted Invoice |
| `Document Line No.` | [`Purch. Cr. Memo Line`](06-satinalma.md#purch-cr-memo-line) | Matches Line No.; Document No. = Document No.; when Partner = Vendor; when Document Type = Posted Credit Memo |

## Usage Data Blob

Imported usage files

> Table number 8011. SQL name: `[COMPANY NAME$Usage Data Blob$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Usage Data Import Entry No.` | Integer |  | Number of the usage data import |
| `Description` | Text | 250 | Text that describes the record |
| `Import Date` | Date |  | Import date |
| `Import Status` | Enum |  | Import status (0 None, 1 Ok, 2 Error, 3 Closed) |
| `Reason (Preview)` | Text | 80 | Preview of the error cause |
| `Reason` | Blob |  | Explanation of why it happened |
| `Source` | Text | 250 | Where the data comes from |
| `Data Hash Value` | Text | 50 | Hash of the file |
| `Data` | Blob |  | File content |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Usage Data Import Entry No.` | [`Usage Data Import`](#usage-data-import) | Matches Entry No. |

## Usage Data Generic Import

Usage lines read from a file

> Table number 8018. SQL name: `[COMPANY NAME$Usage Data Generic Import$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Usage Data Import Entry No.` | Integer |  | Number of the usage data import |
| `Processing Status` | Enum |  | Processing stage (0 None, 1 Ok, 2 Error, 3 Closed) |
| `Reason Preview` | Text | 80 | Preview of the error cause |
| `Reason` | Blob |  | Explanation of why it happened |
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Customer ID` | Text | 80 | Customer ID |
| `Customer Name` | Text | 250 | Customer name |
| `Invoice ID` | Text | 36 | Invoice ID |
| `Supp. Subscription ID` | Text | 80 | ID of the subscription at the supplier |
| `Supp. Subscription Name` | Text | 250 | Name of the subscription at the supplier |
| `Supp. Subscription Description` | Text | 250 | Description of the subscription at the supplier |
| `Supp. Subscription Start Date` | Date |  | Start of the subscription at the supplier |
| `Supp. Subscription End Date` | Date |  | End of the subscription at the supplier |
| `Billing Period Start Date` | Date |  | Start of the invoice period |
| `Billing Period End Date` | Date |  | End of the invoice period |
| `Product ID` | Text | 80 | Product ID |
| `Product Name` | Text | 100 | Product name |
| `Cost` | Decimal |  | Cost |
| `Price` | Decimal |  | Price of one unit |
| `Quantity` | Decimal |  | Number of units |
| `Discount` | Decimal |  | Discount |
| `Tax` | Decimal |  | Tax |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Currency` | Text | 10 | Currency of the amounts |
| `Unit` | Text | 30 | Unit |
| `Cost Amount` | Decimal |  | Total cost of the quantity |
| `Service Object Availability` | Enum |  | Link status with the subscription (0 None, 1 Connected, 2 Available, 3 Not Available) |
| `Text1` | Text | 80 | Free text 1 |
| `Text2` | Text | 80 | Free text 2 |
| `Text3` | Text | 80 | Free text 3 |
| `Decimal1` | Decimal |  | Free number 1 |
| `Decimal2` | Decimal |  | Free number 2 |
| `Decimal3` | Decimal |  | Free number 3 |
| `Data Exch. Entry No.` | Integer |  | Data exchange entry number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Usage Data Import Entry No.` | [`Usage Data Import`](#usage-data-import) | Matches Entry No. |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Customer ID` | [`Usage Data Supplier Reference`](#usage-data-supplier-reference) | Matches Supplier Reference |
| `Data Exch. Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Matches Entry No. |

## Usage Data Import

Imports of usage data

> Table number 8013. SQL name: `[COMPANY NAME$Usage Data Import$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Supplier No.` | Code | 20 | Supplier of the usage data |
| `Supplier Description` | Text | 80 | Supplier description; FlowField, not in SQL, calculated from Usage Data Supplier |
| `Description` | Text | 80 | Text that describes the record |
| `Processing Date` | Date |  | Processing date |
| `Processing Step` | Enum |  | Processing step (0 None, 1 Create Imported Lines, 2 Process Imported Lines, 3 Create Usage Data Billing, 4 Process Usage Data Billing) |
| `Processing Status` | Enum |  | Processing stage (0 None, 1 Ok, 2 Error, 3 Closed) |
| `Reason (Preview)` | Text | 80 | Preview of the error cause |
| `Reason` | Blob |  | Explanation of why it happened |
| `No. of Usage Data Blobs` | Integer |  | Number of files; FlowField, not in SQL, calculated from Usage Data Blob |
| `No. of Imported Lines` | Integer |  | Number of lines imported; FlowField, not in SQL, calculated from Usage Data Generic Import; to be removed |
| `No. of Imported Line Errors` | Integer |  | Number of imported lines with errors; FlowField, not in SQL, calculated from Usage Data Generic Import; to be removed |
| `No. of Usage Data Billing` | Integer |  | Number of billing lines; FlowField, not in SQL, calculated from Usage Data Billing |
| `No. of UD Billing Errors` | Integer |  | Number of billing lines with errors; FlowField, not in SQL, calculated from Usage Data Billing |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Supplier No.` | [`Usage Data Supplier`](#usage-data-supplier) | Matches No. |

## Usage Data Supp. Customer

Customers at the supplier and what they are matched to

> Table number 8012. SQL name: `[COMPANY NAME$Usage Data Supp_ Customer$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Supplier No.` | Code | 20 | Supplier of the usage data |
| `Supplier Description` | Text | 80 | Supplier description; FlowField, not in SQL, calculated from Usage Data Supplier |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Customer Name` | Text | 100 | Customer name; FlowField, not in SQL, calculated from Customer |
| `E-mail` | Text | 80 | Email address |
| `Domain` | Text | 80 | Domain |
| `Culture` | Text | 20 | Culture (language) code |
| `Supplier Reference Entry No.` | Integer |  | Entry number of the supplier reference |
| `Supplier Reference` | Text | 80 | Supplier reference |
| `Tenant ID` | Text | 36 | Tenant ID |
| `Customer ID` | Text | 80 | Customer ID |
| `Customer Description` | Text | 100 | Customer description |
| `Processing Status` | Enum |  | Processing stage (0 None, 1 Ok, 2 Error, 3 Closed) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Supplier No.` | [`Usage Data Supplier`](#usage-data-supplier) | Matches No. |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Supplier Reference Entry No.` | [`Usage Data Supplier Reference`](#usage-data-supplier-reference) | Matches Entry No. |

## Usage Data Supp. Subscription

Subscriptions at the supplier and what they are matched to

> Table number 8016. SQL name: `[COMPANY NAME$Usage Data Supp_ Subscription$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Supplier No.` | Code | 20 | Supplier of the usage data |
| `Supplier Description` | Text | 80 | Supplier description; FlowField, not in SQL, calculated from Usage Data Supplier |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Customer Name` | Text | 100 | Customer name; FlowField, not in SQL, calculated from Customer |
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Subscription Line Entry No.` | Integer |  | Entry number of the subscription line |
| `Product Name` | Text | 100 | Product name |
| `Status` | Enum |  | Stage the record is in (0 None, 1 Active, 2 Suspended, 3 Deleted, 4 Inactive, 5 Waiting for cancellation) |
| `Billing Cycle` | Enum |  | Billing period (0 None, 1 Month, 2 Year) |
| `Quantity` | Decimal |  | Number of units |
| `Start Date` | Date |  | First day it is valid or takes place |
| `End Date` | Date |  | Last day it is valid or takes place |
| `Supplier Reference Entry No.` | Integer |  | Entry number of the supplier reference |
| `Supplier Reference` | Text | 80 | Supplier reference |
| `Customer ID` | Text | 80 | Customer ID |
| `Customer Description` | Text | 100 | Customer description |
| `Product ID` | Text | 80 | Product ID |
| `Processing Status` | Enum |  | Processing stage (0 None, 1 Ok, 2 Error, 3 Closed) |
| `Unit Type` | Text | 80 | Unit type |
| `Connect to Sub. Header No.` | Code | 20 | Subscription to connect |
| `Connect to Sub. Header Method` | Enum |  | How it is linked to a subscription (0 None, 1 Existing Subscription Lines, 2 New Subscription Lines) |
| `Connect to Sub. Header at Date` | Date |  | Date it was linked to the subscription |
| `Reason (Preview)` | Text | 80 | Preview of the error cause |
| `Reason` | Blob |  | Explanation of why it happened |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Supplier No.` | [`Usage Data Supplier`](#usage-data-supplier) | Matches No. |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Subscription Line Entry No.` | [`Subscription Line`](#subscription-line) | Matches Entry No. |
| `Supplier Reference Entry No.` | [`Usage Data Supplier Reference`](#usage-data-supplier-reference) | Matches Entry No. |
| `Connect to Sub. Header No.` | [`Subscription Header`](#subscription-header) | Matches No.; End-User Customer No. = Customer No. |

## Usage Data Supplier

Suppliers of usage data

> Table number 8014. SQL name: `[COMPANY NAME$Usage Data Supplier$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 80 | Text that describes the record |
| `Type` | Enum |  | Kind of record |
| `Unit Price from Import` | Boolean |  | Take the unit price from the file |
| `Vendor Invoice per` | Enum |  | How vendor invoices are grouped (0 Import, 1 End Customer) |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Vendor Name` | Text | 100 | Vendor name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Vendor Name` | [`Vendor`](03-satici.md#vendor) | Matches Name |

## Usage Data Supplier Reference

Supplier references for customers, subscriptions and products

> Table number 8015. SQL name: `[COMPANY NAME$Usage Data Supplier Reference$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Supplier No.` | Code | 20 | Supplier of the usage data |
| `Supplier Description` | Text | 80 | Supplier description; FlowField, not in SQL, calculated from Usage Data Supplier |
| `Type` | Enum |  | Kind of record (0 Product, 1 Subscription, 2 Customer) |
| `Supplier Reference` | Text | 80 | Supplier reference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Supplier No.` | [`Usage Data Supplier`](#usage-data-supplier) | Matches No. |

## Vend. Sub. Contract Line

Vendor subscription contract lines

> Table number 8065. SQL name: `[COMPANY NAME$Vend_ Sub_ Contract Line$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

**Primary key:** `Subscription Contract No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Contract Line Type` | Enum |  | Contract line type (0 Comment, 1 Subscription Line, 10 Item, 20 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Subscription Header No.` | Code | 20 | Subscription number |
| `Subscription Line Entry No.` | Integer |  | Entry number of the subscription line |
| `Subscription Description` | Text | 100 | Description of the subscription |
| `Subscription Line Description` | Text | 100 | Description of the subscription line |
| `Closed` | Boolean |  | No longer open for processing |
| `Service Object Quantity` | Decimal |  | Quantity of the subscription; FlowField, not in SQL, calculated from Subscription Header |
| `Planned Sub. Line exists` | Boolean |  | Has planned lines; FlowField, not in SQL, calculated from Planned Subscription Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Subscription Contract No.` | [`Vendor Subscription Contract`](#vendor-subscription-contract) | Matches No. |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Contract Line Type = Item |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Contract Line Type = G/L Account |
| `Subscription Header No.` | [`Subscription Header`](#subscription-header) | Matches No. |
| `Subscription Line Entry No.` | [`Subscription Line`](#subscription-line) | Matches Entry No. |

## Vendor Subscription Contract

Vendor subscription contracts

> Table number 8063. SQL name: `[COMPANY NAME$Vendor Subscription Contract$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c]` (Subscription Billing app).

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
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `DefaultExcludeFromPriceUpdate` | Boolean |  | Exclude new lines from price updates |
| `Purchaser Code` | Code | 20 | Purchaser responsible |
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
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Description` | Blob |  | Text that describes the record |
| `Description Preview` | Text | 100 | Preview of the description |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Buy-from Contact No.` | Code | 20 | Buy-from vendor: contact number |
| `Pay-to Contact No.` | Code | 20 | Pay-to vendor: contact number |
| `Create Contract Deferrals` | Boolean |  | Create contract deferrals |
| `Without Contract Deferrals` | Boolean |  | Do not create deferrals; to be removed |
| `Billing Rhythm Filter` | DateFormula |  | Filter on billing rhythm; FlowFilter, not in SQL |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Active` | Boolean |  | In use at the moment |
| `Contract Type` | Code | 10 | Contract type code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Pay-to Name` | [`Vendor`](03-satici.md#vendor) | Matches Name |
| `Pay-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Pay-to Country/Region Code = '' |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Buy-from Vendor Name` | [`Vendor`](03-satici.md#vendor) | Matches Name |
| `Buy-from City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Buy-from Country/Region Code = '' |
| `Pay-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Pay-to Country/Region Code = '' |
| `Pay-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Buy-from Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Buy-from Country/Region Code = '' |
| `Buy-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Buy-from Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Pay-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Contract Type` | [`Subscription Contract Type`](#subscription-contract-type) | Matches Code |
