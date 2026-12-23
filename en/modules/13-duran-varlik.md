# Fixed Assets

[← Home](../README.md) · [Türkçe](../../moduller/13-duran-varlik.md) · 37 tables

| Table | Description |
|---|---|
| [`Fixed Asset`](#fixed-asset) | Fixed asset card |
| [`FA Ledger Entry`](#fa-ledger-entry) | Fixed asset ledger entries |
| [`FA Depreciation Book`](#fa-depreciation-book) | Depreciation book settings and values of a fixed asset |
| [`Depreciation Book`](#depreciation-book) | Depreciation books (tax, management and so on) |
| [`FA Posting Group`](#fa-posting-group) | Fixed asset posting groups |
| [`FA Journal Line`](#fa-journal-line) | Fixed asset journal lines that do not affect G/L |
| [`FA Journal Batch`](#fa-journal-batch) | Fixed asset journal batches |
| [`FA Journal Template`](#fa-journal-template) | Fixed asset journal templates |
| [`FA Register`](#fa-register) | Fixed asset registers |
| [`FA Class`](#fa-class) | Fixed asset classes |
| [`FA Subclass`](#fa-subclass) | Fixed asset subclasses |
| [`FA Location`](#fa-location) | Fixed asset locations |
| [`FA Setup`](#fa-setup) | Fixed asset setup (single row) |
| [`FA Allocation`](#fa-allocation) | Allocation of fixed asset amounts to accounts |
| [`FA Posting Type Setup`](#fa-posting-type-setup) | Depreciation settings of the posting types |
| [`FA Reclass. Journal Line`](#fa-reclass-journal-line) | Fixed asset reclassification journal lines |
| [`Depreciation Table Header`](#depreciation-table-header) | Headers of user-defined depreciation tables |
| [`Depreciation Table Line`](#depreciation-table-line) | Lines of user-defined depreciation tables |
| [`Main Asset Component`](#main-asset-component) | Components of the main asset |
| [`Maintenance`](#maintenance) | Maintenance codes |
| [`Maintenance Ledger Entry`](#maintenance-ledger-entry) | Maintenance ledger entries |
| [`Maintenance Registration`](#maintenance-registration) | Maintenance registrations |
| [`Insurance`](#insurance) | Insurance policies |
| [`Insurance Type`](#insurance-type) | Insurance types |
| [`Ins. Coverage Ledger Entry`](#ins-coverage-ledger-entry) | Insurance coverage ledger entries |
| [`Insurance Journal Line`](#insurance-journal-line) | Unposted insurance journal lines |
| [`Insurance Register`](#insurance-register) | Insurance registers |
| [`FA Journal Setup`](#fa-journal-setup) | Journals to use for each depreciation book |
| [`FA Posting Type`](#fa-posting-type) | Names of the fixed asset posting types |
| [`FA Date Type`](#fa-date-type) | Names of the fixed asset date types |
| [`FA Matrix Posting Type`](#fa-matrix-posting-type) | Posting types in the fixed asset matrix |
| [`FA Reclass. Journal Batch`](#fa-reclass-journal-batch) | Fixed asset reclassification journal batches |
| [`FA Reclass. Journal Template`](#fa-reclass-journal-template) | Fixed asset reclassification journal templates |
| [`Insurance Journal Batch`](#insurance-journal-batch) | Insurance journal batches |
| [`Insurance Journal Template`](#insurance-journal-template) | Insurance journal templates |
| [`Adv. Bonus Depreciation Setup`](#adv-bonus-depreciation-setup) | Bonus depreciation settings by asset subclass |
| [`Total Value Insured`](#total-value-insured) | Insured value of a fixed asset by policy |

## Fixed Asset

Fixed asset card

> Table number 5600. SQL name: `[COMPANY NAME$Fixed Asset$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Fixed Asset]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Fixed asset number |
| `Description` | Text | 100 | Text that describes the record |
| `Search Description` | Code | 100 | Alternative description used when searching |
| `Description 2` | Text | 50 | Second description line |
| `FA Class Code` | Code | 10 | Fixed asset class code |
| `FA Subclass Code` | Code | 10 | Fixed asset subclass code |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `FA Location Code` | Code | 10 | Fixed asset location code |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Main Asset/Component` | Enum |  | Main asset or component (0 blank, 1 Main Asset, 2 Component) |
| `Component of Main Asset` | Code | 20 | Main asset it belongs to |
| `Budgeted Asset` | Boolean |  | Budgeted asset |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Responsible Employee` | Code | 20 | Employee responsible |
| `Serial No.` | Text | 50 | Serial number of the individual unit |
| `Last Date Modified` | Date |  | Date last changed |
| `Insured` | Boolean |  | Insured; FlowField, not in SQL, calculated from Ins. Coverage Ledger Entry |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Comment Line |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Maintenance Vendor No.` | Code | 20 | Number of the vendor that does the maintenance |
| `Under Maintenance` | Boolean |  | Under maintenance |
| `Next Service Date` | Date |  | Next maintenance date |
| `Inactive` | Boolean |  | Not in use at the moment |
| `FA Posting Date Filter` | Date |  | Filter on fixed asset posting date; FlowFilter, not in SQL |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `FA Posting Group` | Code | 20 | Fixed asset posting group |
| `Acquired` | Boolean |  | Acquired; FlowField, not in SQL, calculated from FA Depreciation Book |
| `Image` | Media |  | Image (media) |
| `FA Location Id` | Guid |  | SystemId of the fixed asset location |
| `Responsible Employee Id` | Guid |  | SystemId of the responsible employee |
| `Default Sust. Account` | Code | 20 | Default sustainability account; added by Sustainability |
| `Default CO2 Emission` | Decimal |  | Default CO2 emission; added by Sustainability |
| `Default CH4 Emission` | Decimal |  | Default CH4 emission; added by Sustainability |
| `Default N2O Emission` | Decimal |  | Default N2O emission; added by Sustainability |
| `Exclude from Intrastat Report` | Boolean |  | Leave out of the Intrastat report; added by Intrastat Core |
| `Tariff No.` | Code | 20 | Customs tariff number; added by Intrastat Core |
| `Country/Region of Origin Code` | Code | 10 | Country/region code of origin; added by Intrastat Core |
| `Gross Weight` | Decimal |  | Weight including packaging; added by Intrastat Core |
| `Net Weight` | Decimal |  | Weight without packaging; added by Intrastat Core |
| `Supplementary Unit of Measure` | Code | 10 | Supplementary unit of measure (Intrastat); added by Intrastat Core |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Withholding tax product posting group; added by Withholding Tax |
| `Excise Tax Type` | Code | 20 | Excise tax type; added by Excise Taxes |
| `Quantity for Excise Tax` | Decimal |  | Taxable quantity; added by Excise Taxes |
| `Excise Unit of Measure Code` | Code | 10 | Unit of measure for the taxable quantity; added by Excise Taxes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FA Class Code` | [`FA Class`](#fa-class) | Matches Code |
| `FA Subclass Code` | [`FA Subclass`](#fa-subclass) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `FA Location Code` | [`FA Location`](#fa-location) | Matches Code |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Component of Main Asset` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `Responsible Employee` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |
| `Maintenance Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `FA Posting Group` | [`FA Posting Group`](#fa-posting-group) | Matches Code |
| `FA Location Id` | [`FA Location`](#fa-location) | Matches SystemId |
| `Responsible Employee Id` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches SystemId |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Tariff No.` | [`Tariff Number`](08-stok.md#tariff-number) | Matches No. |
| `Country/Region of Origin Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Supplementary Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Matches Code |
| `Excise Tax Type` | [`Excise Tax Type`](29-diger-eklentiler.md#excise-tax-type) | Matches Code |
| `Excise Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## FA Ledger Entry

Fixed asset ledger entries

> Table number 5601. SQL name: `[COMPANY NAME$FA Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Ledger Entry]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `G/L Entry No.` | Integer |  | Entry in the general ledger |
| `FA No.` | Code | 20 | Fixed asset number |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document Date` | Date |  | Date on the document itself |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Description` | Text | 100 | Text that describes the record |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `FA Posting Category` | Enum |  | Fixed asset posting category (0 blank, 1 Disposal, 2 Bal. Disposal) |
| `FA Posting Type` | Enum |  | Fixed asset posting type (0 Acquisition Cost, 1 Depreciation, 2 Write-Down, 3 Appreciation, 4 Custom 1, 5 Custom 2, 6 Proceeds on Disposal, 7 Salvage Value, 8 Gain/Loss, 9 Book Value on Disposal, 11 Bonus Depreciation, 14 Derogatory) |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Reclassification Entry` | Boolean |  | Reclassification entry |
| `Part of Book Value` | Boolean |  | Included in the book value |
| `Part of Depreciable Basis` | Boolean |  | Included in the depreciable basis |
| `Disposal Calculation Method` | Option |  | How the disposal is calculated (0 blank, 1 Net, 2 Gross) |
| `Disposal Entry No.` | Integer |  | Order of the disposal entry |
| `No. of Depreciation Days` | Integer |  | Number of depreciation days |
| `Quantity` | Decimal |  | Number of units |
| `FA No./Budgeted FA No.` | Code | 20 | Number of the fixed asset or budgeted asset |
| `FA Subclass Code` | Code | 10 | Fixed asset subclass code |
| `FA Location Code` | Code | 10 | Fixed asset location code |
| `FA Posting Group` | Code | 20 | Fixed asset posting group |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Depreciation Method` | Enum |  | Depreciation method (0 Straight-Line, 1 Declining-Balance 1, 2 Declining-Balance 2, 3 DB1/SL, 4 DB2/SL, 5 User-Defined, 6 Manual) |
| `Depreciation Starting Date` | Date |  | Date depreciation starts |
| `Straight-Line %` | Decimal |  | Straight-line depreciation rate (%) |
| `No. of Depreciation Years` | Decimal |  | Depreciation life in years |
| `Fixed Depr. Amount` | Decimal |  | Fixed depreciation amount |
| `Declining-Balance %` | Decimal |  | Declining-balance rate (%) |
| `Depreciation Table Code` | Code | 10 | Depreciation table code |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Gen. Posting Type` | Enum |  | General posting type (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `FA Class Code` | Code | 10 | Fixed asset class code |
| `FA Exchange Rate` | Decimal |  | Fixed asset exchange rate |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Result on Disposal` | Option |  | Gain or loss on disposal (0 blank, 1 Gain, 2 Loss) |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Index Entry` | Boolean |  | Entry that adjusts values for inflation |
| `Canceled from FA No.` | Code | 20 | Number of the fixed asset it was canceled from |
| `Depreciation Ending Date` | Date |  | Date depreciation ends |
| `Use FA Ledger Check` | Boolean |  | Use the fixed asset ledger check |
| `Automatic Entry` | Boolean |  | Automatic posting |
| `Depr. Starting Date (Custom 1)` | Date |  | Depreciation start (custom 1) |
| `Depr. Ending Date (Custom 1)` | Date |  | Depreciation end (custom 1) |
| `Accum. Depr. % (Custom 1)` | Decimal |  | Accumulated depreciation percentage (custom 1) |
| `Depr. % this year (Custom 1)` | Decimal |  | This year's depreciation percentage (custom 1) |
| `Property Class (Custom 1)` | Option |  | Asset class (0 blank, 1 Personal Property, 2 Real Property) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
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
| `Derogatory Excluded` | Boolean |  | Excluded from derogatory depreciation |
| `Derogatory Source Entry No.` | Integer |  | Source entry of the derogatory depreciation |
| `Legacy Derogatory Ambiguous` | Boolean |  | Ambiguous old derogatory entry |
| `Non-Ded. VAT FA Cost` | Boolean |  | Non-deductible VAT added to the fixed asset cost |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Excise Tax Posted` | Boolean |  | Excise tax has been posted; added by Excise Taxes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No. |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Matches Code |
| `FA No./Budgeted FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `FA Subclass Code` | [`FA Subclass`](#fa-subclass) | Matches Code |
| `FA Location Code` | [`FA Location`](#fa-location) | Matches Code |
| `FA Posting Group` | [`FA Posting Group`](#fa-posting-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Depreciation Table Code` | [`Depreciation Table Header`](#depreciation-table-header) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `FA Class Code` | [`FA Class`](#fa-class) | Matches Code |
| `Canceled from FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Reversed by Entry No.` | [`FA Ledger Entry`](#fa-ledger-entry) | Matches Entry No. |
| `Reversed Entry No.` | [`FA Ledger Entry`](#fa-ledger-entry) | Matches Entry No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Derogatory Source Entry No.` | [`FA Ledger Entry`](#fa-ledger-entry) | Matches Entry No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |

## FA Depreciation Book

Depreciation book settings and values of a fixed asset

> Table number 5612. SQL name: `[COMPANY NAME$FA Depreciation Book$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Depreciation Book]` in NAV (if that version has it).

> Acquisition cost, depreciation and book value are FlowFields calculated from `FA Ledger Entry`.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `FA No., Depreciation Book Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FA No.` | Code | 20 | Fixed asset number |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Depreciation Method` | Enum |  | Depreciation method (0 Straight-Line, 1 Declining-Balance 1, 2 Declining-Balance 2, 3 DB1/SL, 4 DB2/SL, 5 User-Defined, 6 Manual) |
| `Depreciation Starting Date` | Date |  | Date depreciation starts |
| `Straight-Line %` | Decimal |  | Straight-line depreciation rate (%) |
| `No. of Depreciation Years` | Decimal |  | Depreciation life in years |
| `No. of Depreciation Months` | Decimal |  | Depreciation life in months |
| `Fixed Depr. Amount` | Decimal |  | Fixed depreciation amount |
| `Declining-Balance %` | Decimal |  | Declining-balance rate (%) |
| `Depreciation Table Code` | Code | 10 | Depreciation table code |
| `Final Rounding Amount` | Decimal |  | Last rounding amount |
| `Ending Book Value` | Decimal |  | Book value at the end of the period |
| `FA Posting Group` | Code | 20 | Fixed asset posting group |
| `Depreciation Ending Date` | Date |  | Date depreciation ends |
| `Acquisition Cost` | Decimal |  | Acquisition cost; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Depreciation` | Decimal |  | Depreciation; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Book Value` | Decimal |  | Net book value; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Proceeds on Disposal` | Decimal |  | Proceeds on disposal; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Gain/Loss` | Decimal |  | Gain or loss; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Write-Down` | Decimal |  | Write-down; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Appreciation` | Decimal |  | Appreciation; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Custom 1` | Decimal |  | Custom amount 1; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Custom 2` | Decimal |  | Custom amount 2; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Depreciable Basis` | Decimal |  | Basis for depreciation; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Salvage Value` | Decimal |  | Value left at the end of the depreciation; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Book Value on Disposal` | Decimal |  | Book value on disposal; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Maintenance` | Decimal |  | Maintenance; FlowField, not in SQL, calculated from Maintenance Ledger Entry |
| `Maintenance Code Filter` | Code | 10 | Filter on maintenance codes; FlowFilter, not in SQL |
| `FA Posting Date Filter` | Date |  | Filter on fixed asset posting date; FlowFilter, not in SQL |
| `Acquisition Date` | Date |  | Acquisition date |
| `G/L Acquisition Date` | Date |  | Acquisition date in G/L |
| `Disposal Date` | Date |  | Disposal date |
| `Last Acquisition Cost Date` | Date |  | Last acquisition cost date |
| `Last Depreciation Date` | Date |  | Last depreciation date |
| `Last Write-Down Date` | Date |  | Last write-down date |
| `Last Appreciation Date` | Date |  | Last appreciation date |
| `Last Custom 1 Date` | Date |  | Last custom 1 date |
| `Last Custom 2 Date` | Date |  | Last custom 2 date |
| `Last Salvage Value Date` | Date |  | Last salvage value date |
| `FA Exchange Rate` | Decimal |  | Fixed asset exchange rate |
| `Fixed Depr. Amount below Zero` | Decimal |  | Fixed depreciation when the book value is below zero |
| `Last Date Modified` | Date |  | Date last changed |
| `First User-Defined Depr. Date` | Date |  | First user-defined depreciation date |
| `Use FA Ledger Check` | Boolean |  | Use the fixed asset ledger check |
| `Last Maintenance Date` | Date |  | Last maintenance date |
| `Depr. below Zero %` | Decimal |  | Depreciation rate below zero (%) |
| `Projected Disposal Date` | Date |  | Projected disposal date |
| `Projected Proceeds on Disposal` | Decimal |  | Projected proceeds on disposal |
| `Depr. Starting Date (Custom 1)` | Date |  | Depreciation start (custom 1) |
| `Depr. Ending Date (Custom 1)` | Date |  | Depreciation end (custom 1) |
| `Accum. Depr. % (Custom 1)` | Decimal |  | Accumulated depreciation percentage (custom 1) |
| `Depr. This Year % (Custom 1)` | Decimal |  | This year's depreciation percentage (custom 1) |
| `Property Class (Custom 1)` | Option |  | Asset class (0 blank, 1 Personal Property, 2 Real Property) |
| `Description` | Text | 100 | Text that describes the record |
| `Main Asset/Component` | Enum |  | Main asset or component (0 blank, 1 Main Asset, 2 Component) |
| `Component of Main Asset` | Code | 20 | Main asset it belongs to |
| `FA Add.-Currency Factor` | Decimal |  | Additional currency factor for fixed assets |
| `Use Half-Year Convention` | Boolean |  | Use the half-year convention |
| `Use DB% First Fiscal Year` | Boolean |  | Use the declining-balance rate in the first fiscal year |
| `Temp. Ending Date` | Date |  | Temporary ending date |
| `Temp. Fixed Depr. Amount` | Decimal |  | Temporary fixed depreciation amount |
| `Ignore Def. Ending Book Value` | Boolean |  | Ignore the default ending book value |
| `Use Bonus Depreciation` | Boolean |  | Use bonus depreciation |
| `Bonus Depr. Applied Amount` | Decimal |  | Bonus depreciation amount applied; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Bonus Depreciation %` | Decimal |  | Bonus depreciation rate (%) |
| `Default FA Depreciation Book` | Boolean |  | Default depreciation book |
| `Derogatory Amount` | Decimal |  | Derogatory depreciation amount; FlowField, not in SQL, calculated from FA Ledger Entry |
| `Last Derogatory` | Date |  | Last derogatory depreciation date |
| `Acquisition Total CO2e` | Decimal |  | Total CO2 equivalent of the acquisition; FlowField, not in SQL, calculated from FA Ledger Entry; added by Sustainability |
| `Book Total CO2e` | Decimal |  | Total CO2 equivalent in the book; FlowField, not in SQL, calculated from FA Ledger Entry; added by Sustainability |
| `Proceeds on Disposal CO2e` | Decimal |  | CO2 equivalent of the disposal; FlowField, not in SQL, calculated from FA Ledger Entry; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Matches Code |
| `Depreciation Table Code` | [`Depreciation Table Header`](#depreciation-table-header) | Matches Code |
| `FA Posting Group` | [`FA Posting Group`](#fa-posting-group) | Matches Code |
| `Component of Main Asset` | [`Fixed Asset`](#fixed-asset) | Matches No. |

## Depreciation Book

Depreciation books (tax, management and so on)

> Table number 5611. SQL name: `[COMPANY NAME$Depreciation Book$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Depreciation Book]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `G/L Integration - Acq. Cost` | Boolean |  | G/L integration: acquisition cost |
| `G/L Integration - Depreciation` | Boolean |  | G/L integration: depreciation |
| `G/L Integration - Write-Down` | Boolean |  | G/L integration: write-down |
| `G/L Integration - Appreciation` | Boolean |  | G/L integration: appreciation |
| `G/L Integration - Custom 1` | Boolean |  | G/L integration: custom 1 |
| `G/L Integration - Custom 2` | Boolean |  | G/L integration: custom 2 |
| `G/L Integration - Disposal` | Boolean |  | G/L integration: disposal |
| `G/L Integration - Maintenance` | Boolean |  | G/L integration: maintenance |
| `Disposal Calculation Method` | Option |  | How the disposal is calculated (0 Net, 1 Gross) |
| `Use Custom 1 Depreciation` | Boolean |  | Use custom 1 depreciation |
| `Allow Depr. below Zero` | Boolean |  | Allow depreciation below zero |
| `Use FA Exch. Rate in Duplic.` | Boolean |  | Use the FA exchange rate when copying |
| `Part of Duplication List` | Boolean |  | Included in the copy list |
| `G/L Integration - Bonus Depr.` | Boolean |  | G/L integration: bonus depreciation |
| `Last Date Modified` | Date |  | Date last changed |
| `Allow Indexation` | Boolean |  | Allow indexation |
| `Use Same FA+G/L Posting Dates` | Boolean |  | Fixed asset and G/L posting dates must be the same |
| `Default Exchange Rate` | Decimal |  | Default exchange rate |
| `Use FA Ledger Check` | Boolean |  | Use the fixed asset ledger check |
| `Use Rounding in Periodic Depr.` | Boolean |  | Round periodic depreciation |
| `New Fiscal Year Starting Date` | Date |  | Start of a new fiscal year |
| `No. of Days in Fiscal Year` | Integer |  | Number of days in the fiscal year |
| `Allow Changes in Depr. Fields` | Boolean |  | Allow changes to the depreciation fields |
| `Default Final Rounding Amount` | Decimal |  | Default final rounding amount |
| `Default Ending Book Value` | Decimal |  | Default ending value of the period |
| `Periodic Depr. Date Calc.` | Option |  | How the date of periodic depreciation is calculated (0 Last Entry, 1 Last Depr. Entry) |
| `Mark Errors as Corrections` | Boolean |  | Mark errors as corrections |
| `Add-Curr Exch Rate - Acq. Cost` | Boolean |  | Additional currency rate: acquisition cost |
| `Add.-Curr. Exch. Rate - Depr.` | Boolean |  | Additional currency rate: depreciation |
| `Add-Curr Exch Rate -Write-Down` | Boolean |  | Additional currency rate: write-down |
| `Add-Curr. Exch. Rate - Apprec.` | Boolean |  | Additional currency rate: appreciation |
| `Add-Curr. Exch Rate - Custom 1` | Boolean |  | Additional currency rate: custom 1 |
| `Add-Curr. Exch Rate - Custom 2` | Boolean |  | Additional currency rate: custom 2 |
| `Add.-Curr. Exch. Rate - Disp.` | Boolean |  | Additional currency rate: disposal |
| `Add.-Curr. Exch. Rate - Maint.` | Boolean |  | Additional currency rate: maintenance |
| `Use Default Dimension` | Boolean |  | Use the default dimension |
| `Subtract Disc. in Purch. Inv.` | Boolean |  | Deduct the discount on purchase invoices |
| `Allow Correction of Disposal` | Boolean |  | Allow correction of disposals |
| `Allow more than 360/365 Days` | Boolean |  | Allow more than 360/365 days |
| `VAT on Net Disposal Entries` | Boolean |  | VAT on net disposal entries |
| `Allow Acq. Cost below Zero` | Boolean |  | Allow the acquisition cost to go below zero |
| `Allow Identical Document No.` | Boolean |  | Allow the same document number |
| `Fiscal Year 365 Days` | Boolean |  | Fiscal year of 365 days |
| `Use Bonus Depreciation` | Boolean |  | Use bonus depreciation |
| `Derogatory Calc.` | Code | 10 | Book the derogatory depreciation is calculated for |
| `Derogatory Book Code` | Code | 10 | Derogatory depreciation book code; FlowField, not in SQL, calculated from Depreciation Book |
| `Integration G/L - Derogatory` | Boolean |  | G/L integration: derogatory depreciation |
| `Use Accounting Period` | Boolean |  | Use the accounting period |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Derogatory Calc.` | [`Depreciation Book`](#depreciation-book) | Matches Code |

## FA Posting Group

Fixed asset posting groups

> Table number 5606. SQL name: `[COMPANY NAME$FA Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Posting Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Acquisition Cost Account` | Code | 20 | Account for acquisition cost |
| `Accum. Depreciation Account` | Code | 20 | Account for accumulated depreciation |
| `Write-Down Account` | Code | 20 | Account for write-downs |
| `Appreciation Account` | Code | 20 | Account for appreciation |
| `Custom 1 Account` | Code | 20 | Account for custom 1 |
| `Custom 2 Account` | Code | 20 | Account for custom 2 |
| `Acq. Cost Acc. on Disposal` | Code | 20 | Account for acquisition cost on disposal |
| `Accum. Depr. Acc. on Disposal` | Code | 20 | Account for accumulated depreciation on disposal |
| `Write-Down Acc. on Disposal` | Code | 20 | Account for write-downs on disposal |
| `Appreciation Acc. on Disposal` | Code | 20 | Account for appreciation on disposal |
| `Custom 1 Account on Disposal` | Code | 20 | Account for custom 1 on disposal |
| `Custom 2 Account on Disposal` | Code | 20 | Account for custom 2 on disposal |
| `Gains Acc. on Disposal` | Code | 20 | Account for gains on disposal |
| `Losses Acc. on Disposal` | Code | 20 | Account for losses on disposal |
| `Book Val. Acc. on Disp. (Gain)` | Code | 20 | Account for book value on disposals with a gain |
| `Sales Acc. on Disp. (Gain)` | Code | 20 | Account for sales on disposals with a gain |
| `Write-Down Bal. Acc. on Disp.` | Code | 20 | Balancing account for write-downs on disposal |
| `Apprec. Bal. Acc. on Disp.` | Code | 20 | Balancing account for appreciation on disposal |
| `Custom 1 Bal. Acc. on Disposal` | Code | 20 | Balancing account for custom 1 on disposal |
| `Custom 2 Bal. Acc. on Disposal` | Code | 20 | Balancing account for custom 2 on disposal |
| `Maintenance Expense Account` | Code | 20 | Account for maintenance expense |
| `Maintenance Bal. Acc.` | Code | 20 | Balancing account for maintenance |
| `Acquisition Cost Bal. Acc.` | Code | 20 | Balancing account for acquisition cost |
| `Depreciation Expense Acc.` | Code | 20 | Account for depreciation expense |
| `Write-Down Expense Acc.` | Code | 20 | Account for write-down expense |
| `Appreciation Bal. Account` | Code | 20 | Balancing account for appreciation |
| `Custom 1 Expense Acc.` | Code | 20 | Account for custom 1 expense |
| `Custom 2 Expense Acc.` | Code | 20 | Account for custom 2 expense |
| `Sales Bal. Acc.` | Code | 20 | Balancing account for sales |
| `Allocated Acquisition Cost %` | Decimal |  | Allocated acquisition cost (%); FlowField, not in SQL, calculated from FA Allocation |
| `Allocated Depreciation %` | Decimal |  | Allocated depreciation (%); FlowField, not in SQL, calculated from FA Allocation |
| `Allocated Write-Down %` | Decimal |  | Allocated write-down (%); FlowField, not in SQL, calculated from FA Allocation |
| `Allocated Appreciation %` | Decimal |  | Allocated appreciation (%); FlowField, not in SQL, calculated from FA Allocation |
| `Allocated Custom 1 %` | Decimal |  | Allocated custom 1 amount (%); FlowField, not in SQL, calculated from FA Allocation |
| `Allocated Custom 2 %` | Decimal |  | Allocated custom 2 amount (%); FlowField, not in SQL, calculated from FA Allocation |
| `Allocated Sales Price %` | Decimal |  | Allocated sales price (%); FlowField, not in SQL, calculated from FA Allocation |
| `Allocated Maintenance %` | Decimal |  | Allocated maintenance (%); FlowField, not in SQL, calculated from FA Allocation |
| `Allocated Gain %` | Decimal |  | Allocated gain (%); FlowField, not in SQL, calculated from FA Allocation |
| `Allocated Loss %` | Decimal |  | Allocated loss (%); FlowField, not in SQL, calculated from FA Allocation |
| `Allocated Book Value % (Gain)` | Decimal |  | Book value allocated on disposal with a gain (%); FlowField, not in SQL, calculated from FA Allocation |
| `Allocated Book Value % (Loss)` | Decimal |  | Book value allocated on disposal with a loss (%); FlowField, not in SQL, calculated from FA Allocation |
| `Sales Acc. on Disp. (Loss)` | Code | 20 | Account for sales on disposals with a loss |
| `Book Val. Acc. on Disp. (Loss)` | Code | 20 | Account for book value on disposals with a loss |
| `Derogatory Acc.` | Code | 20 | Account for derogatory depreciation |
| `Derogatory Account (Decrease)` | Code | 20 | Account for derogatory depreciation (decrease) |
| `Derog. Bal. Account (Decrease)` | Code | 20 | Balancing account for derogatory depreciation (decrease) |
| `Derogatory Expense Acc.` | Code | 20 | Expense account for derogatory depreciation |
| `Allocated Derogatory Pct.` | Decimal |  | Allocated derogatory depreciation (%); FlowField, not in SQL, calculated from FA Allocation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Acquisition Cost Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Accum. Depreciation Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Write-Down Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Appreciation Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Custom 1 Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Custom 2 Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Acq. Cost Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Accum. Depr. Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Write-Down Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Appreciation Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Custom 1 Account on Disposal` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Custom 2 Account on Disposal` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Gains Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Losses Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Book Val. Acc. on Disp. (Gain)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Sales Acc. on Disp. (Gain)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Write-Down Bal. Acc. on Disp.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Apprec. Bal. Acc. on Disp.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Custom 1 Bal. Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Custom 2 Bal. Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Maintenance Expense Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Maintenance Bal. Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Acquisition Cost Bal. Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Depreciation Expense Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Write-Down Expense Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Appreciation Bal. Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Custom 1 Expense Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Custom 2 Expense Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Sales Bal. Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Sales Acc. on Disp. (Loss)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Book Val. Acc. on Disp. (Loss)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Derogatory Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Derogatory Account (Decrease)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Derog. Bal. Account (Decrease)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Derogatory Expense Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## FA Journal Line

Fixed asset journal lines that do not affect G/L

> Table number 5621. SQL name: `[COMPANY NAME$FA Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Journal Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `Journal Template Name, Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `FA Posting Type` | Enum |  | Fixed asset posting type (0 Acquisition Cost, 1 Depreciation, 2 Write-Down, 3 Appreciation, 4 Custom 1, 5 Custom 2, 6 Disposal, 7 Maintenance, 8 Salvage Value, 10 Bonus Depreciation, 12 Derogatory) |
| `FA No.` | Code | 20 | Fixed asset number |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 2 Invoice, 3 Credit Memo) |
| `Document Date` | Date |  | Date on the document itself |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Description` | Text | 100 | Text that describes the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Salvage Value` | Decimal |  | Value left at the end of the depreciation |
| `Quantity` | Decimal |  | Number of units |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `No. of Depreciation Days` | Integer |  | Number of depreciation days |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
| `Depr. Acquisition Cost` | Boolean |  | Depreciate the acquisition cost |
| `FA Posting Group` | Code | 20 | Fixed asset posting group |
| `Maintenance Code` | Code | 10 | Type of maintenance done |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Insurance No.` | Code | 20 | Insurance policy number |
| `Budgeted FA No.` | Code | 20 | Number of the budgeted fixed asset |
| `Use Duplication List` | Boolean |  | Use the copy list |
| `Duplicate in Depreciation Book` | Code | 10 | Depreciation book to copy to |
| `FA Reclassification Entry` | Boolean |  | Reclassification entry |
| `FA Error Entry No.` | Integer |  | Number of the FA error entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Recurring Method` | Option |  | Recurring method (0 blank, 1 Fixed, 2 Variable) |
| `Recurring Frequency` | DateFormula |  | How often it is repeated, as a date formula |
| `Expiration Date` | Date |  | End date or expiration date |
| `Index Entry` | Boolean |  | Entry that adjusts values for inflation |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`FA Journal Template`](#fa-journal-template) | Matches Name |
| `Journal Batch Name` | [`FA Journal Batch`](#fa-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Matches Code |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `FA Posting Group` | [`FA Posting Group`](#fa-posting-group) | Matches Code |
| `Maintenance Code` | [`Maintenance`](#maintenance) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Insurance No.` | [`Insurance`](#insurance) | Matches No. |
| `Budgeted FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](#depreciation-book) | Matches Code |
| `FA Error Entry No.` | [`FA Ledger Entry`](#fa-ledger-entry) | Matches Entry No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |

## FA Journal Batch

Fixed asset journal batches

> Table number 5620. SQL name: `[COMPANY NAME$FA Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Journal Batch]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Recurring` | Boolean |  | Recurring or duplicate; FlowField, not in SQL, calculated from FA Journal Template |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from FA Journal Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`FA Journal Template`](#fa-journal-template) | Matches Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## FA Journal Template

Fixed asset journal templates

> Table number 5619. SQL name: `[COMPANY NAME$FA Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Journal Template]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Test Report ID` | Integer |  | Number of the test report |
| `Page ID` | Integer |  | Page number |
| `Posting Report ID` | Integer |  | Number of the posting report |
| `Force Posting Report` | Boolean |  | Always print the posting report |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Recurring` | Boolean |  | Recurring or duplicate |
| `Test Report Caption` | Text | 250 | Name of the test report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Page Caption` | Text | 250 | Page name; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Posting Report Caption` | Text | 250 | Name of the posting report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Maint. Posting Report ID` | Integer |  | Number of the maintenance posting report |
| `Maint. Posting Report Caption` | Text | 250 | Name of the maintenance posting report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Increment Batch Name` | Boolean |  | Increment the batch name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## FA Register

Fixed asset registers

> Table number 5617. SQL name: `[COMPANY NAME$FA Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Register]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `From Entry No.` | Integer |  | Original entry number |
| `To Entry No.` | Integer |  | Last entry number used |
| `Creation Date` | Date |  | Date created |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Journal Type` | Enum |  | Journal type (0 G/L, 1 Fixed Asset) |
| `G/L Register No.` | Integer |  | Number of the G/L register |
| `From Maintenance Entry No.` | Integer |  | First maintenance entry number |
| `To Maintenance Entry No.` | Integer |  | Last maintenance entry number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `From Entry No.` | [`FA Ledger Entry`](#fa-ledger-entry) | Matches Entry No. |
| `To Entry No.` | [`FA Ledger Entry`](#fa-ledger-entry) | Matches Entry No. |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | Matches No. |
| `From Maintenance Entry No.` | [`Maintenance Ledger Entry`](#maintenance-ledger-entry) | Matches Entry No. |
| `To Maintenance Entry No.` | [`Maintenance Ledger Entry`](#maintenance-ledger-entry) | Matches Entry No. |

## FA Class

Fixed asset classes

> Table number 5607. SQL name: `[COMPANY NAME$FA Class$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Class]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |

## FA Subclass

Fixed asset subclasses

> Table number 5608. SQL name: `[COMPANY NAME$FA Subclass$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Subclass]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `FA Class Code` | Code | 10 | Fixed asset class code |
| `Default FA Posting Group` | Code | 20 | Default fixed asset posting group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FA Class Code` | [`FA Class`](#fa-class) | Matches Code |
| `Default FA Posting Group` | [`FA Posting Group`](#fa-posting-group) | Matches Code |

## FA Location

Fixed asset locations

> Table number 5609. SQL name: `[COMPANY NAME$FA Location$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Location]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |

## FA Setup

Fixed asset setup (single row)

> Table number 5603. SQL name: `[COMPANY NAME$FA Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Allow Posting to Main Assets` | Boolean |  | Allow posting to main assets |
| `Default Depr. Book` | Code | 10 | Default depreciation book |
| `Allow FA Posting From` | Date |  | First date fixed asset posting is allowed |
| `Allow FA Posting To` | Date |  | Last date fixed asset posting is allowed |
| `Insurance Depr. Book` | Code | 10 | Depreciation book for insurance |
| `Automatic Insurance Posting` | Boolean |  | Post insurance automatically |
| `Fixed Asset Nos.` | Code | 20 | Number series for fixed assets |
| `Insurance Nos.` | Code | 20 | Number series for insurance |
| `Bonus Depreciation %` | Decimal |  | Bonus depreciation rate (%) |
| `Bonus Depr. Effective Date` | Date |  | Date bonus depreciation takes effect |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Default Depr. Book` | [`Depreciation Book`](#depreciation-book) | Matches Code |
| `Insurance Depr. Book` | [`Depreciation Book`](#depreciation-book) | Matches Code |
| `Fixed Asset Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Insurance Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## FA Allocation

Allocation of fixed asset amounts to accounts

> Table number 5615. SQL name: `[COMPANY NAME$FA Allocation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Allocation]` in NAV (if that version has it).

**Primary key:** `Code, Allocation Type, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Allocation %` | Decimal |  | Allocation percentage |
| `Allocation Type` | Enum |  | Allocation type (0 Acquisition, 1 Depreciation, 2 Write-Down, 3 Appreciation, 4 Custom 1, 5 Custom 2, 6 Disposal, 7 Maintenance, 8 Gain, 9 Loss, 10 Book Value (Gain), 11 Book Value (Loss), 12 Derogatory) |
| `Account Name` | Text | 100 | Name of the account; FlowField, not in SQL, calculated from G/L Account |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`FA Posting Group`](#fa-posting-group) | Matches Code |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## FA Posting Type Setup

Depreciation settings of the posting types

> Table number 5604. SQL name: `[COMPANY NAME$FA Posting Type Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Posting Type Setup]` in NAV (if that version has it).

**Primary key:** `Depreciation Book Code, FA Posting Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FA Posting Type` | Enum |  | Fixed asset posting type (0 Write-Down, 1 Appreciation, 2 Custom 1, 3 Custom 2) |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Part of Book Value` | Boolean |  | Included in the book value |
| `Part of Depreciable Basis` | Boolean |  | Included in the depreciable basis |
| `Include in Depr. Calculation` | Boolean |  | Included in the depreciation calculation |
| `Include in Gain/Loss Calc.` | Boolean |  | Included in the gain/loss calculation |
| `Reverse before Disposal` | Boolean |  | Reverse before disposal |
| `Sign` | Option |  | Sign (0 blank, 1 Debit, 2 Credit) |
| `Depreciation Type` | Boolean |  | Depreciation type |
| `Acquisition Type` | Boolean |  | Acquisition type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Matches Code |

## FA Reclass. Journal Line

Fixed asset reclassification journal lines

> Table number 5624. SQL name: `[COMPANY NAME$FA Reclass_ Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Reclass_ Journal Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `Journal Template Name, Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `FA No.` | Code | 20 | Fixed asset number |
| `New FA No.` | Code | 20 | New fixed asset number |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Reclassify Acq. Cost Amount` | Decimal |  | Reclassified acquisition cost amount |
| `Reclassify Acq. Cost %` | Decimal |  | Reclassified acquisition cost (%) |
| `Reclassify Acquisition Cost` | Boolean |  | Reclassify the acquisition cost |
| `Reclassify Depreciation` | Boolean |  | Reclassify the depreciation |
| `Reclassify Write-Down` | Boolean |  | Reclassify write-downs |
| `Reclassify Appreciation` | Boolean |  | Reclassify appreciation |
| `Reclassify Custom 1` | Boolean |  | Reclassify the custom 1 amount |
| `Reclassify Custom 2` | Boolean |  | Reclassify the custom 2 amount |
| `Reclassify Salvage Value` | Boolean |  | Reclassify the salvage value |
| `Insert Bal. Account` | Boolean |  | Add a balancing account |
| `Description` | Text | 100 | Text that describes the record |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Calc. DB1 Depr. Amount` | Boolean |  | Calculate the declining-balance amount |
| `Reclass. Derogatory` | Boolean |  | Reclassify derogatory depreciation |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `New Sust. Account No.` | Code | 20 | New sustainability account number; added by Sustainability |
| `Reclassify CO2e %` | Decimal |  | Percentage of CO2 equivalent to reclassify; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`FA Reclass. Journal Template`](#fa-reclass-journal-template) | Matches Name |
| `Journal Batch Name` | [`FA Reclass. Journal Batch`](#fa-reclass-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `New FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Matches Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `New Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |

## Depreciation Table Header

Headers of user-defined depreciation tables

> Table number 5642. SQL name: `[COMPANY NAME$Depreciation Table Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Depreciation Table Header]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Period Length` | Option |  | Period length (0 Month, 1 Period, 2 Quarter, 3 Year) |
| `Total No. of Units` | Decimal |  | Total number of units |

## Depreciation Table Line

Lines of user-defined depreciation tables

> Table number 5643. SQL name: `[COMPANY NAME$Depreciation Table Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Depreciation Table Line]` in NAV (if that version has it).

**Primary key:** `Depreciation Table Code, Period No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Depreciation Table Code` | Code | 10 | Depreciation table code |
| `Period No.` | Integer |  | Period number |
| `Period Depreciation %` | Decimal |  | Depreciation rate for the period (%) |
| `No. of Units in Period` | Decimal |  | Number of units in the period |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Depreciation Table Code` | [`Depreciation Table Header`](#depreciation-table-header) | Matches Code |

## Main Asset Component

Components of the main asset

> Table number 5640. SQL name: `[COMPANY NAME$Main Asset Component$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Main Asset Component]` in NAV (if that version has it).

**Primary key:** `Main Asset No., FA No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Main Asset No.` | Code | 20 | Main asset number |
| `FA No.` | Code | 20 | Fixed asset number |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Main Asset No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |

## Maintenance

Maintenance codes

> Table number 5626. SQL name: `[COMPANY NAME$Maintenance$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Maintenance]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Maintenance Ledger Entry

Maintenance ledger entries

> Table number 5625. SQL name: `[COMPANY NAME$Maintenance Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Maintenance Ledger Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `G/L Entry No.` | Integer |  | Entry in the general ledger |
| `FA No.` | Code | 20 | Fixed asset number |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document Date` | Date |  | Date on the document itself |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Description` | Text | 100 | Text that describes the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Quantity` | Decimal |  | Number of units |
| `FA No./Budgeted FA No.` | Code | 20 | Number of the fixed asset or budgeted asset |
| `FA Subclass Code` | Code | 10 | Fixed asset subclass code |
| `FA Location Code` | Code | 10 | Fixed asset location code |
| `FA Posting Group` | Code | 20 | Fixed asset posting group |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Gen. Posting Type` | Enum |  | General posting type (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `FA Class Code` | Code | 10 | Fixed asset class code |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `FA Exchange Rate` | Decimal |  | Fixed asset exchange rate |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Maintenance Code` | Code | 10 | Type of maintenance done |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Index Entry` | Boolean |  | Entry that adjusts values for inflation |
| `Automatic Entry` | Boolean |  | Automatic posting |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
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
| `Derogatory Source Entry No.` | Integer |  | Source entry of the derogatory depreciation |
| `Legacy Derogatory Ambiguous` | Boolean |  | Ambiguous old derogatory entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No. |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `FA No./Budgeted FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `FA Subclass Code` | [`FA Subclass`](#fa-subclass) | Matches Code |
| `FA Location Code` | [`FA Location`](#fa-location) | Matches Code |
| `FA Posting Group` | [`FA Posting Group`](#fa-posting-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `FA Class Code` | [`FA Class`](#fa-class) | Matches Code |
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Matches Code |
| `Maintenance Code` | [`Maintenance`](#maintenance) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Reversed by Entry No.` | [`Maintenance Ledger Entry`](#maintenance-ledger-entry) | Matches Entry No. |
| `Reversed Entry No.` | [`Maintenance Ledger Entry`](#maintenance-ledger-entry) | Matches Entry No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Derogatory Source Entry No.` | [`Maintenance Ledger Entry`](#maintenance-ledger-entry) | Matches Entry No. |

## Maintenance Registration

Maintenance registrations

> Table number 5616. SQL name: `[COMPANY NAME$Maintenance Registration$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Maintenance Registration]` in NAV (if that version has it).

**Primary key:** `FA No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FA No.` | Code | 20 | Fixed asset number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Service Date` | Date |  | Maintenance date |
| `Maintenance Vendor No.` | Code | 20 | Number of the vendor that does the maintenance |
| `Comment` | Text | 50 | Free text comment |
| `Service Agent Name` | Text | 30 | Name of the person who did the maintenance |
| `Service Agent Phone No.` | Text | 30 | Phone of the person who did the maintenance |
| `Service Agent Mobile Phone` | Text | 30 | Mobile phone of the person who did the maintenance |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `Maintenance Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |

## Insurance

Insurance policies

> Table number 5628. SQL name: `[COMPANY NAME$Insurance$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Insurance]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Insurance number |
| `Effective Date` | Date |  | Date it takes effect |
| `Expiration Date` | Date |  | End date or expiration date |
| `Policy No.` | Text | 30 | Policy number |
| `Annual Premium` | Decimal |  | Annual premium |
| `Policy Coverage` | Decimal |  | Policy coverage |
| `Total Value Insured` | Decimal |  | Total insured value; FlowField, not in SQL, calculated from Ins. Coverage Ledger Entry |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Comment Line |
| `Insurance Type` | Code | 10 | Insurance type |
| `Last Date Modified` | Date |  | Date last changed |
| `Insurance Vendor No.` | Code | 20 | Vendor number of the insurance company |
| `FA Class Code` | Code | 10 | Fixed asset class code |
| `FA Subclass Code` | Code | 10 | Fixed asset subclass code |
| `FA Location Code` | Code | 10 | Fixed asset location code |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Description` | Text | 100 | Text that describes the record |
| `Search Description` | Code | 100 | Alternative description used when searching |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `No. Series` | Code | 20 | Number series the number was taken from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Insurance Type` | [`Insurance Type`](#insurance-type) | Matches Code |
| `Insurance Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `FA Class Code` | [`FA Class`](#fa-class) | Matches Code |
| `FA Subclass Code` | [`FA Subclass`](#fa-subclass) | Matches Code |
| `FA Location Code` | [`FA Location`](#fa-location) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Insurance Type

Insurance types

> Table number 5630. SQL name: `[COMPANY NAME$Insurance Type$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Insurance Type]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Ins. Coverage Ledger Entry

Insurance coverage ledger entries

> Table number 5629. SQL name: `[COMPANY NAME$Ins_ Coverage Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Ins_ Coverage Ledger Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Insurance No.` | Code | 20 | Insurance policy number |
| `Disposed FA` | Boolean |  | Fixed asset disposed of |
| `FA No.` | Code | 20 | Fixed asset number |
| `FA Description` | Text | 100 | Fixed asset description |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document Date` | Date |  | Date on the document itself |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Description` | Text | 100 | Text that describes the record |
| `FA Class Code` | Code | 10 | Fixed asset class code |
| `FA Subclass Code` | Code | 10 | Fixed asset subclass code |
| `FA Location Code` | Code | 10 | Fixed asset location code |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Index Entry` | Boolean |  | Entry that adjusts values for inflation |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Insurance No.` | [`Insurance`](#insurance) | Matches No. |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `FA Class Code` | [`FA Class`](#fa-class) | Matches Code |
| `FA Subclass Code` | [`FA Subclass`](#fa-subclass) | Matches Code |
| `FA Location Code` | [`FA Location`](#fa-location) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Insurance Journal Line

Unposted insurance journal lines

> Table number 5635. SQL name: `[COMPANY NAME$Insurance Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Insurance Journal Line]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Insurance No.` | Code | 20 | Insurance policy number |
| `FA No.` | Code | 20 | Fixed asset number |
| `FA Description` | Text | 100 | Fixed asset description |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 2 Invoice, 3 Credit Memo) |
| `Document Date` | Date |  | Date on the document itself |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Description` | Text | 100 | Text that describes the record |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Index Entry` | Boolean |  | Entry that adjusts values for inflation |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Insurance Journal Template`](#insurance-journal-template) | Matches Name |
| `Journal Batch Name` | [`Insurance Journal Batch`](#insurance-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Insurance No.` | [`Insurance`](#insurance) | Matches No. |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Insurance Register

Insurance registers

> Table number 5636. SQL name: `[COMPANY NAME$Insurance Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Insurance Register]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `From Entry No.` | Integer |  | Original entry number |
| `To Entry No.` | Integer |  | Last entry number used |
| `Creation Date` | Date |  | Date created |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Creation Time` | Time |  | Time created |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `From Entry No.` | [`Ins. Coverage Ledger Entry`](#ins-coverage-ledger-entry) | Matches Entry No. |
| `To Entry No.` | [`Ins. Coverage Ledger Entry`](#ins-coverage-ledger-entry) | Matches Entry No. |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## FA Journal Setup

Journals to use for each depreciation book

> Table number 5605. SQL name: `[COMPANY NAME$FA Journal Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Journal Setup]` in NAV (if that version has it).

**Primary key:** `Depreciation Book Code, User ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `FA Jnl. Template Name` | Code | 10 | Name of the fixed asset journal template |
| `FA Jnl. Batch Name` | Code | 10 | Name of the fixed asset journal batch |
| `Gen. Jnl. Template Name` | Code | 10 | Name of the general journal template |
| `Gen. Jnl. Batch Name` | Code | 10 | Name of the general journal batch |
| `Insurance Jnl. Template Name` | Code | 10 | Name of the insurance journal template |
| `Insurance Jnl. Batch Name` | Code | 10 | Name of the insurance journal batch |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `FA Jnl. Template Name` | [`FA Journal Template`](#fa-journal-template) | Matches Name |
| `FA Jnl. Batch Name` | [`FA Journal Batch`](#fa-journal-batch) | Matches Name; Journal Template Name = FA Jnl. Template Name |
| `Gen. Jnl. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Gen. Jnl. Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Matches Name; Journal Template Name = Gen. Jnl. Template Name |
| `Insurance Jnl. Template Name` | [`Insurance Journal Template`](#insurance-journal-template) | Matches Name |
| `Insurance Jnl. Batch Name` | [`Insurance Journal Batch`](#insurance-journal-batch) | Matches Name; Journal Template Name = Insurance Jnl. Template Name |

## FA Posting Type

Names of the fixed asset posting types

> Table number 5644. SQL name: `[COMPANY NAME$FA Posting Type$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Posting Type]` in NAV (if that version has it).

**Primary key:** `FA Posting Type No., FA Posting Type Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FA Posting Type No.` | Integer |  | Number of the posting type |
| `FA Posting Type Name` | Text | 50 | Name of the posting type |
| `FA Entry` | Boolean |  | Used in fixed asset posting |
| `G/L Entry` | Boolean |  | Used in G/L posting |
| `Entry No.` | Integer |  | Running number that identifies the entry |

## FA Date Type

Names of the fixed asset date types

> Table number 5645. SQL name: `[COMPANY NAME$FA Date Type$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Date Type]` in NAV (if that version has it).

**Primary key:** `FA Date Type No., FA Date Type Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FA Date Type No.` | Integer |  | Number of the date type |
| `FA Date Type Name` | Text | 50 | Name of the date type |
| `FA Entry` | Boolean |  | Used in fixed asset posting |
| `G/L Entry` | Boolean |  | Used in G/L posting |
| `Entry No.` | Integer |  | Running number that identifies the entry |

## FA Matrix Posting Type

Posting types in the fixed asset matrix

> Table number 5647. SQL name: `[COMPANY NAME$FA Matrix Posting Type$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Matrix Posting Type]` in NAV (if that version has it).

**Primary key:** `Entry No., FA Posting Type Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `FA Posting Type Name` | Text | 50 | Name of the posting type |

## FA Reclass. Journal Batch

Fixed asset reclassification journal batches

> Table number 5623. SQL name: `[COMPANY NAME$FA Reclass_ Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Reclass_ Journal Batch]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from FA Reclass. Journal Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`FA Reclass. Journal Template`](#fa-reclass-journal-template) | Matches Name |

## FA Reclass. Journal Template

Fixed asset reclassification journal templates

> Table number 5622. SQL name: `[COMPANY NAME$FA Reclass_ Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$FA Reclass_ Journal Template]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Page ID` | Integer |  | Page number |
| `Page Caption` | Text | 250 | Page name; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Increment Batch Name` | Boolean |  | Increment the batch name |

## Insurance Journal Batch

Insurance journal batches

> Table number 5634. SQL name: `[COMPANY NAME$Insurance Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Insurance Journal Batch]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Insurance Journal Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Insurance Journal Template`](#insurance-journal-template) | Matches Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Insurance Journal Template

Insurance journal templates

> Table number 5633. SQL name: `[COMPANY NAME$Insurance Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Insurance Journal Template]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Test Report ID` | Integer |  | Number of the test report |
| `Page ID` | Integer |  | Page number |
| `Posting Report ID` | Integer |  | Number of the posting report |
| `Force Posting Report` | Boolean |  | Always print the posting report |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Test Report Caption` | Text | 250 | Name of the test report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Page Caption` | Text | 250 | Page name; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Posting Report Caption` | Text | 250 | Name of the posting report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Increment Batch Name` | Boolean |  | Increment the batch name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Adv. Bonus Depreciation Setup

Bonus depreciation settings by asset subclass

> Table number 5610. SQL name: `[COMPANY NAME$Adv_ Bonus Depreciation Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Adv_ Bonus Depreciation Setup]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Effective Date` | Date |  | Date it takes effect |
| `FA Class Code` | Code | 10 | Fixed asset class code |
| `Bonus Depreciation %` | Decimal |  | Bonus depreciation rate (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FA Class Code` | [`FA Class`](#fa-class) | Matches Code |

## Total Value Insured

Insured value of a fixed asset by policy

> Table number 5650. SQL name: `[COMPANY NAME$Total Value Insured$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Total Value Insured]` in NAV (if that version has it).

**Primary key:** `FA No., Insurance No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `FA No.` | Code | 20 | Fixed asset number |
| `Insurance No.` | Code | 20 | Insurance policy number |
| `Description` | Text | 100 | Text that describes the record |
| `Total Value Insured` | Decimal |  | Total insured value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `FA No.` | [`Fixed Asset`](#fixed-asset) | Matches No. |
| `Insurance No.` | [`Insurance`](#insurance) | Matches No. |
