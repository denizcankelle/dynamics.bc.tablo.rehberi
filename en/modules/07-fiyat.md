# Pricing and Discounts

[← Home](../README.md) · [Türkçe](../../moduller/07-fiyat.md) · 13 tables

| Table | Description |
|---|---|
| [`Price List Header`](#price-list-header) | Price list headers |
| [`Price List Line`](#price-list-line) | Price list lines: sales and purchase prices, discounts |
| [`Price Worksheet Line`](#price-worksheet-line) | Lines of the worksheet for changing prices in bulk |
| [`Price Calculation Setup`](#price-calculation-setup) | Settings of the price calculation methods |
| [`Dtld. Price Calculation Setup`](#dtld-price-calculation-setup) | Details of a price calculation method by customer or product |
| [`Sales Price`](#sales-price) | Sales prices in the old pricing structure |
| [`Sales Line Discount`](#sales-line-discount) | Sales line discounts in the old pricing structure |
| [`Purchase Price`](#purchase-price) | Purchase prices in the old pricing structure |
| [`Purchase Line Discount`](#purchase-line-discount) | Purchase line discounts in the old pricing structure |
| [`Customer Price Group`](#customer-price-group) | Customer price groups |
| [`Customer Discount Group`](#customer-discount-group) | Customer discount groups |
| [`Item Discount Group`](#item-discount-group) | Item discount groups |
| [`Sales Price Worksheet`](#sales-price-worksheet) | Worksheet for bulk sales price changes in the old pricing structure |

## Price List Header

Price list headers

> Table number 7000. SQL name: `[COMPANY NAME$Price List Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Price List Header]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 250 | Text that describes the record |
| `Source Group` | Enum |  | Source group (0 (All), 11 Customer, 21 Vendor, 31 Project) |
| `Source Type` | Enum |  | Type of record it comes from (0 (All), 10 All Customers, 11 Customer, 12 Customer Price Group, 13 Customer Disc. Group, 20 All Vendors, 21 Vendor, 30 All Projects, 31 Project, 32 Project Task, 50 Campaign, 51 Contact) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Parent Source No.` | Code | 20 | Number of the parent source |
| `Source ID` | Guid |  | SystemId of the source record |
| `Price Type` | Enum |  | Price type (0 Any, 1 Sale, 2 Purchase) |
| `Amount Type` | Enum |  | Amount type (0 Price & Discount, 17 Price, 20 Discount) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Price Includes VAT` | Boolean |  | The price already contains VAT |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | VAT business posting group used for the price |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Status` | Enum |  | Stage the record is in (0 Draft, 1 Active, 2 Inactive) |
| `Filter Source No.` | Code | 20 | Source number of the filter |
| `Allow Updating Defaults` | Boolean |  | Allow the defaults to be changed on lines |
| `Assign-to No.` | Code | 20 | Number of the assigned party |
| `Assign-to Parent No.` | Code | 20 | Number of the assigned party's parent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Assign-to No.` | [`Campaign`](16-crm.md#campaign) | Matches No.; when Source Type = Campaign |
| `Assign-to No.` | [`Contact`](16-crm.md#contact) | Matches No.; when Source Type = Contact |
| `Assign-to No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Assign-to No.` | [`Customer Discount Group`](#customer-discount-group) | Matches Code; when Source Type = Customer Disc. Group |
| `Assign-to No.` | [`Customer Price Group`](#customer-price-group) | Matches Code; when Source Type = Customer Price Group |
| `Assign-to No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; when Source Type = Job |
| `Assign-to No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Parent Source No.; when Source Type = Job Task |
| `Assign-to No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Assign-to Parent No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; when Source Type = Job Task |

## Price List Line

Price list lines: sales and purchase prices, discounts

> Table number 7001. SQL name: `[COMPANY NAME$Price List Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Price List Line]` in NAV (if that version has it).

> This is the new pricing structure. It replaces the old `Sales Price`, `Sales Line Discount`, `Purchase Price` and `Purchase Line Discount` tables.

**Primary key:** `Price List Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Price List Code` | Code | 20 | Price list code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Source Type` | Enum |  | Type of record it comes from (0 (All), 10 All Customers, 11 Customer, 12 Customer Price Group, 13 Customer Disc. Group, 20 All Vendors, 21 Vendor, 30 All Projects, 31 Project, 32 Project Task, 50 Campaign, 51 Contact) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Parent Source No.` | Code | 20 | Number of the parent source |
| `Source ID` | Guid |  | SystemId of the source record |
| `Asset Type` | Enum |  | Product type (0 (All), 10 Item, 20 Item Discount Group, 30 Resource, 40 Resource Group, 50 Service Cost, 60 G/L Account) |
| `Asset No.` | Code | 20 | Product number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Minimum Quantity` | Decimal |  | Smallest quantity it applies to |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Amount Type` | Enum |  | Amount type (0 Price & Discount, 17 Price, 20 Discount) |
| `Unit Price` | Decimal |  | Unit sales price |
| `Cost Factor` | Decimal |  | Factor the cost is multiplied by |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Price Includes VAT` | Boolean |  | The price already contains VAT |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | VAT business posting group used for the price |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Asset ID` | Guid |  | SystemId of the product |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `Price Type` | Enum |  | Price type (0 Any, 1 Sale, 2 Purchase) |
| `Description` | Text | 100 | Text that describes the record |
| `Status` | Enum |  | Stage the record is in (0 Draft, 1 Active, 2 Inactive) |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Source Group` | Enum |  | Source group (0 (All), 11 Customer, 21 Vendor, 31 Project) |
| `Product No.` | Code | 20 | Product number (selection field) |
| `Assign-to No.` | Code | 20 | Number of the assigned party |
| `Assign-to Parent No.` | Code | 20 | Number of the assigned party's parent |
| `Variant Code Lookup` | Code | 10 | Variant code (selection field) |
| `Unit of Measure Code Lookup` | Code | 10 | Unit of measure code (selection field) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Price List Code` | [`Price List Header`](#price-list-header) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Product No.` | [`Item`](08-stok.md#item) | Matches No.; No. = Product No.; when Asset Type = Item |
| `Product No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Asset Type = G/L Account |
| `Product No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Asset Type = Resource |
| `Product No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | Matches No.; when Asset Type = Resource Group |
| `Product No.` | [`Item Discount Group`](#item-discount-group) | Matches Code; when Asset Type = Item Discount Group |
| `Product No.` | [`Service Cost`](15-servis.md#service-cost) | Matches Code; when Asset Type = Service Cost |
| `Assign-to No.` | [`Campaign`](16-crm.md#campaign) | Matches No.; when Source Type = Campaign |
| `Assign-to No.` | [`Contact`](16-crm.md#contact) | Matches No.; when Source Type = Contact |
| `Assign-to No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Assign-to No.` | [`Customer Discount Group`](#customer-discount-group) | Matches Code; when Source Type = Customer Disc. Group |
| `Assign-to No.` | [`Customer Price Group`](#customer-price-group) | Matches Code; when Source Type = Customer Price Group |
| `Assign-to No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; when Source Type = Job |
| `Assign-to No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Parent Source No.; when Source Type = Job Task |
| `Assign-to No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Assign-to Parent No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; when Source Type = Job Task |
| `Variant Code Lookup` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Asset No.; when Asset Type = Item |
| `Unit of Measure Code Lookup` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Asset No.; when Asset Type = Item |
| `Unit of Measure Code Lookup` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Matches Code; Resource No. = Asset No.; when Asset Type = Resource |
| `Unit of Measure Code Lookup` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code; when Asset Type = Resource Group |

## Price Worksheet Line

Lines of the worksheet for changing prices in bulk

> Table number 7022. SQL name: `[COMPANY NAME$Price Worksheet Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Price Worksheet Line]` in NAV (if that version has it).

**Primary key:** `Price List Code, Existing Line, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Price List Code` | Code | 20 | Price list code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Source Type` | Enum |  | Type of record it comes from (0 (All), 10 All Customers, 11 Customer, 12 Customer Price Group, 13 Customer Disc. Group, 20 All Vendors, 21 Vendor, 30 All Projects, 31 Project, 32 Project Task, 50 Campaign, 51 Contact) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Parent Source No.` | Code | 20 | Number of the parent source |
| `Source ID` | Guid |  | SystemId of the source record |
| `Asset Type` | Enum |  | Product type (0 (All), 10 Item, 20 Item Discount Group, 30 Resource, 40 Resource Group, 50 Service Cost, 60 G/L Account) |
| `Asset No.` | Code | 20 | Product number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Minimum Quantity` | Decimal |  | Smallest quantity it applies to |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Amount Type` | Enum |  | Amount type (0 Price & Discount, 17 Price, 20 Discount) |
| `Unit Price` | Decimal |  | Unit sales price |
| `Cost Factor` | Decimal |  | Factor the cost is multiplied by |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Price Includes VAT` | Boolean |  | The price already contains VAT |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | VAT business posting group used for the price |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Asset ID` | Guid |  | SystemId of the product |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `Price Type` | Enum |  | Price type (0 Any, 1 Sale, 2 Purchase) |
| `Description` | Text | 100 | Text that describes the record |
| `Status` | Enum |  | Stage the record is in (0 Draft, 1 Active, 2 Inactive) |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Source Group` | Enum |  | Source group (0 (All), 11 Customer, 21 Vendor, 31 Project) |
| `Product No.` | Code | 20 | Product number (selection field) |
| `Assign-to No.` | Code | 20 | Number of the assigned party |
| `Assign-to Parent No.` | Code | 20 | Number of the assigned party's parent |
| `Variant Code Lookup` | Code | 10 | Variant code (selection field) |
| `Unit of Measure Code Lookup` | Code | 10 | Unit of measure code (selection field) |
| `Existing Line` | Boolean |  | Existing line |
| `Existing Unit Price` | Decimal |  | Existing unit price |
| `Existing Direct Unit Cost` | Decimal |  | Existing direct unit cost |
| `Existing Unit Cost` | Decimal |  | Existing unit cost |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Price List Code` | [`Price List Header`](#price-list-header) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Product No.` | [`Item`](08-stok.md#item) | Matches No.; No. = Product No.; when Asset Type = Item |
| `Product No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Asset Type = G/L Account |
| `Product No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Asset Type = Resource |
| `Product No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | Matches No.; when Asset Type = Resource Group |
| `Product No.` | [`Item Discount Group`](#item-discount-group) | Matches Code; when Asset Type = Item Discount Group |
| `Product No.` | [`Service Cost`](15-servis.md#service-cost) | Matches Code; when Asset Type = Service Cost |
| `Assign-to No.` | [`Campaign`](16-crm.md#campaign) | Matches No.; when Source Type = Campaign |
| `Assign-to No.` | [`Contact`](16-crm.md#contact) | Matches No.; when Source Type = Contact |
| `Assign-to No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Assign-to No.` | [`Customer Discount Group`](#customer-discount-group) | Matches Code; when Source Type = Customer Disc. Group |
| `Assign-to No.` | [`Customer Price Group`](#customer-price-group) | Matches Code; when Source Type = Customer Price Group |
| `Assign-to No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; when Source Type = Job |
| `Assign-to No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Parent Source No.; when Source Type = Job Task |
| `Assign-to No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Assign-to Parent No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; when Source Type = Job Task |
| `Variant Code Lookup` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Asset No.; when Asset Type = Item |
| `Unit of Measure Code Lookup` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Asset No.; when Asset Type = Item |
| `Unit of Measure Code Lookup` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Matches Code; Resource No. = Asset No.; when Asset Type = Resource |
| `Unit of Measure Code Lookup` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code; when Asset Type = Resource Group |

## Price Calculation Setup

Settings of the price calculation methods

> Table number 7006. SQL name: `[COMPANY NAME$Price Calculation Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Price Calculation Setup]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 100 | Short code that identifies the record |
| `Method` | Enum |  | Method (0 blank, 1 Lowest Price) |
| `Type` | Enum |  | Kind of record (0 Any, 1 Sale, 2 Purchase) |
| `Asset Type` | Enum |  | Product type (0 (All), 10 Item, 20 Item Discount Group, 30 Resource, 40 Resource Group, 50 Service Cost, 60 G/L Account) |
| `Details` | Integer |  | Number of detail lines; FlowField, not in SQL, calculated from Dtld. Price Calculation Setup |
| `Group Id` | Code | 100 | Group identifier |
| `Implementation` | Enum |  | Implementation used (0 Not Defined, 7002 Business Central (Version 16.0), 7003 Business Central (Version 15.0)) |
| `Enabled` | Boolean |  | In use at the moment |
| `Default` | Boolean |  | Used when nothing else is chosen |

## Dtld. Price Calculation Setup

Details of a price calculation method by customer or product

> Table number 7008. SQL name: `[COMPANY NAME$Dtld_ Price Calculation Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dtld_ Price Calculation Setup]` in NAV (if that version has it).

**Primary key:** `Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Setup Code` | Code | 100 | Setup code |
| `Method` | Enum |  | Method (0 blank, 1 Lowest Price) |
| `Type` | Enum |  | Kind of record (0 Any, 1 Sale, 2 Purchase) |
| `Asset Type` | Enum |  | Product type (0 (All), 10 Item, 20 Item Discount Group, 30 Resource, 40 Resource Group, 50 Service Cost, 60 G/L Account) |
| `Asset No.` | Code | 20 | Product number |
| `Source Group` | Enum |  | Source group (0 (All), 11 Customer, 21 Vendor, 31 Project) |
| `Source Type` | Enum |  | Type of record it comes from (0 (All), 10 All Customers, 11 Customer, 12 Customer Price Group, 13 Customer Disc. Group, 20 All Vendors, 21 Vendor, 30 All Projects, 31 Project, 32 Project Task, 50 Campaign, 51 Contact) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Implementation` | Enum |  | Implementation used (0 Not Defined, 7002 Business Central (Version 16.0), 7003 Business Central (Version 15.0)) |
| `Group Id` | Code | 100 | Group identifier |
| `Enabled` | Boolean |  | In use at the moment |
| `Product No.` | Code | 20 | Product number (selection field) |
| `Assign-to No.` | Code | 20 | Number of the assigned party |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Setup Code` | [`Price Calculation Setup`](#price-calculation-setup) | Matches Code |
| `Product No.` | [`Item`](08-stok.md#item) | Matches No.; No. = Product No.; when Asset Type = Item |
| `Product No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Asset Type = G/L Account |
| `Product No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Asset Type = Resource |
| `Product No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | Matches No.; when Asset Type = Resource Group |
| `Product No.` | [`Item Discount Group`](#item-discount-group) | Matches Code; when Asset Type = Item Discount Group |
| `Product No.` | [`Service Cost`](15-servis.md#service-cost) | Matches Code; when Asset Type = Service Cost |
| `Assign-to No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Assign-to No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; when Source Type = Job |
| `Assign-to No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |

## Sales Price

Sales prices in the old pricing structure

> Table number 7002. SQL name: `[COMPANY NAME$Sales Price$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Price]` in NAV (if that version has it).

> Not used once the new pricing structure is turned on; prices are then in `Price List Line`.

**Primary key:** `Item No., Sales Type, Sales Code, Starting Date, Currency Code, Variant Code, Unit of Measure Code, Minimum Quantity`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Sales Code` | Code | 20 | Sales code |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Unit Price` | Decimal |  | Unit sales price |
| `Price Includes VAT` | Boolean |  | The price already contains VAT |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | VAT business posting group used for the price |
| `Sales Type` | Enum |  | Sales type (0 Customer, 1 Customer Price Group, 2 All Customers, 3 Campaign) |
| `Minimum Quantity` | Decimal |  | Smallest quantity it applies to |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Sales Code` | [`Customer Price Group`](#customer-price-group) | Matches Code; when Sales Type = Customer Price Group |
| `Sales Code` | [`Customer`](02-musteri.md#customer) | Matches No.; when Sales Type = Customer |
| `Sales Code` | [`Campaign`](16-crm.md#campaign) | Matches No.; when Sales Type = Campaign |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |

## Sales Line Discount

Sales line discounts in the old pricing structure

> Table number 7004. SQL name: `[COMPANY NAME$Sales Line Discount$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Line Discount]` in NAV (if that version has it).

> Not used once the new pricing structure is turned on; discounts are then in `Price List Line`.

**Primary key:** `Type, Code, Sales Type, Sales Code, Starting Date, Currency Code, Variant Code, Unit of Measure Code, Minimum Quantity`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Sales Code` | Code | 20 | Sales code |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Sales Type` | Option |  | Sales type (0 Customer, 1 Customer Disc. Group, 2 All Customers, 3 Campaign) |
| `Minimum Quantity` | Decimal |  | Smallest quantity it applies to |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Type` | Enum |  | Kind of record (0 Item, 1 Item Discount Group) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `Code` | [`Item Discount Group`](#item-discount-group) | Matches Code; when Type = Item Disc. Group |
| `Sales Code` | [`Customer Discount Group`](#customer-discount-group) | Matches Code; when Sales Type = Customer Disc. Group |
| `Sales Code` | [`Customer`](02-musteri.md#customer) | Matches No.; when Sales Type = Customer |
| `Sales Code` | [`Campaign`](16-crm.md#campaign) | Matches No.; when Sales Type = Campaign |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Code; when Type = Item |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Code; when Type = Item |

## Purchase Price

Purchase prices in the old pricing structure

> Table number 7012. SQL name: `[COMPANY NAME$Purchase Price$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purchase Price]` in NAV (if that version has it).

> Not used once the new pricing structure is turned on; prices are then in `Price List Line`.

**Primary key:** `Item No., Vendor No., Starting Date, Currency Code, Variant Code, Unit of Measure Code, Minimum Quantity`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Minimum Quantity` | Decimal |  | Smallest quantity it applies to |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |

## Purchase Line Discount

Purchase line discounts in the old pricing structure

> Table number 7014. SQL name: `[COMPANY NAME$Purchase Line Discount$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purchase Line Discount]` in NAV (if that version has it).

> Not used once the new pricing structure is turned on; discounts are then in `Price List Line`.

**Primary key:** `Item No., Vendor No., Starting Date, Currency Code, Variant Code, Unit of Measure Code, Minimum Quantity`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Minimum Quantity` | Decimal |  | Smallest quantity it applies to |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |

## Customer Price Group

Customer price groups

> Table number 6. SQL name: `[COMPANY NAME$Customer Price Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Customer Price Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Price Includes VAT` | Boolean |  | The price already contains VAT |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | VAT business posting group used for the price |
| `Description` | Text | 100 | Text that describes the record |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |

## Customer Discount Group

Customer discount groups

> Table number 340. SQL name: `[COMPANY NAME$Customer Discount Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Customer Discount Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Item Discount Group

Item discount groups

> Table number 341. SQL name: `[COMPANY NAME$Item Discount Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Discount Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Sales Price Worksheet

Worksheet for bulk sales price changes in the old pricing structure

> Table number 7023. SQL name: `[COMPANY NAME$Sales Price Worksheet$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Price Worksheet]` in NAV (if that version has it).

**Primary key:** `Starting Date, Ending Date, Sales Type, Sales Code, Currency Code, Item No., Variant Code, Unit of Measure Code, Minimum Quantity`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Sales Code` | Code | 20 | Sales code |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Current Unit Price` | Decimal |  | Current unit price |
| `New Unit Price` | Decimal |  | New unit price |
| `Price Includes VAT` | Boolean |  | The price already contains VAT |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | VAT business posting group used for the price |
| `Sales Type` | Enum |  | Sales type (0 Customer, 1 Customer Price Group, 2 All Customers, 3 Campaign) |
| `Minimum Quantity` | Decimal |  | Smallest quantity it applies to |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Item Description` | Text | 100 | Item description; FlowField, not in SQL, calculated from Item |
| `Sales Description` | Text | 100 | Description of the sales code |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Sales Code` | [`Customer Price Group`](#customer-price-group) | Matches Code; when Sales Type = Customer Price Group |
| `Sales Code` | [`Customer`](02-musteri.md#customer) | Matches No.; when Sales Type = Customer |
| `Sales Code` | [`Campaign`](16-crm.md#campaign) | Matches No.; when Sales Type = Campaign |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
