# Other Official Extensions

[← Home](../README.md) · [Türkçe](../../moduller/29-diger-eklentiler.md) · 84 tables

| Table | Description |
|---|---|
| [`Withholding Tax Entry`](#withholding-tax-entry) | Withholding tax entries |
| [`Withholding Tax Posting Setup`](#withholding-tax-posting-setup) | Withholding tax posting setup: rates and accounts by business and product group |
| [`Withholding Tax Group`](#withholding-tax-group) | Groups that combine several withholding taxes |
| [`Withholding Tax Group Line`](#withholding-tax-group-line) | Components of a withholding tax group |
| [`Wthldg. Tax Bus. Post. Group`](#wthldg-tax-bus-post-group) | Withholding tax business posting groups |
| [`Wthldg. Tax Prod. Post. Group`](#wthldg-tax-prod-post-group) | Withholding tax product posting groups |
| [`Withholding Tax Revenue Types`](#withholding-tax-revenue-types) | Withholding tax revenue types |
| [`WHT Threshold Accumulator`](#wht-threshold-accumulator) | Amounts accumulated toward the threshold by vendor |
| [`Intrastat Report Header`](#intrastat-report-header) | Intrastat report headers |
| [`Intrastat Report Line`](#intrastat-report-line) | Intrastat report lines |
| [`Intrastat Report Setup`](#intrastat-report-setup) | Intrastat setup (single row) |
| [`Intrastat Report Checklist`](#intrastat-report-checklist) | Fields that must be filled in the Intrastat report |
| [`Service Declaration Header`](#service-declaration-header) | EU service declaration headers |
| [`Service Declaration Line`](#service-declaration-line) | EU service declaration lines |
| [`Service Declaration Setup`](#service-declaration-setup) | EU service declaration setup (single row) |
| [`Service Transaction Type`](#service-transaction-type) | Service transaction types |
| [`Statistical Account`](#statistical-account) | Statistical accounts (non-monetary, such as headcount or floor space) |
| [`Statistical Ledger Entry`](#statistical-ledger-entry) | Statistical account entries |
| [`Statistical Acc. Journal Batch`](#statistical-acc-journal-batch) | Statistical journal batches |
| [`Statistical Acc. Journal Line`](#statistical-acc-journal-line) | Unposted statistical journal lines |
| [`Subcontractor Price`](#subcontractor-price) | Subcontractor prices |
| [`Subcontractor WIP Ledger Entry`](#subcontractor-wip-ledger-entry) | Entries for work in process held by subcontractors |
| [`Subc. Prod. Rtng. Comment`](#subc-prod-rtng-comment) | Comments on subcontracted production operations |
| [`Subc. Routing Comment Line`](#subc-routing-comment-line) | Comments on subcontracted routing operations |
| [`Subc. Standard Task Comment`](#subc-standard-task-comment) | Comments on subcontracting standard tasks |
| [`Bank Deposit Header`](#bank-deposit-header) | Open bank deposits (checks and cash deposited together) |
| [`Posted Bank Deposit Header`](#posted-bank-deposit-header) | Posted bank deposit headers |
| [`Posted Bank Deposit Line`](#posted-bank-deposit-line) | Posted bank deposit lines |
| [`Bank Acc. Comment Line`](#bank-acc-comment-line) | Comments on bank deposits |
| [`Payment Practice Header`](#payment-practice-header) | Payment practices report headers |
| [`Payment Practice Line`](#payment-practice-line) | Payment practices report lines |
| [`Payment Practice Data`](#payment-practice-data) | Invoice-level data of the payment practices report |
| [`Payment Period`](#payment-period) | Payment periods (0-30, 31-60 days) |
| [`Automatic Account Header`](#automatic-account-header) | Automatic account groups |
| [`Automatic Account Line`](#automatic-account-line) | Lines of automatic account groups |
| [`Digital Voucher Setup`](#digital-voucher-setup) | Whether attaching vouchers is enforced (single row) |
| [`Digital Voucher Entry Setup`](#digital-voucher-entry-setup) | Voucher requirements by posting type |
| [`Voucher Entry Source Code`](#voucher-entry-source-code) | Source codes that require a voucher |
| [`G/L Entry Review Log`](#gl-entry-review-log) | Log of reviewed G/L entries |
| [`G/L Entry Review Setup`](#gl-entry-review-setup) | Setting for G/L entry reviews (single row) |
| [`Excise Tax Type`](#excise-tax-type) | Excise tax types |
| [`Excise Tax Rate`](#excise-tax-rate) | Excise tax rates |
| [`Excise Tax Item/FA Rate`](#excise-tax-itemfa-rate) | Excise tax rates by item and fixed asset |
| [`Item Excise Tax`](#item-excise-tax) | Excise tax types of an item |
| [`Excise Tax Entry Permission`](#excise-tax-entry-permission) | Item entries the tax type applies to |
| [`VAT Group Calculation`](#vat-group-calculation) | Amounts of the VAT group members |
| [`Data Archive`](#data-archive) | Data archives (records kept before deletion) |
| [`Data Archive Table`](#data-archive-table) | Data of archived tables in JSON format |
| [`Data Archive Media Field`](#data-archive-media-field) | Images and files in the archive |
| [`Master Data Management Setup`](#master-data-management-setup) | Setup for synchronizing master data between companies (single row) |
| [`Master Data Mgt. Coupling`](#master-data-mgt-coupling) | Link between a record in the source company and in this company |
| [`Master Data Mgt. Subscriber`](#master-data-mgt-subscriber) | Companies that receive master data |
| [`Master Data Full Synch. R. Ln.`](#master-data-full-synch-r-ln) | Status of the first full synchronization of master data |
| [`Audit File Export Header`](#audit-file-export-header) | Jobs that create audit files (SAF-T) |
| [`Audit File Export Line`](#audit-file-export-line) | Sections of the audit file |
| [`Audit File`](#audit-file) | Audit files created |
| [`Audit File Export Setup`](#audit-file-export-setup) | Audit file setup (single row) |
| [`Audit File Export Format Setup`](#audit-file-export-format-setup) | Settings of the audit file formats |
| [`Audit Export Data Type Setup`](#audit-export-data-type-setup) | Data types to export to the audit file |
| [`Standard Account`](#standard-account) | Accounts of the official (standard) chart of accounts |
| [`Standard Account Category`](#standard-account-category) | Standard account categories |
| [`G/L Account Mapping Header`](#gl-account-mapping-header) | Headers of mappings to the standard chart of accounts |
| [`G/L Account Mapping Line`](#gl-account-mapping-line) | Standard account that corresponds to the G/L account |
| [`Transaction Storage Setup`](#transaction-storage-setup) | Settings for exporting entries to external storage (single row) |
| [`Transact. Storage Task Entry`](#transact-storage-task-entry) | Jobs that export data to external storage |
| [`Transact. Storage Table Entry`](#transact-storage-table-entry) | Export status to external storage by table |
| [`PowerBI Reports Setup`](#powerbi-reports-setup) | Setup for the ready-made Power BI reports (single row) |
| [`PowerBI Flat Dim. Set Entry`](#powerbi-flat-dim-set-entry) | Dimension sets flattened into one row for Power BI |
| [`Account Category`](#account-category) | Mapping of G/L account categories in Power BI reports |
| [`Working Day`](#working-day) | Working days in the Power BI calendar |
| [`Data Search Setup (Table)`](#data-search-setup-table) | Tables included in data search |
| [`Data Search Setup (Field)`](#data-search-setup-field) | Fields included in data search |
| [`MS - Sales Forecast`](#ms---sales-forecast) | Sales forecasts by item |
| [`MS - Sales Forecast Parameter`](#ms---sales-forecast-parameter) | Parameters the sales forecast was calculated with |
| [`MS - Sales Forecast Setup`](#ms---sales-forecast-setup) | Sales and inventory forecast setup (single row) |
| [`MS - PayPal Standard Account`](#ms---paypal-standard-account) | PayPal payment link accounts |
| [`MS - PayPal Standard Template`](#ms---paypal-standard-template) | PayPal payment link template |
| [`MS - PayPal Transaction`](#ms---paypal-transaction) | Payments reported by PayPal |
| [`PEPPOL 3.0 Setup`](#peppol-30-setup) | PEPPOL 3.0 document format setting (single row) |
| [`Email Logging Setup`](#email-logging-setup) | Settings for logging emails as interactions (single row) |
| [`COHUB Enviroment`](#cohub-enviroment) | Environments connected to Company Hub |
| [`COHUB Company Endpoint`](#cohub-company-endpoint) | Companies in Company Hub |
| [`COHUB Group`](#cohub-group) | Company groups in Company Hub |
| [`COHUB User Task`](#cohub-user-task) | User tasks collected in Company Hub |

## Withholding Tax Entry

Withholding tax entries

> Table number 6788. SQL name: `[COMPANY NAME$Withholding Tax Entry$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Base` | Decimal |  | Withholding tax base |
| `Amount` | Decimal |  | Withholding tax amount |
| `Withholding Tax Calc. Type` | Option |  | Withholding tax calculation type (0 Normal Withholding Tax, 1 Full Withholding Tax) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Bill-to/Pay-to No.` | Code | 20 | Number of the customer billed or the vendor paid |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Closed by Entry No.` | Integer |  | Number of the entry that closed it |
| `Closed` | Boolean |  | No longer open for processing |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Unrealized Amount` | Decimal |  | Unrealized withholding tax amount |
| `Unrealized Base` | Decimal |  | Unrealized withholding tax base |
| `Remaining Unrealized Amount` | Decimal |  | Remaining unrealized withholding tax amount |
| `Remaining Unrealized Base` | Decimal |  | Remaining unrealized withholding tax base |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Transaction Type` | Option |  | Type of transaction or action (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Unreal. Wthldg. Tax Entry No.` | Integer |  | Number of the unrealized withholding tax entry |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Withholding tax product posting group |
| `Base (LCY)` | Decimal |  | Base amount, in local currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Unrealized Amount (LCY)` | Decimal |  | Unrealized withholding tax amount, in local currency |
| `Unrealized Base (LCY)` | Decimal |  | Unrealized withholding tax base, in local currency |
| `Withholding Tax %` | Decimal |  | Withholding tax rate (%) |
| `Rem Unrealized Amount (LCY)` | Decimal |  | Remaining unrealized withholding tax amount, in local currency |
| `Rem Unrealized Base (LCY)` | Decimal |  | Remaining unrealized withholding tax base, in local currency |
| `Withholding Tax Difference` | Decimal |  | Withholding tax difference |
| `Ship-to/Order Address Code` | Code | 10 | Code of the ship-to or order address |
| `Document Date` | Date |  | Date on the document itself |
| `Actual Vendor No.` | Code | 20 | Number of the original vendor |
| `Wthldg. Tax Certificate No.` | Code | 20 | Number of the withholding tax certificate |
| `Void Check` | Boolean |  | Check was voided |
| `Original Document No.` | Code | 20 | First document number |
| `Void Payment Entry No.` | Integer |  | Payment entry that was voided |
| `Wthldg. Tax Report Line No` | Code | 20 | Line number of the withholding tax report |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Applies-to Entry No.` | Integer |  | Number of the entry to apply to |
| `Withholding Tax Revenue Type` | Code | 10 | Withholding tax revenue type |
| `Settled` | Boolean |  | Settled |
| `Payment Amount` | Decimal |  | Payment amount |
| `Reversed by Entry No.` | Integer |  | Number of the entry that reverses this one |
| `Reversed Entry No.` | Integer |  | Number of the entry that was reversed |
| `Reversed` | Boolean |  | The entry has been reversed |
| `Rem Realized Amount` | Decimal |  | Remaining realized withholding tax amount |
| `Rem Realized Amount (LCY)` | Decimal |  | Remaining realized withholding tax amount, in local currency |
| `Rem Realized Base` | Decimal |  | Remaining realized withholding tax base |
| `Rem Realized Base (LCY)` | Decimal |  | Remaining realized withholding tax base, in local currency |
| `Prepayment` | Boolean |  | Prepayment (advance) |
| `Party Type` | Enum |  | Partner type (0 Vendor, 1 Customer, 2 Employee) |
| `Employee No.` | Code | 20 | Number of the employee card |
| `Empl. Ledger Entry No.` | Integer |  | Employee ledger entry number |
| `Calculation Base` | Enum |  | Calculation base (0 Gross, 1 Net (Gross-up)) |
| `Calculation Method` | Enum |  | Calculation method (0 Simple, 1 Compound) |
| `Component Order` | Integer |  | Order of the component |
| `Threshold Base` | Enum |  | Threshold base amount (0 Record/Line, 1 Document, 2 Category in Period, 3 Total in Period) |
| `Threshold Evaluated` | Boolean |  | Threshold was evaluated |
| `Threshold Exceeded` | Boolean |  | Threshold has been exceeded |
| `Period Start Date` | Date |  | Period start |
| `Period End Date` | Date |  | Period end |
| `WHT Group Code` | Code | 20 | Withholding tax group code |
| `Taxable Base Amount` | Decimal |  | Taxable base amount |
| `Threshold Accum. Base Amount` | Decimal |  | Accumulated base for the threshold |
| `Threshold Prod. Post. Group` | Code | 20 | Withholding tax product group the threshold is tracked for |
| `Pymt. Disc. Diff. Base` | Decimal |  | Base of the payment discount difference |
| `Pymt. Disc. Diff. Amount` | Decimal |  | Amount of the payment discount difference |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Bill-to/Pay-to No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Transaction Type = Purchase |
| `Bill-to/Pay-to No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Transaction Type = Sale |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Closed by Entry No.` | [`Withholding Tax Entry`](#withholding-tax-entry) | Matches Entry No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Unreal. Wthldg. Tax Entry No.` | [`Withholding Tax Entry`](#withholding-tax-entry) | Matches Entry No. |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](#wthldg-tax-bus-post-group) | Matches Code |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](#wthldg-tax-prod-post-group) | Matches Code |
| `Ship-to/Order Address Code` | [`Order Address`](03-satici.md#order-address) | Matches Code; Vendor No. = Bill-to/Pay-to No.; when Transaction Type = Purchase |
| `Ship-to/Order Address Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Bill-to/Pay-to No.; when Transaction Type = Sale |
| `Withholding Tax Revenue Type` | [`Withholding Tax Revenue Types`](#withholding-tax-revenue-types) | Matches Code |
| `Reversed by Entry No.` | [`Withholding Tax Entry`](#withholding-tax-entry) | Matches Entry No. |
| `Reversed Entry No.` | [`Withholding Tax Entry`](#withholding-tax-entry) | Matches Entry No. |
| `Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Party Type = Employee |
| `WHT Group Code` | [`Withholding Tax Group`](#withholding-tax-group) | Matches Code |
| `Threshold Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](#wthldg-tax-prod-post-group) | Matches Code |

## Withholding Tax Posting Setup

Withholding tax posting setup: rates and accounts by business and product group

> Table number 6786. SQL name: `[COMPANY NAME$Withholding Tax Posting Setup$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax app).

**Primary key:** `Wthldg. Tax Bus. Post. Group, Wthldg. Tax Prod. Post. Group`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Withholding tax product posting group |
| `Withholding Tax %` | Decimal |  | Withholding tax rate (%) |
| `Prepaid Wthldg. Tax Acc. Code` | Code | 20 | Account for prepaid (withheld) withholding tax |
| `Payable Wthldg. Tax Acc. Code` | Code | 20 | Account for withholding tax payable |
| `Wthldg. Tax Rep Line No Series` | Code | 20 | Number series for withholding tax report lines |
| `Revenue Type` | Code | 10 | Revenue type |
| `Bal. Prepaid Account Type` | Option |  | Balancing account type for prepaid withholding tax (0 Bank Account, 1 G/L Account) |
| `Bal. Prepaid Account No.` | Code | 20 | Balancing account for prepaid withholding tax |
| `Bal. Payable Account Type` | Option |  | Balancing account type for withholding tax payable (0 Bank Account, 1 G/L Account) |
| `Bal. Payable Account No.` | Code | 20 | Balancing account for withholding tax payable |
| `Purch. Wthldg. Tax Adj. Acc No` | Code | 20 | Adjustment account for purchase withholding tax |
| `Sales Wthldg. Tax Adj. Acc No` | Code | 20 | Adjustment account for sales withholding tax |
| `Sequence` | Integer |  | Position in the order |
| `Realized Withholding Tax Type` | Option |  | When the withholding tax is realized (0 blank, 1 Invoice, 2 Payment, 3 Earliest) |
| `Wthldg. Tax Min. Inv. Amount` | Decimal |  | Minimum invoice amount for withholding tax |
| `Wthldg. Tax Calculation Rule` | Option |  | How the minimum amount is compared (0 Less than, 1 Less than or equal to, 2 Equal to, 3 Greater than, 4 Greater than or equal to) |
| `Calculation Base` | Enum |  | Calculation base (0 Gross, 1 Net (Gross-up)) |
| `Calculation Method` | Enum |  | Calculation method (0 Simple, 1 Compound) |
| `WHT Threshold Base` | Enum |  | Basis of the threshold (0 Record/Line, 1 Document, 2 Category in Period, 3 Total in Period) |
| `WHT Threshold Period` | Enum |  | Period the threshold is tracked for (0 blank, 1 Month, 2 Quarter, 3 Year, 4 Fiscal Period) |
| `Tax Amount Above Threshold` | Boolean |  | Withhold only on the amount above the threshold |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](#wthldg-tax-bus-post-group) | Matches Code |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](#wthldg-tax-prod-post-group) | Matches Code |
| `Prepaid Wthldg. Tax Acc. Code` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Payable Wthldg. Tax Acc. Code` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Wthldg. Tax Rep Line No Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Revenue Type` | [`Withholding Tax Revenue Types`](#withholding-tax-revenue-types) | Matches Code |
| `Bal. Prepaid Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Prepaid Account Type = Bank Account |
| `Bal. Prepaid Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Prepaid Account Type = G/L Account |
| `Bal. Payable Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Payable Account Type = Bank Account |
| `Bal. Payable Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Payable Account Type = G/L Account |
| `Purch. Wthldg. Tax Adj. Acc No` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Sales Wthldg. Tax Adj. Acc No` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Withholding Tax Group

Groups that combine several withholding taxes

> Table number 6792. SQL name: `[COMPANY NAME$Withholding Tax Group$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Party Applicability` | Enum |  | Party it applies to (0 Vendor, 1 Customer, 2 Employee) |

## Withholding Tax Group Line

Components of a withholding tax group

> Table number 6793. SQL name: `[COMPANY NAME$Withholding Tax Group Line$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax app).

**Primary key:** `Group Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Group Code` | Code | 20 | Group code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Withholding tax product posting group |
| `Component Order` | Integer |  | Order of the component |
| `Compound Base Includes` | Text | 250 | Earlier components added to the base |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Group Code` | [`Withholding Tax Group`](#withholding-tax-group) | Matches Code |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](#wthldg-tax-prod-post-group) | Matches Code |

## Wthldg. Tax Bus. Post. Group

Withholding tax business posting groups

> Table number 6784. SQL name: `[COMPANY NAME$Wthldg_ Tax Bus_ Post_ Group$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 50 | Text that describes the record |
| `Party Applicability` | Enum |  | Party it applies to (0 Vendor, 1 Customer, 2 Employee) |
| `Jurisdiction Code` | Code | 20 | Authority the sales tax is paid to |
| `Default Certificate Type` | Code | 20 | Default withholding tax certificate type |

## Wthldg. Tax Prod. Post. Group

Withholding tax product posting groups

> Table number 6785. SQL name: `[COMPANY NAME$Wthldg_ Tax Prod_ Post_ Group$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 50 | Text that describes the record |

## Withholding Tax Revenue Types

Withholding tax revenue types

> Table number 6787. SQL name: `[COMPANY NAME$Withholding Tax Revenue Types$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 50 | Text that describes the record |
| `Sequence` | Integer |  | Position in the order |

## WHT Threshold Accumulator

Amounts accumulated toward the threshold by vendor

> Table number 6794. SQL name: `[COMPANY NAME$WHT Threshold Accumulator$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Employee No.` | Code | 20 | Number of the employee card |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Withholding tax product posting group |
| `Threshold Base` | Enum |  | Threshold base amount (0 Record/Line, 1 Document, 2 Category in Period, 3 Total in Period) |
| `Period Start Date` | Date |  | Period start |
| `Period End Date` | Date |  | Period end |
| `Accumulated Base Amount` | Decimal |  | Accumulated base amount |
| `Accumulated WHT Amount` | Decimal |  | Accumulated withholding tax amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](#wthldg-tax-bus-post-group) | Matches Code |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](#wthldg-tax-prod-post-group) | Matches Code |

## Intrastat Report Header

Intrastat report headers

> Table number 4811. SQL name: `[COMPANY NAME$Intrastat Report Header$70912191-3c4c-49fc-a1de-bc6ea1ac9da6]` (Intrastat Core app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Released) |
| `Description` | Text | 100 | Text that describes the record |
| `Reported` | Boolean |  | Reported |
| `Statistics Period` | Code | 10 | Statistics period (YYMM) |
| `Amounts in Add. Currency` | Boolean |  | Amounts are in the additional reporting currency |
| `Currency Identifier` | Code | 10 | Currency identifier |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Arrivals Reported` | Boolean |  | Arrivals have been reported |
| `Dispatches Reported` | Boolean |  | Dispatches have been reported |
| `Type` | Enum |  | Kind of record (0 Purchases, 1 Sales) |
| `Periodicity` | Enum |  | Reporting frequency (0 Month, 1 Quarter, 2 Year) |
| `File Disk No.` | Code | 20 | Number of the file disk |
| `Corrective Entry` | Boolean |  | Corrective entry |
| `EU Service` | Boolean |  | EU service, not goods |
| `Export Date` | Date |  | Date the file was created |
| `Export Time` | Time |  | Time the file was created |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Intrastat Report Line

Intrastat report lines

> Table number 4812. SQL name: `[COMPANY NAME$Intrastat Report Line$70912191-3c4c-49fc-a1de-bc6ea1ac9da6]` (Intrastat Core app).

**Primary key:** `Intrastat No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Intrastat No.` | Code | 20 | Intrastat report number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 Receipt, 1 Shipment) |
| `Date` | Date |  | Date of the record |
| `Tariff No.` | Code | 20 | Customs tariff number |
| `Tariff Description` | Text | 250 | Tariff description |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Item Entry, 2 Job Entry, 3 FA Entry) |
| `Source Entry No.` | Integer |  | Number of the source entry |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Quantity` | Decimal |  | Number of units |
| `Cost Regulation %` | Decimal |  | Cost regulation (%) |
| `Indirect Cost` | Decimal |  | Indirect cost |
| `Statistical Value` | Decimal |  | Statistical value |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Item No.` | Code | 20 | Number of the item card |
| `Item Name` | Text | 100 | Product name |
| `Total Weight` | Decimal |  | Total weight |
| `Supplementary Units` | Boolean |  | Supplementary units are required |
| `Internal Ref. No.` | Text | 10 | Internal reference number |
| `Country/Region of Origin Code` | Code | 10 | Country/region code of origin |
| `Entry/Exit Point` | Code | 10 | Port or airport the goods pass through |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Shpt. Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Partner VAT ID` | Text | 50 | VAT registration number of the partner |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Counterparty` | Boolean |  | Counterparty |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Suppl. Conversion Factor` | Decimal |  | Conversion factor to the supplementary unit |
| `Suppl. Unit of Measure` | Text | 10 | Supplementary unit of measure |
| `Supplementary Quantity` | Decimal |  | Quantity in the supplementary unit |
| `Statistical System` | Enum |  | Statistical system (0 blank, 1 1-Final Destination, 2 2-Temporary Destination, 3 3-Temporary Destination+Transformation, 4 4-Return, 5 5-Return+Transformation) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Source Currency Amount` | Decimal |  | Amount in the source currency |
| `Corrective entry` | Boolean |  | Corrective entry |
| `Group Code` | Code | 10 | Group code |
| `Statistics Period` | Code | 10 | Statistics period (YYMM) |
| `Reference Period` | Code | 10 | Period being corrected |
| `Payment Method` | Code | 10 | Payment method |
| `Corrected Intrastat Report No.` | Code | 20 | Intrastat report being corrected |
| `Country/Region of Payment Code` | Code | 10 | Country/region code where the payment was made |
| `Progressive No.` | Code | 5 | Progressive number |
| `Obligation Level` | Code | 20 | Commitment level |
| `Corrected Document No.` | Code | 20 | Number of the corrected document |
| `Record ID Filter` | Text | 250 | Filter on the RecordID |
| `Intrastat Country/Region Code` | Code | 10 | Intrastat country/region code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Intrastat No.` | [`Intrastat Report Header`](#intrastat-report-header) | Matches No. |
| `Tariff No.` | [`Tariff Number`](08-stok.md#tariff-number) | Matches No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Source Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Matches Entry No.; when Source Type = Item Entry |
| `Source Entry No.` | [`Job Ledger Entry`](12-proje-kaynak.md#job-ledger-entry) | Matches Entry No.; when Source Type = Job Entry |
| `Source Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Matches Entry No.; when Source Type = FA Entry |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No.; when Source Type = Item Entry |
| `Item No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Source Type = FA Entry |
| `Country/Region of Origin Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Shpt. Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Suppl. Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Payment Method` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Country/Region of Payment Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## Intrastat Report Setup

Intrastat setup (single row)

> Table number 4810. SQL name: `[COMPANY NAME$Intrastat Report Setup$70912191-3c4c-49fc-a1de-bc6ea1ac9da6]` (Intrastat Core app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Report Receipts` | Boolean |  | Report receipts |
| `Report Shipments` | Boolean |  | Report shipments |
| `Default Trans. - Purchase` | Code | 10 | Default transaction type for purchases |
| `Default Trans. - Return` | Code | 10 | Default transaction type for returns |
| `Intrastat Contact Type` | Enum |  | Type of the contact responsible for the report (0 blank, 1 Contact, 2 Vendor) |
| `Intrastat Contact No.` | Code | 20 | Number of the contact responsible for the report |
| `Cust. VAT No. on File` | Enum |  | How the customer VAT number is written in the file (0 VAT Reg. No., 1 EU Country Code + VAT Reg. No, 2 VAT Reg. No. Without EU Country Code) |
| `Vend. VAT No. on File` | Enum |  | How the vendor VAT number is written in the file (0 VAT Reg. No., 1 EU Country Code + VAT Reg. No, 2 VAT Reg. No. Without EU Country Code) |
| `Company VAT No. on File` | Enum |  | How the company VAT number is written in the file (0 VAT Reg. No., 1 EU Country Code + VAT Reg. No, 2 VAT Reg. No. Without EU Country Code) |
| `Default Trans. Spec. Code` | Code | 10 | Default transaction specification code |
| `Default Trans. Spec. Ret. Code` | Code | 10 | Default transaction specification code for returns |
| `Intrastat Nos.` | Code | 20 | Number series for Intrastat reports |
| `Split Files` | Boolean |  | Write receipts and shipments to separate files |
| `Zip Files` | Boolean |  | Compress the files (zip) |
| `Data Exch. Def. Code` | Code | 20 | Data exchange definition code |
| `Data Exch. Def. Name` | Text | 100 | Name of the data exchange definition; FlowField, not in SQL, calculated from Data Exch. Def |
| `Data Exch. Def. Code - Receipt` | Code | 20 | Code of the data definition for the receipts file |
| `Data Exch. Def. Name - Receipt` | Text | 100 | Name of the data definition for the receipts file; FlowField, not in SQL, calculated from Data Exch. Def |
| `Data Exch. Def. Code - Shpt.` | Code | 20 | Code of the data definition for the shipments file |
| `Data Exch. Def. Name - Shpt.` | Text | 100 | Name of the data definition for the shipments file; FlowField, not in SQL, calculated from Data Exch. Def |
| `Shipments Based On` | Enum |  | Address the shipment country is taken from (0 Sell-to Country, 1 Bill-to Country, 2 Ship-to Country) |
| `Def. Private Person VAT No.` | Text | 50 | Default VAT registration number for private persons |
| `Def. 3-Party Trade VAT No.` | Text | 50 | Default VAT registration number for 3-party trade |
| `Def. VAT for Unknown State` | Text | 50 | Default VAT registration number when the status is unknown |
| `Def. Country/Region Code` | Code | 10 | Default country/region code; FlowField, not in SQL, calculated from Company Information |
| `Suppl. Units Weight` | Enum |  | Weight reporting for items with a supplementary unit (0 blank, 1 Weight) |
| `Get Partner VAT For` | Enum |  | Flow for which the partner's VAT number is required (0 Shipment, 1 Receipt, 2 Both) |
| `Include Drop Shipment` | Boolean |  | Include drop shipments |
| `Def. Country Code for Item Tr.` | Enum |  | Default country code for tracked items (0 blank, 1 Purchase Header) |
| `Sales VAT No. Based On` | Enum |  | Partner the VAT number is taken from for sales (0 Sell-to Customer, 1 Bill-to Customer, 2 Document) |
| `Purchase VAT No. Based On` | Enum |  | Partner the VAT number is taken from for purchases (0 Buy-from Vendor, 1 Pay-to Vendor, 2 Document) |
| `Project VAT No. Based On` | Enum |  | Partner the VAT number is taken from for projects (0 Sell-to Customer, 1 Bill-to Customer) |
| `Sales Intrastat Info Based On` | Enum |  | Address or partner that Intrastat data is based on for sales (0 Sell-to Customer, 1 Bill-to Customer) |
| `Purch. Intrastat Info Based On` | Enum |  | Address or partner that Intrastat data is based on for purchases (0 Buy-from Vendor, 1 Pay-to Vendor) |
| `Transaction Type Mandatory` | Boolean |  | Transaction type is mandatory |
| `Transaction Spec. Mandatory` | Boolean |  | Transaction specification is mandatory |
| `Transport Method Mandatory` | Boolean |  | Transport method is mandatory |
| `Shipment Method Mandatory` | Boolean |  | Shipment method is mandatory |
| `Max. No. of Lines in File` | Integer |  | Maximum number of lines in the file |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Default Trans. - Purchase` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Default Trans. - Return` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Intrastat Contact No.` | [`Contact`](16-crm.md#contact) | Matches No.; when Intrastat Contact Type = Contact |
| `Intrastat Contact No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Intrastat Contact Type = Vendor |
| `Default Trans. Spec. Code` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Default Trans. Spec. Ret. Code` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Intrastat Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Data Exch. Def. Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Matches Code |
| `Data Exch. Def. Code - Receipt` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Matches Code |
| `Data Exch. Def. Code - Shpt.` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Matches Code |

## Intrastat Report Checklist

Fields that must be filled in the Intrastat report

> Table number 4813. SQL name: `[COMPANY NAME$Intrastat Report Checklist$70912191-3c4c-49fc-a1de-bc6ea1ac9da6]` (Intrastat Core app).

**Primary key:** `Field No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Field No.` | Integer |  | Number of the field in its table |
| `Field Name` | Text | 250 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Filter Expression` | Text | 1024 | Filter expression |
| `Record View String` | Text | 1024 | Stored filter |
| `Reversed Filter Expression` | Boolean |  | Apply the reverse of the filter |
| `Must Be Blank For Filter Expr.` | Text | 1024 | Filter for the case where the field must be blank |
| `Must Be Blank Rec. View String` | Text | 1024 | Stored filter for the case where the field must be blank |

## Service Declaration Header

EU service declaration headers

> Table number 5023. SQL name: `[COMPANY NAME$Service Declaration Header$e2ae191d-8829-44c3-a373-3749a2742d4d]` (Service Declaration app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Config. Code` | Code | 20 | Configuration code |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Created Date-Time` | DateTime |  | Date and time created |
| `Reported` | Boolean |  | Reported |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Released) |
| `Export Date` | Date |  | Date the file was created |
| `Export Time` | Time |  | Time the file was created |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Config. Code` | [`VAT Reports Configuration`](17-kdv-vergi.md#vat-reports-configuration) | Matches VAT Report Version |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Service Declaration Line

EU service declaration lines

> Table number 5024. SQL name: `[COMPANY NAME$Service Declaration Line$e2ae191d-8829-44c3-a373-3749a2742d4d]` (Service Declaration app).

**Primary key:** `Service Declaration No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Service Declaration No.` | Code | 20 | Service declaration number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Service Transaction Code` | Code | 20 | Service transaction type code |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Sales Amount` | Decimal |  | Sales amount |
| `Purchase Amount` | Decimal |  | Purchase amount |
| `Sales Amount (LCY)` | Decimal |  | Sales amount, in local currency |
| `Purchase Amount (LCY)` | Decimal |  | Purchase amount, in local currency |
| `Item Charge No.` | Code | 20 | Item charge such as freight or insurance |
| `VAT Reg. No.` | Text | 50 | Tax registration number |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Service Declaration No.` | [`Service Declaration Header`](#service-declaration-header) | Matches No. |
| `Service Transaction Code` | [`Service Transaction Type`](#service-transaction-type) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Item Charge No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No. |

## Service Declaration Setup

EU service declaration setup (single row)

> Table number 5010. SQL name: `[COMPANY NAME$Service Declaration Setup$e2ae191d-8829-44c3-a373-3749a2742d4d]` (Service Declaration app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Integer |  | Primary key (the table has a single row, the value is blank) |
| `Declaration No. Series` | Code | 20 | Number series for service declarations |
| `Report Item Charges` | Boolean |  | Report item charges |
| `Sell-To/Bill-To Customer No.` | Enum |  | Field the customer is taken from (0 Bill-to/Pay-to No., 1 Sell-to/Buy-from No.) |
| `Buy-From/Pay-To Vendor No.` | Enum |  | Field the vendor is taken from (0 Bill-to/Pay-to No., 1 Sell-to/Buy-from No.) |
| `Data Exch. Def. Code` | Code | 20 | Data exchange definition code |
| `Enable VAT Registration No.` | Boolean |  | Use the VAT registration number |
| `Enable Serv. Trans. Types` | Boolean |  | Use service transaction types |
| `Show Serv. Decl. Overview` | Boolean |  | Show the service declaration overview |
| `Cust. VAT Reg. No. Type` | Enum |  | Format of the customer VAT registration number (0 VAT Reg. No., 1 Country Code + VAT Reg. No., 2 VAT Reg. No. Without Country Code) |
| `Vend. VAT Reg. No. Type` | Enum |  | Format of the vendor VAT registration number (0 VAT Reg. No., 1 Country Code + VAT Reg. No., 2 VAT Reg. No. Without Country Code) |
| `Def. Private Person VAT No.` | Text | 50 | Default VAT registration number for private persons |
| `Def. Customer/Vendor VAT No.` | Text | 50 | Default customer/vendor VAT registration number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Declaration No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Data Exch. Def. Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Matches Code |

## Service Transaction Type

Service transaction types

> Table number 5011. SQL name: `[COMPANY NAME$Service Transaction Type$e2ae191d-8829-44c3-a373-3749a2742d4d]` (Service Declaration app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 250 | Text that describes the record |

## Statistical Account

Statistical accounts (non-monetary, such as headcount or floor space)

> Table number 2632. SQL name: `[COMPANY NAME$Statistical Account$ea130081-c669-460f-a5f4-5dde14f03131]` (Statistical Accounts app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Balance at Date` | Decimal |  | Balance at date; FlowField, not in SQL, calculated from Statistical Ledger Entry |
| `Net Change` | Decimal |  | Net change in the period; FlowField, not in SQL, calculated from Statistical Ledger Entry |
| `Balance` | Decimal |  | Balance; FlowField, not in SQL, calculated from Statistical Ledger Entry |
| `Dimension Set ID Filter` | Integer |  | Filter on dimension set numbers; FlowFilter, not in SQL |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |

## Statistical Ledger Entry

Statistical account entries

> Table number 2633. SQL name: `[COMPANY NAME$Statistical Ledger Entry$ea130081-c669-460f-a5f4-5dde14f03131]` (Statistical Accounts app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Statistical Account No.` | Code | 20 | Statistical account number |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Reversed` | Boolean |  | The entry has been reversed |
| `Reversed by Entry No.` | Integer |  | Number of the entry that reverses this one |
| `Reversed Entry No.` | Integer |  | Number of the entry that was reversed |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8; FlowField, not in SQL, calculated from Dimension Set Entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Statistical Account No.` | [`Statistical Account`](#statistical-account) | Matches No. |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Reversed by Entry No.` | [`Statistical Ledger Entry`](#statistical-ledger-entry) | Matches Entry No. |
| `Reversed Entry No.` | [`Statistical Ledger Entry`](#statistical-ledger-entry) | Matches Entry No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Statistical Acc. Journal Batch

Statistical journal batches

> Table number 2630. SQL name: `[COMPANY NAME$Statistical Acc_ Journal Batch$ea130081-c669-460f-a5f4-5dde14f03131]` (Statistical Accounts app).

**Primary key:** `Journal Template Name, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Statistical Account No.` | Code | 20 | Statistical account number |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Statistical Acc. Journal Line |
| `Statistical Account Name` | Text | 100 | Statistical account name; FlowField, not in SQL, calculated from Statistical Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Statistical Account No.` | [`Statistical Account`](#statistical-account) | Matches No. |

## Statistical Acc. Journal Line

Unposted statistical journal lines

> Table number 2631. SQL name: `[COMPANY NAME$Statistical Acc_ Journal Line$ea130081-c669-460f-a5f4-5dde14f03131]` (Statistical Accounts app).

**Primary key:** `Journal Template Name, Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Statistical Account No.` | Code | 20 | Statistical account number |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Description` | Text | 100 | Text that describes the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Change` | Decimal |  | Change in the amount; FlowField, not in SQL, calculated from Statistical Acc. Journal Line |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Statistical Account Name` | Text | 100 | Statistical account name; FlowField, not in SQL, calculated from Statistical Account |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Statistical Account No.` | [`Statistical Account`](#statistical-account) | Matches No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Subcontractor Price

Subcontractor prices

> Table number 20500. SQL name: `[COMPANY NAME$Subcontractor Price$1f32a50d-0057-4b95-b5df-cc04d7e89470]` (Subcontracting app).

**Primary key:** `Vendor No., Item No., Work Center No., Variant Code, Standard Task Code, Starting Date, Unit of Measure Code, Minimum Quantity, Currency Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Item No.` | Code | 20 | Number of the item card |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Standard Task Code` | Code | 10 | Standard task the operation is based on |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Minimum Quantity` | Decimal |  | Smallest quantity it applies to |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Minimum Amount` | Decimal |  | Minimum amount |
| `Ending Date` | Date |  | Last day it is valid or takes place |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Standard Task Code` | [`Standard Task`](10-uretim.md#standard-task) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Subcontractor WIP Ledger Entry

Entries for work in process held by subcontractors

> Table number 20560. SQL name: `[COMPANY NAME$Subcontractor WIP Ledger Entry$1f32a50d-0057-4b95-b5df-cc04d7e89470]` (Subcontracting app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Entry Type` | Enum |  | Entry type (0 Positive Adjustment, 1 Negative Adjustment) |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Base Unit of Measure` | Code | 10 | Unit the inventory is kept in |
| `Document Type` | Enum |  | Type of document the record belongs to (0 Transfer Order, 1 Adjustment (Manual), 2 Adjustment (Finish Prod Order)) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Prod. Order Status` | Enum |  | Production order status (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Prod. Order Line No.` | Integer |  | Production order line number |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |
| `Operation No.` | Code | 10 | Step in the routing |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `In Transit` | Boolean |  | In transit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Base Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No.; Status = Prod. Order Status |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Status = Prod. Order Status; Prod. Order No. = Prod. Order No. |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Routing Reference No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Routing Reference No.; Status = Prod. Order Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Status = Prod. Order Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |

## Subc. Prod. Rtng. Comment

Comments on subcontracted production operations

> Table number 20574. SQL name: `[COMPANY NAME$Subc_ Prod_ Rtng_ Comment$1f32a50d-0057-4b95-b5df-cc04d7e89470]` (Subcontracting app).

**Primary key:** `Status, Prod. Order No., Routing Reference No., Routing No., Operation No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Status` | Enum |  | Stage the record is in (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Operation No.` | Code | 10 | Step in the routing |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No.; Status = Status |
| `Routing Reference No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Routing Reference No.; Status = Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No.; Operation No. = Operation No. |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Status = Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |

## Subc. Routing Comment Line

Comments on subcontracted routing operations

> Table number 20573. SQL name: `[COMPANY NAME$Subc_ Routing Comment Line$1f32a50d-0057-4b95-b5df-cc04d7e89470]` (Subcontracting app).

**Primary key:** `Routing No., Version Code, Operation No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Version Code` | Code | 20 | Code of the version |
| `Operation No.` | Code | 10 | Step in the routing |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Version Code` | [`Routing Version`](10-uretim.md#routing-version) | Matches Version Code; Routing No. = Routing No. |
| `Operation No.` | [`Routing Line`](10-uretim.md#routing-line) | Matches Operation No.; Routing No. = Routing No.; Version Code = Version Code |

## Subc. Standard Task Comment

Comments on subcontracting standard tasks

> Table number 20572. SQL name: `[COMPANY NAME$Subc_ Standard Task Comment$1f32a50d-0057-4b95-b5df-cc04d7e89470]` (Subcontracting app).

**Primary key:** `Standard Task Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Standard Task Code` | Code | 10 | Standard task the operation is based on |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Standard Task Code` | [`Standard Task`](10-uretim.md#standard-task) | Matches Code |

## Bank Deposit Header

Open bank deposits (checks and cash deposited together)

> Table number 1690. SQL name: `[COMPANY NAME$Bank Deposit Header$7a129d06-5fd6-4fb6-b82b-0bf539c779d0]` (Bank Deposits app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Total Deposit Amount` | Decimal |  | Total amount deposited |
| `Document Date` | Date |  | Date on the document itself |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Bank Acc. Posting Group` | Code | 20 | Bank account posting group |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `No. Printed` | Integer |  | Number of times printed |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Bank Acc. Comment Line |
| `Total Deposit Lines` | Decimal |  | Total of the lines; FlowField, not in SQL, calculated from Gen. Journal Line |
| `Post as Lump Sum` | Boolean |  | Post as a lump sum |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Bank Acc. Posting Group` | [`Bank Account Posting Group`](04-banka-odeme.md#bank-account-posting-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Posted Bank Deposit Header

Posted bank deposit headers

> Table number 1691. SQL name: `[COMPANY NAME$Posted Bank Deposit Header$7a129d06-5fd6-4fb6-b82b-0bf539c779d0]` (Bank Deposits app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Total Deposit Amount` | Decimal |  | Total amount deposited |
| `Document Date` | Date |  | Date on the document itself |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Bank Acc. Posting Group` | Code | 20 | Bank account posting group |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `No. Printed` | Integer |  | Number of times printed |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Bank Acc. Comment Line |
| `Total Deposit Lines` | Decimal |  | Total of the lines; FlowField, not in SQL, calculated from Posted Bank Deposit Line |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Bank Acc. Posting Group` | [`Bank Account Posting Group`](04-banka-odeme.md#bank-account-posting-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Posted Bank Deposit Line

Posted bank deposit lines

> Table number 1692. SQL name: `[COMPANY NAME$Posted Bank Deposit Line$7a129d06-5fd6-4fb6-b82b-0bf539c779d0]` (Bank Deposits app).

**Primary key:** `Bank Deposit No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Bank Deposit No.` | Code | 20 | Bank deposit number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Account Type` | Enum |  | Account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Document Date` | Date |  | Date on the document itself |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Bank Account Ledger Entry No.` | Integer |  | Number of the bank account ledger entry |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Deposit No.` | [`Posted Bank Deposit Header`](#posted-bank-deposit-header) | Matches No. |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Account Type = G/L Account |
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Account Type = Bank Account |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Account Type = IC Partner |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code; when Account Type = Customer |
| `Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Matches Code; when Account Type = Vendor |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Bank Account Ledger Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Matches Entry No. |
| `Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No.; when Account Type = G/L Account |
| `Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Matches Entry No.; when Account Type = Customer |
| `Entry No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Matches Entry No.; when Account Type = Vendor |
| `Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Matches Entry No.; when Account Type = Bank Account |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Bank Acc. Comment Line

Comments on bank deposits

> Table number 1693. SQL name: `[COMPANY NAME$Bank Acc_ Comment Line$7a129d06-5fd6-4fb6-b82b-0bf539c779d0]` (Bank Deposits app).

**Primary key:** `Table Name, Bank Account No., No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Name` | Option |  | Name of the table referred to (0 Bank Rec., 1 Posted Bank Rec., 2 Bank Deposit Header, 3 Posted Bank Deposit Header) |
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No. |
| `No.` | [`Bank Acc. Reconciliation`](04-banka-odeme.md#bank-acc-reconciliation) | Matches Statement No.; Bank Account No. = Bank Account No.; when Table Name = Bank Rec. |
| `No.` | [`Bank Account Statement`](04-banka-odeme.md#bank-account-statement) | Matches Statement No.; Bank Account No. = Bank Account No.; when Table Name = Posted Bank Rec. |
| `No.` | [`Bank Deposit Header`](#bank-deposit-header) | Matches No.; when Table Name = Bank Deposit Header |
| `No.` | [`Posted Bank Deposit Header`](#posted-bank-deposit-header) | Matches No.; when Table Name = Posted Bank Deposit Header |

## Payment Practice Header

Payment practices report headers

> Table number 687. SQL name: `[COMPANY NAME$Payment Practice Header$64977288-facd-4b48-aaaa-bb0e288edfb3]` (Payment Practices app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Aggregation Type` | Enum |  | Grouped by (1 Period, 2 Company Size) |
| `Header Type` | Enum |  | Scope of the record (1 Vendor, 2 Customer, 3 Vendor+Customer) |
| `Average Agreed Payment Period` | Integer |  | Agreed average payment period |
| `Average Actual Payment Period` | Integer |  | Actual average payment period |
| `Pct Paid on Time` | Decimal |  | Paid on time (%) |
| `Generated On` | DateTime |  | Date created |
| `Generated By` | Code | 20 | User who created it |
| `Lines Exist` | Boolean |  | Has lines; FlowField, not in SQL, calculated from Payment Practice Line |
| `Modified Manually` | Boolean |  | Changed manually |
| `Reporting Scheme` | Enum |  | Reporting scheme (0 Standard, 1 Dispute & Retention, 2 Small Business) |
| `Total Number of Payments` | Integer |  | Total number of payments |
| `Total Amount of Payments` | Decimal |  | Total amount of payments |
| `Total Amt. of Overdue Payments` | Decimal |  | Total amount of overdue payments |
| `Pct Overdue Due to Dispute` | Decimal |  | Overdue because of disputes (%) |
| `Mode Payment Time` | Integer |  | Most common payment time |
| `Mode Payment Time Min.` | Integer |  | Most common payment time (minimum) |
| `Mode Payment Time Max.` | Integer |  | Most common payment time (maximum) |
| `Median Payment Time` | Decimal |  | Median payment time |
| `80th Percentile Payment Time` | Integer |  | Time in which 80% of payments are made |
| `95th Percentile Payment Time` | Integer |  | Time in which 95% of payments are made |
| `Pct Peppol Enabled` | Decimal |  | Share of vendors using Peppol (%) |
| `Pct Small Business Payments` | Decimal |  | Share of payments to small businesses (%) |

## Payment Practice Line

Payment practices report lines

> Table number 688. SQL name: `[COMPANY NAME$Payment Practice Line$64977288-facd-4b48-aaaa-bb0e288edfb3]` (Payment Practices app).

**Primary key:** `Header No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Header No.` | Integer |  | Header number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Aggregation Type` | Enum |  | Grouped by (1 Period, 2 Company Size) |
| `Source Type` | Enum |  | Type of record it comes from (1 Vendor, 2 Customer, 3 Vendor+Customer) |
| `Company Size Code` | Code | 20 | Company size code |
| `Payment Period Code` | Code | 20 | Payment period code |
| `Average Agreed Payment Period` | Integer |  | Agreed average payment period |
| `Average Actual Payment Period` | Integer |  | Actual average payment period |
| `Pct Paid on Time` | Decimal |  | Paid on time (%) |
| `Pct Paid in Period` | Decimal |  | Invoices paid in the period (%) |
| `Pct Paid in Period (Amount)` | Decimal |  | Amount paid in the period (%) |
| `Payment Period Description` | Text | 250 | Description of the payment period |
| `Modified Manually` | Boolean |  | Changed manually |
| `Invoice Count` | Integer |  | Number of invoices |
| `Invoice Value` | Decimal |  | Invoice amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Header No.` | [`Payment Practice Header`](#payment-practice-header) | Matches No. |

## Payment Practice Data

Invoice-level data of the payment practices report

> Table number 686. SQL name: `[COMPANY NAME$Payment Practice Data$64977288-facd-4b48-aaaa-bb0e288edfb3]` (Payment Practices app).

**Primary key:** `Header No., Invoice Entry No., Source Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Header No.` | Integer |  | Header number |
| `Invoice Entry No.` | Integer |  | Number of the invoice entry |
| `Source Type` | Enum |  | Type of record it comes from (1 Vendor, 2 Customer, 3 Vendor+Customer) |
| `Pmt. Entry No.` | Integer |  | Payment entry number |
| `Invoice Posting Date` | Date |  | Posting date of the invoice |
| `Invoice Received Date` | Date |  | Date the invoice was received |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Pmt. Posting Date` | Date |  | Posting date of the payment |
| `Invoice Is Open` | Boolean |  | Invoice is open |
| `Invoice Doc. No.` | Code | 20 | Invoice document number |
| `CV No.` | Code | 20 | Number of the customer or vendor |
| `Inv. External Document No.` | Code | 35 | External document number of the invoice |
| `Company Size Code` | Code | 20 | Company size code |
| `Agreed Payment Days` | Integer |  | Agreed payment days |
| `Actual Payment Days` | Integer |  | Actual payment days |
| `Invoice Amount` | Decimal |  | Invoice amount |
| `Dispute Status` | Code | 10 | Whether the invoice is disputed |
| `Overdue Due to Dispute` | Boolean |  | Overdue because of a dispute |
| `SCF Payment Date` | Date |  | Supply chain finance payment date |

## Payment Period

Payment periods (0-30, 31-60 days)

> Table number 685. SQL name: `[COMPANY NAME$Payment Period$64977288-facd-4b48-aaaa-bb0e288edfb3]` (Payment Practices app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Days From` | Integer |  | First day of the range |
| `Days To` | Integer |  | Last day of the range |
| `Description` | Text | 250 | Text that describes the record |

## Automatic Account Header

Automatic account groups

> Table number 4850. SQL name: `[COMPANY NAME$Automatic Account Header$639580c8-7356-11ed-a1eb-0242ac120002]` (Automatic Account Codes app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 10 | Number that identifies the record |
| `Description` | Text | 50 | Text that describes the record |
| `Balance` | Decimal |  | Balance; FlowField, not in SQL, calculated from Automatic Account Line |

## Automatic Account Line

Lines of automatic account groups

> Table number 4851. SQL name: `[COMPANY NAME$Automatic Account Line$639580c8-7356-11ed-a1eb-0242ac120002]` (Automatic Account Codes app).

**Primary key:** `Automatic Acc. No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Automatic Acc. No.` | Code | 10 | Number of the automatic account group |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Allocation %` | Decimal |  | Allocation percentage |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Description` | Text | 100 | Text that describes the record; FlowField, not in SQL, calculated from G/L Account |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Automatic Acc. No.` | [`Automatic Account Header`](#automatic-account-header) | Matches No. |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Digital Voucher Setup

Whether attaching vouchers is enforced (single row)

> Table number 5581. SQL name: `[COMPANY NAME$Digital Voucher Setup$e2ae191d-8829-44c3-a373-3749a2742d4e]` (Enforced Digital Vouchers app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Boolean |  | Primary key (the table has a single row) |
| `Enabled` | Boolean |  | In use at the moment |

## Digital Voucher Entry Setup

Voucher requirements by posting type

> Table number 5579. SQL name: `[COMPANY NAME$Digital Voucher Entry Setup$e2ae191d-8829-44c3-a373-3749a2742d4e]` (Enforced Digital Vouchers app).

**Primary key:** `Entry Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry Type` | Enum |  | Entry type (0 blank, 1 Sales Document, 2 Purchase Document, 3 General Journal, 4 Sales Journal, 5 Purchase Journal) |
| `Check Type` | Enum |  | Check type (0 No Check, 1 Attachment, 2 Attachment or Note, 3 E-Document) |
| `Generate Automatically` | Boolean |  | Generate the document automatically |
| `Skip If Manually Added` | Boolean |  | Skip if one was attached manually |
| `Consider Blank Doc. Type` | Boolean |  | Check entries with a blank document type as well |

## Voucher Entry Source Code

Source codes that require a voucher

> Table number 5580. SQL name: `[COMPANY NAME$Voucher Entry Source Code$e2ae191d-8829-44c3-a373-3749a2742d4e]` (Enforced Digital Vouchers app).

**Primary key:** `Entry Type, Source Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry Type` | Enum |  | Entry type (0 blank, 1 Sales Document, 2 Purchase Document, 3 General Journal, 4 Sales Journal, 5 Purchase Journal) |
| `Source Code` | Code | 10 | Code of the process that created the entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |

## G/L Entry Review Log

Log of reviewed G/L entries

> Table number 22218. SQL name: `[COMPANY NAME$G_L Entry Review Log$87990153-0e35-4e5d-ba61-2e93077d1699]` (Review General Ledger Entries app).

**Primary key:** `Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `G/L Entry No.` | Integer |  | Entry in the general ledger |
| `Reviewed Identifier` | Integer |  | Review identifier |
| `Reviewed By` | Code | 50 | User who reviewed it |
| `Reviewed Amount` | Decimal |  | Amount reviewed |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Reviewed At` | DateTime |  | Time reviewed |

## G/L Entry Review Setup

Setting for G/L entry reviews (single row)

> Table number 22217. SQL name: `[COMPANY NAME$G_L Entry Review Setup$87990153-0e35-4e5d-ba61-2e93077d1699]` (Review General Ledger Entries app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `GLEntryReviewer` | Enum |  | App that reviews the entries |

## Excise Tax Type

Excise tax types

> Table number 7412. SQL name: `[COMPANY NAME$Excise Tax Type$a7bd3b4e-5469-4185-88b5-06745dd4c153]` (Excise Taxes app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Tax Basis` | Enum |  | Measure the tax is calculated on (0 Weight, 1 Sugar Content, 2 Active Content, 3 Volume, 4 Pure Alcohol (ABV), 5 Quantity) |
| `Enabled` | Boolean |  | In use at the moment |
| `Report Caption` | Text | 50 | Name of the report object |
| `Bonded Location Treatment` | Enum |  | Treatment at bonded locations (0 Ignore, 1 Suspend) |

## Excise Tax Rate

Excise tax rates

> Table number 7416. SQL name: `[COMPANY NAME$Excise Tax Rate$a7bd3b4e-5469-4185-88b5-06745dd4c153]` (Excise Taxes app).

**Primary key:** `Excise Tax Type Code, Source Type, Source No., Item Category Code, Effective From Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Excise Tax Type Code` | Code | 20 | Excise tax type code |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Item, 2 Fixed Asset) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Excise Duty` | Decimal |  | Tax amount per unit |
| `Effective From Date` | Date |  | Date it takes effect |
| `Description` | Text | 100 | Text that describes the record |
| `Excise Calculation Type` | Enum |  | Calculation method (0 Specific - per unit, 1 Ad valorem, 2 Hybrid) |
| `Excise Duty %` | Decimal |  | Tax rate (%) |
| `Item Category Code` | Code | 20 | Category the item belongs to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Excise Tax Type Code` | [`Excise Tax Type`](#excise-tax-type) | Matches Code |
| `Source No.` | [`Item`](08-stok.md#item) | Matches No.; when Source Type = Item |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Source Type = Fixed Asset |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code |

## Excise Tax Item/FA Rate

Excise tax rates by item and fixed asset

> Table number 7413. SQL name: `[COMPANY NAME$Excise Tax Item_FA Rate$a7bd3b4e-5469-4185-88b5-06745dd4c153]` (Excise Taxes app).

**Primary key:** `Excise Tax Type Code, Source Type, Source No., Effective From Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Excise Tax Type Code` | Code | 20 | Excise tax type code |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Item, 2 Fixed Asset) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Excise Duty` | Decimal |  | Tax amount per unit |
| `Effective From Date` | Date |  | Date it takes effect |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Excise Tax Type Code` | [`Excise Tax Type`](#excise-tax-type) | Matches Code |
| `Source No.` | [`Item`](08-stok.md#item) | Matches No.; when Source Type = Item |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Source Type = Fixed Asset |

## Item Excise Tax

Excise tax types of an item

> Table number 7415. SQL name: `[COMPANY NAME$Item Excise Tax$a7bd3b4e-5469-4185-88b5-06745dd4c153]` (Excise Taxes app).

**Primary key:** `Item No., Excise Tax Type Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Excise Tax Type Code` | Code | 20 | Excise tax type code |
| `Quantity for Excise Tax` | Decimal |  | Taxable quantity |
| `Excise Unit of Measure Code` | Code | 10 | Unit of measure for the taxable quantity |
| `Excise Tax Type Description` | Text | 100 | Description of the tax type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Excise Tax Type Code` | [`Excise Tax Type`](#excise-tax-type) | Matches Code |
| `Excise Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## Excise Tax Entry Permission

Item entries the tax type applies to

> Table number 7414. SQL name: `[COMPANY NAME$Excise Tax Entry Permission$a7bd3b4e-5469-4185-88b5-06745dd4c153]` (Excise Taxes app).

**Primary key:** `Excise Tax Type Code, Excise Entry Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Excise Tax Type Code` | Code | 20 | Excise tax type code |
| `Excise Entry Type` | Enum |  | Item entry type that triggers the tax (0 blank, 1 Purchase, 2 Sales, 3 Positive Adjustment, 4 Negative Adjustment, 5 Output, 6 Assembly Output, 7 Transfer Shipment, 8 Transfer Receipt, 9 Consumption) |
| `Allowed` | Boolean |  | Allowed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Excise Tax Type Code` | [`Excise Tax Type`](#excise-tax-type) | Matches Code |

## VAT Group Calculation

Amounts of the VAT group members

> Table number 4701. SQL name: `[COMPANY NAME$VAT Group Calculation$c50a4bf0-db51-4ad2-88d5-fe2287da0eb8]` (VAT Group Management app).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | Identification number |
| `VAT Group Submission No.` | Code | 20 | VAT group submission number |
| `VAT Group Submission ID` | Guid |  | VAT group submission ID |
| `VAT Report No.` | Code | 20 | VAT report it belongs to |
| `Group Member Name` | Text | 250 | Name of the group member |
| `Box No.` | Text | 30 | Box number on the return |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Submitted On` | DateTime |  | Time it was sent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VAT Report No.` | [`VAT Report Header`](17-kdv-vergi.md#vat-report-header) | Matches No. |

## Data Archive

Data archives (records kept before deletion)

> Table number 600. SQL name: `[COMPANY NAME$Data Archive$7819d79d-feea-4f09-bbed-5bbaca4bf323]` (Data Archive app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Description` | Text | 80 | Text that describes the record |
| `No. of Tables` | Integer |  | Number of tables; FlowField, not in SQL, calculated from Data Archive Table |
| `No. of Records` | Integer |  | Number of records; FlowField, not in SQL, calculated from Data Archive Table |
| `Created by User` | Text | 50 | User who created it; FlowField, not in SQL, calculated from User |

## Data Archive Table

Data of archived tables in JSON format

> Table number 601. SQL name: `[COMPANY NAME$Data Archive Table$7819d79d-feea-4f09-bbed-5bbaca4bf323]` (Data Archive app).

**Primary key:** `Data Archive Entry No., Table No., Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Data Archive Entry No.` | Integer |  | Archive entry number |
| `Table No.` | Integer |  | Number of the table referred to |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Table Name` | Text | 80 | Name of the table referred to; FlowField, not in SQL, calculated from Table Metadata |
| `Table Fields (json)` | Media |  | Field list of the table (JSON) |
| `Created On` | DateTime |  | Date and time created |
| `Description` | Text | 80 | Text that describes the record |
| `Table Data (json)` | Media |  | Records of the table (JSON) |
| `No. of Records` | Integer |  | Number of records |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Archive Entry No.` | [`Data Archive`](#data-archive) | Matches Entry No. |

## Data Archive Media Field

Images and files in the archive

> Table number 602. SQL name: `[COMPANY NAME$Data Archive Media Field$7819d79d-feea-4f09-bbed-5bbaca4bf323]` (Data Archive app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Data Archive Entry No.` | Integer |  | Archive entry number |
| `Table No.` | Integer |  | Number of the table referred to |
| `Field Content` | Media |  | Media content |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Archive Entry No.` | [`Data Archive`](#data-archive) | Matches Entry No. |

## Master Data Management Setup

Setup for synchronizing master data between companies (single row)

> Table number 7230. SQL name: `[COMPANY NAME$Master Data Management Setup$a01864f8-9c3f-42f6-8328-8d7be1ce3e20]` (Master Data Management app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 20 | Primary key (the table has a single row, the value is blank) |
| `Is Enabled` | Boolean |  | Connection is on |
| `Company Name` | Text | 30 | Name of the company the record belongs to |
| `Delay Job Scheduling` | Boolean |  | Delay the synchronization job |
| `Source Environment Name` | Text | 100 | Name of the source environment |
| `Source Environment URL` | Text | 250 | Address of the source environment |
| `Source Company Name` | Text | 100 | Name of the source company |
| `Source OAuth Client Id` | Text | 100 | OAuth client ID for the source environment |
| `Source Client Secret Key` | Guid |  | Storage ID of the client secret |
| `Source Client Certificate Key` | Guid |  | Storage ID of the client certificate |
| `Source Cert. Password Key` | Guid |  | Storage ID of the certificate password |
| `Source Cert. Thumbprint` | Text | 50 | Thumbprint of the certificate |
| `Source Cert. Expiration Date` | DateTime |  | Expiration date of the certificate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Company Name` | [`Company`](30-platform.md#company) | Matches Name |

## Master Data Mgt. Coupling

Link between a record in the source company and in this company

> Table number 7231. SQL name: `[COMPANY NAME$Master Data Mgt_ Coupling$a01864f8-9c3f-42f6-8328-8d7be1ce3e20]` (Master Data Management app).

**Primary key:** `Integration System ID, Local System ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Integration System ID` | Guid |  | SystemId of the record in the source company |
| `Local System ID` | Guid |  | SystemId of the record in this company |
| `Last Synch. Modified On` | DateTime |  | Time of the last synchronized change |
| `Last Synch. Int. Modified On` | DateTime |  | Time of the last change synchronized in the source |
| `Table ID` | Integer |  | Number of the table referred to |
| `Last Synch. Result` | Option |  | Result of the last synchronization (0 blank, 1 Success, 2 Failure) |
| `Last Synch. Int. Result` | Option |  | Result of the last synchronization toward the source (0 blank, 1 Success, 2 Failure) |
| `Last Synch. Job ID` | Guid |  | Number of the last synchronization job |
| `Last Synch. Int. Job ID` | Guid |  | Last synchronization job toward the source |
| `Skipped` | Boolean |  | Skipped in synchronization |
| `Consecutive Failure Count` | Integer |  | Number of consecutive failures |

## Master Data Mgt. Subscriber

Companies that receive master data

> Table number 7234. SQL name: `[COMPANY NAME$Master Data Mgt_ Subscriber$a01864f8-9c3f-42f6-8328-8d7be1ce3e20]` (Master Data Management app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Integer |  | Primary key (the table has a single row, the value is blank) |
| `Company Name` | Text | 30 | Name of the company the record belongs to |

## Master Data Full Synch. R. Ln.

Status of the first full synchronization of master data

> Table number 7233. SQL name: `[COMPANY NAME$Master Data Full Synch_ R_ Ln_$a01864f8-9c3f-42f6-8328-8d7be1ce3e20]` (Master Data Management app).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 20 | Name shown for the record |
| `Dependency Filter` | Text | 250 | Filter on dependent mappings |
| `Session ID` | Integer |  | Session number |
| `To Int. Table Job ID` | Guid |  | Job that synchronizes to the integration table |
| `To Int. Table Job Status` | Option |  | Status of synchronization to the integration table (0 blank, 1 Success, 2 In Process, 3 Error) |
| `From Int. Table Job ID` | Guid |  | Job that synchronizes from the integration table |
| `From Int. Table Job Status` | Option |  | Status of synchronization from the integration table (0 blank, 1 Success, 2 In Process, 3 Error) |
| `Direction` | Option |  | Direction (0 Bidirectional, 1 To Integration Table, 2 From Integration Table) |
| `Job Queue Entry ID` | Guid |  | Job queue entry |
| `Job Queue Entry Status` | Option |  | Status of the job queue entry (0 blank, 1 Ready, 2 In Process, 3 Error, 4 On Hold, 5 Finished, 6 On Hold with Inactivity Timeout, 7 Waiting) |
| `Initial Synch Recommendation` | Option |  | Recommended method for the first synchronization (0 Full Synchronization, 1 Couple Records, 2 No Records Found) |

## Audit File Export Header

Jobs that create audit files (SAF-T)

> Table number 5265. SQL name: `[COMPANY NAME$Audit File Export Header$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export app).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `G/L Account Mapping Code` | Code | 20 | G/L account mapping code |
| `Audit File Export Format` | Enum |  | Format of the audit file |
| `Audit File Name` | Text | 1024 | Name of the audit file |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Header Comment` | Text | 250 | Comment in the file header |
| `Contact` | Text | 250 | Name of the contact person |
| `Split By Month` | Boolean |  | Split by month |
| `Split By Date` | Boolean |  | Split by day |
| `Archive to Zip` | Boolean |  | Archive as a zip file |
| `Create Multiple Zip Files` | Boolean |  | Create several zip files |
| `Parallel Processing` | Boolean |  | Run in parallel |
| `Max No. Of Jobs` | Integer |  | Maximum number of parallel jobs |
| `Earliest Start Date/Time` | DateTime |  | Earliest start date and time |
| `Status` | Option |  | Stage the record is in (0 Not Started, 1 In Progress, 2 Failed, 3 Completed) |
| `Execution Start Date/Time` | DateTime |  | Start of the run |
| `Execution End Date/Time` | DateTime |  | End of the run |
| `Latest Data Check Date/Time` | DateTime |  | Time of the last data check |
| `Data check status` | Enum |  | Status of the data check (0 blank, 1 Failed, 2 Passed) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `G/L Account Mapping Code` | [`G/L Account Mapping Header`](#gl-account-mapping-header) | Matches Code; Audit File Export Format = Audit File Export Format |

## Audit File Export Line

Sections of the audit file

> Table number 5266. SQL name: `[COMPANY NAME$Audit File Export Line$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export app).

**Primary key:** `ID, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Task ID` | Guid |  | Scheduled task ID |
| `Progress` | Integer |  | Progress |
| `Status` | Option |  | Stage the record is in (0 Not Started, 1 In Progress, 2 Failed, 3 Completed) |
| `Data Class` | Enum |  | Data class (0 None, 1 Master Data, 2 General Ledger Entries, 3 Source Documents, 4 Custom) |
| `Description` | Text | 250 | Text that describes the record |
| `No. Of Attempts` | Integer |  | Number of attempts |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Audit File Name` | Text | 1024 | Name of the audit file |
| `Audit File Content` | Blob |  | Content of the generated file |
| `Server Instance ID` | Integer |  | Server instance number |
| `Session ID` | Integer |  | Session number |
| `Created Date/Time` | DateTime |  | Date and time created |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ID` | [`Audit File Export Header`](#audit-file-export-header) | Matches ID |

## Audit File

Audit files created

> Table number 5267. SQL name: `[COMPANY NAME$Audit File$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export app).

**Primary key:** `Export ID, File No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Export ID` | Integer |  | Export number |
| `File No.` | Integer |  | File number |
| `File Name` | Text | 1024 | Name of the file with its extension |
| `File Content` | Blob |  | File content |
| `File Size` | Text | 20 | File size |

## Audit File Export Setup

Audit file setup (single row)

> Table number 5264. SQL name: `[COMPANY NAME$Audit File Export Setup$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Integer |  | Primary key (the table has a single row, the value is blank) |
| `Audit File Export Format` | Enum |  | Format of the audit file |
| `Standard Account Type` | Enum |  | Standard account type |
| `Last Tax Code` | Integer |  | Last tax code used |
| `Default Post Code` | Code | 20 | Default postal code |
| `Check Company Information` | Boolean |  | Check the company information |
| `Check Customer` | Boolean |  | Check customers |
| `Check Vendor` | Boolean |  | Check vendors |
| `Check Bank Account` | Boolean |  | Check bank accounts |
| `Check Post Code` | Boolean |  | Check postal codes |
| `Check Address` | Boolean |  | Check addresses |

## Audit File Export Format Setup

Settings of the audit file formats

> Table number 5268. SQL name: `[COMPANY NAME$Audit File Export Format Setup$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export app).

**Primary key:** `Audit File Export Format`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Audit File Export Format` | Enum |  | Format of the audit file |
| `Audit File Name` | Text | 1024 | Name of the audit file |
| `Archive to Zip` | Boolean |  | Archive as a zip file |

## Audit Export Data Type Setup

Data types to export to the audit file

> Table number 5269. SQL name: `[COMPANY NAME$Audit Export Data Type Setup$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export app).

**Primary key:** `Audit File Export Format, Export Data Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Audit File Export Format` | Enum |  | Format of the audit file |
| `Export Data Type` | Enum |  | Data type to export |
| `Export Data Class` | Enum |  | Data class to export (0 None, 1 Master Data, 2 General Ledger Entries, 3 Source Documents, 4 Custom) |
| `Export Enabled` | Boolean |  | Include in the export |

## Standard Account

Accounts of the official (standard) chart of accounts

> Table number 5263. SQL name: `[COMPANY NAME$Standard Account$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export app).

**Primary key:** `Type, Category No., No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Enum |  | Kind of record |
| `Category No.` | Code | 20 | Category number |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 250 | Text that describes the record |
| `Extended No.` | Text | 500 | Extended number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Category No.` | [`Standard Account Category`](#standard-account-category) | Matches No.; Standard Account Type = Type |

## Standard Account Category

Standard account categories

> Table number 5262. SQL name: `[COMPANY NAME$Standard Account Category$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export app).

**Primary key:** `Standard Account Type, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Standard Account Type` | Enum |  | Standard account type |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 250 | Text that describes the record |
| `Extended No.` | Text | 500 | Extended number |

## G/L Account Mapping Header

Headers of mappings to the standard chart of accounts

> Table number 5260. SQL name: `[COMPANY NAME$G_L Account Mapping Header$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Standard Account Type` | Enum |  | Standard account type |
| `Audit File Export Format` | Enum |  | Format of the audit file |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Period Type` | Enum |  | Period type (0 None, 1 Accounting Period, 2 Date Range) |
| `Accounting Period` | Date |  | Accounting period |
| `Include Incoming Balance` | Boolean |  | Include the opening balance |
| `Standard Account Category No.` | Code | 20 | Standard account category number |
| `Standard Account No.` | Code | 20 | Standard account number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Accounting Period` | [`Accounting Period`](01-finans.md#accounting-period) | Matches Starting Date |
| `Standard Account Category No.` | [`Standard Account Category`](#standard-account-category) | Matches No.; Standard Account Type = Standard Account Type |
| `Standard Account No.` | [`Standard Account`](#standard-account) | Matches No.; Type = Standard Account Type; Category No. = Standard Account Category No. |

## G/L Account Mapping Line

Standard account that corresponds to the G/L account

> Table number 5261. SQL name: `[COMPANY NAME$G_L Account Mapping Line$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export app).

**Primary key:** `G/L Account Mapping Code, G/L Account No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `G/L Account Mapping Code` | Code | 20 | G/L account mapping code |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Standard Account Type` | Enum |  | Standard account type |
| `Standard Account Category No.` | Code | 20 | Standard account category number |
| `Standard Account No.` | Code | 20 | Standard account number |
| `G/L Entries Exists` | Boolean |  | Has G/L entries |
| `G/L Account Name` | Text | 100 | G/L account name; FlowField, not in SQL, calculated from G/L Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `G/L Account Mapping Code` | [`G/L Account Mapping Header`](#gl-account-mapping-header) | Matches Code |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Standard Account Category No.` | [`Standard Account Category`](#standard-account-category) | Matches No.; Standard Account Type = Standard Account Type |
| `Standard Account No.` | [`Standard Account`](#standard-account) | Matches No.; Type = Standard Account Type |

## Transaction Storage Setup

Settings for exporting entries to external storage (single row)

> Table number 6201. SQL name: `[COMPANY NAME$Transaction Storage Setup$12fe63f9-1931-4404-be38-abfc46a2298d]` (Transactions and Receipts Storage app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Integer |  | Primary key (the table has a single row) |
| `Earliest Start Time` | Time |  | Earliest start time |
| `Max. Number of Hours` | Integer |  | Maximum running time (hours) |

## Transact. Storage Task Entry

Jobs that export data to external storage

> Table number 6202. SQL name: `[COMPANY NAME$Transact_ Storage Task Entry$12fe63f9-1931-4404-be38-abfc46a2298d]` (Transactions and Receipts Storage app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Task ID` | Guid |  | Scheduled task ID |
| `Status` | Enum |  | Stage the record is in (0 None, 1 Scheduled, 2 Started, 3 Completed, 4 Failed) |
| `Error Message` | Text | 1024 | Text of the error that occurred |
| `Error Call Stack` | Blob |  | Code path that led to the error |
| `Starting Date/Time` | DateTime |  | Start date and time |
| `Ending Date/Time` | DateTime |  | End date and time |
| `Is First Attempt` | Boolean |  | First attempt |
| `Scheduled Date/Time` | DateTime |  | Scheduled run time |

## Transact. Storage Table Entry

Export status to external storage by table

> Table number 6204. SQL name: `[COMPANY NAME$Transact_ Storage Table Entry$12fe63f9-1931-4404-be38-abfc46a2298d]` (Transactions and Receipts Storage app).

**Primary key:** `Table ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Name` | Text | 80 | Name of the table referred to; FlowField, not in SQL, calculated from Table Metadata |
| `Filter Record To DT` | DateTime |  | Latest time of the records to include |
| `Last Handled Date/Time` | DateTime |  | Time of the last record handled |
| `No. Of Records Exported` | Integer |  | Number of records transferred |
| `Record Filters` | Text | 2048 | Record filters |
| `Exported To ABS` | Boolean |  | Exported to Azure storage |
| `Blob Name in ABS` | Text | 2048 | File name in Azure storage |

## PowerBI Reports Setup

Setup for the ready-made Power BI reports (single row)

> Table number 36951. SQL name: `[COMPANY NAME$PowerBI Reports Setup$e4e86220-cac0-4ec3-b853-7c2fa610399d]` (Power BI Report embeddings for Dynamics 365 Business Central app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Code | 10 | Running number that identifies the entry |
| `First Month of Fiscal Calendar` | Integer |  | First month of the fiscal calendar |
| `First Day Of Week` | Option |  | First day of the week (0 Sunday, 1 Monday, 2 Tuesday, 3 Wednesday, 4 Thursday, 5 Friday, 6 Saturday) |
| `ISO Country Holidays` | Option |  | Country whose holidays are used (0 AT, 1 AU, 2 BE, 3 CA, 4 DE, 5 ES, 6 FR, 7 GB, 8 IT, 9 NL, 10 NO, 11 PT, 12 SE, 13 US) |
| `Weekly Type` | Option |  | Type of the weekly fiscal calendar (0 Last, 1 Nearest) |
| `Quarter Week Type` | Option |  | How weeks are distributed over quarters |
| `Calendar Range` | Option |  | Calendar range (0 Standard, 1 Fiscal Calendar, 2 Weekly) |
| `Calendar Gregorian Prefix` | Text | 10 | Prefix of the calendar year |
| `Fiscal Gregorian Prefix` | Text | 10 | Prefix of the fiscal year |
| `Fiscal Weekly Prefix` | Text | 10 | Prefix of the weekly fiscal year |
| `Use Custom Fiscal Periods` | Boolean |  | Use custom fiscal periods |
| `Ignore Weekly Fiscal Periods` | Boolean |  | Ignore weekly fiscal periods |
| `Date Table Starting Date` | Date |  | Start of the date table |
| `Date Table Ending Date` | Date |  | End of the date table |
| `Last Dim. Set Entry Date-Time` | DateTime |  | Time the dimension sets were last updated |
| `Time Zone` | Text | 180 | Time zone |
| `Finance Start Date` | Date |  | Start of the finance data |
| `Finance End Date` | Date |  | End of the finance data |
| `Cust. Ledger Entry Start Date` | Date |  | Start of the customer ledger entries |
| `Cust. Ledger Entry End Date` | Date |  | End of the customer ledger entries |
| `Vend. Ledger Entry Start Date` | Date |  | Start of the vendor ledger entries |
| `Vend. Ledger Entry End Date` | Date |  | End of the vendor ledger entries |
| `Finance Report Id` | Guid |  | ID of the finance report |
| `Finance Report Name` | Text | 200 | Name of the finance report |
| `Inventory Report Id` | Guid |  | ID of the inventory report |
| `Inventory Report Name` | Text | 200 | Name of the inventory report |
| `Inventory Val. Report Id` | Guid |  | ID of the inventory valuation report |
| `Inventory Val. Report Name` | Text | 200 | Name of the inventory valuation report |
| `Manufacturing Load Date Type` | Option |  | Date selection for the manufacturing data (0 blank, 1 Start/End Date, 2 Relative Date) |
| `Manufacturing Start Date` | Date |  | Start of the manufacturing data |
| `Manufacturing End Date` | Date |  | End of the manufacturing data |
| `Manufacturing Date Formula` | DateFormula |  | Date formula for the manufacturing data |
| `Manufacturing Report Id` | Guid |  | ID of the manufacturing report |
| `Manufacturing Report Name` | Text | 200 | Name of the manufacturing report |
| `Job Ledger Entry Start Date` | Date |  | Start of the project ledger entries |
| `Job Ledger Entry End Date` | Date |  | End of the project ledger entries |
| `Projects Report Id` | Guid |  | ID of the projects report |
| `Projects Report Name` | Text | 200 | Name of the projects report |
| `Item Purch. Load Date Type` | Option |  | Date selection for the purchase data (0 blank, 1 Start/End Date, 2 Relative Date) |
| `Item Purch. Start Date` | Date |  | Start of the purchase data |
| `Item Purch. End Date` | Date |  | End of the purchase data |
| `Item Purch. Date Formula` | DateFormula |  | Date formula for the purchase data |
| `Purchases Report Id` | Guid |  | ID of the purchasing report |
| `Purchases Report Name` | Text | 200 | Name of the purchasing report |
| `Item Sales Load Date Type` | Option |  | Date selection for the sales data (0 blank, 1 Start/End Date, 2 Relative Date) |
| `Item Sales Start Date` | Date |  | Start of the sales data |
| `Item Sales End Date` | Date |  | End of the sales data |
| `Item Sales Date Formula` | DateFormula |  | Date formula for the sales data |
| `Sales Report Id` | Guid |  | ID of the sales report |
| `Sales Report Name` | Text | 200 | Name of the sales report |
| `Subs. Billing Report Name` | Text | 200 | Name of the subscription report |
| `Subscription Billing Report Id` | Guid |  | ID of the subscription report |
| `Sustainability Load Date Type` | Option |  | Date selection for the sustainability data (0 blank, 1 Start/End Date, 2 Relative Date) |
| `Sustainability Start Date` | Date |  | Start of the sustainability data |
| `Sustainability End Date` | Date |  | End of the sustainability data |
| `Sustainability Date Formula` | DateFormula |  | Date formula for the sustainability data |
| `Sustainability Report Id` | Guid |  | ID of the sustainability report |
| `Sustainability Report Name` | Text | 200 | Name of the sustainability report |

## PowerBI Flat Dim. Set Entry

Dimension sets flattened into one row for Power BI

> Table number 36954. SQL name: `[COMPANY NAME$PowerBI Flat Dim_ Set Entry$e4e86220-cac0-4ec3-b853-7c2fa610399d]` (Power BI Report embeddings for Dynamics 365 Business Central app).

**Primary key:** `Dimension Set ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Value Count` | Integer |  | Number of dimensions with a value |
| `Dimension 1 Value Code` | Code | 20 | Value code of dimension 1 |
| `Dimension 1 Value Name` | Text | 50 | Value name of dimension 1 |
| `Dimension 2 Value Code` | Code | 20 | Value code of dimension 2 |
| `Dimension 2 Value Name` | Text | 50 | Value name of dimension 2 |
| `Dimension 3 Value Code` | Code | 20 | Value code of dimension 3 |
| `Dimension 3 Value Name` | Text | 50 | Value name of dimension 3 |
| `Dimension 4 Value Code` | Code | 20 | Value code of dimension 4 |
| `Dimension 4 Value Name` | Text | 50 | Value name of dimension 4 |
| `Dimension 5 Value Code` | Code | 20 | Value code of dimension 5 |
| `Dimension 5 Value Name` | Text | 50 | Value name of dimension 5 |
| `Dimension 6 Value Code` | Code | 20 | Value code of dimension 6 |
| `Dimension 6 Value Name` | Text | 50 | Value name of dimension 6 |
| `Dimension 7 Value Code` | Code | 20 | Value code of dimension 7 |
| `Dimension 7 Value Name` | Text | 50 | Value name of dimension 7 |
| `Dimension 8 Value Code` | Code | 20 | Value code of dimension 8 |
| `Dimension 8 Value Name` | Text | 50 | Value name of dimension 8 |

## Account Category

Mapping of G/L account categories in Power BI reports

> Table number 36953. SQL name: `[COMPANY NAME$Account Category$e4e86220-cac0-4ec3-b853-7c2fa610399d]` (Power BI Report embeddings for Dynamics 365 Business Central app).

**Primary key:** `Account Category Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Account Category Type` | Enum |  | Power BI account category type |
| `G/L Acc. Category Entry No.` | Integer |  | Entry number of the G/L account category |
| `Parent Acc. Category Entry No.` | Integer |  | Entry number of the parent account category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `G/L Acc. Category Entry No.` | [`G/L Account Category`](01-finans.md#gl-account-category) | Matches Entry No. |
| `Parent Acc. Category Entry No.` | [`G/L Account Category`](01-finans.md#gl-account-category) | Matches Entry No. |

## Working Day

Working days in the Power BI calendar

> Table number 36952. SQL name: `[COMPANY NAME$Working Day$e4e86220-cac0-4ec3-b853-7c2fa610399d]` (Power BI Report embeddings for Dynamics 365 Business Central app).

**Primary key:** `Day Number`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Day Number` | Integer |  | Day number |
| `Day Name` | Text | 50 | Day name |
| `Working` | Boolean |  | Working day |

## Data Search Setup (Table)

Tables included in data search

> Table number 2681. SQL name: `[COMPANY NAME$Data Search Setup (Table)$ac14293f-1eb7-4a7b-9936-b280da31970b]` (Data Search app).

**Primary key:** `Role Center ID, Table No., Table Subtype`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table No.` | Integer |  | Number of the table referred to |
| `Table Subtype` | Integer |  | Table subtype |
| `Role Center ID` | Integer |  | Default role center number |
| `No. of Hits` | Integer |  | Number of hits in searches |
| `Table/Type ID` | Integer |  | Table and type ID |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |

## Data Search Setup (Field)

Fields included in data search

> Table number 2682. SQL name: `[COMPANY NAME$Data Search Setup (Field)$ac14293f-1eb7-4a7b-9936-b280da31970b]` (Data Search app).

**Primary key:** `Table No., Field No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table No.` | Integer |  | Number of the table referred to |
| `Field No.` | Integer |  | Number of the field in its table |
| `Field Caption` | Text | 100 | Name of the field in its table; FlowField, not in SQL, calculated from field |
| `Enable Search` | Boolean |  | Included in search |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |

## MS - Sales Forecast

Sales forecasts by item

> Table number 1850. SQL name: `[COMPANY NAME$MS - Sales Forecast$c526b3e9-b8ca-4683-81ba-fcd5f6b1472a]` (Sales and Inventory Forecast app).

**Primary key:** `Item No., Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Date` | Date |  | Date of the record |
| `Quantity` | Decimal |  | Number of units |
| `Delta` | Decimal |  | Possible deviation of the forecast |
| `Forecast Data` | Option |  | Forecast type (0 blank, 1 Result) |
| `Variance %` | Decimal |  | Variance percentage of the forecast |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |

## MS - Sales Forecast Parameter

Parameters the sales forecast was calculated with

> Table number 1851. SQL name: `[COMPANY NAME$MS - Sales Forecast Parameter$c526b3e9-b8ca-4683-81ba-fcd5f6b1472a]` (Sales and Inventory Forecast app).

**Primary key:** `Item No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Time Series Period Type` | Option |  | Forecast period type (0 blank, 1 Week, 2 Month, 3 Quarter, 4 Year) |
| `History Start Date` | Date |  | Start of the historical data |
| `Forecast Start Date` | Date |  | Start of the forecast |
| `Horizon` | Integer |  | Number of periods to forecast |
| `Last Updated` | DateTime |  | Time last updated |

## MS - Sales Forecast Setup

Sales and inventory forecast setup (single row)

> Table number 1853. SQL name: `[COMPANY NAME$MS - Sales Forecast Setup$c526b3e9-b8ca-4683-81ba-fcd5f6b1472a]` (Sales and Inventory Forecast app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Period Type` | Option |  | Period type (0 blank, 1 Week, 2 Month, 3 Quarter, 4 Year) |
| `Stockout Warning Horizon` | Integer |  | Horizon for the stockout warning (periods) |
| `Horizon` | Integer |  | Number of periods to forecast |
| `API URI` | Text | 250 | Address of the forecasting service |
| `API Key ID` | Guid |  | Storage ID of the API key |
| `Timeout (seconds)` | Integer |  | Timeout (seconds) |
| `Variance %` | Decimal |  | Highest accepted variance (%) |
| `Expiration Period (Days)` | Integer |  | How long the forecast stays valid (days) |
| `Historical Periods` | Integer |  | Number of historical periods |
| `Last Run Completed` | DateTime |  | Time the last run finished |
| `Limit` | Decimal |  | Monthly processing limit (seconds) |
| `Processing Time` | Decimal |  | Processing time |
| `Timeseries Model` | Option |  | Time series model (0 blank, 1 ETS, 2 STL, 3 ETS+ARIMA, 4 ETS+STL, 5 ALL, 6 TBATS) |
| `Enabled` | Boolean |  | In use at the moment |

## MS - PayPal Standard Account

PayPal payment link accounts

> Table number 1070. SQL name: `[COMPANY NAME$MS - PayPal Standard Account$d09fa965-9a2a-424d-b704-69f3b54ed0ce]` (Payment Links to PayPal app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Integer |  | Primary key (the table has a single row) |
| `Name` | Text | 250 | Name shown for the record |
| `Description` | Text | 250 | Text that describes the record |
| `Enabled` | Boolean |  | In use at the moment |
| `Always Include on Documents` | Boolean |  | Always include on documents |
| `Terms of Service` | Text | 250 | Link to the terms of service |
| `Account ID` | Text | 250 | Account ID |
| `Target URL` | Blob |  | Address of the payment page |
| `Disable Webhook Notifications` | Boolean |  | Turn off webhook notifications |

## MS - PayPal Standard Template

PayPal payment link template

> Table number 1071. SQL name: `[COMPANY NAME$MS - PayPal Standard Template$d09fa965-9a2a-424d-b704-69f3b54ed0ce]` (Payment Links to PayPal app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 250 | Name shown for the record |
| `Description` | Text | 250 | Text that describes the record |
| `Terms of Service` | Text | 250 | Link to the terms of service |
| `Logo` | Blob |  | Logo |
| `Target URL` | Blob |  | Address of the payment page |
| `Logo URL` | Blob |  | Address of the logo |
| `Logo Last Update DateTime` | DateTime |  | Time the logo was last updated |
| `Logo Update Frequency` | Duration |  | How often the logo is updated |

## MS - PayPal Transaction

Payments reported by PayPal

> Table number 1077. SQL name: `[COMPANY NAME$MS - PayPal Transaction$d09fa965-9a2a-424d-b704-69f3b54ed0ce]` (Payment Links to PayPal app).

**Primary key:** `Account ID, Transaction ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Account ID` | Code | 127 | Account ID |
| `Transaction ID` | Text | 19 | Bank transaction number |
| `Transaction Status` | Code | 10 | Transaction status |
| `Transaction Date` | DateTime |  | Transaction date |
| `Transaction Type` | Code | 28 | PayPal transaction type |
| `Currency Code` | Code | 3 | Currency code (blank: local currency) |
| `Gross Amount` | Decimal |  | Gross amount |
| `Net Amount` | Decimal |  | Net amount |
| `Fee Amount` | Decimal |  | Fee charged |
| `Payer E-mail` | Text | 127 | Email of the payer |
| `Payer Name` | Text | 127 | Name of the payer |
| `Payer Address` | Text | 100 | Address of the payer |
| `Note` | Text | 250 | Free text note |
| `Custom` | Text | 250 | Custom information (document link) |
| `Invoice No.` | Code | 20 | Invoice number |
| `Response Date` | DateTime |  | Date the response is due |
| `Details` | Blob |  | Details |

## PEPPOL 3.0 Setup

PEPPOL 3.0 document format setting (single row)

> Table number 37202. SQL name: `[COMPANY NAME$PEPPOL 3_0 Setup$e1966889-b5fb-4fda-a84c-ea71b590e1a9]` (PEPPOL app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `PEPPOL 3.0 Sales Format` | Enum |  | Sales document format (0 PEPPOL 3.0 - Sales, 1 PEPPOL 3.0 - Service) |
| `PEPPOL 3.0 Service Format` | Enum |  | Service document format (0 PEPPOL 3.0 - Sales, 1 PEPPOL 3.0 - Service) |
| `PEPPOL 3.0 Purchase Format` | Enum |  | Purchase document format |

## Email Logging Setup

Settings for logging emails as interactions (single row)

> Table number 1680. SQL name: `[COMPANY NAME$Email Logging Setup$114e4e19-182b-42e2-b5a9-91d8b8ee8ce1]` (Email Logging Using Graph API app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Email Address` | Text | 250 | Email address |
| `Email Batch Size` | Integer |  | Number of emails to process at a time |
| `Enabled` | Boolean |  | In use at the moment |
| `Client Id` | Text | 250 | Application (client) ID |
| `Client Secret Key` | Guid |  | Storage key of the client secret |
| `Redirect URL` | Text | 2048 | Redirect address |
| `Consent Given` | Boolean |  | Consent has been given |

## COHUB Enviroment

Environments connected to Company Hub

> Table number 1152. SQL name: `[COHUB Enviroment$c512d720-63b9-4b26-b062-a0c09b4ed322]` (Company Hub app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Privacy Blocked` | Boolean |  | Blocked for privacy reasons |
| `Link` | Text | 2048 | Link address of the environment |
| `Group Code` | Code | 20 | Group code |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `City` | Text | 30 | City in the address |
| `County` | Text | 30 | County or state |
| `Post Code` | Code | 20 | Postal code |
| `Contact Name` | Text | 100 | Name of the contact person |
| `Contact Phone No.` | Text | 30 | Phone of the contact |
| `Contact E-Mail` | Text | 80 | Email of the contact |
| `Home Page` | Text | 80 | Website |
| `Include Demo Companies` | Boolean |  | Include demo companies |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Group Code` | [`COHUB Group`](#cohub-group) | Matches Code |

## COHUB Company Endpoint

Companies in Company Hub

> Table number 1153. SQL name: `[COHUB Company Endpoint$c512d720-63b9-4b26-b062-a0c09b4ed322]` (Company Hub app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Enviroment No., Company Name, Assigned To`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Enviroment No.` | Code | 20 | Environment number |
| `Company Name` | Text | 50 | Name of the company the record belongs to |
| `ODATA Company URL` | Text | 250 | OData address of the company |
| `Company Display Name` | Text | 50 | Display name of the company |
| `Assigned To` | Guid |  | Assigned user |
| `Evaulation Company` | Boolean |  | Evaluation (demo) company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Enviroment No.` | [`COHUB Enviroment`](#cohub-enviroment) | Matches No. |
| `Assigned To` | [`User`](30-platform.md#user) | Matches User Security ID |

## COHUB Group

Company groups in Company Hub

> Table number 1155. SQL name: `[COHUB Group$c512d720-63b9-4b26-b062-a0c09b4ed322]` (Company Hub app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 50 | Text that describes the record |

## COHUB User Task

User tasks collected in Company Hub

> Table number 1154. SQL name: `[COHUB User Task$c512d720-63b9-4b26-b062-a0c09b4ed322]` (Company Hub app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Enviroment No., Company Name, ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Enviroment No.` | Code | 20 | Environment number |
| `Company Name` | Text | 50 | Name of the company the record belongs to |
| `Assigned To` | Guid |  | Assigned user |
| `Created By` | Code | 50 | User who created it |
| `Created Date` | Date |  | Date created |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Percent Complete` | Integer |  | Completion percentage |
| `Start Date` | Date |  | First day it is valid or takes place |
| `Priority` | Option |  | Order of importance (0 blank, 1 Low, 2 Normal, 3 High) |
| `Title` | Text | 250 | Title of the task |
| `Last Refreshed` | DateTime |  | Time last refreshed |
| `Company Display Name` | Text | 50 | Display name of the company |
| `Link` | Text | 250 | Link address of the environment |
| `User Task Group Assigned To` | Code | 20 | Task group it is assigned to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Enviroment No.` | [`COHUB Enviroment`](#cohub-enviroment) | Matches No. |
| `Assigned To` | [`User`](30-platform.md#user) | Matches User Security ID |
