# VAT and Tax

[← Home](../README.md) · [Türkçe](../../moduller/17-kdv-vergi.md) · 43 tables

| Table | Description |
|---|---|
| [`VAT Entry`](#vat-entry) | VAT entries |
| [`G/L Entry - VAT Entry Link`](#gl-entry---vat-entry-link) | Link between a G/L entry and a VAT entry |
| [`VAT Posting Setup`](#vat-posting-setup) | VAT posting setup: rates and accounts by business and product group |
| [`VAT Business Posting Group`](#vat-business-posting-group) | VAT business posting groups |
| [`VAT Product Posting Group`](#vat-product-posting-group) | VAT product posting groups |
| [`VAT Clause`](#vat-clause) | VAT clauses printed on invoices |
| [`VAT Clause Translation`](#vat-clause-translation) | Translations of VAT clauses |
| [`VAT Setup`](#vat-setup) | VAT setup (single row) |
| [`VAT Statement Template`](#vat-statement-template) | VAT statement templates |
| [`VAT Statement Name`](#vat-statement-name) | VAT statement names |
| [`VAT Statement Line`](#vat-statement-line) | Line definitions of VAT statements |
| [`VAT Report Header`](#vat-report-header) | VAT report headers |
| [`VAT Report Line`](#vat-report-line) | VAT report lines |
| [`VAT Return Period`](#vat-return-period) | VAT return periods |
| [`VAT Registration No. Format`](#vat-registration-no-format) | VAT registration number formats by country |
| [`VAT Registration Log`](#vat-registration-log) | Log of VAT registration number checks |
| [`VAT Reporting Code`](#vat-reporting-code) | VAT reporting codes |
| [`Alt. Cust. VAT Reg.`](#alt-cust-vat-reg) | VAT registration numbers of a customer in other countries |
| [`Tax Area`](#tax-area) | Tax areas (US and Canada) |
| [`Tax Area Line`](#tax-area-line) | Tax jurisdictions of a tax area |
| [`Tax Detail`](#tax-detail) | Sales tax rates |
| [`Tax Group`](#tax-group) | Tax groups |
| [`Tax Jurisdiction`](#tax-jurisdiction) | Tax jurisdictions |
| [`VAT Clause by Doc. Type`](#vat-clause-by-doc-type) | VAT clause text by document type |
| [`VAT Clause by Doc. Type Trans.`](#vat-clause-by-doc-type-trans) | VAT clause translations by document type |
| [`VAT Setup Posting Groups`](#vat-setup-posting-groups) | Product groups in the VAT setup wizard |
| [`VAT Statement Report Line`](#vat-statement-report-line) | Calculated lines of the VAT return report |
| [`VAT Report Setup`](#vat-report-setup) | VAT reporting setup (single row) |
| [`VAT Reports Configuration`](#vat-reports-configuration) | Codeunits that run for each VAT report type |
| [`VAT Report Archive`](#vat-report-archive) | Messages and responses of submitted VAT reports |
| [`VAT Report Error Log`](#vat-report-error-log) | Errors found when checking a VAT report |
| [`VAT Report Line Relation`](#vat-report-line-relation) | Link between a VAT report line and a VAT entry |
| [`ECSL VAT Report Line`](#ecsl-vat-report-line) | EC sales list lines |
| [`ECSL VAT Report Line Relation`](#ecsl-vat-report-line-relation) | Link between an EC sales list line and a VAT entry |
| [`VAT Registration Log Details`](#vat-registration-log-details) | Results of a VAT number check by field |
| [`VAT Reg. No. Srv Config`](#vat-reg-no-srv-config) | Settings of the EU VAT number validation service |
| [`VAT Reg. No. Srv. Template`](#vat-reg-no-srv-template) | Which details are compared in the validation |
| [`VAT Rate Change Setup`](#vat-rate-change-setup) | Settings of the VAT rate change tool (single row) |
| [`VAT Rate Change Conversion`](#vat-rate-change-conversion) | Old and new groups in a VAT rate change |
| [`VAT Rate Change Log Entry`](#vat-rate-change-log-entry) | Records changed by a VAT rate change |
| [`Tax Area Translation`](#tax-area-translation) | Translations of tax area names |
| [`Tax Jurisdiction Translation`](#tax-jurisdiction-translation) | Translations of tax jurisdiction names |
| [`Tax Setup`](#tax-setup) | Sales tax setup (single row) |

## VAT Entry

VAT entries

> Table number 254. SQL name: `[COMPANY NAME$VAT Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Entry]` in NAV (if that version has it).

> Base and VAT are negative for sales and positive for purchases.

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
| `Type` | Enum |  | Kind of record (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `Base` | Decimal |  | Base amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Bill-to/Pay-to No.` | Code | 20 | Number of the customer billed or the vendor paid |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Closed by Entry No.` | Integer |  | Number of the entry that closed it |
| `Closed` | Boolean |  | No longer open for processing |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Internal Ref. No.` | Text | 30 | Internal reference number |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Unrealized Amount` | Decimal |  | Unrealized VAT amount |
| `Unrealized Base` | Decimal |  | Unrealized VAT base |
| `Remaining Unrealized Amount` | Decimal |  | Remaining unrealized VAT amount |
| `Remaining Unrealized Base` | Decimal |  | Remaining unrealized VAT base |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `Tax Jurisdiction Code` | Code | 10 | Authority the sales tax is paid to |
| `Tax Group Used` | Code | 20 | Tax group used |
| `Tax Type` | Option |  | Tax type (0 Sales Tax, 1 Excise Tax) |
| `Tax on Tax` | Boolean |  | Tax on tax |
| `Sales Tax Connection No.` | Integer |  | Sales tax connection number |
| `Unrealized VAT Entry No.` | Integer |  | Number of the unrealized VAT entry |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Additional-Currency Amount` | Decimal |  | Amount, in additional reporting currency |
| `Additional-Currency Base` | Decimal |  | Base amount, in additional reporting currency |
| `Add.-Currency Unrealized Amt.` | Decimal |  | Unrealized VAT amount, in additional reporting currency |
| `Add.-Currency Unrealized Base` | Decimal |  | Unrealized VAT base, in additional reporting currency |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Add.-Curr. Rem. Unreal. Amount` | Decimal |  | Remaining unrealized VAT amount, in additional reporting currency |
| `Add.-Curr. Rem. Unreal. Base` | Decimal |  | Remaining unrealized VAT base, in additional reporting currency |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `Add.-Curr. VAT Difference` | Decimal |  | VAT difference, in additional reporting currency |
| `Ship-to/Order Address Code` | Code | 10 | Code of the ship-to or order address |
| `Document Date` | Date |  | Date on the document itself |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Reversed` | Boolean |  | The entry has been reversed |
| `Reversed by Entry No.` | Integer |  | Number of the entry that reverses this one |
| `Reversed Entry No.` | Integer |  | Number of the entry that was reversed |
| `EU Service` | Boolean |  | EU service, not goods |
| `Base Before Pmt. Disc.` | Decimal |  | Base amount before the payment discount |
| `Source Currency VAT Amount` | Decimal |  | VAT amount in the source currency |
| `Source Currency VAT Base` | Decimal |  | VAT base amount in the source currency |
| `Source Currency Code` | Code | 10 | Currency of the original transaction |
| `Source Currency Factor` | Decimal |  | Source currency factor |
| `Journal Templ. Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Realized Amount` | Decimal |  | Realized VAT amount |
| `Realized Base` | Decimal |  | Realized VAT base |
| `Add.-Curr. Realized Amount` | Decimal |  | Realized VAT amount, in additional reporting currency |
| `Add.-Curr. Realized Base` | Decimal |  | Realized VAT base, in additional reporting currency |
| `G/L Acc. No.` | Code | 20 | Account in the chart of accounts |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `G/L Register No.` | Integer |  | Number of the G/L register |
| `Non-Deductible VAT %` | Decimal |  | Non-deductible VAT rate (%) |
| `Non-Deductible VAT Base` | Decimal |  | Part of the base whose VAT cannot be deducted |
| `Non-Deductible VAT Amount` | Decimal |  | Part of the VAT that cannot be deducted |
| `Non-Deductible VAT Base ACY` | Decimal |  | Non-deductible VAT base, in additional reporting currency |
| `Non-Deductible VAT Amount ACY` | Decimal |  | Non-deductible VAT amount, in additional reporting currency |
| `Non-Deductible VAT Diff.` | Decimal |  | Non-deductible VAT difference |
| `Non-Deductible VAT Diff. ACY` | Decimal |  | Non-deductible VAT difference, in additional reporting currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Bill-to/Pay-to No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Type = Purchase |
| `Bill-to/Pay-to No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Type = Sale |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Closed by Entry No.` | [`VAT Entry`](#vat-entry) | Matches Entry No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Transaction No.` | [`G/L Transaction`](01-finans.md#gl-transaction) | Matches No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](#tax-group) | Matches Code |
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](#tax-jurisdiction) | Matches Code |
| `Tax Group Used` | [`Tax Group`](#tax-group) | Matches Code |
| `Unrealized VAT Entry No.` | [`VAT Entry`](#vat-entry) | Matches Entry No. |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](#vat-product-posting-group) | Matches Code |
| `Ship-to/Order Address Code` | [`Order Address`](03-satici.md#order-address) | Matches Code; Vendor No. = Bill-to/Pay-to No.; when Type = Purchase |
| `Ship-to/Order Address Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Bill-to/Pay-to No.; when Type = Sale |
| `Reversed by Entry No.` | [`VAT Entry`](#vat-entry) | Matches Entry No. |
| `Reversed Entry No.` | [`VAT Entry`](#vat-entry) | Matches Entry No. |
| `Source Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `G/L Acc. No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | Matches No. |

## G/L Entry - VAT Entry Link

Link between a G/L entry and a VAT entry

> Table number 253. SQL name: `[COMPANY NAME$G_L Entry - VAT Entry Link$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$G_L Entry - VAT Entry Link]` in NAV (if that version has it).

**Primary key:** `G/L Entry No., VAT Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `G/L Entry No.` | Integer |  | Entry in the general ledger |
| `VAT Entry No.` | Integer |  | VAT entry number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No. |
| `VAT Entry No.` | [`VAT Entry`](#vat-entry) | Matches Entry No. |

## VAT Posting Setup

VAT posting setup: rates and accounts by business and product group

> Table number 325. SQL name: `[COMPANY NAME$VAT Posting Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Posting Setup]` in NAV (if that version has it).

**Primary key:** `VAT Bus. Posting Group, VAT Prod. Posting Group`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Unrealized VAT Type` | Option |  | Unrealized VAT type (0 blank, 1 Percentage, 2 First, 3 Last, 4 First (Fully Paid), 5 Last (Fully Paid)) |
| `Adjust for Payment Discount` | Boolean |  | Adjust VAT for payment discounts |
| `Sales VAT Account` | Code | 20 | Account for sales VAT (output VAT) |
| `Sales VAT Unreal. Account` | Code | 20 | Account for unrealized sales VAT |
| `Purchase VAT Account` | Code | 20 | Purchase VAT account (deductible VAT) |
| `Purch. VAT Unreal. Account` | Code | 20 | Account for unrealized purchase VAT |
| `Reverse Chrg. VAT Acc.` | Code | 20 | Account for reverse charge VAT |
| `Reverse Chrg. VAT Unreal. Acc.` | Code | 20 | Account for unrealized reverse charge VAT |
| `VAT Identifier` | Code | 20 | Groups lines that have the same VAT rate |
| `EU Service` | Boolean |  | EU service, not goods |
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `Certificate of Supply Required` | Boolean |  | Certificate of supply is required |
| `Tax Category` | Code | 10 | Tax category |
| `Description` | Text | 100 | Text that describes the record |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Sale VAT Reporting Code` | Code | 20 | Sales VAT reporting code |
| `Purch. VAT Reporting Code` | Code | 20 | Purchase VAT reporting code |
| `Non-Deductible VAT %` | Decimal |  | Non-deductible VAT rate (%) |
| `Non-Ded. Purchase VAT Account` | Code | 20 | Account for non-deductible purchase VAT |
| `Allow Non-Deductible VAT` | Enum |  | Allow non-deductible VAT (0 Do Not Allow, 1 Allow) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](#vat-product-posting-group) | Matches Code |
| `Sales VAT Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Sales VAT Unreal. Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Purchase VAT Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Purch. VAT Unreal. Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Reverse Chrg. VAT Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Reverse Chrg. VAT Unreal. Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `VAT Clause Code` | [`VAT Clause`](#vat-clause) | Matches Code |
| `Sale VAT Reporting Code` | [`VAT Reporting Code`](#vat-reporting-code) | Matches Code |
| `Purch. VAT Reporting Code` | [`VAT Reporting Code`](#vat-reporting-code) | Matches Code |
| `Non-Ded. Purchase VAT Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## VAT Business Posting Group

VAT business posting groups

> Table number 323. SQL name: `[COMPANY NAME$VAT Business Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Business Posting Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |

## VAT Product Posting Group

VAT product posting groups

> Table number 324. SQL name: `[COMPANY NAME$VAT Product Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Product Posting Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Last Modified DateTime` | DateTime |  | Date and time last changed |

## VAT Clause

VAT clauses printed on invoices

> Table number 560. SQL name: `[COMPANY NAME$VAT Clause$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Clause]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: PEPPOL `$e1966889-b5fb-4fda-a84c-ea71b590e1a9`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 250 | Text that describes the record |
| `Description 2` | Text | 250 | Second description line |
| `Last Modified DateTime` | DateTime |  | Date and time last changed |
| `VATEX Code` | Code | 30 | VAT exemption reason code (VATEX); added by PEPPOL |

## VAT Clause Translation

Translations of VAT clauses

> Table number 561. SQL name: `[COMPANY NAME$VAT Clause Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Clause Translation]` in NAV (if that version has it).

**Primary key:** `VAT Clause Code, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Description` | Text | 250 | Text that describes the record |
| `Description 2` | Text | 250 | Second description line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VAT Clause Code` | [`VAT Clause`](#vat-clause) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## VAT Setup

VAT setup (single row)

> Table number 189. SQL name: `[COMPANY NAME$VAT Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Enable Non-Deductible VAT` | Boolean |  | Turn on non-deductible VAT |
| `Use For Item Cost` | Boolean |  | Add to the item cost |
| `Use For Fixed Asset Cost` | Boolean |  | Add to the fixed asset cost |
| `Use For Job Cost` | Boolean |  | Add to the project cost |
| `Show Non-Ded. VAT In Lines` | Boolean |  | Show non-deductible VAT on lines |
| `Non-Deductible VAT Is Enabled` | Boolean |  | Non-deductible VAT is on |
| `Allow VAT Date From` | Date |  | First date allowed as VAT date |
| `Allow VAT Date To` | Date |  | Last date allowed as VAT date |
| `Alt. Cust. VAT Reg. Consistent` | Enum |  | Consistency check for alternative VAT registration numbers |
| `Alt. Cust. VAT Reg. Doc.` | Enum |  | How alternative VAT registration numbers are handled on documents |
| `Ship-To Alt. Cust. VAT Reg.` | Enum |  | Alternative VAT registration numbers by ship-to address |

## VAT Statement Template

VAT statement templates

> Table number 255. SQL name: `[COMPANY NAME$VAT Statement Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Statement Template]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Page ID` | Integer |  | Page number |
| `VAT Statement Report ID` | Integer |  | Number of the VAT statement report |
| `Page Caption` | Text | 250 | Page name; FlowField, not in SQL, calculated from AllObjWithCaption |
| `VAT Statement Report Caption` | Text | 250 | Name of the VAT statement report; FlowField, not in SQL, calculated from AllObjWithCaption |

## VAT Statement Name

VAT statement names

> Table number 257. SQL name: `[COMPANY NAME$VAT Statement Name$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Statement Name]` in NAV (if that version has it).

**Primary key:** `Statement Template Name, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Statement Template Name` | Code | 10 | Name of the VAT statement template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Statement Template Name` | [`VAT Statement Template`](#vat-statement-template) | Matches Name |

## VAT Statement Line

Line definitions of VAT statements

> Table number 256. SQL name: `[COMPANY NAME$VAT Statement Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Statement Line]` in NAV (if that version has it).

**Primary key:** `Statement Template Name, Statement Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Statement Template Name` | Code | 10 | Name of the VAT statement template |
| `Statement Name` | Code | 10 | VAT statement name |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Row No.` | Code | 10 | Row number shown in the report |
| `Description` | Text | 100 | Text that describes the record |
| `Type` | Enum |  | Kind of record (0 Account Totaling, 1 VAT Entry Totaling, 2 Row Totaling, 3 Description) |
| `Account Totaling` | Text | 30 | Total of the accounts |
| `Gen. Posting Type` | Enum |  | General posting type (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Row Totaling` | Text | 50 | Row totaling |
| `Amount Type` | Enum |  | Amount type (0 blank, 1 Amount, 2 Base, 3 Unrealized Amount, 4 Unrealized Base, 6 Non-Deductible Amount, 7 Non-Deductible Base, 8 Full Amount, 9 Full Base) |
| `Calculate with` | Option |  | Sign used in the calculation (0 Sign, 1 Opposite Sign) |
| `Print` | Boolean |  | Print |
| `Print with` | Option |  | Print mark (0 Sign, 1 Opposite Sign) |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `New Page` | Boolean |  | Start on a new page in the report |
| `Tax Jurisdiction Code` | Code | 10 | Authority the sales tax is paid to |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `Box No.` | Text | 30 | Box number on the return |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Statement Template Name` | [`VAT Statement Template`](#vat-statement-template) | Matches Name |
| `Statement Name` | [`VAT Statement Name`](#vat-statement-name) | Matches Name; Statement Template Name = Statement Template Name |
| `Account Totaling` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](#vat-product-posting-group) | Matches Code |
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](#tax-jurisdiction) | Matches Code |

## VAT Report Header

VAT report headers

> Table number 740. SQL name: `[COMPANY NAME$VAT Report Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Report Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: VAT Group Management `$c50a4bf0-db51-4ad2-88d5-fe2287da0eb8`.

**Primary key:** `VAT Report Config. Code, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `VAT Report Config. Code` | Enum |  | VAT report configuration code (0 EC Sales List, 1 VAT Return, 2 Intrastat Report, 5010 Service Declaration) |
| `VAT Report Type` | Option |  | VAT report type (0 Standard, 1 Corrective, 2 Supplementary) |
| `Start Date` | Date |  | First day it is valid or takes place |
| `End Date` | Date |  | Last day it is valid or takes place |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Released, 2 Submitted, 3 Accepted, 4 Closed, 5 Rejected, 6 Canceled) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Original Report No.` | Code | 20 | Number of the original report |
| `Period Type` | Option |  | Period type (0 blank, 1 blank, 2 Month, 3 Quarter, 4 Year, 5 Bi-Monthly, 6 Half-Year, 7 Half-Month, 8 Weekly) |
| `Period No.` | Integer |  | Period number |
| `Period Year` | Integer |  | Period year |
| `Message Id` | Text | 250 | Message number |
| `Statement Template Name` | Code | 10 | Name of the VAT statement template |
| `Statement Name` | Code | 10 | VAT statement name |
| `VAT Report Version` | Code | 10 | VAT report version |
| `Submitted By` | Guid |  | User who sent it |
| `Submitted Date` | Date |  | Date sent |
| `Return Period No.` | Code | 20 | Number of the return period |
| `Additional Information` | Code | 50 | Extra information about the record |
| `Created Date-Time` | DateTime |  | Date and time created |
| `Country/Region Filter` | Text | 250 | Filter on country/region |
| `Amounts in Add. Rep. Currency` | Boolean |  | Amounts are in the additional reporting currency |
| `VAT Group Return` | Boolean |  | VAT group return; added by VAT Group Management |
| `VAT Group Status` | Text | 20 | VAT group status; added by VAT Group Management |
| `VAT Group Settlement Posted` | Boolean |  | VAT group settlement has been posted; added by VAT Group Management |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VAT Report Config. Code` | [`VAT Reports Configuration`](#vat-reports-configuration) | Matches VAT Report Type |
| `Statement Template Name` | [`VAT Statement Template`](#vat-statement-template) | Matches Name |
| `Statement Name` | [`VAT Statement Name`](#vat-statement-name) | Matches Name; Statement Template Name = Statement Template Name |
| `VAT Report Version` | [`VAT Reports Configuration`](#vat-reports-configuration) | Matches VAT Report Version; VAT Report Type = VAT Report Config. Code |
| `Submitted By` | [`User`](30-platform.md#user) | Matches User Security ID |

## VAT Report Line

VAT report lines

> Table number 741. SQL name: `[COMPANY NAME$VAT Report Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Report Line]` in NAV (if that version has it).

**Primary key:** `VAT Report No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VAT Report No.` | Code | 20 | VAT report it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Type` | Enum |  | Kind of record (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `Base` | Decimal |  | Base amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Bill-to/Pay-to No.` | Code | 20 | Number of the customer billed or the vendor paid |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Internal Ref. No.` | Text | 30 | Internal reference number |
| `Unrealized Amount` | Decimal |  | Unrealized VAT amount |
| `Unrealized Base` | Decimal |  | Unrealized VAT base |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Record Identifier` | Code | 30 | Record identifier |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VAT Report No.` | [`VAT Report Header`](#vat-report-header) | Matches No. |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Bill-to/Pay-to No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Type = Purchase |
| `Bill-to/Pay-to No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Type = Sale |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](#vat-product-posting-group) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |

## VAT Return Period

VAT return periods

> Table number 737. SQL name: `[COMPANY NAME$VAT Return Period$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Return Period]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Period Key` | Code | 10 | Period key |
| `Start Date` | Date |  | First day it is valid or takes place |
| `End Date` | Date |  | Last day it is valid or takes place |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Status` | Option |  | Stage the record is in (0 Open, 1 Closed) |
| `Received Date` | Date |  | Date received |
| `VAT Return No.` | Code | 20 | VAT return number |
| `VAT Return Status` | Enum |  | VAT return status (0 Open, 1 Released, 2 Submitted, 3 Accepted, 4 Closed, 5 Rejected, 6 Canceled); FlowField, not in SQL, calculated from VAT Report Header |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VAT Return No.` | [`VAT Report Header`](#vat-report-header) | Matches No.; No. = VAT Return No.; when VAT Return No. ≠ '' |

## VAT Registration No. Format

VAT registration number formats by country

> Table number 381. SQL name: `[COMPANY NAME$VAT Registration No_ Format$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Registration No_ Format]` in NAV (if that version has it).

**Primary key:** `Country/Region Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Format` | Text | 20 | Format |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## VAT Registration Log

Log of VAT registration number checks

> Table number 249. SQL name: `[COMPANY NAME$VAT Registration Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Registration Log]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Account Type` | Enum |  | Account type (0 Customer, 1 Vendor, 2 Contact, 3 Company Information) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Status` | Option |  | Stage the record is in (0 Not Verified, 1 Valid, 2 Invalid) |
| `Verified Name` | Text | 150 | Verified name |
| `Verified Address` | Text | 150 | Verified address |
| `Verified Date` | DateTime |  | Date validated |
| `Request Identifier` | Text | 200 | Query identifier |
| `Verified Street` | Text | 50 | Verified street |
| `Verified Postcode` | Text | 20 | Verified postal code |
| `Verified City` | Text | 30 | Verified city |
| `Details Status` | Enum |  | Status of the details (0 Not Verified, 1 Valid, 2 Not Valid, 3 Partially Valid, 4 Ignored) |
| `Template` | Code | 20 | Template it is based on |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Template` | [`VAT Reg. No. Srv. Template`](#vat-reg-no-srv-template) | Matches Code |

## VAT Reporting Code

VAT reporting codes

> Table number 344. SQL name: `[COMPANY NAME$VAT Reporting Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Reporting Code]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 250 | Text that describes the record |

## Alt. Cust. VAT Reg.

VAT registration numbers of a customer in other countries

> Table number 213. SQL name: `[COMPANY NAME$Alt_ Cust_ VAT Reg_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Alt_ Cust_ VAT Reg_]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Customer No.` | Code | 20 | Number of the customer card |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](#vat-business-posting-group) | Matches Code |

## Tax Area

Tax areas (US and Canada)

> Table number 318. SQL name: `[COMPANY NAME$Tax Area$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Tax Area]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |

## Tax Area Line

Tax jurisdictions of a tax area

> Table number 319. SQL name: `[COMPANY NAME$Tax Area Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Tax Area Line]` in NAV (if that version has it).

**Primary key:** `Tax Area, Tax Jurisdiction Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Tax Area` | Code | 20 | Tax area |
| `Tax Jurisdiction Code` | Code | 10 | Authority the sales tax is paid to |
| `Jurisdiction Description` | Text | 100 | Description of the tax jurisdiction; FlowField, not in SQL, calculated from Tax Jurisdiction |
| `Calculation Order` | Integer |  | Calculation order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Tax Area` | [`Tax Area`](#tax-area) | Matches Code |
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](#tax-jurisdiction) | Matches Code |

## Tax Detail

Sales tax rates

> Table number 322. SQL name: `[COMPANY NAME$Tax Detail$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Tax Detail]` in NAV (if that version has it).

**Primary key:** `Tax Jurisdiction Code, Tax Group Code, Tax Type, Effective Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Tax Jurisdiction Code` | Code | 10 | Authority the sales tax is paid to |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Tax Type` | Option |  | Tax type (0 Sales Tax, 1 Excise Tax) |
| `Maximum Amount/Qty.` | Decimal |  | Maximum amount or quantity |
| `Tax Below Maximum` | Decimal |  | Tax rate below the maximum |
| `Tax Above Maximum` | Decimal |  | Tax rate above the maximum |
| `Effective Date` | Date |  | Date it takes effect |
| `Calculate Tax on Tax` | Boolean |  | Calculate tax on tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](#tax-jurisdiction) | Matches Code |
| `Tax Group Code` | [`Tax Group`](#tax-group) | Matches Code |

## Tax Group

Tax groups

> Table number 321. SQL name: `[COMPANY NAME$Tax Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Tax Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Last Modified DateTime` | DateTime |  | Date and time last changed |

## Tax Jurisdiction

Tax jurisdictions

> Table number 320. SQL name: `[COMPANY NAME$Tax Jurisdiction$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Tax Jurisdiction]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Tax Account (Sales)` | Code | 20 | Account for sales tax |
| `Tax Account (Purchases)` | Code | 20 | Account for purchase tax |
| `Report-to Jurisdiction` | Code | 10 | Tax jurisdiction reported to |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Tax Group Filter` | Code | 20 | Filter on tax groups; FlowFilter, not in SQL |
| `Unreal. Tax Acc. (Sales)` | Code | 20 | Account for unrealized sales tax |
| `Unreal. Tax Acc. (Purchases)` | Code | 20 | Account for unrealized purchase tax |
| `Reverse Charge (Purchases)` | Code | 20 | Reverse charge tax account for purchases |
| `Unreal. Rev. Charge (Purch.)` | Code | 20 | Unrealized reverse charge tax account for purchases |
| `Unrealized VAT Type` | Option |  | Unrealized VAT type (0 blank, 1 Percentage, 2 First, 3 Last, 4 First (Fully Paid), 5 Last (Fully Paid)) |
| `Calculate Tax on Tax` | Boolean |  | Calculate tax on tax |
| `Adjust for Payment Discount` | Boolean |  | Adjust VAT for payment discounts |
| `Name` | Text | 30 | Name shown for the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Tax Account (Sales)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Tax Account (Purchases)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Report-to Jurisdiction` | [`Tax Jurisdiction`](#tax-jurisdiction) | Matches Code |
| `Unreal. Tax Acc. (Sales)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Unreal. Tax Acc. (Purchases)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Reverse Charge (Purchases)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Unreal. Rev. Charge (Purch.)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## VAT Clause by Doc. Type

VAT clause text by document type

> Table number 562. SQL name: `[COMPANY NAME$VAT Clause by Doc_ Type$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Clause by Doc_ Type]` in NAV (if that version has it).

**Primary key:** `VAT Clause Code, Document Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `Document Type` | Enum |  | Type of document the record belongs to (2 Invoice, 3 Credit Memo, 4 Reminder, 5 Finance Charge Memo) |
| `Description` | Text | 250 | Text that describes the record |
| `Description 2` | Text | 250 | Second description line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VAT Clause Code` | [`VAT Clause`](#vat-clause) | Matches Code |

## VAT Clause by Doc. Type Trans.

VAT clause translations by document type

> Table number 563. SQL name: `[COMPANY NAME$VAT Clause by Doc_ Type Trans_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Clause by Doc_ Type Trans_]` in NAV (if that version has it).

**Primary key:** `VAT Clause Code, Document Type, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `Document Type` | Enum |  | Type of document the record belongs to (2 Invoice, 3 Credit Memo, 4 Reminder, 5 Finance Charge Memo) |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Description` | Text | 250 | Text that describes the record |
| `Description 2` | Text | 250 | Second description line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VAT Clause Code` | [`VAT Clause`](#vat-clause) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## VAT Setup Posting Groups

Product groups in the VAT setup wizard

> Table number 1877. SQL name: `[COMPANY NAME$VAT Setup Posting Groups$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Setup Posting Groups]` in NAV (if that version has it).

**Primary key:** `VAT Prod. Posting Group, Default`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Sales VAT Account` | Code | 20 | Account for sales VAT (output VAT) |
| `Purchase VAT Account` | Code | 20 | Purchase VAT account (deductible VAT) |
| `Reverse Chrg. VAT Acc.` | Code | 20 | Account for reverse charge VAT |
| `VAT Prod. Posting Grp Desc.` | Text | 100 | Description of the VAT product group |
| `VAT Clause Desc` | Text | 250 | VAT clause |
| `Selected` | Boolean |  | Marked by the user |
| `Application Type` | Option |  | Where it applies (0 blank, 1 Items, 2 Services) |
| `Default` | Boolean |  | Used when nothing else is chosen |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sales VAT Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Purchase VAT Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Reverse Chrg. VAT Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## VAT Statement Report Line

Calculated lines of the VAT return report

> Table number 742. SQL name: `[COMPANY NAME$VAT Statement Report Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Statement Report Line]` in NAV (if that version has it).

**Primary key:** `VAT Report No., VAT Report Config. Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VAT Report No.` | Code | 20 | VAT report it belongs to |
| `VAT Report Config. Code` | Enum |  | VAT report configuration code (0 EC Sales List, 1 VAT Return, 2 Intrastat Report, 5010 Service Declaration) |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Row No.` | Code | 10 | Row number shown in the report |
| `Description` | Text | 100 | Text that describes the record |
| `Box No.` | Text | 30 | Box number on the return |
| `Base` | Decimal |  | Base amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Note` | Text | 250 | Free text note |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VAT Report No.` | [`VAT Report Header`](#vat-report-header) | Matches No. |
| `VAT Report Config. Code` | [`VAT Reports Configuration`](#vat-reports-configuration) | Matches VAT Report Type |

## VAT Report Setup

VAT reporting setup (single row)

> Table number 743. SQL name: `[COMPANY NAME$VAT Report Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Report Setup]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: VAT Group Management `$c50a4bf0-db51-4ad2-88d5-fe2287da0eb8`.

**Primary key:** `Primary key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary key` | Code | 10 | Primary key |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Modify Submitted Reports` | Boolean |  | Allow changes to submitted reports |
| `VAT Return No. Series` | Code | 20 | Number series for VAT returns |
| `VAT Return Period No. Series` | Code | 20 | Number series for VAT return periods |
| `Report Version` | Code | 10 | Report version |
| `Update Period Job Frequency` | Option |  | How often the periods are updated (0 Never, 1 Daily, 2 Weekly) |
| `Manual Receive Period CU ID` | Integer |  | Number of the codeunit that gets periods manually |
| `Manual Receive Period CU Cap` | Text | 250 | Name of the codeunit that gets periods manually; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Auto Receive Period CU ID` | Integer |  | Number of the codeunit that gets periods automatically |
| `Auto Receive Period CU Cap` | Text | 250 | Name of the codeunit that gets periods automatically; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Receive Submitted Return CU ID` | Integer |  | Number of the codeunit that receives submitted returns |
| `Receive Submitted Return CUCap` | Text | 250 | Name of the codeunit that receives submitted returns; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Period Reminder Calculation` | DateFormula |  | Reminder formula for the period |
| `Report VAT Base` | Boolean |  | Report the base amount |
| `Report VAT Note` | Boolean |  | Report the VAT note |
| `VAT Group Role` | Enum |  | Role in the VAT group; added by VAT Group Management |
| `Group Member ID` | Guid |  | VAT group member ID; added by VAT Group Management |
| `Group Representative API URL` | Text | 250 | API address of the group representative; added by VAT Group Management |
| `Group Representative Company` | Text | 30 | Company of the group representative; added by VAT Group Management |
| `Client Secret Key` | Guid |  | Storage key of the client secret; added by VAT Group Management |
| `Redirect URL` | Text | 250 | Redirect address; added by VAT Group Management |
| `Group Settlement Account` | Code | 20 | Account for VAT group settlement; added by VAT Group Management |
| `VAT Settlement Account` | Code | 20 | Account for VAT settlement; added by VAT Group Management |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `VAT Return No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `VAT Return Period No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Report Version` | [`VAT Reports Configuration`](#vat-reports-configuration) | Matches VAT Report Version |
| `Group Settlement Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `VAT Settlement Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## VAT Reports Configuration

Codeunits that run for each VAT report type

> Table number 746. SQL name: `[COMPANY NAME$VAT Reports Configuration$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Reports Configuration]` in NAV (if that version has it).

**Primary key:** `VAT Report Type, VAT Report Version`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VAT Report Type` | Enum |  | VAT report type (0 EC Sales List, 1 VAT Return, 2 Intrastat Report, 5010 Service Declaration) |
| `VAT Report Version` | Code | 10 | VAT report version |
| `Suggest Lines Codeunit ID` | Integer |  | Number of the codeunit that suggests lines |
| `Suggest Lines Codeunit Caption` | Text | 250 | Name of the codeunit that suggests lines; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Content Codeunit ID` | Integer |  | Number of the codeunit that generates the content |
| `Content Codeunit Caption` | Text | 250 | Name of the codeunit that generates the content; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Submission Codeunit ID` | Integer |  | Number of the submission codeunit |
| `Submission Codeunit Caption` | Text | 250 | Name of the submission codeunit; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Response Handler Codeunit ID` | Integer |  | Number of the codeunit that handles the response |
| `Resp. Handler Codeunit Caption` | Text | 250 | Name of the codeunit that handles the response; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Validate Codeunit ID` | Integer |  | Number of the validating codeunit |
| `Validate Codeunit Caption` | Text | 250 | Name of the validating codeunit; FlowField, not in SQL, calculated from AllObjWithCaption |
| `VAT Statement Template` | Code | 10 | VAT statement template |
| `VAT Statement Name` | Code | 10 | VAT statement name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VAT Statement Template` | [`VAT Statement Template`](#vat-statement-template) | Matches Name |
| `VAT Statement Name` | [`VAT Statement Name`](#vat-statement-name) | Matches Name |

## VAT Report Archive

Messages and responses of submitted VAT reports

> Table number 747. SQL name: `[COMPANY NAME$VAT Report Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Report Archive]` in NAV (if that version has it).

**Primary key:** `VAT Report Type, VAT Report No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VAT Report Type` | Enum |  | VAT report type (0 EC Sales List, 1 VAT Return, 2 Intrastat Report, 5010 Service Declaration) |
| `VAT Report No.` | Code | 20 | VAT report it belongs to |
| `Submitted By` | Code | 50 | User who sent it |
| `Submission Message BLOB` | Blob |  | Message sent |
| `Submittion Date` | Date |  | Date sent |
| `Response Message BLOB` | Blob |  | Response received |
| `Response Received Date` | DateTime |  | Date the response was received |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VAT Report No.` | [`VAT Report Header`](#vat-report-header) | Matches No. |
| `Submitted By` | [`User`](30-platform.md#user) | Matches User Name |

## VAT Report Error Log

Errors found when checking a VAT report

> Table number 745. SQL name: `[COMPANY NAME$VAT Report Error Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Report Error Log]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Error Message` | Text | 250 | Text of the error that occurred |

## VAT Report Line Relation

Link between a VAT report line and a VAT entry

> Table number 744. SQL name: `[COMPANY NAME$VAT Report Line Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Report Line Relation]` in NAV (if that version has it).

**Primary key:** `VAT Report No., VAT Report Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VAT Report No.` | Code | 20 | VAT report it belongs to |
| `VAT Report Line No.` | Integer |  | VAT report line number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Table No.` | Integer |  | Number of the table referred to |
| `Entry No.` | Integer |  | Running number that identifies the entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VAT Report No.` | [`VAT Report Header`](#vat-report-header) | Matches No. |
| `VAT Report Line No.` | [`VAT Report Line`](#vat-report-line) | Matches Line No. |

## ECSL VAT Report Line

EC sales list lines

> Table number 362. SQL name: `[COMPANY NAME$ECSL VAT Report Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$ECSL VAT Report Line]` in NAV (if that version has it).

**Primary key:** `Report No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Report No.` | Code | 20 | Report number |
| `Country Code` | Code | 10 | Country code |
| `Customer VAT Reg. No.` | Text | 20 | VAT registration number of the customer |
| `Total Value Of Supplies` | Decimal |  | Total value of deliveries |
| `Transaction Indicator` | Option |  | Transaction indicator (0 B2B Goods, 1 blank, 2 Triangulated Goods, 3 B2B Services) |

## ECSL VAT Report Line Relation

Link between an EC sales list line and a VAT entry

> Table number 143. SQL name: `[COMPANY NAME$ECSL VAT Report Line Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$ECSL VAT Report Line Relation]` in NAV (if that version has it).

**Primary key:** `VAT Entry No., ECSL Line No., ECSL Report No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `VAT Entry No.` | Integer |  | VAT entry number |
| `ECSL Line No.` | Integer |  | Line number in the EC sales list |
| `ECSL Report No.` | Code | 20 | Report number of the EC sales list |

## VAT Registration Log Details

Results of a VAT number check by field

> Table number 227. SQL name: `[COMPANY NAME$VAT Registration Log Details$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Registration Log Details]` in NAV (if that version has it).

**Primary key:** `Log Entry No., Field Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Log Entry No.` | Integer |  | Log entry number |
| `Field Name` | Enum |  | Name of the field in its table (0 Name, 1 Address, 2 Street, 3 Post Code, 4 City) |
| `Account Type` | Enum |  | Account type (0 Customer, 1 Vendor, 2 Contact, 3 Company Information) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Requested` | Text | 150 | Requested value |
| `Response` | Text | 150 | Response from the service |
| `Current Value` | Text | 150 | Value on the card |
| `Status` | Enum |  | Stage the record is in (0 Not Valid, 1 Accepted, 2 Applied, 3 Valid) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Log Entry No.` | [`VAT Registration Log`](#vat-registration-log) | Matches Entry No. |

## VAT Reg. No. Srv Config

Settings of the EU VAT number validation service

> Table number 248. SQL name: `[COMPANY NAME$VAT Reg_ No_ Srv Config$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Reg_ No_ Srv Config]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Enabled` | Boolean |  | In use at the moment |
| `Service Endpoint` | Text | 250 | Service address |
| `Default Template Code` | Code | 20 | Default template code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Default Template Code` | [`VAT Reg. No. Srv. Template`](#vat-reg-no-srv-template) | Matches Code |

## VAT Reg. No. Srv. Template

Which details are compared in the validation

> Table number 226. SQL name: `[COMPANY NAME$VAT Reg_ No_ Srv_ Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Reg_ No_ Srv_ Template]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Account Type` | Enum |  | Account type (0 None, 1 Customer, 2 Vendor, 3 Contact) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Validate Name` | Boolean |  | Validate the name |
| `Validate Street` | Boolean |  | Validate the street |
| `Validate City` | Boolean |  | Validate the city |
| `Validate Post Code` | Boolean |  | Validate the postal code |
| `Ignore Details` | Boolean |  | Ignore the details |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## VAT Rate Change Setup

Settings of the VAT rate change tool (single row)

> Table number 550. SQL name: `[COMPANY NAME$VAT Rate Change Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Rate Change Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Update Gen. Prod. Post. Groups` | Option |  | Update general product posting groups (0 VAT Prod. Posting Group, 1 blank, 2 blank, 3 No) |
| `Update G/L Accounts` | Option |  | Update G/L accounts (0 VAT Prod. Posting Group, 1 Gen. Prod. Posting Group, 2 Both, 3 No) |
| `Update Items` | Option |  | Update item cards (0 VAT Prod. Posting Group, 1 Gen. Prod. Posting Group, 2 Both, 3 No) |
| `Update Item Templates` | Option |  | Update item templates (0 VAT Prod. Posting Group, 1 Gen. Prod. Posting Group, 2 Both, 3 No) |
| `Update Item Charges` | Option |  | Update item charges (0 VAT Prod. Posting Group, 1 Gen. Prod. Posting Group, 2 Both, 3 No) |
| `Update Resources` | Option |  | Update resources (0 VAT Prod. Posting Group, 1 Gen. Prod. Posting Group, 2 Both, 3 No) |
| `Update Gen. Journal Lines` | Option |  | Update general journal lines (0 VAT Prod. Posting Group, 1 Gen. Prod. Posting Group, 2 Both, 3 No) |
| `Update Gen. Journal Allocation` | Option |  | Update journal allocations (0 VAT Prod. Posting Group, 1 Gen. Prod. Posting Group, 2 Both, 3 No) |
| `Update Std. Gen. Jnl. Lines` | Option |  | Update standard general journal lines (0 VAT Prod. Posting Group, 1 Gen. Prod. Posting Group, 2 Both, 3 No) |
| `Update Res. Journal Lines` | Option |  | Update resource journal lines (0 blank, 1 Gen. Prod. Posting Group, 2 blank, 3 No) |
| `Update Job Journal Lines` | Option |  | Update project journal lines (0 blank, 1 Gen. Prod. Posting Group, 2 blank, 3 No) |
| `Update Requisition Lines` | Option |  | Update requisition lines (0 blank, 1 Gen. Prod. Posting Group, 2 blank, 3 No) |
| `Update Std. Item Jnl. Lines` | Option |  | Update the standard item journal (0 blank, 1 Gen. Prod. Posting Group, 2 blank, 3 No) |
| `Update Sales Documents` | Option |  | Update sales documents (0 VAT Prod. Posting Group, 1 Gen. Prod. Posting Group, 2 Both, 3 No) |
| `Update Purchase Documents` | Option |  | Update purchase documents (0 VAT Prod. Posting Group, 1 Gen. Prod. Posting Group, 2 Both, 3 No) |
| `Update Reminders` | Option |  | Update reminders (0 VAT Prod. Posting Group, 1 blank, 2 blank, 3 No) |
| `Update Finance Charge Memos` | Option |  | Update finance charge memos (0 VAT Prod. Posting Group, 1 blank, 2 blank, 3 No) |
| `VAT Rate Change Tool Completed` | Boolean |  | Rate change tool has been completed |
| `Ignore Status on Sales Docs.` | Boolean |  | Ignore the status on sales documents |
| `Ignore Status on Purch. Docs.` | Boolean |  | Ignore the status on purchase documents |
| `Perform Conversion` | Boolean |  | Actually perform the conversion |
| `Item Filter` | Text | 250 | Filter on items |
| `Account Filter` | Text | 250 | Filter on accounts |
| `Resource Filter` | Text | 250 | Filter on resources |
| `Update Unit Price For G/L Acc.` | Boolean |  | Update the unit price on G/L account lines |
| `Upd. Unit Price For Item Chrg.` | Boolean |  | Update the unit price on item charge lines |
| `Upd. Unit Price For FA` | Boolean |  | Update the unit price on fixed asset lines |
| `Update Production Orders` | Option |  | Update production orders (0 blank, 1 Gen. Prod. Posting Group, 2 blank, 3 No) |
| `Update Work Centers` | Option |  | Update work centers (0 blank, 1 Gen. Prod. Posting Group, 2 blank, 3 No) |
| `Update Machine Centers` | Option |  | Update machine centers (0 blank, 1 Gen. Prod. Posting Group, 2 blank, 3 No) |
| `Update Service Docs.` | Option |  | Update service documents (0 VAT Prod. Posting Group, 1 Gen. Prod. Posting Group, 2 Both, 3 No) |
| `Update Serv. Price Adj. Detail` | Option |  | Update service price adjustments (0 blank, 1 Gen. Prod. Posting Group, 2 blank, 3 No) |
| `Ignore Status on Service Docs.` | Boolean |  | Ignore the status on service documents |

## VAT Rate Change Conversion

Old and new groups in a VAT rate change

> Table number 551. SQL name: `[COMPANY NAME$VAT Rate Change Conversion$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Rate Change Conversion]` in NAV (if that version has it).

**Primary key:** `Type, From Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Option |  | Kind of record (0 VAT Prod. Posting Group, 1 Gen. Prod. Posting Group) |
| `From Code` | Code | 20 | Old code |
| `To Code` | Code | 20 | New code |
| `Converted Date` | Date |  | Date converted |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `From Code` | [`VAT Product Posting Group`](#vat-product-posting-group) | Matches Code; when Type = VAT Prod. Posting Group |
| `From Code` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code; when Type = Gen. Prod. Posting Group |
| `To Code` | [`VAT Product Posting Group`](#vat-product-posting-group) | Matches Code; when Type = VAT Prod. Posting Group |
| `To Code` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code; when Type = Gen. Prod. Posting Group |

## VAT Rate Change Log Entry

Records changed by a VAT rate change

> Table number 552. SQL name: `[COMPANY NAME$VAT Rate Change Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$VAT Rate Change Log Entry]` in NAV (if that version has it).

**Primary key:** `Converted Date, Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Converted Date` | Date |  | Date converted |
| `Entry No.` | BigInteger |  | Running number that identifies the entry |
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Caption` | Text | 80 | Name of the table referred to; FlowField, not in SQL, calculated from AllObj |
| `Record ID` | RecordId |  | RecordID of the record |
| `Old Gen. Prod. Posting Group` | Code | 20 | Previous general product posting group |
| `New Gen. Prod. Posting Group` | Code | 20 | New general product posting group |
| `Old VAT Prod. Posting Group` | Code | 20 | Previous VAT product posting group |
| `New VAT Prod. Posting Group` | Code | 20 | New VAT product posting group |
| `Converted` | Boolean |  | Converted |
| `Description` | Text | 250 | Text that describes the record |

## Tax Area Translation

Translations of tax area names

> Table number 316. SQL name: `[COMPANY NAME$Tax Area Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Tax Area Translation]` in NAV (if that version has it).

**Primary key:** `Tax Area Code, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Tax Area Code` | [`Tax Area`](#tax-area) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Tax Jurisdiction Translation

Translations of tax jurisdiction names

> Table number 327. SQL name: `[COMPANY NAME$Tax Jurisdiction Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Tax Jurisdiction Translation]` in NAV (if that version has it).

**Primary key:** `Tax Jurisdiction Code, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Tax Jurisdiction Code` | Code | 10 | Authority the sales tax is paid to |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](#tax-jurisdiction) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Tax Setup

Sales tax setup (single row)

> Table number 326. SQL name: `[COMPANY NAME$Tax Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Tax Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Auto. Create Tax Details` | Boolean |  | Create tax details automatically |
| `Non-Taxable Tax Group Code` | Code | 20 | Code of the non-taxable group |
| `Tax Account (Sales)` | Code | 20 | Account for sales tax |
| `Tax Account (Purchases)` | Code | 20 | Account for purchase tax |
| `Unreal. Tax Acc. (Sales)` | Code | 20 | Account for unrealized sales tax |
| `Unreal. Tax Acc. (Purchases)` | Code | 20 | Account for unrealized purchase tax |
| `Reverse Charge (Purchases)` | Code | 20 | Reverse charge tax account for purchases |
| `Unreal. Rev. Charge (Purch.)` | Code | 20 | Unrealized reverse charge tax account for purchases |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Non-Taxable Tax Group Code` | [`Tax Group`](#tax-group) | Matches Code |
| `Tax Account (Sales)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Tax Account (Purchases)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Unreal. Tax Acc. (Sales)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Unreal. Tax Acc. (Purchases)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Reverse Charge (Purchases)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Unreal. Rev. Charge (Purch.)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
