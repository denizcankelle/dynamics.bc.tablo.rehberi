# General Setup and Master Data

[← Home](../README.md) · [Türkçe](../../moduller/20-genel.md) · 48 tables

| Table | Description |
|---|---|
| [`Company Information`](#company-information) | Company information (single row) |
| [`Country/Region`](#countryregion) | Countries and regions |
| [`Post Code`](#post-code) | Postal codes and cities |
| [`Territory`](#territory) | Territories |
| [`Area`](#area) | Areas (Intrastat) |
| [`Transaction Type`](#transaction-type) | Transaction types (Intrastat) |
| [`Transaction Specification`](#transaction-specification) | Transaction specifications (Intrastat) |
| [`Transport Method`](#transport-method) | Transport methods (Intrastat) |
| [`Entry/Exit Point`](#entryexit-point) | Entry and exit points (Intrastat) |
| [`Language`](#language) | Languages |
| [`No. Series`](#no-series) | Number series the number was taken from |
| [`No. Series Line`](#no-series-line) | Ranges of number series and the last number used |
| [`No. Series Relationship`](#no-series-relationship) | Number series that can be chosen in place of each other |
| [`Source Code`](#source-code) | Source codes: which process an entry came from |
| [`Source Code Setup`](#source-code-setup) | Source codes used for each kind of transaction (single row) |
| [`Reason Code`](#reason-code) | Reason codes |
| [`Return Reason`](#return-reason) | Return reasons |
| [`Standard Text`](#standard-text) | Standard texts used on document lines |
| [`Extended Text Header`](#extended-text-header) | Headers of extended texts (for items, accounts and resources) |
| [`Extended Text Line`](#extended-text-line) | Lines of extended texts |
| [`Comment Line`](#comment-line) | Comments on master records (customer, vendor, item, account) |
| [`Shipment Method`](#shipment-method) | Shipment methods (Incoterms) |
| [`Shipment Method Translation`](#shipment-method-translation) | Translations of shipment method descriptions |
| [`Shipping Agent`](#shipping-agent) | Shipping agents (carriers) |
| [`Shipping Agent Services`](#shipping-agent-services) | Services and transit times of shipping agents |
| [`Base Calendar`](#base-calendar) | Base calendars |
| [`Base Calendar Change`](#base-calendar-change) | Nonworking days of a base calendar |
| [`Customized Calendar Change`](#customized-calendar-change) | Calendar changes specific to a customer, vendor or location |
| [`Rounding Method`](#rounding-method) | Rounding methods |
| [`Report Selections`](#report-selections) | Reports to use for each document type |
| [`Custom Report Selection`](#custom-report-selection) | Report selections specific to customers and vendors |
| [`Document Sending Profile`](#document-sending-profile) | Document sending profiles (printer, email, electronic document) |
| [`Electronic Document Format`](#electronic-document-format) | Electronic document formats |
| [`Certificate of Supply`](#certificate-of-supply) | Certificates of supply for EU deliveries |
| [`Printer Selection`](#printer-selection) | Printer selection by user and report |
| [`Country/Region Translation`](#countryregion-translation) | Translations of country/region names |
| [`Custom Address Format`](#custom-address-format) | Country-specific address formats |
| [`Custom Address Format Line`](#custom-address-format-line) | Fields of a country-specific address format |
| [`Postcode Service Config`](#postcode-service-config) | Postal code service setup |
| [`No. Series Tenant`](#no-series-tenant) | Number series that are independent of companies |
| [`Custom Report Layout`](#custom-report-layout) | Report layouts created by users |
| [`Report Layout Selection`](#report-layout-selection) | Layout the report uses |
| [`Report List Translation`](#report-list-translation) | Translations of report list names |
| [`Customized Calendar Entry`](#customized-calendar-entry) | Days of a customized calendar |
| [`Online Map Setup`](#online-map-setup) | Online map setup |
| [`Online Map Parameter Setup`](#online-map-parameter-setup) | URL parameters of online map services |
| [`Comment Line Archive`](#comment-line-archive) | Archived comments on master records |
| [`Geolocation`](#geolocation) | Latitudes and longitudes stored for maps |

## Company Information

Company information (single row)

> Table number 79. SQL name: `[COMPANY NAME$Company Information$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Company Information]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Phone No.` | Text | 30 | Phone |
| `Phone No. 2` | Text | 30 | Second phone number |
| `Telex No.` | Text | 30 | Telex number (old field) |
| `Fax No.` | Text | 30 | Fax |
| `Giro No.` | Text | 20 | Giro number |
| `Bank Name` | Text | 100 | Bank name |
| `Bank Branch No.` | Text | 20 | Bank branch code |
| `Bank Account No.` | Text | 30 | Number of the bank account |
| `Payment Routing No.` | Text | 20 | Payment routing number |
| `Customs Permit No.` | Text | 10 | Customs permit number |
| `Customs Permit Date` | Date |  | Customs permit date |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Registration No.` | Text | 20 | Official registration number of the company |
| `Telex Answer Back` | Text | 20 | Telex answer back code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Picture` | Blob |  | Image |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `IBAN` | Code | 50 | IBAN |
| `SWIFT Code` | Code | 20 | International bank code (BIC) |
| `Industrial Classification` | Text | 30 | Standard industrial classification |
| `System Indicator` | Option |  | System indicator (0 None, 1 Custom) |
| `Custom System Indicator Text` | Text | 250 | Custom text of the system indicator |
| `System Indicator Style` | Option |  | Color of the system indicator (0 Standard, 1 Accent1, 2 Accent2, 3 Accent3, 4 Accent4, 5 Accent5, 6 Accent6, 7 Accent7, 8 Accent8, 9 Accent9) |
| `Allow Blank Payment Info.` | Boolean |  | Allow blank payment information |
| `Contact Person` | Text | 50 | Name of the contact person |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `GLN` | Code | 13 | Global Location Number (GLN) |
| `EORI Number` | Text | 40 | EORI (customs) number |
| `Use GLN in Electronic Document` | Boolean |  | Use the GLN in electronic documents |
| `Picture - Last Mod. Date Time` | DateTime |  | Time the logo was last changed |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |
| `Created DateTime` | DateTime |  | Date and time created |
| `Demo Company` | Boolean |  | Demo company |
| `Alternative Language Code` | Code | 10 | Alternative language code |
| `Default Language Code` | Code | 10 | Default language |
| `Brand Color Value` | Code | 10 | Brand color value |
| `Brand Color Code` | Code | 20 | Brand color code |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Check-Avail. Period Calc.` | DateFormula |  | Period for checking availability |
| `Check-Avail. Time Bucket` | Enum |  | Time bucket for checking availability (0 Day, 1 Week, 2 Month, 3 Quarter, 4 Year, 5 Accounting Period) |
| `Base Calendar Code` | Code | 10 | Calendar that defines working days |
| `Cal. Convergence Time Frame` | DateFormula |  | Calendar convergence time |
| `Power BI Workspace Id` | Guid |  | ID of the Power BI workspace |
| `Power BI Workspace Name` | Text | 200 | Name of the Power BI workspace |
| `Use Reg. No. in E-Document` | Boolean |  | Use the registration number in e-documents; added by E-Document Core |
| `Withholding Tax Reg. ID` | Text | 30 | Withholding tax registration ID; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `City` | [`Post Code`](#post-code) | Matches City; when Country/Region Code = '' |
| `Ship-to City` | [`Post Code`](#post-code) | Matches City; when Ship-to Country/Region Code = '' |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Post Code` | [`Post Code`](#post-code) | Matches Code; when Country/Region Code = '' |
| `Ship-to Post Code` | [`Post Code`](#post-code) | Matches Code; when Ship-to Country/Region Code = '' |
| `Country/Region Code` | [`Country/Region`](#countryregion) | Matches Code |
| `Ship-to Country/Region Code` | [`Country/Region`](#countryregion) | Matches Code |
| `SWIFT Code` | [`SWIFT Code`](04-banka-odeme.md#swift-code) | Matches Code |
| `Alternative Language Code` | [`Language`](#language) | Matches Code |
| `Default Language Code` | [`Language`](#language) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Base Calendar Code` | [`Base Calendar`](#base-calendar) | Matches Code |

## Country/Region

Countries and regions

> Table number 9. SQL name: `[COMPANY NAME$Country_Region$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Country_Region]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `ISO Code` | Code | 2 | ISO code |
| `ISO Numeric Code` | Code | 3 | ISO numeric code |
| `EU Country/Region Code` | Code | 10 | EU country/region code |
| `Intrastat Code` | Code | 10 | Intrastat code |
| `Address Format` | Enum |  | Address format (0 Post Code+City, 1 City+Post Code, 2 City+County+Post Code, 3 Blank Line+Post Code+City, 13 Custom) |
| `Contact Address Format` | Option |  | Contact address format (0 First, 1 After Company Name, 2 Last) |
| `VAT Scheme` | Code | 10 | VAT scheme code |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |
| `County Name` | Text | 30 | Caption of the county field |

## Post Code

Postal codes and cities

> Table number 225. SQL name: `[COMPANY NAME$Post Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Post Code]` in NAV (if that version has it).

**Primary key:** `Code, City`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `City` | Text | 30 | City in the address |
| `Search City` | Code | 30 | City used in the search |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `County` | Text | 30 | County or state |
| `Time Zone` | Text | 180 | Time zone |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](#countryregion) | Matches Code |

## Territory

Territories

> Table number 286. SQL name: `[COMPANY NAME$Territory$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Territory]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |

## Area

Areas (Intrastat)

> Table number 284. SQL name: `[COMPANY NAME$Area$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Area]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Text` | Text | 50 | Content of the text line |

## Transaction Type

Transaction types (Intrastat)

> Table number 258. SQL name: `[COMPANY NAME$Transaction Type$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Transaction Type]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 80 | Text that describes the record |

## Transaction Specification

Transaction specifications (Intrastat)

> Table number 285. SQL name: `[COMPANY NAME$Transaction Specification$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Transaction Specification]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Text` | Text | 50 | Content of the text line |

## Transport Method

Transport methods (Intrastat)

> Table number 259. SQL name: `[COMPANY NAME$Transport Method$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Transport Method]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Entry/Exit Point

Entry and exit points (Intrastat)

> Table number 282. SQL name: `[COMPANY NAME$Entry_Exit Point$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Entry_Exit Point]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Language

Languages

> Table number 8. SQL name: `[COMPANY NAME$Language$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Windows Language ID` | Integer |  | Windows language number (Turkish is 1055) |
| `Windows Language Name` | Text | 80 | Windows language name; FlowField, not in SQL, calculated from Windows Language |

## No. Series

Number series the number was taken from

> Table number 308. SQL name: `[COMPANY NAME$No_ Series$f3552374-a1f2-4356-848e-196002525837]` in Business Central (Business Foundation app), `[COMPANY NAME$No_ Series]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Default Nos.` | Boolean |  | Assign the number automatically |
| `Manual Nos.` | Boolean |  | Numbers can be entered manually |
| `Date Order` | Boolean |  | Dates must be in order |

## No. Series Line

Ranges of number series and the last number used

> Table number 309. SQL name: `[COMPANY NAME$No_ Series Line$f3552374-a1f2-4356-848e-196002525837]` in Business Central (Business Foundation app), `[COMPANY NAME$No_ Series Line]` in NAV (if that version has it).

> For series that use a sequence object, the last number is in an SQL SEQUENCE object, so `Last No. Used` may be out of date.

**Primary key:** `Series Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Series Code` | Code | 20 | Series code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Starting No.` | Code | 20 | First number of the range |
| `Ending No.` | Code | 20 | Last number of the range |
| `Warning No.` | Code | 20 | Warning number |
| `Increment-by No.` | Integer |  | Increment between numbers |
| `Last No. Used` | Code | 20 | Last number used |
| `Open` | Boolean |  | Whether it is open |
| `Last Date Used` | Date |  | Date last used |
| `Sequence Name` | Code | 40 | Name of the SQL sequence object |
| `Starting Sequence No.` | BigInteger |  | Starting value of the sequence |
| `Implementation` | Enum |  | Implementation used (0 Normal, 1 Sequence) |
| `Temp Current Sequence No.` | BigInteger |  | Temporary current sequence number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Series Code` | [`No. Series`](#no-series) | Matches Code |

## No. Series Relationship

Number series that can be chosen in place of each other

> Table number 310. SQL name: `[COMPANY NAME$No_ Series Relationship$f3552374-a1f2-4356-848e-196002525837]` in Business Central (Business Foundation app), `[COMPANY NAME$No_ Series Relationship]` in NAV (if that version has it).

**Primary key:** `Code, Series Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Series Code` | Code | 20 | Series code |
| `Description` | Text | 100 | Text that describes the record; FlowField, not in SQL, calculated from No. Series |
| `Series Description` | Text | 100 | Series description; FlowField, not in SQL, calculated from No. Series |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`No. Series`](#no-series) | Matches Code |
| `Series Code` | [`No. Series`](#no-series) | Matches Code |

## Source Code

Source codes: which process an entry came from

> Table number 230. SQL name: `[COMPANY NAME$Source Code$f3552374-a1f2-4356-848e-196002525837]` in Business Central (Business Foundation app), `[COMPANY NAME$Source Code]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Source Code Setup

Source codes used for each kind of transaction (single row)

> Table number 242. SQL name: `[COMPANY NAME$Source Code Setup$f3552374-a1f2-4356-848e-196002525837]` in Business Central (Business Foundation app), `[COMPANY NAME$Source Code Setup]` in NAV (if that version has it).

> Fields added by the Base Application app: most fields other than `Primary Key`. In SQL, `$437dbf0e-84ff-417a-965d-ed2bb9650972` is appended to the column name.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`; Bank Deposits `$7a129d06-5fd6-4fb6-b82b-0bf539c779d0`.

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Sales` | Code | 10 | Sales documents |
| `Purchases` | Code | 10 | Purchase documents |
| `Inventory Post Cost` | Code | 10 | Posting of inventory cost to G/L |
| `Exchange Rate Adjmt.` | Code | 10 | Exchange rate adjustment |
| `Post Recognition` | Code | 10 | Recognition entry |
| `Post Value` | Code | 10 | Value posting |
| `Close Income Statement` | Code | 10 | Close the income statement |
| `Consolidation` | Code | 10 | Consolidation |
| `General Journal` | Code | 10 | General journal |
| `Sales Journal` | Code | 10 | Sales journal |
| `Purchase Journal` | Code | 10 | Purchase journal |
| `Cash Receipt Journal` | Code | 10 | Cash receipt journal |
| `Payment Journal` | Code | 10 | Payment journal |
| `Item Journal` | Code | 10 | Item journal |
| `Resource Journal` | Code | 10 | Resource journal |
| `Job Journal` | Code | 10 | Project journal |
| `Sales Entry Application` | Code | 10 | Application of customer entries |
| `Purchase Entry Application` | Code | 10 | Application of vendor entries |
| `VAT Settlement` | Code | 10 | VAT settlement |
| `Compress G/L` | Code | 10 | Compress G/L entries |
| `Compress VAT Entries` | Code | 10 | Compress VAT entries |
| `Compress Cust. Ledger` | Code | 10 | Compress customer ledger entries |
| `Compress Vend. Ledger` | Code | 10 | Compress vendor ledger entries |
| `Compress Item Ledger` | Code | 10 | Compress item ledger entries |
| `Compress Res. Ledger` | Code | 10 | Compress resource ledger entries |
| `Compress Job Ledger` | Code | 10 | Compress project ledger entries |
| `Item Reclass. Journal` | Code | 10 | Item reclassification journal |
| `Phys. Inventory Journal` | Code | 10 | Physical inventory journal |
| `Compress Bank Acc. Ledger` | Code | 10 | Compress bank account ledger entries |
| `Compress Check Ledger` | Code | 10 | Compress check entries |
| `Financially Voided Check` | Code | 10 | Check that was financially voided |
| `Finance Charge Memo` | Code | 10 | Finance charge memo |
| `Reminder` | Code | 10 | Reminder |
| `Deleted Document` | Code | 10 | Deleted document |
| `Adjust Add. Reporting Currency` | Code | 10 | How the additional reporting currency is adjusted |
| `Trans. Bank Rec. to Gen. Jnl.` | Code | 10 | Transfer of the bank reconciliation to the general journal |
| `IC General Journal` | Code | 10 | Intercompany general journal |
| `Unapplied Empl. Entry Appln.` | Code | 10 | Unapplication of employee entries |
| `Unapplied Sales Entry Appln.` | Code | 10 | Unapplication of customer entries |
| `Unapplied Purch. Entry Appln.` | Code | 10 | Unapplication of vendor entries |
| `Reversal` | Code | 10 | Reversal |
| `Employee Entry Application` | Code | 10 | Application of employee entries |
| `Payment Reconciliation Journal` | Code | 10 | Payment reconciliation journal |
| `G/L Currency Revaluation` | Code | 10 | Exchange rate adjustment of G/L accounts |
| `Cash Flow Worksheet` | Code | 10 | Cash flow worksheet |
| `Assembly` | Code | 10 | Assembly |
| `Job G/L Journal` | Code | 10 | Project G/L journal |
| `Job G/L WIP` | Code | 10 | Project WIP posting |
| `G/L Entry to CA` | Code | 10 | Transfer from G/L to cost accounting |
| `Cost Journal` | Code | 10 | Cost journal |
| `Cost Allocation` | Code | 10 | Cost allocation |
| `Transfer Budget to Actual` | Code | 10 | Do not transfer the budget to actuals |
| `General Deferral` | Code | 10 | G/L deferral |
| `Sales Deferral` | Code | 10 | Sales deferral |
| `Purchase Deferral` | Code | 10 | Purchase deferral |
| `Consumption Journal` | Code | 10 | Consumption journal |
| `Output Journal` | Code | 10 | Output journal |
| `Flushing` | Code | 10 | Flushed automatically |
| `Capacity Journal` | Code | 10 | Capacity journal |
| `Production Journal` | Code | 10 | Production journal |
| `Production Order` | Code | 10 | Production order |
| `Fixed Asset Journal` | Code | 10 | Fixed asset journal |
| `Fixed Asset G/L Journal` | Code | 10 | Fixed asset G/L journal |
| `Insurance Journal` | Code | 10 | Insurance journal |
| `Compress FA Ledger` | Code | 10 | Compress fixed asset ledger entries |
| `Compress Maintenance Ledger` | Code | 10 | Compress maintenance ledger entries |
| `Compress Insurance Ledger` | Code | 10 | Compress insurance entries |
| `Transfer` | Code | 10 | Transfer |
| `Revaluation Journal` | Code | 10 | Revaluation journal |
| `Adjust Cost` | Code | 10 | Cost adjustment |
| `Invt. Receipt` | Code | 10 | Inventory receipt |
| `Invt. Shipment` | Code | 10 | Inventory shipment |
| `Phys. Invt. Orders` | Code | 10 | Physical inventory orders |
| `Compress Item Budget` | Code | 10 | Compress item budget entries |
| `Whse. Item Journal` | Code | 10 | Warehouse item journal |
| `Whse. Phys. Invt. Journal` | Code | 10 | Warehouse physical inventory journal |
| `Whse. Reclassification Journal` | Code | 10 | Warehouse reclassification journal |
| `Whse. Put-away` | Code | 10 | Warehouse put-away |
| `Whse. Pick` | Code | 10 | Warehouse pick |
| `Whse. Movement` | Code | 10 | Warehouse movement |
| `Compress Whse. Entries` | Code | 10 | Compress warehouse entries |
| `Service Management` | Code | 10 | Service management |
| `Sub. Contr. Deferrals Release` | Code | 10 | Source that releases the subscription deferrals; added by Subscription Billing |
| `Expense` | Code | 10 | Expense; added by Expense Agent |
| `Bank Deposit` | Code | 10 | Bank deposit; added by Bank Deposits |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sales` | [`Source Code`](#source-code) | Matches Code |
| `Purchases` | [`Source Code`](#source-code) | Matches Code |
| `Inventory Post Cost` | [`Source Code`](#source-code) | Matches Code |
| `Exchange Rate Adjmt.` | [`Source Code`](#source-code) | Matches Code |
| `Post Recognition` | [`Source Code`](#source-code) | Matches Code |
| `Post Value` | [`Source Code`](#source-code) | Matches Code |
| `Close Income Statement` | [`Source Code`](#source-code) | Matches Code |
| `Consolidation` | [`Source Code`](#source-code) | Matches Code |
| `General Journal` | [`Source Code`](#source-code) | Matches Code |
| `Sales Journal` | [`Source Code`](#source-code) | Matches Code |
| `Purchase Journal` | [`Source Code`](#source-code) | Matches Code |
| `Cash Receipt Journal` | [`Source Code`](#source-code) | Matches Code |
| `Payment Journal` | [`Source Code`](#source-code) | Matches Code |
| `Item Journal` | [`Source Code`](#source-code) | Matches Code |
| `Resource Journal` | [`Source Code`](#source-code) | Matches Code |
| `Job Journal` | [`Source Code`](#source-code) | Matches Code |
| `Sales Entry Application` | [`Source Code`](#source-code) | Matches Code |
| `Purchase Entry Application` | [`Source Code`](#source-code) | Matches Code |
| `VAT Settlement` | [`Source Code`](#source-code) | Matches Code |
| `Compress G/L` | [`Source Code`](#source-code) | Matches Code |
| `Compress VAT Entries` | [`Source Code`](#source-code) | Matches Code |
| `Compress Cust. Ledger` | [`Source Code`](#source-code) | Matches Code |
| `Compress Vend. Ledger` | [`Source Code`](#source-code) | Matches Code |
| `Compress Item Ledger` | [`Source Code`](#source-code) | Matches Code |
| `Compress Res. Ledger` | [`Source Code`](#source-code) | Matches Code |
| `Compress Job Ledger` | [`Source Code`](#source-code) | Matches Code |
| `Item Reclass. Journal` | [`Source Code`](#source-code) | Matches Code |
| `Phys. Inventory Journal` | [`Source Code`](#source-code) | Matches Code |
| `Compress Bank Acc. Ledger` | [`Source Code`](#source-code) | Matches Code |
| `Compress Check Ledger` | [`Source Code`](#source-code) | Matches Code |
| `Financially Voided Check` | [`Source Code`](#source-code) | Matches Code |
| `Finance Charge Memo` | [`Source Code`](#source-code) | Matches Code |
| `Reminder` | [`Source Code`](#source-code) | Matches Code |
| `Deleted Document` | [`Source Code`](#source-code) | Matches Code |
| `Adjust Add. Reporting Currency` | [`Source Code`](#source-code) | Matches Code |
| `Trans. Bank Rec. to Gen. Jnl.` | [`Source Code`](#source-code) | Matches Code |
| `IC General Journal` | [`Source Code`](#source-code) | Matches Code |
| `Unapplied Empl. Entry Appln.` | [`Source Code`](#source-code) | Matches Code |
| `Unapplied Sales Entry Appln.` | [`Source Code`](#source-code) | Matches Code |
| `Unapplied Purch. Entry Appln.` | [`Source Code`](#source-code) | Matches Code |
| `Reversal` | [`Source Code`](#source-code) | Matches Code |
| `Employee Entry Application` | [`Source Code`](#source-code) | Matches Code |
| `Payment Reconciliation Journal` | [`Source Code`](#source-code) | Matches Code |
| `G/L Currency Revaluation` | [`Source Code`](#source-code) | Matches Code |
| `Cash Flow Worksheet` | [`Source Code`](#source-code) | Matches Code |
| `Assembly` | [`Source Code`](#source-code) | Matches Code |
| `Job G/L Journal` | [`Source Code`](#source-code) | Matches Code |
| `Job G/L WIP` | [`Source Code`](#source-code) | Matches Code |
| `G/L Entry to CA` | [`Source Code`](#source-code) | Matches Code |
| `Cost Journal` | [`Source Code`](#source-code) | Matches Code |
| `Cost Allocation` | [`Source Code`](#source-code) | Matches Code |
| `Transfer Budget to Actual` | [`Source Code`](#source-code) | Matches Code |
| `General Deferral` | [`Source Code`](#source-code) | Matches Code |
| `Sales Deferral` | [`Source Code`](#source-code) | Matches Code |
| `Purchase Deferral` | [`Source Code`](#source-code) | Matches Code |
| `Consumption Journal` | [`Source Code`](#source-code) | Matches Code |
| `Output Journal` | [`Source Code`](#source-code) | Matches Code |
| `Flushing` | [`Source Code`](#source-code) | Matches Code |
| `Capacity Journal` | [`Source Code`](#source-code) | Matches Code |
| `Production Journal` | [`Source Code`](#source-code) | Matches Code |
| `Production Order` | [`Source Code`](#source-code) | Matches Code |
| `Fixed Asset Journal` | [`Source Code`](#source-code) | Matches Code |
| `Fixed Asset G/L Journal` | [`Source Code`](#source-code) | Matches Code |
| `Insurance Journal` | [`Source Code`](#source-code) | Matches Code |
| `Compress FA Ledger` | [`Source Code`](#source-code) | Matches Code |
| `Compress Maintenance Ledger` | [`Source Code`](#source-code) | Matches Code |
| `Compress Insurance Ledger` | [`Source Code`](#source-code) | Matches Code |
| `Transfer` | [`Source Code`](#source-code) | Matches Code |
| `Revaluation Journal` | [`Source Code`](#source-code) | Matches Code |
| `Adjust Cost` | [`Source Code`](#source-code) | Matches Code |
| `Invt. Receipt` | [`Source Code`](#source-code) | Matches Code |
| `Invt. Shipment` | [`Source Code`](#source-code) | Matches Code |
| `Phys. Invt. Orders` | [`Source Code`](#source-code) | Matches Code |
| `Compress Item Budget` | [`Source Code`](#source-code) | Matches Code |
| `Whse. Item Journal` | [`Source Code`](#source-code) | Matches Code |
| `Whse. Phys. Invt. Journal` | [`Source Code`](#source-code) | Matches Code |
| `Whse. Reclassification Journal` | [`Source Code`](#source-code) | Matches Code |
| `Whse. Put-away` | [`Source Code`](#source-code) | Matches Code |
| `Whse. Pick` | [`Source Code`](#source-code) | Matches Code |
| `Whse. Movement` | [`Source Code`](#source-code) | Matches Code |
| `Compress Whse. Entries` | [`Source Code`](#source-code) | Matches Code |
| `Service Management` | [`Source Code`](#source-code) | Matches Code |
| `Sub. Contr. Deferrals Release` | [`Source Code`](#source-code) | Matches Code |
| `Expense` | [`Source Code`](#source-code) | Matches Code |
| `Bank Deposit` | [`Source Code`](#source-code) | Matches Code |

## Reason Code

Reason codes

> Table number 231. SQL name: `[COMPANY NAME$Reason Code$f3552374-a1f2-4356-848e-196002525837]` in Business Central (Business Foundation app), `[COMPANY NAME$Reason Code]` in NAV (if that version has it).

> Fields added by the Base Application app: `Date Filter`, `Contract Gain/Loss Amount`. In SQL, `$437dbf0e-84ff-417a-965d-ed2bb9650972` is appended to the column name.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Contract Gain/Loss Amount` | Decimal |  | Contract gain/loss amount; FlowField, not in SQL, calculated from Contract Gain/Loss Entry |

## Return Reason

Return reasons

> Table number 6635. SQL name: `[COMPANY NAME$Return Reason$f3552374-a1f2-4356-848e-196002525837]` in Business Central (Business Foundation app), `[COMPANY NAME$Return Reason]` in NAV (if that version has it).

> Fields added by the Base Application app: `Default Location Code`, `Inventory Value Zero`. In SQL, `$437dbf0e-84ff-417a-965d-ed2bb9650972` is appended to the column name.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Default Location Code` | Code | 10 | Default location code |
| `Inventory Value Zero` | Boolean |  | Inventory value is zero |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Default Location Code` | [`Location`](08-stok.md#location) | Matches Code |

## Standard Text

Standard texts used on document lines

> Table number 7. SQL name: `[COMPANY NAME$Standard Text$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Text]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Extended Text Header

Headers of extended texts (for items, accounts and resources)

> Table number 279. SQL name: `[COMPANY NAME$Extended Text Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Extended Text Header]` in NAV (if that version has it).

**Primary key:** `Table Name, No., Language Code, Text No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Name` | Enum |  | Name of the table referred to (0 Standard Text, 1 G/L Account, 2 Item, 3 Resource, 4 VAT Clause) |
| `No.` | Code | 20 | Number that identifies the record |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Text No.` | Integer |  | Text number |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `All Language Codes` | Boolean |  | For all languages |
| `Description` | Text | 100 | Text that describes the record |
| `Sales Quote` | Boolean |  | On sales quotes |
| `Sales Invoice` | Boolean |  | On sales invoices |
| `Sales Order` | Boolean |  | On sales orders |
| `Sales Credit Memo` | Boolean |  | On sales credit memos |
| `Purchase Quote` | Boolean |  | On purchase quotes |
| `Purchase Invoice` | Boolean |  | On purchase invoices |
| `Purchase Order` | Boolean |  | On purchase orders |
| `Purchase Credit Memo` | Boolean |  | On purchase credit memos |
| `Reminder` | Boolean |  | On reminders |
| `Finance Charge Memo` | Boolean |  | On finance charge memos |
| `Sales Blanket Order` | Boolean |  | On blanket sales orders |
| `Purchase Blanket Order` | Boolean |  | On blanket purchase orders |
| `Prepmt. Sales Invoice` | Boolean |  | On sales prepayment invoices |
| `Prepmt. Sales Credit Memo` | Boolean |  | On sales prepayment credit memos |
| `Prepmt. Purchase Invoice` | Boolean |  | On purchase prepayment invoices |
| `Prepmt. Purchase Credit Memo` | Boolean |  | On purchase prepayment credit memos |
| `Job` | Boolean |  | Used on projects |
| `Sales Return Order` | Boolean |  | On sales return orders |
| `Purchase Return Order` | Boolean |  | On purchase return orders |
| `Service Order` | Boolean |  | Service order |
| `Service Quote` | Boolean |  | On service quotes |
| `Service Invoice` | Boolean |  | On service invoices |
| `Service Credit Memo` | Boolean |  | On service credit memos |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Standard Text`](#standard-text) | Matches Code; when Table Name = Standard Text |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Table Name = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Table Name = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Table Name = Resource |
| `No.` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code; when Table Name = VAT Clause |
| `Language Code` | [`Language`](#language) | Matches Code |

## Extended Text Line

Lines of extended texts

> Table number 280. SQL name: `[COMPANY NAME$Extended Text Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Extended Text Line]` in NAV (if that version has it).

**Primary key:** `Table Name, No., Language Code, Text No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Name` | Enum |  | Name of the table referred to (0 Standard Text, 1 G/L Account, 2 Item, 3 Resource, 4 VAT Clause) |
| `No.` | Code | 20 | Number that identifies the record |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Text No.` | Integer |  | Text number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Text` | Text | 100 | Content of the text line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Standard Text`](#standard-text) | Matches Code; when Table Name = Standard Text |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Table Name = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Table Name = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Table Name = Resource |
| `No.` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code; when Table Name = VAT Clause |
| `Language Code` | [`Language`](#language) | Matches Code |

## Comment Line

Comments on master records (customer, vendor, item, account)

> Table number 97. SQL name: `[COMPANY NAME$Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Comment Line]` in NAV (if that version has it).

**Primary key:** `Table Name, No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Name` | Enum |  | Name of the table referred to (0 G/L Account, 1 Customer, 2 Vendor, 3 Item, 4 Resource, 5 Job, 7 Resource Group, 8 Bank Account, 9 Campaign, 10 Fixed Asset, 11 Insurance, 12 Nonstock Item, 13 IC Partner, 23 Vendor Agreement, 24 Customer Agreement, 6210 Sustainability Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Table Name = G/L Account |
| `No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Table Name = Customer |
| `No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Table Name = Vendor |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Table Name = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Table Name = Resource |
| `No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; when Table Name = Job |
| `No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | Matches No.; when Table Name = Resource Group |
| `No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Table Name = Bank Account |
| `No.` | [`Campaign`](16-crm.md#campaign) | Matches No.; when Table Name = Campaign |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Table Name = Fixed Asset |
| `No.` | [`Insurance`](13-duran-varlik.md#insurance) | Matches No.; when Table Name = Insurance |
| `No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Table Name = IC Partner |

## Shipment Method

Shipment methods (Incoterms)

> Table number 10. SQL name: `[COMPANY NAME$Shipment Method$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Shipment Method]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |

## Shipment Method Translation

Translations of shipment method descriptions

> Table number 463. SQL name: `[COMPANY NAME$Shipment Method Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Shipment Method Translation]` in NAV (if that version has it).

**Primary key:** `Shipment Method, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shipment Method` | Code | 10 | Shipment method |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shipment Method` | [`Shipment Method`](#shipment-method) | Matches Code |
| `Language Code` | [`Language`](#language) | Matches Code |

## Shipping Agent

Shipping agents (carriers)

> Table number 291. SQL name: `[COMPANY NAME$Shipping Agent$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Shipping Agent]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Internet Address` | Text | 250 | Web address of the tracking page |
| `Account No.` | Text | 30 | Number of the account; the account type decides the table |
| `Shpfy Tracking Company` | Enum |  | Shopify tracking company; added by Shopify Connector |

## Shipping Agent Services

Services and transit times of shipping agents

> Table number 5790. SQL name: `[COMPANY NAME$Shipping Agent Services$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Shipping Agent Services]` in NAV (if that version has it).

**Primary key:** `Shipping Agent Code, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Base Calendar Code` | Code | 10 | Calendar that defines working days |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shipping Agent Code` | [`Shipping Agent`](#shipping-agent) | Matches Code |
| `Base Calendar Code` | [`Base Calendar`](#base-calendar) | Matches Code |

## Base Calendar

Base calendars

> Table number 7600. SQL name: `[COMPANY NAME$Base Calendar$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Base Calendar]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 30 | Name shown for the record |
| `Customized Changes Exist` | Boolean |  | Has customized calendar changes; FlowField, not in SQL, calculated from Customized Calendar Change |

## Base Calendar Change

Nonworking days of a base calendar

> Table number 7601. SQL name: `[COMPANY NAME$Base Calendar Change$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Base Calendar Change]` in NAV (if that version has it).

**Primary key:** `Base Calendar Code, Recurring System, Date, Day`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Base Calendar Code` | Code | 10 | Calendar that defines working days |
| `Recurring System` | Option |  | Recurrence pattern (0 blank, 1 Annual Recurring, 2 Weekly Recurring) |
| `Date` | Date |  | Date of the record |
| `Day` | Option |  | Day (0 blank, 1 Monday, 2 Tuesday, 3 Wednesday, 4 Thursday, 5 Friday, 6 Saturday, 7 Sunday) |
| `Description` | Text | 30 | Text that describes the record |
| `Nonworking` | Boolean |  | Nonworking day |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Base Calendar Code` | [`Base Calendar`](#base-calendar) | Matches Code |

## Customized Calendar Change

Calendar changes specific to a customer, vendor or location

> Table number 7602. SQL name: `[COMPANY NAME$Customized Calendar Change$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Customized Calendar Change]` in NAV (if that version has it).

**Primary key:** `Source Type, Source Code, Additional Source Code, Base Calendar Code, Recurring System, Date, Day, Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Source Type` | Enum |  | Type of record it comes from (0 Company, 1 Customer, 2 Vendor, 3 Location, 4 Shipping Agent, 5 Service) |
| `Source Code` | Code | 20 | Code of the process that created the entry |
| `Additional Source Code` | Code | 20 | Additional source code |
| `Base Calendar Code` | Code | 10 | Calendar that defines working days |
| `Recurring System` | Option |  | Recurrence pattern (0 blank, 1 Annual Recurring, 2 Weekly Recurring) |
| `Date` | Date |  | Date of the record |
| `Day` | Option |  | Day (0 blank, 1 Monday, 2 Tuesday, 3 Wednesday, 4 Thursday, 5 Friday, 6 Saturday, 7 Sunday) |
| `Description` | Text | 30 | Text that describes the record |
| `Nonworking` | Boolean |  | Nonworking day |
| `Entry No.` | Integer |  | Running number that identifies the entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Base Calendar Code` | [`Base Calendar`](#base-calendar) | Matches Code |

## Rounding Method

Rounding methods

> Table number 42. SQL name: `[COMPANY NAME$Rounding Method$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Rounding Method]` in NAV (if that version has it).

**Primary key:** `Code, Minimum Amount`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Minimum Amount` | Decimal |  | Minimum amount |
| `Amount Added Before` | Decimal |  | Amount added before rounding |
| `Type` | Option |  | Kind of record (0 Nearest, 1 Up, 2 Down) |
| `Precision` | Decimal |  | Precision |
| `Amount Added After` | Decimal |  | Amount added after rounding |

## Report Selections

Reports to use for each document type

> Table number 77. SQL name: `[COMPANY NAME$Report Selections$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Report Selections]` in NAV (if that version has it).

**Primary key:** `Usage, Sequence`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Usage` | Enum |  | Where it is used |
| `Sequence` | Code | 10 | Position in the order |
| `Report ID` | Integer |  | Report number |
| `Report Caption` | Text | 250 | Name of the report object; FlowField, not in SQL, calculated from Report Metadata |
| `Custom Report Layout Code` | Code | 20 | Custom report layout code |
| `Use for Email Attachment` | Boolean |  | Use as an email attachment |
| `Use for Email Body` | Boolean |  | Use as the email body |
| `Email Body Layout Code` | Code | 20 | Code of the email body layout |
| `Email Body Layout Description` | Text | 250 | Description of the email body layout; FlowField, not in SQL, calculated from Custom Report Layout |
| `Email Body Layout Type` | Enum |  | Type of the email body layout (0 Custom Report Layout, 1 HTML Layout) |
| `Email Body Layout Name` | Text | 250 | Name of the email body layout |
| `Email Body Layout AppID` | Guid |  | App ID of the email body layout |
| `Email Body Layout Publisher` | Text | 250 | Publisher of the email body layout; FlowField, not in SQL, calculated from Report Layout List |
| `Email Body Layout Caption` | Text | 250 | Caption of the email body layout; FlowField, not in SQL, calculated from Report Layout List |
| `Report Layout Name` | Text | 250 | Name of the report layout |
| `Report Layout AppID` | Guid |  | App ID of the report layout |
| `Report Layout Caption` | Text | 250 | Caption of the report layout; FlowField, not in SQL, calculated from Report Layout List |
| `Report Layout Publisher` | Text | 250 | Publisher of the report layout; FlowField, not in SQL, calculated from Report Layout List |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Custom Report Layout Code` | [`Custom Report Layout`](#custom-report-layout) | Matches Code; Code = Custom Report Layout Code |
| `Email Body Layout Code` | [`Custom Report Layout`](#custom-report-layout) | Matches Code; Code = Email Body Layout Code; Report ID = Report ID; when Email Body Layout Type = Custom Report Layout |

## Custom Report Selection

Report selections specific to customers and vendors

> Table number 9657. SQL name: `[COMPANY NAME$Custom Report Selection$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Custom Report Selection]` in NAV (if that version has it).

**Primary key:** `Source Type, Source No., Usage, Sequence`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Source Type` | Integer |  | Type of record it comes from |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Usage` | Enum |  | Where it is used |
| `Sequence` | Integer |  | Position in the order |
| `Report ID` | Integer |  | Report number |
| `Report Caption` | Text | 250 | Name of the report object; FlowField, not in SQL, calculated from Report Metadata |
| `Custom Report Layout Code` | Code | 20 | Custom report layout code |
| `Custom Report Description` | Text | 250 | Description of the custom report; FlowField, not in SQL, calculated from Custom Report Layout |
| `Send To Email` | Text | 200 | Email to send |
| `Use for Email Attachment` | Boolean |  | Use as an email attachment |
| `Use for Email Body` | Boolean |  | Use as the email body |
| `Email Body Layout Code` | Code | 20 | Code of the email body layout |
| `Email Body Layout Description` | Text | 250 | Description of the email body layout; FlowField, not in SQL, calculated from Custom Report Layout |
| `Use Email from Contact` | Boolean |  | Use the contact's email address |
| `Selected Contacts Filter` | Blob |  | Filter on the number of selected contacts |
| `Email Attachment Layout Name` | Text | 250 | Name of the email attachment layout |
| `Email Attachment Layout AppID` | Guid |  | App ID of the email attachment layout |
| `Email Body Layout Name` | Text | 250 | Name of the email body layout |
| `Email Body Layout AppID` | Guid |  | App ID of the email body layout |
| `Email Body Layout Caption` | Text | 250 | Caption of the email body layout; FlowField, not in SQL, calculated from Report Layout List |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = 18 |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = 23 |
| `Custom Report Layout Code` | [`Custom Report Layout`](#custom-report-layout) | Matches Code; Code = Custom Report Layout Code |
| `Email Body Layout Code` | [`Custom Report Layout`](#custom-report-layout) | Matches Code; Code = Email Body Layout Code; Report ID = Report ID |

## Document Sending Profile

Document sending profiles (printer, email, electronic document)

> Table number 60. SQL name: `[COMPANY NAME$Document Sending Profile$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Document Sending Profile]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Printer` | Option |  | Printer usage (0 No, 1 Yes (Prompt for Settings), 2 Yes (Use Default Settings)) |
| `E-Mail` | Option |  | Sending by email (0 No, 1 Yes (Prompt for Settings), 2 Yes (Use Default Settings)) |
| `E-Mail Attachment` | Enum |  | Email attachment (0 PDF, 1 Electronic Document, 2 PDF & Electronic Document, 6100 E-Document, 6101 PDF & E-Document) |
| `E-Mail Format` | Code | 20 | Email format |
| `Disk` | Enum |  | Saving to file (0 No, 1 PDF, 2 Electronic Document, 3 PDF & Electronic Document) |
| `Disk Format` | Code | 20 | File format |
| `Electronic Document` | Enum |  | Electronic document (0 No, 1 Through Document Exchange Service, 6102 E-Document Workflow) |
| `Electronic Format` | Code | 20 | Electronic document format |
| `Default` | Boolean |  | Used when nothing else is chosen |
| `Send To` | Enum |  | Sent through (0 Disk, 1 Email, 2 Print, 3 Electronic Document) |
| `Usage` | Enum |  | Where it is used (0 Sales Invoice, 1 Sales Credit Memo, 3 Service Invoice, 4 Service Credit Memo, 5 Project Quote) |
| `One Related Party Selected` | Boolean |  | Single party is selected |
| `Combine Email Documents` | Boolean |  | Combine documents in one email |
| `Electronic Service Flow` | Code | 20 | Code of the workflow that sends e-documents; added by E-Document Core |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Mail Format` | [`Electronic Document Format`](#electronic-document-format) | Matches Code |
| `Disk Format` | [`Electronic Document Format`](#electronic-document-format) | Matches Code |
| `Electronic Format` | [`Electronic Document Format`](#electronic-document-format) | Matches Code |
| `Electronic Service Flow` | [`Workflow`](21-sistem.md#workflow) | Matches Code |

## Electronic Document Format

Electronic document formats

> Table number 61. SQL name: `[COMPANY NAME$Electronic Document Format$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Electronic Document Format]` in NAV (if that version has it).

**Primary key:** `Code, Usage`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Usage` | Enum |  | Where it is used (0 Sales Invoice, 1 Sales Credit Memo, 2 Sales Validation, 3 Service Invoice, 4 Service Credit Memo, 5 Service Validation, 6 Project Quote, 7 Project Task Quote) |
| `Description` | Text | 250 | Text that describes the record |
| `Codeunit ID` | Integer |  | Codeunit number |
| `Codeunit Caption` | Text | 250 | Codeunit name; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Delivery Codeunit ID` | Integer |  | Number of the delivery codeunit |
| `Delivery Codeunit Caption` | Text | 250 | Name of the delivery codeunit; FlowField, not in SQL, calculated from AllObjWithCaption |

## Certificate of Supply

Certificates of supply for EU deliveries

> Table number 780. SQL name: `[COMPANY NAME$Certificate of Supply$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Certificate of Supply]` in NAV (if that version has it).

**Primary key:** `Document Type, Document No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Sales Shipment, 1 Service Shipment, 2 Return Shipment) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Status` | Option |  | Stage the record is in (0 Not Applicable, 1 Required, 2 Received, 3 Not Received) |
| `No.` | Code | 20 | Number that identifies the record |
| `Receipt Date` | Date |  | Date the goods are received |
| `Printed` | Boolean |  | Has been printed |
| `Customer/Vendor Name` | Text | 100 | Name of the customer or vendor |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Shipment/Posting Date` | Date |  | Shipment/posting date |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Customer/Vendor No.` | Code | 20 | Number of the customer or vendor |
| `Vehicle Registration No.` | Text | 20 | License plate of the vehicle |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Sales Shipment Header`](05-satis.md#sales-shipment-header) | Matches No.; when Document Type = Sales Shipment |
| `Document No.` | [`Return Shipment Header`](06-satinalma.md#return-shipment-header) | Matches No.; when Document Type = Return Shipment |
| `Document No.` | [`Service Shipment Header`](15-servis.md#service-shipment-header) | Matches No.; when Document Type = Service Shipment |

## Printer Selection

Printer selection by user and report

> Table number 78. SQL name: `[Printer Selection$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[Printer Selection]` in NAV (if that version has it).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `User ID, Report ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Report ID` | Integer |  | Report number |
| `Printer Name` | Text | 250 | Printer name |
| `Report Caption` | Text | 250 | Name of the report object; FlowField, not in SQL, calculated from AllObjWithCaption |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Country/Region Translation

Translations of country/region names

> Table number 11. SQL name: `[COMPANY NAME$Country_Region Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Country_Region Translation]` in NAV (if that version has it).

**Primary key:** `Country/Region Code, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Name` | Text | 50 | Name shown for the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](#countryregion) | Matches Code |
| `Language Code` | [`Language`](#language) | Matches Code |

## Custom Address Format

Country-specific address formats

> Table number 725. SQL name: `[COMPANY NAME$Custom Address Format$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Custom Address Format]` in NAV (if that version has it).

**Primary key:** `Country/Region Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Line Position` | Option |  | Position of the line in the address |
| `Line Format` | Text | 80 | Format of the line |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Field ID` | Integer |  | Number of the field in its table |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](#countryregion) | Matches Code |

## Custom Address Format Line

Fields of a country-specific address format

> Table number 726. SQL name: `[COMPANY NAME$Custom Address Format Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Custom Address Format Line]` in NAV (if that version has it).

**Primary key:** `Country/Region Code, Line No., Field ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Field Position` | Option |  | Position of the field in the line |
| `Separator` | Text | 10 | Separator |
| `Field ID` | Integer |  | Number of the field in its table |
| `Field Name` | Text | 30 | Name of the field in its table |
| `Line No.` | Integer |  | Line number that keeps the lines in order |

## Postcode Service Config

Postal code service setup

> Table number 9091. SQL name: `[COMPANY NAME$Postcode Service Config$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Postcode Service Config]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `ServiceKey` | Text | 250 | Service key |

## No. Series Tenant

Number series that are independent of companies

> Table number 1263. SQL name: `[No_ Series Tenant$f3552374-a1f2-4356-848e-196002525837]` in Business Central (Business Foundation app), `[No_ Series Tenant]` in NAV (if that version has it).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 50 | Text that describes the record |
| `Last Used number` | Code | 10 | Last number used |

## Custom Report Layout

Report layouts created by users

> Table number 9650. SQL name: `[Custom Report Layout$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[Custom Report Layout]` in NAV (if that version has it).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Report ID` | Integer |  | Report number |
| `Report Name` | Text | 250 | Name of the report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Company Name` | Text | 30 | Name of the company the record belongs to |
| `Type` | Enum |  | Kind of record (0 RDLC, 1 Word) |
| `Layout` | Blob |  | Report layout file |
| `Last Modified` | DateTime |  | Date and time of the last change |
| `Last Modified by User` | Code | 50 | User who last changed it |
| `File Extension` | Text | 30 | File name extension |
| `Description` | Text | 250 | Text that describes the record |
| `Custom XML Part` | Blob |  | Data schema of the Word layout (XML) |
| `App ID` | Guid |  | GUID of the app (extension) |
| `Built-In` | Boolean |  | Built-in layout |
| `Layout Last Updated` | DateTime |  | Time the layout was last updated |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Company Name` | [`Company`](30-platform.md#company) | Matches Name |
| `Last Modified by User` | [`User`](30-platform.md#user) | Matches User Name |

## Report Layout Selection

Layout the report uses

> Table number 9651. SQL name: `[Report Layout Selection$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[Report Layout Selection]` in NAV (if that version has it).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Report ID, Company Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Report ID` | Integer |  | Report number |
| `Report Name` | Text | 80 | Name of the report |
| `Company Name` | Text | 30 | Name of the company the record belongs to |
| `Type` | Option |  | Kind of record (0 RDLC, 1 Word, 2 Custom Layout, 3 Excel, 4 External) |
| `Custom Report Layout Code` | Code | 20 | Custom report layout code |
| `Report Layout Description` | Text | 250 | Description of the report layout; FlowField, not in SQL, calculated from Custom Report Layout |
| `Report Caption` | Text | 80 | Name of the report object; FlowField, not in SQL, calculated from Report Metadata |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Company Name` | [`Company`](30-platform.md#company) | Matches Name |
| `Custom Report Layout Code` | [`Custom Report Layout`](#custom-report-layout) | Matches Code; Report ID = Report ID |

## Report List Translation

Translations of report list names

> Table number 378. SQL name: `[Report List Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[Report List Translation]` in NAV (if that version has it).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Menu ID, Line No., Language ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Menu ID` | Integer |  | Menu number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Language ID` | Integer |  | Language number (Windows LCID; Turkish is 1055) |
| `Language Name` | Text | 80 | Language name; FlowField, not in SQL, calculated from Windows Language |
| `Description` | Text | 100 | Text that describes the record |

## Customized Calendar Entry

Days of a customized calendar

> Table number 7603. SQL name: `[COMPANY NAME$Customized Calendar Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Customized Calendar Entry]` in NAV (if that version has it).

**Primary key:** `Source Type, Source Code, Additional Source Code, Base Calendar Code, Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Source Type` | Enum |  | Type of record it comes from (0 Company, 1 Customer, 2 Vendor, 3 Location, 4 Shipping Agent, 5 Service) |
| `Source Code` | Code | 20 | Code of the process that created the entry |
| `Additional Source Code` | Code | 20 | Additional source code |
| `Base Calendar Code` | Code | 10 | Calendar that defines working days |
| `Date` | Date |  | Date of the record |
| `Description` | Text | 30 | Text that describes the record |
| `Nonworking` | Boolean |  | Nonworking day |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Base Calendar Code` | [`Base Calendar`](#base-calendar) | Matches Code |

## Online Map Setup

Online map setup

> Table number 800. SQL name: `[COMPANY NAME$Online Map Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Online Map Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Map Parameter Setup Code` | Code | 10 | Code of the map parameter setup |
| `Distance In` | Option |  | Unit of distance (0 Miles, 1 Kilometers) |
| `Route` | Option |  | Route type (0 Quickest, 1 Shortest) |
| `Enabled` | Boolean |  | In use at the moment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Map Parameter Setup Code` | [`Online Map Parameter Setup`](#online-map-parameter-setup) | Matches Code |

## Online Map Parameter Setup

URL parameters of online map services

> Table number 801. SQL name: `[COMPANY NAME$Online Map Parameter Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Online Map Parameter Setup]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 30 | Name shown for the record |
| `Map Service` | Text | 250 | Address of the map service |
| `Directions Service` | Text | 250 | Address of the directions service |
| `Comment` | Text | 250 | Free text comment |
| `URL Encode Non-ASCII Chars` | Boolean |  | Encode non-ASCII characters in the URL |
| `Miles/Kilometers Option List` | Text | 250 | Mile/kilometer options |
| `Quickest/Shortest Option List` | Text | 250 | Fastest/shortest route options |
| `Directions from Location Serv.` | Text | 250 | Directions service that starts from a location |

## Comment Line Archive

Archived comments on master records

> Table number 5138. SQL name: `[COMPANY NAME$Comment Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Comment Line Archive]` in NAV (if that version has it).

**Primary key:** `Table Name, No., Version No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Name` | Enum |  | Name of the table referred to (0 G/L Account, 1 Customer, 2 Vendor, 3 Item, 4 Resource, 5 Job, 7 Resource Group, 8 Bank Account, 9 Campaign, 10 Fixed Asset, 11 Insurance, 12 Nonstock Item, 13 IC Partner, 23 Vendor Agreement, 24 Customer Agreement, 6210 Sustainability Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |
| `Version No.` | Integer |  | Number of the archived version |

## Geolocation

Latitudes and longitudes stored for maps

> Table number 806. SQL name: `[COMPANY NAME$Geolocation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Geolocation]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | Identification number |
| `Latitude` | Decimal |  | Latitude |
| `Longitude` | Decimal |  | Longitude |
