# Sustainability

[← Home](../README.md) · [Türkçe](../../moduller/27-surdurulebilirlik.md) · 38 tables

| Table | Description |
|---|---|
| [`Sustain. Account Category`](#sustain-account-category) | Sustainability account categories and emission scope |
| [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Account subcategories and emission factors |
| [`Sustainability Account`](#sustainability-account) | Chart of sustainability accounts |
| [`Sustainability Carbon Pricing`](#sustainability-carbon-pricing) | Carbon prices by country |
| [`Sust. Certificate Area`](#sust-certificate-area) | Areas of sustainability certificates |
| [`Sust. Certificate Standard`](#sust-certificate-standard) | Standards of sustainability certificates |
| [`Sustainability Certificate`](#sustainability-certificate) | Sustainability certificates of items and vendors |
| [`Product Classification Code`](#product-classification-code) | Product classification codes |
| [`Sust. Item Mat. Comp. Header`](#sust-item-mat-comp-header) | Material composition headers of an item |
| [`Sust. Item Mat. Comp. Line`](#sust-item-mat-comp-line) | Material composition lines with extended producer responsibility fees |
| [`Sustainability EPR Material`](#sustainability-epr-material) | Materials covered by extended producer responsibility |
| [`Sust. ESG Concept`](#sust-esg-concept) | ESG reporting concepts |
| [`Sust. ESG Range Period`](#sust-esg-range-period) | ESG reporting periods |
| [`Sust. ESG Reporting Line`](#sust-esg-reporting-line) | Line definitions of ESG reports |
| [`Sust. ESG Reporting Name`](#sust-esg-reporting-name) | ESG reports |
| [`Sust. ESG Reporting Template`](#sust-esg-reporting-template) | Templates for ESG reports |
| [`Sust. ESG Reporting Unit`](#sust-esg-reporting-unit) | ESG reporting units |
| [`Sust. ESG Requirement Concept`](#sust-esg-requirement-concept) | Link between an ESG requirement and a concept |
| [`Sust. ESG Standard`](#sust-esg-standard) | ESG reporting standards |
| [`Sust. ESG Standard Requirement`](#sust-esg-standard-requirement) | Requirements of an ESG standard |
| [`Sust. Posted ESG Report Header`](#sust-posted-esg-report-header) | Posted ESG report headers |
| [`Sust. Posted ESG Report Line`](#sust-posted-esg-report-line) | Posted ESG report lines |
| [`Emission Fee`](#emission-fee) | Emission fees and carbon equivalent factors |
| [`Sustainability Energy Source`](#sustainability-energy-source) | Energy sources |
| [`Sust. Excise Jnl. Line`](#sust-excise-jnl-line) | CBAM and EPR journal lines |
| [`Sust. Excise Journal Batch`](#sust-excise-journal-batch) | CBAM and EPR journal batches |
| [`Sust. Excise Journal Template`](#sust-excise-journal-template) | CBAM and EPR journal templates |
| [`Sust. Excise Taxes Trans. Log`](#sust-excise-taxes-trans-log) | Transaction log for CBAM and EPR |
| [`Sust. Jnl. Line G/L Entry`](#sust-jnl-line-gl-entry) | G/L entries included in an emission calculation |
| [`Sustainability Jnl. Batch`](#sustainability-jnl-batch) | Sustainability journal batches |
| [`Sustainability Jnl. Line`](#sustainability-jnl-line) | Unposted sustainability journal lines |
| [`Sustainability Jnl. Template`](#sustainability-jnl-template) | Sustainability journal templates |
| [`Sust. G/L - Sust. Ledger Rel.`](#sust-gl---sust-ledger-rel) | Link between a G/L entry and a sustainability entry |
| [`Sustainability Ledger Entry`](#sustainability-ledger-entry) | Sustainability ledger entries (emissions, water, waste) |
| [`Sustainability Value Entry`](#sustainability-value-entry) | CO2 equivalent values of inventory and production entries |
| [`Sustainability Goal`](#sustainability-goal) | Sustainability goals |
| [`Sustainability Scorecard`](#sustainability-scorecard) | Sustainability scorecards |
| [`Sustainability Setup`](#sustainability-setup) | Sustainability setup (single row) |

## Sustain. Account Category

Sustainability account categories and emission scope

> Table number 6211. SQL name: `[COMPANY NAME$Sustain_ Account Category$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Emission Scope` | Enum |  | Emission scope (0 blank, 1 Scope 1, 2 Scope 2, 3 Scope 3, 4 Water/Waste, 5 Out of Scope) |
| `CO2` | Boolean |  | Carbon dioxide (CO2) is tracked |
| `CH4` | Boolean |  | Methane (CH4) is tracked |
| `N2O` | Boolean |  | Nitrous oxide (N2O) is tracked |
| `Calculation Foundation` | Enum |  | Basis for the calculation (0 blank, 1 Fuel/Electricity, 2 Distance, 3 Installations, 4 Custom) |
| `Custom Value` | Text | 100 | Name of the custom value |
| `Calculate from General Ledger` | Boolean |  | Calculate from the general ledger |
| `G/L Account Filter` | Text | 250 | Filter on G/L accounts |
| `Global Dimension 1 Filter` | Text | 250 | Filter on global dimension 1 |
| `Global Dimension 2 Filter` | Text | 250 | Filter on global dimension 2 |
| `Water Intensity` | Boolean |  | Water use is tracked |
| `Discharged Into Water` | Boolean |  | Discharge into water is tracked |
| `Waste Intensity` | Boolean |  | Waste is tracked |

## Sustain. Account Subcategory

Account subcategories and emission factors

> Table number 6212. SQL name: `[COMPANY NAME$Sustain_ Account Subcategory$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Category Code, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Category Code` | Code | 20 | Category code |
| `Emission Factor CO2` | Decimal |  | CO2 emission factor |
| `Emission Factor CH4` | Decimal |  | CH4 emission factor |
| `Emission Factor N2O` | Decimal |  | N2O emission factor |
| `Import Data` | Boolean |  | Import the factor from outside |
| `Import From` | Text | 250 | Source the factor is imported from |
| `Renewable Energy` | Boolean |  | Renewable energy |
| `Water Intensity Factor` | Decimal |  | Water intensity factor |
| `Discharged Into Water Factor` | Decimal |  | Factor for discharge into water |
| `Waste Intensity Factor` | Decimal |  | Waste intensity factor |
| `Energy Source Code` | Code | 20 | Energy source code |
| `Energy Value Required` | Boolean |  | Energy value is mandatory |
| `Energy Onsite` | Boolean |  | Energy is generated on-site |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Category Code` | [`Sustain. Account Category`](#sustain-account-category) | Matches Code |
| `Energy Source Code` | [`Sustainability Energy Source`](#sustainability-energy-source) | Matches No. |

## Sustainability Account

Chart of sustainability accounts

> Table number 6210. SQL name: `[COMPANY NAME$Sustainability Account$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `No. 2` | Code | 20 | Second number |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 100 | Second name line |
| `Search Name` | Code | 100 | Alternative name used when searching |
| `Category` | Code | 20 | Category |
| `Subcategory` | Code | 20 | Subcategory |
| `Emission Scope` | Enum |  | Emission scope (0 blank, 1 Scope 1, 2 Scope 2, 3 Scope 3, 4 Water/Waste, 5 Out of Scope); FlowField, not in SQL, calculated from Sustain. Account Category |
| `Account Type` | Enum |  | Account type (0 Posting, 1 Heading, 2 Total, 3 Begin-Total, 4 End-Total) |
| `Totaling` | Text | 250 | Range of accounts to total |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Direct Posting` | Boolean |  | Whether direct posting is allowed |
| `Indentation` | Integer |  | Indentation level |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Comment Line |
| `Net Change (CO2)` | Decimal |  | Net change in the period (CO2); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Balance at Date (CO2)` | Decimal |  | Balance at date (CO2); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Balance (CO2)` | Decimal |  | Balance (CO2); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Net Change (CH4)` | Decimal |  | Net change in the period (CH4); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Balance at Date (CH4)` | Decimal |  | Balance at date (CH4); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Balance (CH4)` | Decimal |  | Balance (CH4); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Net Change (N2O)` | Decimal |  | Net change in the period (N2O); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Balance at Date (N2O)` | Decimal |  | Balance at date (N2O); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Balance (N2O)` | Decimal |  | Balance (N2O); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Net Change (Water)` | Decimal |  | Net change in the period (water); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Balance at Date (Water)` | Decimal |  | Balance at date (water); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Balance (Water)` | Decimal |  | Balance (water); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Net Change (Disch. Water)` | Decimal |  | Net change in the period (discharged into water); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Balance at Date (Disch. Water)` | Decimal |  | Balance at date (discharged into water); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Balance (Disch. Water)` | Decimal |  | Balance (discharged into water); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Net Change (Waste)` | Decimal |  | Net change in the period (waste); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Balance at Date (Waste)` | Decimal |  | Balance at date (waste); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Balance (Waste)` | Decimal |  | Balance (waste); FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Responsibility Center Filter` | Code | 20 | Filter on responsibility centers; FlowFilter, not in SQL |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Dimension Set ID Filter` | Integer |  | Filter on dimension set numbers; FlowFilter, not in SQL |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Category` | [`Sustain. Account Category`](#sustain-account-category) | Matches Code |
| `Subcategory` | [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Matches Code; Category Code = Category |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |

## Sustainability Carbon Pricing

Carbon prices by country

> Table number 6234. SQL name: `[COMPANY NAME$Sustainability Carbon Pricing$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Country/Region of Origin, Starting Date, Unit of Measure Code, Threshold Quantity`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Country/Region of Origin` | Code | 10 | Country/region of origin |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Rounding Type` | Option |  | Rounding type (0 Nearest, 1 Up, 2 Down, 3 None) |
| `Carbon Price` | Decimal |  | Carbon price |
| `Threshold Quantity` | Decimal |  | Threshold quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country/Region of Origin` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## Sust. Certificate Area

Areas of sustainability certificates

> Table number 6224. SQL name: `[COMPANY NAME$Sust_ Certificate Area$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Name` | Text | 100 | Name shown for the record |

## Sust. Certificate Standard

Standards of sustainability certificates

> Table number 6223. SQL name: `[COMPANY NAME$Sust_ Certificate Standard$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Name` | Text | 100 | Name shown for the record |

## Sustainability Certificate

Sustainability certificates of items and vendors

> Table number 6222. SQL name: `[COMPANY NAME$Sustainability Certificate$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Type, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 50 | Number that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Type` | Enum |  | Kind of record (0 Vendor, 1 Item) |
| `Area` | Code | 20 | Area of the certificate |
| `Standard` | Code | 20 | Standard of the certificate |
| `Issuer` | Text | 50 | Issuer |
| `Has Value` | Boolean |  | Has a monetary value |
| `Value` | Decimal |  | Value of the certificate |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Area` | [`Sust. Certificate Area`](#sust-certificate-area) | Matches No. |
| `Standard` | [`Sust. Certificate Standard`](#sust-certificate-standard) | Matches No. |

## Product Classification Code

Product classification codes

> Table number 6320. SQL name: `[COMPANY NAME$Product Classification Code$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Code, Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 50 | Short code that identifies the record |
| `Type` | Enum |  | Kind of record (0 blank, 1 UNSPSC - UN Standard Products and Services Code) |
| `Name` | Text | 250 | Name shown for the record |
| `Description` | Text | 500 | Text that describes the record |

## Sust. Item Mat. Comp. Header

Material composition headers of an item

> Table number 6236. SQL name: `[COMPANY NAME$Sust_ Item Mat_ Comp_ Header$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Creation Date` | Date |  | Date created |
| `Last Date Modified` | Date |  | Date last changed |
| `Status` | Enum |  | Stage the record is in (0 New, 1 Certified, 2 Under Development, 3 Closed) |
| `No. Series` | Code | 20 | Number series the number was taken from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Sust. Item Mat. Comp. Line

Material composition lines with extended producer responsibility fees

> Table number 6237. SQL name: `[COMPANY NAME$Sust_ Item Mat_ Comp_ Line$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Item Material Composition No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item Material Composition No.` | Code | 20 | Material composition number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Material Type No.` | Code | 20 | Material type number |
| `Description` | Text | 100 | Text that describes the record |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `EPR Fee Rate` | Decimal |  | Extended producer responsibility fee rate |
| `Collection Fee` | Decimal |  | Collection fee |
| `Sorting Fee` | Decimal |  | Sorting fee |
| `Admin Fee` | Decimal |  | Administration fee |
| `Environ. Fee` | Decimal |  | Environmental fee |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item Material Composition No.` | [`Sust. Item Mat. Comp. Header`](#sust-item-mat-comp-header) | Matches No. |
| `Material Type No.` | [`Sustainability EPR Material`](#sustainability-epr-material) | Matches No. |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## Sustainability EPR Material

Materials covered by extended producer responsibility

> Table number 6235. SQL name: `[COMPANY NAME$Sustainability EPR Material$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `EPR Fee Rate` | Decimal |  | Extended producer responsibility fee rate |
| `Effective Date` | Date |  | Date it takes effect |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## Sust. ESG Concept

ESG reporting concepts

> Table number 6257. SQL name: `[COMPANY NAME$Sust_ ESG Concept$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Guid |  | Number that identifies the record |
| `Description` | Text | 400 | Text that describes the record |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Concept ID` | Guid |  | Concept ID |

## Sust. ESG Range Period

ESG reporting periods

> Table number 6255. SQL name: `[COMPANY NAME$Sust_ ESG Range Period$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Guid |  | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Period Starting Date` | Date |  | Period start |
| `Period Ending Date` | Date |  | Period end |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Range Period ID` | Guid |  | Period ID |

## Sust. ESG Reporting Line

Line definitions of ESG reports

> Table number 6230. SQL name: `[COMPANY NAME$Sust_ ESG Reporting Line$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `ESG Reporting Template Name, ESG Reporting Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ESG Reporting Template Name` | Code | 10 | Name of the ESG reporting template |
| `ESG Reporting Name` | Code | 10 | Name of the ESG report |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Grouping` | Text | 100 | Grouped by |
| `Row No.` | Code | 10 | Row number shown in the report |
| `Description` | Text | 500 | Text that describes the record |
| `Reporting Code` | Text | 100 | Reporting code |
| `Field Type` | Enum |  | Field type (0 Table Field, 1 Formula, 2 Text, 3 Title) |
| `Table No.` | Integer |  | Number of the table referred to |
| `Field No.` | Integer |  | Number of the field in its table |
| `Source` | Text | 250 | Where the data comes from |
| `Field Caption` | Text | 250 | Name of the field in its table |
| `Value Settings` | Enum |  | How the value is totaled (0 blank, 1 Sum, 2 Count) |
| `Account Filter` | Text | 250 | Filter on accounts |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Reporting Unit` | Code | 20 | Reporting unit |
| `Row Type` | Option |  | Line type (0 Net Change, 1 Balance at Date, 2 Year to Date, 3 Beginning Balance) |
| `Row Totaling` | Text | 50 | Row totaling |
| `Calculate With` | Option |  | Sign used in the calculation (0 Sign, 1 Opposite Sign) |
| `Show` | Boolean |  | Show on the report |
| `Show With` | Option |  | Sign used when showing the value (0 Sign, 1 Opposite Sign) |
| `Rounding` | Enum |  | Rounding |
| `Goal SystemID` | Guid |  | SystemId of the goal |
| `Concept Link` | Text | 840 | Link to the concept |
| `Concept` | Text | 400 | Concept |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Derived From SystemId` | Guid |  | SystemId of the record it was derived from |
| `Assessment ID` | Guid |  | Assessment ID |
| `Standard Requirement ID` | Guid |  | ID of the standard requirement |
| `Parent Standard Requirement ID` | Guid |  | ID of the parent standard requirement |
| `Requirement Concept ID` | Guid |  | ID of the requirement concept |
| `Concept ID` | Guid |  | Concept ID |
| `Assessment Requirement ID` | Guid |  | ID of the assessment requirement |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ESG Reporting Template Name` | [`Sust. ESG Reporting Template`](#sust-esg-reporting-template) | Matches Name |
| `ESG Reporting Name` | [`Sust. ESG Reporting Name`](#sust-esg-reporting-name) | Matches Name; ESG Reporting Template Name = ESG Reporting Template Name |
| `Reporting Unit` | [`Sust. ESG Reporting Unit`](#sust-esg-reporting-unit) | Matches Code |
| `Derived From SystemId` | [`Sust. ESG Reporting Line`](#sust-esg-reporting-line) | Matches SystemId |

## Sust. ESG Reporting Name

ESG reports

> Table number 6229. SQL name: `[COMPANY NAME$Sust_ ESG Reporting Name$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `ESG Reporting Template Name, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ESG Reporting Template Name` | Code | 10 | Name of the ESG reporting template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Standard` | Code | 20 | ESG standard |
| `Period Name` | Text | 100 | Period name |
| `Period Starting Date` | Date |  | Period start |
| `Period Ending Date` | Date |  | Period end |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Posted` | Boolean |  | The record has been posted |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Standard ID` | Guid |  | Standard ID |
| `Range Period ID` | Guid |  | Period ID |
| `Assessment ID` | Guid |  | Assessment ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ESG Reporting Template Name` | [`Sust. ESG Reporting Template`](#sust-esg-reporting-template) | Matches Name |
| `Standard` | [`Sust. ESG Standard`](#sust-esg-standard) | Matches No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## Sust. ESG Reporting Template

Templates for ESG reports

> Table number 6228. SQL name: `[COMPANY NAME$Sust_ ESG Reporting Template$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Page ID` | Integer |  | Page number |
| `ESG Reporting Report ID` | Integer |  | Number of the ESG report object |
| `Page Caption` | Text | 250 | Page name; FlowField, not in SQL, calculated from AllObjWithCaption |
| `ESG Reporting Report Caption` | Text | 250 | Name of the ESG report object; FlowField, not in SQL, calculated from AllObjWithCaption |

## Sust. ESG Reporting Unit

ESG reporting units

> Table number 6252. SQL name: `[COMPANY NAME$Sust_ ESG Reporting Unit$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Conversion Factor` | Decimal |  | Conversion factor |
| `Base Reporting Unit Code` | Code | 20 | Base reporting unit |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Unit ID` | Guid |  | Unit ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Base Reporting Unit Code` | [`Sust. ESG Reporting Unit`](#sust-esg-reporting-unit) | Matches Code |

## Sust. ESG Requirement Concept

Link between an ESG requirement and a concept

> Table number 6258. SQL name: `[COMPANY NAME$Sust_ ESG Requirement Concept$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Guid |  | Number that identifies the record |
| `Description` | Text | 840 | Text that describes the record |
| `Standard Requirement ID` | Guid |  | ID of the standard requirement |
| `Concept ID` | Guid |  | Concept ID |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Requirement Concept ID` | Guid |  | ID of the requirement concept |

## Sust. ESG Standard

ESG reporting standards

> Table number 6253. SQL name: `[COMPANY NAME$Sust_ ESG Standard$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Standard ID` | Guid |  | Standard ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Sust. ESG Standard Requirement

Requirements of an ESG standard

> Table number 6256. SQL name: `[COMPANY NAME$Sust_ ESG Standard Requirement$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Guid |  | Number that identifies the record |
| `Description` | Text | 500 | Text that describes the record |
| `Name` | Text | 830 | Name shown for the record |
| `Parent Std. Requirement ID` | Guid |  | ID of the parent standard requirement |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Standard Requirement ID` | Guid |  | ID of the standard requirement |

## Sust. Posted ESG Report Header

Posted ESG report headers

> Table number 6231. SQL name: `[COMPANY NAME$Sust_ Posted ESG Report Header$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ESG Reporting Template Name` | Code | 10 | Name of the ESG reporting template |
| `Name` | Code | 10 | Name shown for the record |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Standard` | Code | 20 | ESG standard |
| `Period Name` | Text | 100 | Period name |
| `Period Starting Date` | Date |  | Period start |
| `Period Ending Date` | Date |  | Period end |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Standard ID` | Guid |  | Standard ID |
| `Range Period ID` | Guid |  | Period ID |
| `Assessment ID` | Guid |  | Assessment ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ESG Reporting Template Name` | [`Sust. ESG Reporting Template`](#sust-esg-reporting-template) | Matches Name |
| `Standard` | [`Sust. ESG Standard`](#sust-esg-standard) | Matches No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## Sust. Posted ESG Report Line

Posted ESG report lines

> Table number 6232. SQL name: `[COMPANY NAME$Sust_ Posted ESG Report Line$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ESG Reporting Template Name` | Code | 10 | Name of the ESG reporting template |
| `ESG Reporting Name` | Code | 10 | Name of the ESG report |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Grouping` | Text | 100 | Grouped by |
| `Row No.` | Code | 10 | Row number shown in the report |
| `Description` | Text | 500 | Text that describes the record |
| `Reporting Code` | Text | 100 | Reporting code |
| `Field Type` | Enum |  | Field type (0 Table Field, 1 Formula, 2 Text, 3 Title) |
| `Table No.` | Integer |  | Number of the table referred to |
| `Field No.` | Integer |  | Number of the field in its table |
| `Source` | Text | 250 | Where the data comes from |
| `Field Caption` | Text | 250 | Name of the field in its table |
| `Value Settings` | Enum |  | How the value is totaled (0 blank, 1 Sum, 2 Count) |
| `Account Filter` | Text | 250 | Filter on accounts |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Reporting Unit` | Code | 20 | Reporting unit |
| `Row Type` | Option |  | Line type (0 Net Change, 1 Balance at Date, 2 Year to Date, 3 Beginning Balance) |
| `Row Totaling` | Text | 50 | Row totaling |
| `Calculate With` | Option |  | Sign used in the calculation (0 Sign, 1 Opposite Sign) |
| `Show` | Boolean |  | Show on the report |
| `Show With` | Option |  | Sign used when showing the value (0 Sign, 1 Opposite Sign) |
| `Rounding` | Enum |  | Rounding |
| `Goal SystemID` | Guid |  | SystemId of the goal |
| `Concept Link` | Text | 840 | Link to the concept |
| `Concept` | Text | 400 | Concept |
| `Posted Amount` | Decimal |  | Amount posted |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Derived From SystemId` | Guid |  | SystemId of the record it was derived from |
| `Assessment ID` | Guid |  | Assessment ID |
| `Standard Requirement ID` | Guid |  | ID of the standard requirement |
| `Parent Standard Requirement ID` | Guid |  | ID of the parent standard requirement |
| `Requirement Concept ID` | Guid |  | ID of the requirement concept |
| `Concept ID` | Guid |  | Concept ID |
| `Assessment Requirement ID` | Guid |  | ID of the assessment requirement |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ESG Reporting Template Name` | [`Sust. ESG Reporting Template`](#sust-esg-reporting-template) | Matches Name |
| `ESG Reporting Name` | [`Sust. ESG Reporting Name`](#sust-esg-reporting-name) | Matches Name; ESG Reporting Template Name = ESG Reporting Template Name |
| `Reporting Unit` | [`Sust. ESG Reporting Unit`](#sust-esg-reporting-unit) | Matches Code |
| `Derived From SystemId` | [`Sust. ESG Reporting Line`](#sust-esg-reporting-line) | Matches SystemId |

## Emission Fee

Emission fees and carbon equivalent factors

> Table number 6226. SQL name: `[COMPANY NAME$Emission Fee$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Emission Type, Scope Type, Starting Date, Ending Date, Country/Region Code, Responsibility Center`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Emission Type` | Enum |  | Emission type (0 blank, 1 CO2, 2 CH4, 3 N2O) |
| `Carbon Fee` | Decimal |  | Carbon fee |
| `Carbon Equivalent Factor` | Decimal |  | Carbon equivalent factor |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Scope Type` | Enum |  | Scope type (0 blank, 1 Scope 1, 2 Scope 2, 3 Scope 3, 4 Water/Waste, 5 Out of Scope) |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Country/Region Code` | Code | 10 | Country or region in the address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## Sustainability Energy Source

Energy sources

> Table number 6233. SQL name: `[COMPANY NAME$Sustainability Energy Source$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 30 | Text that describes the record |

## Sust. Excise Jnl. Line

CBAM and EPR journal lines

> Table number 6240. SQL name: `[COMPANY NAME$Sust_ Excise Jnl_ Line$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Primary key:** `Journal Template Name, Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Entry Type` | Enum |  | Entry type (0 blank, 1 Purchase, 2 Sales) |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Invoice, 2 Credit Memo, 3 Journal, 7412 Production Order, 7413 Assembly Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table; to be removed |
| `Account Name` | Text | 100 | Name of the account; to be removed |
| `Account Category` | Code | 20 | Category of the account in reports; to be removed |
| `Account Subcategory` | Code | 20 | Sustainability account subcategory; to be removed |
| `Description` | Text | 100 | Text that describes the record |
| `Partner Type` | Enum |  | Partner type (0 blank, 1 Vendor, 2 Customer) |
| `Partner No.` | Code | 20 | Number of the customer or vendor |
| `Source of Emission Data` | Enum |  | Source of the emission data (0 blank, 1 Vendor, 2 Calculation, 3 Other) |
| `Emission Verified` | Boolean |  | Emission is verified |
| `CBAM Compliance` | Boolean |  | Complies with the carbon border adjustment mechanism (CBAM) |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Item, 2 G/L Account, 3 Resource, 4 Charge (Item), 5 Fixed Asset, 6 Certificate) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Description` | Text | 100 | Description of the source |
| `Source Unit of Measure Code` | Code | 10 | Unit of measure of the source |
| `Source Qty.` | Decimal |  | Quantity of the source |
| `Material Breakdown No.` | Code | 20 | Number of the material breakdown |
| `Material Breakdown Description` | Text | 100 | Description of the material breakdown |
| `Material Breakdown UOM` | Code | 10 | Unit of the material breakdown |
| `Material Breakdown Weight` | Decimal |  | Weight of the material breakdown |
| `CO2e Emission per Unit` | Decimal |  | CO2 equivalent emission per unit |
| `CO2e Unit of Measure` | Code | 10 | Unit of measure for CO2 equivalent |
| `Total Embedded CO2e Emission` | Decimal |  | Total embedded CO2 equivalent emission |
| `CBAM Certificates Required` | Boolean |  | CBAM certificates required |
| `Emission Cost per Unit` | Decimal |  | Emission cost per unit |
| `Total Emission Cost` | Decimal |  | Total emission cost |
| `Carbon Pricing Paid` | Boolean |  | Carbon price already paid |
| `Already Paid Emission` | Decimal |  | Emissions already paid for |
| `Adjusted CBAM Cost` | Decimal |  | Adjusted CBAM cost |
| `Certificate Amount` | Decimal |  | Certificate amount |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Source Document No.` | Code | 20 | Number of the source document |
| `Source Document Line No.` | Integer |  | Line number in the source document |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Item Ledger Entry No.` | Integer |  | Item ledger entry it belongs to |
| `Calculated Date` | Date |  | Date calculated |
| `Calculated By` | Code | 50 | User who calculated it |
| `Excise Tax Type` | Code | 20 | Excise tax type; added by Excise Taxes |
| `Excise Entry Type` | Enum |  | Item entry type that triggers the tax (0 blank, 1 Purchase, 2 Sales, 3 Positive Adjustment, 4 Negative Adjustment, 5 Output, 6 Assembly Output, 7 Transfer Shipment, 8 Transfer Receipt, 9 Consumption); added by Excise Taxes |
| `Excise Unit of Measure Code` | Code | 10 | Unit of measure for the taxable quantity; added by Excise Taxes |
| `Quantity for Excise Tax` | Decimal |  | Taxable quantity; added by Excise Taxes |
| `Excise Duty` | Decimal |  | Tax amount per unit; added by Excise Taxes |
| `Tax Amount` | Decimal |  | Tax amount; added by Excise Taxes |
| `Excise Calculation Type` | Enum |  | Calculation method (0 Specific - per unit, 1 Ad valorem, 2 Hybrid); added by Excise Taxes |
| `Excise Duty %` | Decimal |  | Tax rate (%); added by Excise Taxes |
| `FA Ledger Entry No.` | Integer |  | Fixed asset ledger entry number; added by Excise Taxes |
| `Item Category Code` | Code | 20 | Category the item belongs to; added by Excise Taxes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Sust. Excise Journal Template`](#sust-excise-journal-template) | Matches Name |
| `Journal Batch Name` | [`Sust. Excise Journal Batch`](#sust-excise-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Account No.` | [`Sustainability Account`](#sustainability-account) | Matches No. |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Matches Code |
| `Account Subcategory` | [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Matches Code; Category Code = Account Category |
| `Partner No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Partner Type = Vendor |
| `Partner No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Partner Type = Customer |
| `Source No.` | [`Item`](08-stok.md#item) | Matches No.; when Source Type = Item |
| `Source No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Source Type = G/L Account |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Source Type = Fixed Asset |
| `Source No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Source Type = Charge (Item) |
| `Source No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Source Type = Resource |
| `Source No.` | [`Sustainability Certificate`](#sustainability-certificate) | Matches No.; when Source Type = Certificate |
| `Source Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Material Breakdown No.` | [`Sust. Item Mat. Comp. Header`](#sust-item-mat-comp-header) | Matches No. |
| `Material Breakdown UOM` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `CO2e Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Matches Entry No. |
| `Calculated By` | [`User`](30-platform.md#user) | Matches User Name |
| `Excise Tax Type` | [`Excise Tax Type`](29-diger-eklentiler.md#excise-tax-type) | Matches Code |
| `Excise Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `FA Ledger Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Matches Entry No. |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code |

## Sust. Excise Journal Batch

CBAM and EPR journal batches

> Table number 6239. SQL name: `[COMPANY NAME$Sust_ Excise Journal Batch$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Primary key:** `Journal Template Name, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `No Series` | Code | 20 | Number series the number was taken from |
| `Type` | Enum |  | Kind of record (0 CBAM, 1 EPR, 2 Excises) |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Sust. Excise Jnl. Line |
| `Excise Tax Type Filter` | Code | 20 | Filter on excise tax type; added by Excise Taxes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Sust. Excise Journal Template`](#sust-excise-journal-template) | Matches Name |
| `No Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Excise Tax Type Filter` | [`Excise Tax Type`](29-diger-eklentiler.md#excise-tax-type) | Matches Code |

## Sust. Excise Journal Template

CBAM and EPR journal templates

> Table number 6238. SQL name: `[COMPANY NAME$Sust_ Excise Journal Template$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |

## Sust. Excise Taxes Trans. Log

Transaction log for CBAM and EPR

> Table number 6241. SQL name: `[COMPANY NAME$Sust_ Excise Taxes Trans_ Log$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Log Type` | Enum |  | Log entry type (0 CBAM, 1 EPR, 2 Excises) |
| `Entry Type` | Enum |  | Entry type (0 blank, 1 Purchase, 2 Sales) |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Invoice, 2 Credit Memo, 3 Journal, 7412 Production Order, 7413 Assembly Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table; to be removed |
| `Account Name` | Text | 100 | Name of the account; to be removed |
| `Account Category` | Code | 20 | Category of the account in reports; to be removed |
| `Account Subcategory` | Code | 20 | Sustainability account subcategory; to be removed |
| `Description` | Text | 100 | Text that describes the record |
| `Partner Type` | Enum |  | Partner type (0 blank, 1 Vendor, 2 Customer) |
| `Partner No.` | Code | 20 | Number of the customer or vendor |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Item, 2 G/L Account, 3 Resource, 4 Charge (Item), 5 Fixed Asset, 6 Certificate) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Description` | Text | 100 | Description of the source |
| `Source Unit of Measure Code` | Code | 10 | Unit of measure of the source |
| `Source Qty.` | Decimal |  | Quantity of the source |
| `Material Breakdown No.` | Code | 20 | Number of the material breakdown |
| `Material Breakdown Description` | Text | 100 | Description of the material breakdown |
| `Material Breakdown Weight` | Decimal |  | Weight of the material breakdown |
| `Material Breakdown UOM` | Code | 10 | Unit of the material breakdown |
| `Total Embedded CO2e Emission` | Decimal |  | Total embedded CO2 equivalent emission |
| `CO2e Unit of Measure` | Code | 10 | Unit of measure for CO2 equivalent |
| `CBAM Certificates Required` | Boolean |  | CBAM certificates required |
| `Total Emission Cost` | Decimal |  | Total emission cost |
| `Carbon Pricing Paid` | Boolean |  | Carbon price already paid |
| `Already Paid Emission` | Decimal |  | Emissions already paid for |
| `Adjusted CBAM Cost` | Decimal |  | Adjusted CBAM cost |
| `Certificate Amount` | Decimal |  | Certificate amount |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Source Document No.` | Code | 20 | Number of the source document |
| `Source Document Line No.` | Integer |  | Line number in the source document |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Item Ledger Entry No.` | Integer |  | Item ledger entry it belongs to |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Calculated Date` | Date |  | Date calculated |
| `Calculated By` | Code | 50 | User who calculated it |
| `Excise Tax Type` | Code | 20 | Excise tax type; added by Excise Taxes |
| `Excise Entry Type` | Enum |  | Item entry type that triggers the tax (0 blank, 1 Purchase, 2 Sales, 3 Positive Adjustment, 4 Negative Adjustment, 5 Output, 6 Assembly Output, 7 Transfer Shipment, 8 Transfer Receipt, 9 Consumption); added by Excise Taxes |
| `Excise Unit of Measure Code` | Code | 10 | Unit of measure for the taxable quantity; added by Excise Taxes |
| `Quantity for Excise Tax` | Decimal |  | Taxable quantity; added by Excise Taxes |
| `Excise Duty` | Decimal |  | Tax amount per unit; added by Excise Taxes |
| `Tax Amount` | Decimal |  | Tax amount; added by Excise Taxes |
| `Excise Calculation Type` | Enum |  | Calculation method (0 Specific - per unit, 1 Ad valorem, 2 Hybrid); added by Excise Taxes |
| `Excise Duty %` | Decimal |  | Tax rate (%); added by Excise Taxes |
| `FA Ledger Entry No.` | Integer |  | Fixed asset ledger entry number; added by Excise Taxes |
| `Item Category Code` | Code | 20 | Category the item belongs to; added by Excise Taxes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Sust. Excise Journal Template`](#sust-excise-journal-template) | Matches Name |
| `Journal Batch Name` | [`Sust. Excise Journal Batch`](#sust-excise-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Account No.` | [`Sustainability Account`](#sustainability-account) | Matches No. |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Matches Code |
| `Account Subcategory` | [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Matches Code; Category Code = Account Category |
| `Partner No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Partner Type = Vendor |
| `Partner No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Partner Type = Customer |
| `Source No.` | [`Item`](08-stok.md#item) | Matches No.; when Source Type = Item |
| `Source No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Source Type = G/L Account |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Source Type = Fixed Asset |
| `Source No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Source Type = Charge (Item) |
| `Source No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Source Type = Resource |
| `Source No.` | [`Sustainability Certificate`](#sustainability-certificate) | Matches the key; when Source Type = Certificate |
| `Source Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Material Breakdown UOM` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `CO2e Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Matches Entry No. |
| `Calculated By` | [`User`](30-platform.md#user) | Matches User Name |
| `Excise Tax Type` | [`Excise Tax Type`](29-diger-eklentiler.md#excise-tax-type) | Matches Code |
| `Excise Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `FA Ledger Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Matches Entry No. |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code |

## Sust. Jnl. Line G/L Entry

G/L entries included in an emission calculation

> Table number 6260. SQL name: `[COMPANY NAME$Sust_ Jnl_ Line G_L Entry$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Journal Template Name, Journal Batch Name, Line No., G/L Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `G/L Entry No.` | Integer |  | Entry in the general ledger |
| `Account Category` | Code | 20 | Category of the account in reports |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Collected Amount` | Decimal |  | Amount collected |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Sustainability Jnl. Template`](#sustainability-jnl-template) | Matches Name |
| `Journal Batch Name` | [`Sustainability Jnl. Batch`](#sustainability-jnl-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No. |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Matches Code |

## Sustainability Jnl. Batch

Sustainability journal batches

> Table number 6213. SQL name: `[COMPANY NAME$Sustainability Jnl_ Batch$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Journal Template Name, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `No Series` | Code | 20 | Number series the number was taken from |
| `Emission Scope` | Enum |  | Emission scope (0 blank, 1 Scope 1, 2 Scope 2, 3 Scope 3, 4 Water/Waste, 5 Out of Scope) |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Recurring` | Boolean |  | Recurring or duplicate; FlowField, not in SQL, calculated from Sustainability Jnl. Template |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Sustainability Jnl. Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Sustainability Jnl. Template`](#sustainability-jnl-template) | Matches Name |
| `No Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |

## Sustainability Jnl. Line

Unposted sustainability journal lines

> Table number 6214. SQL name: `[COMPANY NAME$Sustainability Jnl_ Line$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Journal Template Name, Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Invoice, 2 Credit Memo, 3 GHG Credit) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Account Name` | Text | 100 | Name of the account |
| `Account Category` | Code | 20 | Category of the account in reports |
| `Account Subcategory` | Code | 20 | Sustainability account subcategory |
| `Description` | Text | 100 | Text that describes the record |
| `Manual Input` | Boolean |  | Manual input |
| `Unit of Measure` | Code | 10 | Unit the quantity is in |
| `Fuel/Electricity` | Decimal |  | Amount of fuel/electricity |
| `Distance` | Decimal |  | Distance |
| `Custom Amount` | Decimal |  | Custom amount |
| `Installation Multiplier` | Decimal |  | Installation multiplier |
| `Time Factor` | Decimal |  | Time factor |
| `Emission CO2` | Decimal |  | CO2 emission |
| `Emission CH4` | Decimal |  | CH4 emission |
| `Emission N2O` | Decimal |  | N2O emission |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Recurring Method` | Enum |  | Recurring method (0 blank, 1 Fixed, 2 Variable) |
| `Recurring Frequency` | DateFormula |  | How often it is repeated, as a date formula |
| `Expiration Date` | Date |  | End date or expiration date |
| `Water Intensity` | Decimal |  | Amount of water |
| `Discharged Into Water` | Decimal |  | Amount discharged into water |
| `Waste Intensity` | Decimal |  | Amount of waste |
| `Water/Waste Intensity Type` | Enum |  | Water/waste type (0 blank, 1 Withdrawn, 2 Discharged, 3 Consumed, 4 Recycled, 5 Generated, 6 Disposed, 7 Recovered) |
| `Water Type` | Enum |  | Water type (0 blank, 1 Surface water, 2 Sea water, 3 Ground water, 4 Third party water, 5 Produced water) |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `CO2e Emission` | Decimal |  | CO2 equivalent emission |
| `Energy Source Code` | Code | 20 | Energy source code |
| `Energy Consumption` | Decimal |  | Energy consumption |
| `Collected from G/L Entries` | Boolean |  | Amount collected from G/L entries |
| `Collect From Date` | Date |  | First date of the entries to collect |
| `Collect To Date` | Date |  | Last date of the entries to collect |
| `Renewable Energy` | Boolean |  | Renewable energy |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Sustainability Jnl. Template`](#sustainability-jnl-template) | Matches Name |
| `Journal Batch Name` | [`Sustainability Jnl. Batch`](#sustainability-jnl-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Account No.` | [`Sustainability Account`](#sustainability-account) | Matches No. |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Matches Code |
| `Account Subcategory` | [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Matches Code; Category Code = Account Category |
| `Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Energy Source Code` | [`Sustainability Energy Source`](#sustainability-energy-source) | Matches No. |

## Sustainability Jnl. Template

Sustainability journal templates

> Table number 6215. SQL name: `[COMPANY NAME$Sustainability Jnl_ Template$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Recurring` | Boolean |  | Recurring or duplicate |

## Sust. G/L - Sust. Ledger Rel.

Link between a G/L entry and a sustainability entry

> Table number 6261. SQL name: `[COMPANY NAME$Sust_ G_L - Sust_ Ledger Rel_$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `G/L Entry No., Sust. Ledger Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `G/L Entry No.` | Integer |  | Entry in the general ledger |
| `Sust. Ledger Entry No.` | Integer |  | Sustainability ledger entry number |
| `Account Category` | Code | 20 | Category of the account in reports |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Collected Amount` | Decimal |  | Amount collected |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No. |
| `Sust. Ledger Entry No.` | [`Sustainability Ledger Entry`](#sustainability-ledger-entry) | Matches Entry No. |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Matches Code |

## Sustainability Ledger Entry

Sustainability ledger entries (emissions, water, waste)

> Table number 6216. SQL name: `[COMPANY NAME$Sustainability Ledger Entry$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Invoice, 2 Credit Memo, 3 GHG Credit) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Account Name` | Text | 100 | Name of the account |
| `Account Category` | Code | 20 | Category of the account in reports |
| `Account Subcategory` | Code | 20 | Sustainability account subcategory |
| `Description` | Text | 100 | Text that describes the record |
| `Manual Input` | Boolean |  | Manual input |
| `Unit of Measure` | Code | 10 | Unit the quantity is in |
| `Fuel/Electricity` | Decimal |  | Amount of fuel/electricity |
| `Distance` | Decimal |  | Distance |
| `Custom Amount` | Decimal |  | Custom amount |
| `Installation Multiplier` | Decimal |  | Installation multiplier |
| `Time Factor` | Decimal |  | Time factor |
| `Emission CO2` | Decimal |  | CO2 emission |
| `Emission CH4` | Decimal |  | CH4 emission |
| `Emission N2O` | Decimal |  | N2O emission |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Recurring Method` | Enum |  | Recurring method (0 blank, 1 Fixed, 2 Variable) |
| `Recurring Frequency` | DateFormula |  | How often it is repeated, as a date formula |
| `Expiration Date` | Date |  | End date or expiration date |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `CO2e Emission` | Decimal |  | CO2 equivalent emission |
| `Carbon Fee` | Decimal |  | Carbon fee |
| `Water Intensity` | Decimal |  | Amount of water |
| `Discharged Into Water` | Decimal |  | Amount discharged into water |
| `Waste Intensity` | Decimal |  | Amount of waste |
| `Water/Waste Intensity Type` | Enum |  | Water/waste type (0 blank, 1 Withdrawn, 2 Discharged, 3 Consumed, 4 Recycled, 5 Generated, 6 Disposed, 7 Recovered) |
| `Water Type` | Enum |  | Water type (0 blank, 1 Surface water, 2 Sea water, 3 Ground water, 4 Third party water, 5 Produced water) |
| `Energy Source Code` | Code | 20 | Energy source code |
| `Energy Consumption` | Decimal |  | Energy consumption |
| `Collected from G/L Entries` | Boolean |  | Amount collected from G/L entries |
| `Collect From Date` | Date |  | First date of the entries to collect |
| `Collect To Date` | Date |  | Last date of the entries to collect |
| `Emission Scope` | Enum |  | Emission scope (0 blank, 1 Scope 1, 2 Scope 2, 3 Scope 3, 4 Water/Waste, 5 Out of Scope) |
| `CO2` | Boolean |  | Carbon dioxide (CO2) is tracked |
| `CH4` | Boolean |  | Methane (CH4) is tracked |
| `N2O` | Boolean |  | Nitrous oxide (N2O) is tracked |
| `Calculation Foundation` | Enum |  | Basis for the calculation (0 blank, 1 Fuel/Electricity, 2 Distance, 3 Installations, 4 Custom) |
| `Emission Factor CO2` | Decimal |  | CO2 emission factor |
| `Emission Factor CH4` | Decimal |  | CH4 emission factor |
| `Emission Factor N2O` | Decimal |  | N2O emission factor |
| `Renewable Energy` | Boolean |  | Renewable energy |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8; FlowField, not in SQL, calculated from Dimension Set Entry |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Reversed` | Boolean |  | The entry has been reversed |
| `Reversed by Entry No.` | Integer |  | Number of the entry that reverses this one |
| `Reversed Entry No.` | Integer |  | Number of the entry that was reversed |
| `G/L Entry No.` | Integer |  | Entry in the general ledger |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Sustainability Jnl. Template`](#sustainability-jnl-template) | Matches Name |
| `Journal Batch Name` | [`Sustainability Jnl. Batch`](#sustainability-jnl-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Account No.` | [`Sustainability Account`](#sustainability-account) | Matches No. |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Matches Code |
| `Account Subcategory` | [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Matches Code; Category Code = Account Category |
| `Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Energy Source Code` | [`Sustainability Energy Source`](#sustainability-energy-source) | Matches No. |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Reversed by Entry No.` | [`Sustainability Ledger Entry`](#sustainability-ledger-entry) | Matches Entry No. |
| `Reversed Entry No.` | [`Sustainability Ledger Entry`](#sustainability-ledger-entry) | Matches Entry No. |

## Sustainability Value Entry

CO2 equivalent values of inventory and production entries

> Table number 6227. SQL name: `[COMPANY NAME$Sustainability Value Entry$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Item No.` | Code | 20 | Number of the item card |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Item Ledger Entry Type` | Enum |  | Item ledger entry type (0 Purchase, 1 Sale, 2 Positive Adjmt., 3 Negative Adjmt., 4 Transfer, 5 Consumption, 6 Output, 7 blank, 8 Assembly Consumption, 9 Assembly Output) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Item Ledger Entry No.` | Integer |  | Item ledger entry it belongs to |
| `Valued Quantity` | Decimal |  | Valued quantity |
| `Item Ledger Entry Quantity` | Decimal |  | Quantity of the item ledger entry |
| `Invoiced Quantity` | Decimal |  | Quantity that has been invoiced |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Applies-to Entry` | Integer |  | Number of the inbound entry it is applied to |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Expected Emission` | Boolean |  | Expected emission (not final) |
| `CO2e Amount (Actual)` | Decimal |  | CO2 equivalent amount (actual) |
| `CO2e Amount (Expected)` | Decimal |  | CO2 equivalent amount (expected) |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Document Type` | Enum |  | Type of document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Account Name` | Text | 100 | Name of the account |
| `Account Category` | Code | 20 | Category of the account in reports |
| `Account Subcategory` | Code | 20 | Sustainability account subcategory |
| `Entry Type` | Enum |  | Entry type (0 Direct Cost, 1 Revaluation, 2 Rounding, 3 Indirect Cost, 4 Variance, 5 Total, 10 Direct Cost - Non Inventory) |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Capacity Ledger Entry No.` | Integer |  | Capacity ledger entry number |
| `Type` | Enum |  | Kind of record (0 blank, 1 Work Center, 2 Machine Center, 3 Resource, 4 Item, 5 G/L Account, 6 Charge (Item), 7 Fixed Asset) |
| `No.` | Code | 20 | Number that identifies the record |
| `Adjustment` | Boolean |  | Adjustment entry for costs |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8; FlowField, not in SQL, calculated from Dimension Set Entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Matches Entry No. |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Account No.` | [`Sustainability Account`](#sustainability-account) | Matches No. |
| `Account Category` | [`Sustain. Account Category`](#sustain-account-category) | Matches Code |
| `Account Subcategory` | [`Sustain. Account Subcategory`](#sustain-account-subcategory) | Matches Code; Category Code = Account Category |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Capacity Ledger Entry No.` | [`Capacity Ledger Entry`](10-uretim.md#capacity-ledger-entry) | Matches Entry No. |
| `No.` | [`Machine Center`](10-uretim.md#machine-center) | Matches No.; when Type = Machine Center |
| `No.` | [`Work Center`](10-uretim.md#work-center) | Matches No.; when Type = Work Center |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Type = Charge (Item) |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Type = Fixed Asset |

## Sustainability Goal

Sustainability goals

> Table number 6219. SQL name: `[COMPANY NAME$Sustainability Goal$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Scorecard No., No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Scorecard No.` | Code | 20 | Scorecard number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Name` | Text | 100 | Name shown for the record |
| `Owner` | Code | 50 | User responsible |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Start Date` | Date |  | First day it is valid or takes place |
| `End Date` | Date |  | Last day it is valid or takes place |
| `Baseline Period` | Date |  | Comparison period; FlowFilter, not in SQL |
| `Current Period Filter` | Date |  | Filter on the current period; FlowFilter, not in SQL |
| `Baseline for CO2` | Decimal |  | CO2 baseline value; FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Baseline for CH4` | Decimal |  | CH4 baseline value; FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Baseline for N2O` | Decimal |  | N2O baseline value; FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Current Value for CO2` | Decimal |  | Current CO2 value; FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Current Value for CH4` | Decimal |  | Current CH4 value; FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Current Value for N2O` | Decimal |  | Current N2O value; FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Unit of Measure` | Code | 10 | Unit the quantity is in |
| `Target Value for CO2` | Decimal |  | CO2 target |
| `Target Value for CH4` | Decimal |  | CH4 target |
| `Target Value for N2O` | Decimal |  | N2O target |
| `Main Goal` | Boolean |  | Main goal |
| `Baseline Start Date` | Date |  | Start of the comparison period |
| `Baseline End Date` | Date |  | End of the comparison period |
| `Country/Region Code Filter` | Code | 10 | Filter on country/region code; FlowFilter, not in SQL |
| `Responsibility Center Filter` | Code | 10 | Filter on responsibility centers; FlowFilter, not in SQL |
| `Baseline for Water Intensity` | Decimal |  | Baseline value for water; FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Baseline for Waste Intensity` | Decimal |  | Baseline value for waste; FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Current Value for Water Int.` | Decimal |  | Current water value; FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Current Value for Waste Int.` | Decimal |  | Current waste value; FlowField, not in SQL, calculated from Sustainability Ledger Entry |
| `Target Value for Water Int.` | Decimal |  | Water target |
| `Target Value for Waste Int.` | Decimal |  | Waste target |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Scorecard No.` | [`Sustainability Scorecard`](#sustainability-scorecard) | Matches No. |
| `Owner` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## Sustainability Scorecard

Sustainability scorecards

> Table number 6218. SQL name: `[COMPANY NAME$Sustainability Scorecard$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Owner` | Code | 50 | User responsible |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Owner` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |

## Sustainability Setup

Sustainability setup (single row)

> Table number 6217. SQL name: `[COMPANY NAME$Sustainability Setup$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af]` (Sustainability app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Emission Unit of Measure Code` | Code | 10 | Unit of measure for emissions |
| `Emission Reporting UOM Code` | Code | 10 | Emission reporting unit |
| `Reporting UOM Factor` | Decimal |  | Factor of the reporting unit |
| `Emission Decimal Places` | Text | 5 | Decimal places for emissions |
| `Emission Rounding Precision` | Decimal |  | Rounding precision for emissions |
| `Emission Rounding Type` | Enum |  | Rounding type for emissions (0 Nearest, 1 Up, 2 Down) |
| `Fuel/El. Decimal Places` | Text | 5 | Decimal places for fuel/electricity |
| `Distance Decimal Places` | Text | 5 | Decimal places for distance |
| `Custom Amt. Decimal Places` | Text | 5 | Decimal places for custom amounts |
| `CSRD Reporting Link` | Text | 250 | Link to CSRD reporting |
| `Country/Region Mandatory` | Boolean |  | Country/region is mandatory |
| `Resp. Center Mandatory` | Boolean |  | Responsibility center is mandatory |
| `Block Change If Entry Exists` | Boolean |  | Block changes to accounts that have entries |
| `Enable Background Error Check` | Boolean |  | Check for errors in the background |
| `Use Emissions In Purch. Doc.` | Boolean |  | Use emissions on purchase documents |
| `Waste Unit of Measure Code` | Code | 10 | Unit of measure for waste |
| `Water Unit of Measure Code` | Code | 10 | Unit of measure for water |
| `Disch. Into Water Unit of Meas` | Code | 10 | Unit of measure for discharge into water |
| `G/L Account Emissions` | Boolean |  | Use emissions on G/L accounts |
| `Item Emissions` | Boolean |  | Use emissions on items |
| `Item Charge Emissions` | Boolean |  | Use emissions on item charges |
| `Resource Emissions` | Boolean |  | Use emissions on resources |
| `Work/Machine Center Emissions` | Boolean |  | Use emissions on work and machine centers |
| `Enable Value Chain Tracking` | Boolean |  | Value chain tracking is on |
| `Energy Unit of Measure Code` | Code | 10 | Unit of measure for energy |
| `Energy Reporting UOM Code` | Code | 10 | Energy reporting unit |
| `Energy Reporting UOM Factor` | Decimal |  | Factor of the energy reporting unit |
| `Use All Gases As CO2e` | Boolean |  | Count all gases as CO2 equivalent |
| `Posted ESG Reporting Nos.` | Code | 20 | Number series for posted ESG reports |
| `Item Material Composition Nos.` | Code | 20 | Number series for material compositions |
| `ESG Standard Reporting Nos.` | Code | 20 | Number series for standard ESG reports |
| `Is Dataverse Int. Enabled` | Boolean |  | Dataverse integration is on |
| `Use Formulas In Purch. Docs` | Boolean |  | Use the formula on purchase documents |
| `Fixed Asset Emissions` | Boolean |  | Use emissions on fixed assets |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Emission Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Emission Reporting UOM Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Waste Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Water Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Disch. Into Water Unit of Meas` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Energy Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Energy Reporting UOM Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Posted ESG Reporting Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Item Material Composition Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `ESG Standard Reporting Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
