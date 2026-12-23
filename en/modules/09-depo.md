# Warehouse Management

[← Home](../README.md) · [Türkçe](../../moduller/09-depo.md) · 62 tables

| Table | Description |
|---|---|
| [`Warehouse Entry`](#warehouse-entry) | Warehouse entries (quantity by bin) |
| [`Bin`](#bin) | Bins (storage places in the warehouse) |
| [`Bin Content`](#bin-content) | Bin contents: how an item relates to a bin, with minimum and maximum quantity |
| [`Bin Type`](#bin-type) | Bin types |
| [`Bin Template`](#bin-template) | Bin creation templates |
| [`Zone`](#zone) | Warehouse zones |
| [`Warehouse Class`](#warehouse-class) | Warehouse classes (cold, hazardous and so on) |
| [`Special Equipment`](#special-equipment) | Special equipment (forklifts and so on) |
| [`Warehouse Employee`](#warehouse-employee) | Locations users are authorized for |
| [`Warehouse Setup`](#warehouse-setup) | Warehouse setup (single row) |
| [`Warehouse Receipt Header`](#warehouse-receipt-header) | Open warehouse receipt headers |
| [`Warehouse Receipt Line`](#warehouse-receipt-line) | Open warehouse receipt lines |
| [`Posted Whse. Receipt Header`](#posted-whse-receipt-header) | Posted warehouse receipt headers |
| [`Posted Whse. Receipt Line`](#posted-whse-receipt-line) | Posted warehouse receipt lines |
| [`Warehouse Shipment Header`](#warehouse-shipment-header) | Open warehouse shipment headers |
| [`Warehouse Shipment Line`](#warehouse-shipment-line) | Open warehouse shipment lines |
| [`Posted Whse. Shipment Header`](#posted-whse-shipment-header) | Posted warehouse shipment headers |
| [`Posted Whse. Shipment Line`](#posted-whse-shipment-line) | Posted warehouse shipment lines |
| [`Warehouse Activity Header`](#warehouse-activity-header) | Headers of open put-aways, picks and movements |
| [`Warehouse Activity Line`](#warehouse-activity-line) | Lines of open put-aways, picks and movements |
| [`Registered Whse. Activity Hdr.`](#registered-whse-activity-hdr) | Headers of registered put-aways, picks and movements |
| [`Registered Whse. Activity Line`](#registered-whse-activity-line) | Lines of registered put-aways, picks and movements |
| [`Warehouse Request`](#warehouse-request) | Warehouse requests of released documents |
| [`Whse. Pick Request`](#whse-pick-request) | Requests for picks |
| [`Whse. Put-away Request`](#whse-put-away-request) | Requests for put-aways |
| [`Warehouse Journal Template`](#warehouse-journal-template) | Warehouse journal templates |
| [`Warehouse Journal Batch`](#warehouse-journal-batch) | Warehouse journal batches |
| [`Warehouse Journal Line`](#warehouse-journal-line) | Unposted warehouse journal lines |
| [`Warehouse Register`](#warehouse-register) | Warehouse registers |
| [`Whse. Item Tracking Line`](#whse-item-tracking-line) | Serial, lot and package lines on warehouse documents |
| [`Whse. Item Entry Relation`](#whse-item-entry-relation) | Link between a warehouse document and an item ledger entry |
| [`Whse. Worksheet Template`](#whse-worksheet-template) | Warehouse worksheet templates |
| [`Whse. Worksheet Name`](#whse-worksheet-name) | Names of warehouse worksheets |
| [`Whse. Worksheet Line`](#whse-worksheet-line) | Warehouse worksheet lines |
| [`Whse. Internal Pick Header`](#whse-internal-pick-header) | Internal pick headers |
| [`Whse. Internal Pick Line`](#whse-internal-pick-line) | Internal pick lines |
| [`Whse. Internal Put-away Header`](#whse-internal-put-away-header) | Internal put-away headers |
| [`Whse. Internal Put-away Line`](#whse-internal-put-away-line) | Internal put-away lines |
| [`Internal Movement Header`](#internal-movement-header) | Headers of internal movements |
| [`Internal Movement Line`](#internal-movement-line) | Lines of internal movements |
| [`Posted Invt. Pick Header`](#posted-invt-pick-header) | Posted inventory pick headers |
| [`Posted Invt. Pick Line`](#posted-invt-pick-line) | Posted inventory pick lines |
| [`Posted Invt. Put-away Header`](#posted-invt-put-away-header) | Posted inventory put-away headers |
| [`Posted Invt. Put-away Line`](#posted-invt-put-away-line) | Posted inventory put-away lines |
| [`Registered Invt. Movement Hdr.`](#registered-invt-movement-hdr) | Registered inventory movement headers |
| [`Registered Invt. Movement Line`](#registered-invt-movement-line) | Registered inventory movement lines |
| [`Put-away Template Header`](#put-away-template-header) | Put-away templates |
| [`Put-away Template Line`](#put-away-template-line) | Bin search rules of a put-away template |
| [`Item Identifier`](#item-identifier) | Item identifiers scanned on handheld terminals |
| [`Whse. Cross-Dock Opportunity`](#whse-cross-dock-opportunity) | Cross-dock opportunities: documents inbound goods can be shipped to directly |
| [`Warehouse Comment Line`](#warehouse-comment-line) | Comments on warehouse documents |
| [`Warehouse Source Filter`](#warehouse-source-filter) | Saved filters that select sources for a warehouse document |
| [`Warehouse Reason Code`](#warehouse-reason-code) | Warehouse reason codes |
| [`Bin Creation Wksh. Template`](#bin-creation-wksh-template) | Templates of bin creation worksheets |
| [`Bin Creation Wksh. Name`](#bin-creation-wksh-name) | Names of bin creation worksheets |
| [`Bin Creation Worksheet Line`](#bin-creation-worksheet-line) | Lines for creating bins in bulk |
| [`ADCS User`](#adcs-user) | Handheld terminal users |
| [`Miniform Header`](#miniform-header) | Handheld terminal screens (miniforms) |
| [`Miniform Line`](#miniform-line) | Lines of a handheld terminal screen |
| [`Miniform Function`](#miniform-function) | Functions of a handheld terminal screen |
| [`Miniform Function Group`](#miniform-function-group) | Function keys on handheld terminals |
| [`Report Selection Warehouse`](#report-selection-warehouse) | Reports to use for warehouse documents |

## Warehouse Entry

Warehouse entries (quantity by bin)

> Table number 7312. SQL name: `[COMPANY NAME$Warehouse Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Entry]` in NAV (if that version has it).

> Stock per bin is the sum of `Qty. (Base)`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Registering Date` | Date |  | Date registered in the warehouse |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Description` | Text | 100 | Text that describes the record |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Warehouse Register No.` | Integer |  | Number of the warehouse register |
| `SIFT Bucket No.` | Integer |  | Number of the totals (SIFT) bucket |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Line No.` | Integer |  | Line number in the source |
| `Source Subline No.` | Integer |  | Subline number in the source |
| `Source Document` | Enum |  | Source document |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Bin Type Code` | Code | 10 | What the bin can be used for |
| `Cubage` | Decimal |  | Volume |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Whse. Document No.` | Code | 20 | Warehouse document number |
| `Whse. Document Type` | Enum |  | Warehouse document type (0 Whse. Journal, 1 Receipt, 2 Shipment, 3 Internal Put-away, 4 Internal Pick, 5 Production, 6 Whse. Phys. Inventory, 7 blank, 8 Assembly, 9 Project) |
| `Whse. Document Line No.` | Integer |  | Line number in the warehouse document |
| `Entry Type` | Option |  | Entry type (0 Negative Adjmt., 1 Positive Adjmt., 2 Movement) |
| `Reference Document` | Enum |  | Reference document |
| `Reference No.` | Code | 20 | Reference number (barcodes are stored here) |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Expiration Date` | Date |  | End date or expiration date |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Phys Invt Counting Period Code` | Code | 10 | Counting period code |
| `Phys Invt Counting Period Type` | Option |  | Type of the counting period (0 blank, 1 Item, 2 SKU) |
| `Dedicated` | Boolean |  | Dedicated to a specific use |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Warehouse Register No.` | [`Warehouse Register`](#warehouse-register) | Matches No. |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](08-stok.md#phys-invt-counting-period) | Matches Code |

## Bin

Bins (storage places in the warehouse)

> Table number 7354. SQL name: `[COMPANY NAME$Bin$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bin]` in NAV (if that version has it).

**Primary key:** `Location Code, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Adjustment Bin` | Boolean |  | Adjustment bin; FlowField, not in SQL, calculated from Location |
| `Bin Type Code` | Code | 10 | What the bin can be used for |
| `Warehouse Class Code` | Code | 10 | Storage class, such as cold or hazardous |
| `Block Movement` | Option |  | Blocks movement in or out (0 blank, 1 Inbound, 2 Outbound, 3 All) |
| `Special Equipment Code` | Code | 10 | Equipment needed for handling, such as a forklift |
| `Bin Ranking` | Integer |  | Higher-ranked bins are used first |
| `Maximum Cubage` | Decimal |  | Maximum volume |
| `Maximum Weight` | Decimal |  | Maximum weight |
| `Empty` | Boolean |  | Empty |
| `Item Filter` | Code | 20 | Filter on items; FlowFilter, not in SQL |
| `Variant Filter` | Code | 10 | Filter on variants; FlowFilter, not in SQL |
| `Default` | Boolean |  | Used when nothing else is chosen; FlowField, not in SQL, calculated from Bin Content |
| `Cross-Dock Bin` | Boolean |  | Cross-dock bin |
| `Dedicated` | Boolean |  | Dedicated to a specific use |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Matches Code |
| `Warehouse Class Code` | [`Warehouse Class`](#warehouse-class) | Matches Code |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Matches Code |

## Bin Content

Bin contents: how an item relates to a bin, with minimum and maximum quantity

> Table number 7302. SQL name: `[COMPANY NAME$Bin Content$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bin Content]` in NAV (if that version has it).

> The quantity in a bin is a FlowField calculated from `Warehouse Entry`.

**Primary key:** `Location Code, Bin Code, Item No., Variant Code, Unit of Measure Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Item No.` | Code | 20 | Number of the item card |
| `Bin Type Code` | Code | 10 | What the bin can be used for |
| `Warehouse Class Code` | Code | 10 | Storage class, such as cold or hazardous |
| `Block Movement` | Option |  | Blocks movement in or out (0 blank, 1 Inbound, 2 Outbound, 3 All) |
| `Min. Qty.` | Decimal |  | Smallest quantity it applies to |
| `Max. Qty.` | Decimal |  | Maximum quantity |
| `Bin Ranking` | Integer |  | Higher-ranked bins are used first |
| `Quantity` | Decimal |  | Number of units; FlowField, not in SQL, calculated from Warehouse Entry |
| `Pick Qty.` | Decimal |  | Pick quantity; FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Neg. Adjmt. Qty.` | Decimal |  | Quantity of negative adjustments; FlowField, not in SQL, calculated from Warehouse Journal Line |
| `Put-away Qty.` | Decimal |  | Put-away quantity; FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Pos. Adjmt. Qty.` | Decimal |  | Quantity of positive adjustments; FlowField, not in SQL, calculated from Warehouse Journal Line |
| `Fixed` | Boolean |  | Fixed bin |
| `Cross-Dock Bin` | Boolean |  | Cross-dock bin |
| `Default` | Boolean |  | Used when nothing else is chosen |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit); FlowField, not in SQL, calculated from Warehouse Entry |
| `Pick Quantity (Base)` | Decimal |  | Pick quantity (in base unit); FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Negative Adjmt. Qty. (Base)` | Decimal |  | Quantity of negative adjustments (in base unit); FlowField, not in SQL, calculated from Warehouse Journal Line |
| `Put-away Quantity (Base)` | Decimal |  | Put-away quantity (in base unit); FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Positive Adjmt. Qty. (Base)` | Decimal |  | Quantity of positive adjustments (in base unit); FlowField, not in SQL, calculated from Warehouse Journal Line |
| `ATO Components Pick Qty.` | Decimal |  | Pick quantity of assemble-to-order components; FlowField, not in SQL, calculated from Warehouse Activity Line |
| `ATO Components Pick Qty (Base)` | Decimal |  | Pick quantity of assemble-to-order components (in base unit); FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Lot No. Filter` | Code | 50 | Filter on lot numbers; FlowFilter, not in SQL |
| `Serial No. Filter` | Code | 50 | Filter on serial numbers; FlowFilter, not in SQL |
| `Package No. Filter` | Code | 50 | Filter on package numbers; FlowFilter, not in SQL |
| `Dedicated` | Boolean |  | Dedicated to a specific use |
| `Unit of Measure Filter` | Code | 10 | Filter on unit of measure; FlowFilter, not in SQL |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Zone Code = '' |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Matches Code |
| `Warehouse Class Code` | [`Warehouse Class`](#warehouse-class) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |

## Bin Type

Bin types

> Table number 7303. SQL name: `[COMPANY NAME$Bin Type$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bin Type]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Receive` | Boolean |  | For receiving |
| `Ship` | Boolean |  | For shipping |
| `Put Away` | Boolean |  | For put-away |
| `Pick` | Boolean |  | For picking |

## Bin Template

Bin creation templates

> Table number 7335. SQL name: `[COMPANY NAME$Bin Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bin Template]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Description` | Text | 50 | Bin description |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Bin Type Code` | Code | 10 | What the bin can be used for |
| `Warehouse Class Code` | Code | 10 | Storage class, such as cold or hazardous |
| `Block Movement` | Option |  | Blocks movement in or out (0 blank, 1 Inbound, 2 Outbound, 3 All) |
| `Special Equipment Code` | Code | 10 | Equipment needed for handling, such as a forklift |
| `Bin Ranking` | Integer |  | Higher-ranked bins are used first |
| `Maximum Cubage` | Decimal |  | Maximum volume |
| `Maximum Weight` | Decimal |  | Maximum weight |
| `Dedicated` | Boolean |  | Dedicated to a specific use |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Matches Code |
| `Warehouse Class Code` | [`Warehouse Class`](#warehouse-class) | Matches Code |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Matches Code |

## Zone

Warehouse zones

> Table number 7300. SQL name: `[COMPANY NAME$Zone$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Zone]` in NAV (if that version has it).

**Primary key:** `Location Code, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Bin Type Code` | Code | 10 | What the bin can be used for |
| `Warehouse Class Code` | Code | 10 | Storage class, such as cold or hazardous |
| `Special Equipment Code` | Code | 10 | Equipment needed for handling, such as a forklift |
| `Zone Ranking` | Integer |  | Zone ranking |
| `Cross-Dock Bin Zone` | Boolean |  | Cross-dock zone |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Matches Code |
| `Warehouse Class Code` | [`Warehouse Class`](#warehouse-class) | Matches Code |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Matches Code |

## Warehouse Class

Warehouse classes (cold, hazardous and so on)

> Table number 7304. SQL name: `[COMPANY NAME$Warehouse Class$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Class]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Special Equipment

Special equipment (forklifts and so on)

> Table number 7305. SQL name: `[COMPANY NAME$Special Equipment$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Special Equipment]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Warehouse Employee

Locations users are authorized for

> Table number 7301. SQL name: `[COMPANY NAME$Warehouse Employee$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Employee]` in NAV (if that version has it).

**Primary key:** `User ID, Location Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Default` | Boolean |  | Used when nothing else is chosen |
| `ADCS User` | Code | 50 | Handheld terminal (ADCS) user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `ADCS User` | [`ADCS User`](#adcs-user) | Matches Name |

## Warehouse Setup

Warehouse setup (single row)

> Table number 5769. SQL name: `[COMPANY NAME$Warehouse Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Whse. Receipt Nos.` | Code | 20 | Number series for warehouse receipts |
| `Whse. Put-away Nos.` | Code | 20 | Number series for warehouse put-aways |
| `Whse. Pick Nos.` | Code | 20 | Number series for warehouse picks |
| `Whse. Ship Nos.` | Code | 20 | Number series for warehouse shipments |
| `Registered Whse. Pick Nos.` | Code | 20 | Number series for registered picks |
| `Registered Whse. Put-away Nos.` | Code | 20 | Number series for registered put-aways |
| `Require Receive` | Boolean |  | Warehouse receipt is required |
| `Require Put-away` | Boolean |  | Put-away document is required |
| `Require Pick` | Boolean |  | Pick document is required |
| `Require Shipment` | Boolean |  | Warehouse shipment is required |
| `Receipt Posting Policy` | Option |  | Posting policy for receipts (0 Posting errors are not processed, 1 Stop and show the first posting error) |
| `Shipment Posting Policy` | Option |  | Posting policy for shipments (0 Posting errors are not processed, 1 Stop and show the first posting error) |
| `Last Whse. Posting Ref. Seq.` | Code | 40 | Last warehouse posting reference sequence |
| `Copy Item Descr. to Entries` | Boolean |  | Copy the item description to entries |
| `Posted Whse. Receipt Nos.` | Code | 20 | Number series for posted warehouse receipts |
| `Posted Whse. Shipment Nos.` | Code | 20 | Number series for posted warehouse shipments |
| `Whse. Internal Put-away Nos.` | Code | 20 | Number series for internal put-aways |
| `Whse. Internal Pick Nos.` | Code | 20 | Number series for internal picks |
| `Whse. Movement Nos.` | Code | 20 | Number series for warehouse movements |
| `Registered Whse. Movement Nos.` | Code | 20 | Number series for registered movements |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Whse. Receipt Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Whse. Put-away Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Whse. Pick Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Whse. Ship Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Registered Whse. Pick Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Registered Whse. Put-away Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Whse. Receipt Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Whse. Shipment Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Whse. Internal Put-away Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Whse. Internal Pick Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Whse. Movement Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Registered Whse. Movement Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Warehouse Receipt Header

Open warehouse receipt headers

> Table number 7316. SQL name: `[COMPANY NAME$Warehouse Receipt Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Receipt Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Assignment Date` | Date |  | Date assigned |
| `Assignment Time` | Time |  | Time assigned |
| `Sorting Method` | Enum |  | Sorting method (0 None, 1 Item, 2 Document, 3 Shelf or Bin, 4 Due Date, 5 Ship-to) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Document Status` | Option |  | Document status (0 blank, 1 Partially Received, 2 Completely Received) |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Warehouse Comment Line |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Vendor Shipment No.` | Code | 35 | Shipment (delivery note) number of the vendor |
| `Cross-Dock Zone Code` | Code | 10 | Cross-dock zone code |
| `Cross-Dock Bin Code` | Code | 20 | Cross-dock bin code |
| `Create Posted Header` | Boolean |  | Create a posted header |
| `Receiving No.` | Code | 20 | Number of the receipt to be created |
| `Last Receiving No.` | Code | 20 | Last receipt number |
| `Receiving No. Series` | Code | 20 | Number series for receipts |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | Matches the key; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Zone Code = '' |
| `Cross-Dock Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Cross-Dock Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Cross-Dock Zone Code = '' |
| `Last Receiving No.` | [`Posted Whse. Receipt Header`](#posted-whse-receipt-header) | Matches No. |
| `Receiving No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Warehouse Receipt Line

Open warehouse receipt lines

> Table number 7317. SQL name: `[COMPANY NAME$Warehouse Receipt Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Receipt Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Line No.` | Integer |  | Line number in the source |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. Outstanding` | Decimal |  | Quantity not yet shipped or received |
| `Qty. Outstanding (Base)` | Decimal |  | Outstanding quantity (in base unit) |
| `Qty. to Receive` | Decimal |  | Quantity to receive |
| `Qty. to Receive (Base)` | Decimal |  | Quantity to receive (in base unit) |
| `Qty. Received` | Decimal |  | Quantity received |
| `Qty. Received (Base)` | Decimal |  | Quantity received (in base unit) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Status` | Option |  | Stage the record is in (0 blank, 1 Partially Received, 2 Completely Received) |
| `Sorting Sequence No.` | Integer |  | Sorting number |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Cubage` | Decimal |  | Volume |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Not upd. by Src. Doc. Post.` | Boolean |  | Not updated by posting of the source document |
| `Posting from Whse. Ref.` | Integer |  | Posted from the warehouse |
| `Qty. to Cross-Dock` | Decimal |  | Quantity to cross-dock |
| `Qty. to Cross-Dock (Base)` | Decimal |  | Quantity to cross-dock (in base unit) |
| `Cross-Dock Zone Code` | Code | 10 | Cross-dock zone code |
| `Cross-Dock Bin Code` | Code | 20 | Cross-dock bin code |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Over-Receipt Quantity` | Decimal |  | Quantity over-received |
| `Over-Receipt Code` | Code | 20 | Rule that allows receiving more than ordered |
| `Subc. Purchase Line Type` | Enum |  | Subcontracting type of the purchase line; added by Subcontracting |
| `Transfer WIP Item` | Boolean |  | Transfer of work in process; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Zone Code = '' |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Cross-Dock Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Cross-Dock Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Cross-Dock Zone Code = '' |
| `Over-Receipt Code` | [`Over-Receipt Code`](06-satinalma.md#over-receipt-code) | Matches Code |

## Posted Whse. Receipt Header

Posted warehouse receipt headers

> Table number 7318. SQL name: `[COMPANY NAME$Posted Whse_ Receipt Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Whse_ Receipt Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Assignment Date` | Date |  | Date assigned |
| `Assignment Time` | Time |  | Time assigned |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Warehouse Comment Line |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Vendor Shipment No.` | Code | 35 | Shipment (delivery note) number of the vendor |
| `Whse. Receipt No.` | Code | 20 | Warehouse receipt number |
| `Document Status` | Option |  | Document status (0 blank, 1 Partially Put Away, 2 Completely Put Away) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | Matches the key; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Zone Code = '' |

## Posted Whse. Receipt Line

Posted warehouse receipt lines

> Table number 7319. SQL name: `[COMPANY NAME$Posted Whse_ Receipt Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Whse_ Receipt Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Line No.` | Integer |  | Line number in the source |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. Put Away` | Decimal |  | Quantity put away |
| `Qty. Put Away (Base)` | Decimal |  | Quantity put away (in base unit) |
| `Put-away Qty.` | Decimal |  | Put-away quantity; FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Put-away Qty. (Base)` | Decimal |  | Put-away quantity (in base unit); FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Qty. Cross-Docked` | Decimal |  | Quantity cross-docked |
| `Qty. Cross-Docked (Base)` | Decimal |  | Quantity cross-docked (in base unit) |
| `Cross-Dock Zone Code` | Code | 10 | Cross-dock zone code |
| `Cross-Dock Bin Code` | Code | 20 | Cross-dock bin code |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Posted Source Document` | Enum |  | Posted source document (0 blank, 1 Posted Receipt, 3 Posted Return Receipt, 5 Posted Shipment, 7 Posted Return Shipment, 9 Posted Transfer Receipt, 10 Posted Transfer Shipment) |
| `Posted Source No.` | Code | 20 | Number of the posted source document |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Vendor Shipment No.` | Code | 35 | Shipment (delivery note) number of the vendor |
| `Whse. Receipt No.` | Code | 20 | Warehouse receipt number |
| `Whse Receipt Line No.` | Integer |  | Line number of the warehouse receipt |
| `Status` | Option |  | Stage the record is in (0 blank, 1 Partially Put Away, 2 Completely Put Away) |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Expiration Date` | Date |  | End date or expiration date |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Subc. Purchase Line Type` | Enum |  | Subcontracting type of the purchase line; added by Subcontracting |
| `Transfer WIP Item` | Boolean |  | Transfer of work in process; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Zone Code = '' |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Cross-Dock Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Cross-Dock Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code |

## Warehouse Shipment Header

Open warehouse shipment headers

> Table number 7320. SQL name: `[COMPANY NAME$Warehouse Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Shipment Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Assignment Date` | Date |  | Date assigned |
| `Assignment Time` | Time |  | Time assigned |
| `Sorting Method` | Enum |  | Sorting method (0 None, 1 Item, 2 Document, 3 Shelf or Bin, 4 Due Date, 5 Destination) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Warehouse Comment Line |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Document Status` | Enum |  | Document status (0 blank, 1 Partially Picked, 2 Partially Shipped, 3 Completely Picked, 4 Completely Shipped) |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Completely Picked` | Boolean |  | Everything on the line has been picked; FlowField, not in SQL, calculated from Warehouse Shipment Line |
| `Status` | Option |  | Stage the record is in (0 Open, 1 Released) |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Create Posted Header` | Boolean |  | Create a posted header |
| `Shipping No.` | Code | 20 | Number of the shipment to be created |
| `Last Shipping No.` | Code | 20 | Last shipment number |
| `Shipping No. Series` | Code | 20 | Number series for shipments |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | Matches the key; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Zone Code = '' |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Last Shipping No.` | [`Posted Whse. Shipment Header`](#posted-whse-shipment-header) | Matches No. |
| `Shipping No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Warehouse Shipment Line

Open warehouse shipment lines

> Table number 7321. SQL name: `[COMPANY NAME$Warehouse Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Shipment Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Line No.` | Integer |  | Line number in the source |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. Outstanding` | Decimal |  | Quantity not yet shipped or received |
| `Qty. Outstanding (Base)` | Decimal |  | Outstanding quantity (in base unit) |
| `Qty. to Ship` | Decimal |  | Quantity to ship |
| `Qty. to Ship (Base)` | Decimal |  | Quantity to ship (in base unit) |
| `Qty. Picked` | Decimal |  | Quantity picked |
| `Qty. Picked (Base)` | Decimal |  | Quantity picked (in base unit) |
| `Qty. Shipped` | Decimal |  | Quantity shipped so far |
| `Qty. Shipped (Base)` | Decimal |  | Quantity shipped (in base unit) |
| `Pick Qty.` | Decimal |  | Pick quantity; FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Pick Qty. (Base)` | Decimal |  | Pick quantity (in base unit); FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Status` | Enum |  | Stage the record is in (0 blank, 1 Partially Picked, 2 Partially Shipped, 3 Completely Picked, 4 Completely Shipped) |
| `Sorting Sequence No.` | Integer |  | Sorting number |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Destination Type` | Enum |  | Destination type (0 blank, 1 Customer, 2 Vendor, 3 Location, 4 Item, 5 Family, 6 Sales Order) |
| `Destination No.` | Code | 20 | Customer, vendor or location the goods go to |
| `Cubage` | Decimal |  | Volume |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Completely Picked` | Boolean |  | Everything on the line has been picked |
| `Not upd. by Src. Doc. Post.` | Boolean |  | Not updated by posting of the source document |
| `Posting from Whse. Ref.` | Integer |  | Posted from the warehouse |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Assemble to Order` | Boolean |  | Assembled to order |
| `Transfer WIP Item` | Boolean |  | Transfer of work in process; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Zone Code = '' |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Destination Type = Customer |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Destination Type = Vendor |
| `Destination No.` | [`Location`](08-stok.md#location) | Matches Code; when Destination Type = Location |

## Posted Whse. Shipment Header

Posted warehouse shipment headers

> Table number 7322. SQL name: `[COMPANY NAME$Posted Whse_ Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Whse_ Shipment Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Assignment Date` | Date |  | Date assigned |
| `Assignment Time` | Time |  | Time assigned |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Warehouse Comment Line |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Whse. Shipment No.` | Code | 20 | Warehouse shipment number |
| `External Document No.` | Code | 35 | Document number used by the other party |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | Matches the key; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Zone Code = '' |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |

## Posted Whse. Shipment Line

Posted warehouse shipment lines

> Table number 7323. SQL name: `[COMPANY NAME$Posted Whse_ Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Whse_ Shipment Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Line No.` | Integer |  | Line number in the source |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Destination Type` | Enum |  | Destination type (0 blank, 1 Customer, 2 Vendor, 3 Location, 4 Item, 5 Family, 6 Sales Order) |
| `Destination No.` | Code | 20 | Customer, vendor or location the goods go to |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Posted Source Document` | Enum |  | Posted source document (0 blank, 1 Posted Receipt, 3 Posted Return Receipt, 5 Posted Shipment, 7 Posted Return Shipment, 9 Posted Transfer Receipt, 10 Posted Transfer Shipment) |
| `Posted Source No.` | Code | 20 | Number of the posted source document |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Whse. Shipment No.` | Code | 20 | Warehouse shipment number |
| `Whse Shipment Line No.` | Integer |  | Line number of the warehouse shipment |
| `Transfer WIP Item` | Boolean |  | Transfer of work in process; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Zone Code = '' |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Destination Type = Customer |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Destination Type = Vendor |
| `Destination No.` | [`Location`](08-stok.md#location) | Matches Code; when Destination Type = Location |

## Warehouse Activity Header

Headers of open put-aways, picks and movements

> Table number 5766. SQL name: `[COMPANY NAME$Warehouse Activity Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Activity Header]` in NAV (if that version has it).

**Primary key:** `Type, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Enum |  | Kind of record (0 blank, 1 Put-away, 2 Pick, 3 Movement, 4 Invt. Put-away, 5 Invt. Pick, 6 Invt. Movement) |
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Assignment Date` | Date |  | Date assigned |
| `Assignment Time` | Time |  | Time assigned |
| `Sorting Method` | Enum |  | Sorting method (0 None, 1 Item, 2 Document, 3 Shelf or Bin, 4 Due Date, 5 Ship-To, 6 Bin Ranking, 7 Action Type) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Warehouse Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Source Type Filter` | Integer |  | Filter on source type; FlowFilter, not in SQL |
| `Source Subtype Filter` | Option |  | Filter on source subtype (document type); FlowFilter, not in SQL |
| `Source No. Filter` | Code | 250 | Filter on source number; FlowFilter, not in SQL |
| `Location Filter` | Code | 250 | Filter on locations; FlowFilter, not in SQL |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Registering No.` | Code | 20 | Entry number to be created |
| `Last Registering No.` | Code | 20 | Last entry number used |
| `Registering No. Series` | Code | 20 | Number series for posting |
| `Date of Last Printing` | Date |  | Date last printed |
| `Time of Last Printing` | Time |  | Time last printed |
| `Breakbulk Filter` | Boolean |  | Filter on breakbulk |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Destination Type` | Enum |  | Destination type (0 blank, 1 Customer, 2 Vendor, 3 Location, 4 Item, 5 Family, 6 Sales Order) |
| `Destination No.` | Code | 20 | Customer, vendor or location the goods go to |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `External Document No.2` | Code | 35 | Second external document number |
| `Do Not Fill Qty. to Handle` | Boolean |  | Do not fill in the quantity to handle |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | Matches the key; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Last Registering No.` | [`Registered Whse. Activity Hdr.`](#registered-whse-activity-hdr) | Matches No.; when Type = Put-away |
| `Registering No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Destination Type = Vendor |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Destination Type = Customer |
| `Destination No.` | [`Location`](08-stok.md#location) | Matches Code; when Destination Type = Location |
| `Destination No.` | [`Item`](08-stok.md#item) | Matches No.; when Destination Type = Item |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Destination Type = Sales Order |
| `Destination No.` | [`Family`](10-uretim.md#family) | Matches No.; when Destination Type = Family |

## Warehouse Activity Line

Lines of open put-aways, picks and movements

> Table number 5767. SQL name: `[COMPANY NAME$Warehouse Activity Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Activity Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Activity Type, No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Activity Type` | Enum |  | Activity type (0 blank, 1 Put-away, 2 Pick, 3 Movement, 4 Invt. Put-away, 5 Invt. Pick, 6 Invt. Movement) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Line No.` | Integer |  | Line number in the source |
| `Source Subline No.` | Integer |  | Subline number in the source |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Sorting Sequence No.` | Integer |  | Sorting number |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. Outstanding` | Decimal |  | Quantity not yet shipped or received |
| `Qty. Outstanding (Base)` | Decimal |  | Outstanding quantity (in base unit) |
| `Qty. to Handle` | Decimal |  | Quantity to handle |
| `Qty. to Handle (Base)` | Decimal |  | Quantity to handle (in base unit) |
| `Qty. Handled` | Decimal |  | Quantity handled |
| `Qty. Handled (Base)` | Decimal |  | Quantity handled (in base unit) |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Destination Type` | Enum |  | Destination type (0 blank, 1 Customer, 2 Vendor, 3 Location, 4 Item, 5 Family, 6 Sales Order) |
| `Destination No.` | Code | 20 | Customer, vendor or location the goods go to |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Assemble to Order` | Boolean |  | Assembled to order |
| `ATO Component` | Boolean |  | Component for assemble-to-order |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Expiration Date` | Date |  | End date or expiration date |
| `Serial No. Blocked` | Boolean |  | Serial number is blocked; FlowField, not in SQL, calculated from Serial No. Information |
| `Lot No. Blocked` | Boolean |  | Lot number is blocked; FlowField, not in SQL, calculated from Lot No. Information |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Action Type` | Enum |  | Type of transaction or action (0 blank, 1 Take, 2 Place) |
| `Whse. Document Type` | Enum |  | Warehouse document type (0 blank, 1 Receipt, 2 Shipment, 3 Internal Put-away, 4 Internal Pick, 5 Production, 6 Movement Worksheet, 8 Assembly, 9 Project) |
| `Whse. Document No.` | Code | 20 | Warehouse document number |
| `Whse. Document Line No.` | Integer |  | Line number in the warehouse document |
| `Bin Ranking` | Integer |  | Higher-ranked bins are used first |
| `Cubage` | Decimal |  | Volume |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Special Equipment Code` | Code | 10 | Equipment needed for handling, such as a forklift |
| `Bin Type Code` | Code | 10 | What the bin can be used for |
| `Breakbulk No.` | Integer |  | Breakbulk number |
| `Original Breakbulk` | Boolean |  | Original breakbulk line |
| `Breakbulk` | Boolean |  | Breakbulk |
| `Cross-Dock Information` | Option |  | Cross-dock information (0 blank, 1 Cross-Dock Items, 2 Some Items Cross-Docked) |
| `Dedicated` | Boolean |  | Dedicated to a specific use |
| `Over-Receipt Quantity` | Decimal |  | Quantity over-received |
| `Over-Receipt Code` | Code | 20 | Rule that allows receiving more than ordered |
| `Warehouse Reason Code` | Code | 10 | Warehouse reason code |
| `Subc. Purchase Line Type` | Enum |  | Subcontracting type of the purchase line; added by Subcontracting |
| `Subc. Transfer WIP Item` | Boolean |  | Transfer the WIP item to the subcontractor; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Destination Type = Vendor |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Destination Type = Customer |
| `Destination No.` | [`Location`](08-stok.md#location) | Matches Code; when Destination Type = Location |
| `Destination No.` | [`Item`](08-stok.md#item) | Matches No.; when Destination Type = Item |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Destination Type = Sales Order |
| `Destination No.` | [`Family`](10-uretim.md#family) | Matches No.; when Destination Type = Family |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Zone Code = '' |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Whse. Document No.` | [`Posted Whse. Receipt Header`](#posted-whse-receipt-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Receipt |
| `Whse. Document No.` | [`Warehouse Shipment Header`](#warehouse-shipment-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Shipment |
| `Whse. Document No.` | [`Whse. Internal Put-away Header`](#whse-internal-put-away-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Internal Put-away |
| `Whse. Document No.` | [`Whse. Internal Pick Header`](#whse-internal-pick-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Internal Pick |
| `Whse. Document No.` | [`Assembly Header`](10-uretim.md#assembly-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Assembly |
| `Whse. Document No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Job |
| `Whse. Document No.` | [`Production Order`](10-uretim.md#production-order) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Production |
| `Whse. Document Line No.` | [`Posted Whse. Receipt Line`](#posted-whse-receipt-line) | Matches Line No.; No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Receipt |
| `Whse. Document Line No.` | [`Warehouse Shipment Line`](#warehouse-shipment-line) | Matches Line No.; No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Shipment |
| `Whse. Document Line No.` | [`Whse. Internal Put-away Line`](#whse-internal-put-away-line) | Matches Line No.; No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Internal Put-away |
| `Whse. Document Line No.` | [`Whse. Internal Pick Line`](#whse-internal-pick-line) | Matches Line No.; No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Internal Pick |
| `Whse. Document Line No.` | [`Assembly Line`](10-uretim.md#assembly-line) | Matches Line No.; Document No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Assembly |
| `Whse. Document Line No.` | [`Job Planning Line`](12-proje-kaynak.md#job-planning-line) | Matches Job Contract Entry No.; Job No. = Whse. Document No.; Job Contract Entry No. = Whse. Document Line No.; when Whse. Document Type = Job |
| `Whse. Document Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = No.; Line No. = Line No.; when Whse. Document Type = Production |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Matches Code |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Matches Code |
| `Over-Receipt Code` | [`Over-Receipt Code`](06-satinalma.md#over-receipt-code) | Matches Code |
| `Warehouse Reason Code` | [`Warehouse Reason Code`](#warehouse-reason-code) | Matches Code |

## Registered Whse. Activity Hdr.

Headers of registered put-aways, picks and movements

> Table number 5772. SQL name: `[COMPANY NAME$Registered Whse_ Activity Hdr_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Registered Whse_ Activity Hdr_]` in NAV (if that version has it).

**Primary key:** `Type, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Enum |  | Kind of record (0 blank, 1 Put-away, 2 Pick, 3 Movement, 4 Invt. Put-away, 5 Invt. Pick, 6 Invt. Movement) |
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Assignment Date` | Date |  | Date assigned |
| `Assignment Time` | Time |  | Time assigned |
| `Sorting Method` | Enum |  | Sorting method (0 None, 1 Item, 2 Document, 3 Shelf or Bin, 4 Due Date, 5 Ship-To, 6 Bin Ranking, 7 Action Type) |
| `Registering Date` | Date |  | Date registered in the warehouse |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Warehouse Comment Line |
| `Whse. Activity No.` | Code | 20 | Number of the warehouse activity |
| `No. Printed` | Integer |  | Number of times printed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | Matches the key; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Registered Whse. Activity Line

Lines of registered put-aways, picks and movements

> Table number 5773. SQL name: `[COMPANY NAME$Registered Whse_ Activity Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Registered Whse_ Activity Line]` in NAV (if that version has it).

**Primary key:** `Activity Type, No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Activity Type` | Enum |  | Activity type (0 blank, 1 Put-away, 2 Pick, 3 Movement, 4 Invt. Put-away, 5 Invt. Pick, 6 Invt. Movement) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Line No.` | Integer |  | Line number in the source |
| `Source Subline No.` | Integer |  | Subline number in the source |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Sorting Sequence No.` | Integer |  | Sorting number |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Destination Type` | Enum |  | Destination type (0 blank, 1 Customer, 2 Vendor, 3 Location, 4 Item, 5 Family, 6 Sales Order) |
| `Destination No.` | Code | 20 | Customer, vendor or location the goods go to |
| `Whse. Activity No.` | Code | 20 | Number of the warehouse activity |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Expiration Date` | Date |  | End date or expiration date |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Action Type` | Enum |  | Type of transaction or action (0 blank, 1 Take, 2 Place) |
| `Whse. Document Type` | Enum |  | Warehouse document type (0 blank, 1 Receipt, 2 Shipment, 3 Internal Put-away, 4 Internal Pick, 5 Production, 6 Movement Worksheet, 8 Assembly, 9 Project) |
| `Whse. Document No.` | Code | 20 | Warehouse document number |
| `Whse. Document Line No.` | Integer |  | Line number in the warehouse document |
| `Cubage` | Decimal |  | Volume |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Special Equipment Code` | Code | 10 | Equipment needed for handling, such as a forklift |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Destination Type = Vendor |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Destination Type = Customer |
| `Destination No.` | [`Location`](08-stok.md#location) | Matches Code; when Destination Type = Location |
| `Destination No.` | [`Item`](08-stok.md#item) | Matches No.; when Destination Type = Item |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Destination Type = Sales Order |
| `Destination No.` | [`Family`](10-uretim.md#family) | Matches No.; when Destination Type = Family |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; Zone Code = Zone Code; when Action Type ≠ Take |
| `Bin Code` | [`Bin Content`](#bin-content) | Matches Bin Code; Location Code = Location Code; Zone Code = Zone Code; when Action Type = Take |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Whse. Document No.` | [`Posted Whse. Receipt Header`](#posted-whse-receipt-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Receipt |
| `Whse. Document No.` | [`Warehouse Shipment Header`](#warehouse-shipment-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Shipment |
| `Whse. Document No.` | [`Whse. Internal Put-away Header`](#whse-internal-put-away-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Internal Put-away |
| `Whse. Document No.` | [`Whse. Internal Pick Header`](#whse-internal-pick-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Internal Pick |
| `Whse. Document No.` | [`Assembly Header`](10-uretim.md#assembly-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Assembly |
| `Whse. Document No.` | [`Production Order`](10-uretim.md#production-order) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Production |
| `Whse. Document Line No.` | [`Posted Whse. Receipt Line`](#posted-whse-receipt-line) | Matches Line No.; No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Receipt |
| `Whse. Document Line No.` | [`Warehouse Shipment Line`](#warehouse-shipment-line) | Matches Line No.; No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Shipment |
| `Whse. Document Line No.` | [`Whse. Internal Put-away Line`](#whse-internal-put-away-line) | Matches Line No.; No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Internal Put-away |
| `Whse. Document Line No.` | [`Whse. Internal Pick Line`](#whse-internal-pick-line) | Matches Line No.; No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Internal Pick |
| `Whse. Document Line No.` | [`Assembly Line`](10-uretim.md#assembly-line) | Matches Line No.; Document No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Assembly |
| `Whse. Document Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = No.; Line No. = Line No.; when Whse. Document Type = Production |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Matches Code |

## Warehouse Request

Warehouse requests of released documents

> Table number 5765. SQL name: `[COMPANY NAME$Warehouse Request$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Request]` in NAV (if that version has it).

**Primary key:** `Type, Location Code, Source Type, Source Subtype, Source No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Document` | Enum |  | Source document (1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 13 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Document Status` | Option |  | Document status (0 Open, 1 Released) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Destination Type` | Enum |  | Destination type (0 blank, 1 Customer, 2 Vendor, 3 Location, 4 Item, 5 Family, 6 Sales Order) |
| `Destination No.` | Code | 20 | Customer, vendor or location the goods go to |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Type` | Enum |  | Kind of record (0 Inbound, 1 Outbound) |
| `Put-away / Pick No.` | Code | 20 | Put-away/pick number; FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Completely Handled` | Boolean |  | Completely handled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Source No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; No. = Source No.; when Source Document = Sales Order |
| `Source No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No.; No. = Source No.; when Source Document = Purchase Order |
| `Source No.` | [`Transfer Header`](08-stok.md#transfer-header) | Matches No.; No. = Source No.; when Source Type = 5741 |
| `Source No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; No. = Source No.; when Source Type = 167 |
| `Source No.` | [`Assembly Header`](10-uretim.md#assembly-header) | Matches No.; No. = Source No.; when Source Type = 901 |
| `Source No.` | [`Production Order`](10-uretim.md#production-order) | Matches No.; No. = Source No.; Source Type = 5406 |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches the key |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Destination Type = Vendor |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Destination Type = Customer |
| `Destination No.` | [`Location`](08-stok.md#location) | Matches Code; when Destination Type = Location |
| `Destination No.` | [`Item`](08-stok.md#item) | Matches No.; when Destination Type = Item |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Destination Type = Sales Order |
| `Destination No.` | [`Family`](10-uretim.md#family) | Matches No.; when Destination Type = Family |

## Whse. Pick Request

Requests for picks

> Table number 7325. SQL name: `[COMPANY NAME$Whse_ Pick Request$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Whse_ Pick Request]` in NAV (if that version has it).

**Primary key:** `Document Type, Document Subtype, Document No., Location Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Shipment, 1 Internal Pick, 2 Production, 3 Assembly, 4 Project) |
| `Document Subtype` | Option |  | Document subtype |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Status` | Option |  | Stage the record is in (0 Open, 1 Released) |
| `Completely Picked` | Boolean |  | Everything on the line has been picked |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code; FlowField, not in SQL, calculated from Warehouse Shipment Header |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods; FlowField, not in SQL, calculated from Warehouse Shipment Header |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight; FlowField, not in SQL, calculated from Warehouse Shipment Header |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Warehouse Shipment Header`](#warehouse-shipment-header) | Matches No.; when Document Type = Shipment |
| `Document No.` | [`Whse. Internal Pick Header`](#whse-internal-pick-header) | Matches No.; when Document Type = Internal Pick |
| `Document No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; when Document Type = Job |
| `Document No.` | [`Assembly Header`](10-uretim.md#assembly-header) | Matches No.; Document Type = Document Subtype; when Document Type = Assembly |
| `Document No.` | [`Production Order`](10-uretim.md#production-order) | Matches No.; Status = Document Subtype; when Document Type = Production |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Zone Code = '' |

## Whse. Put-away Request

Requests for put-aways

> Table number 7324. SQL name: `[COMPANY NAME$Whse_ Put-away Request$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Whse_ Put-away Request]` in NAV (if that version has it).

**Primary key:** `Document Type, Document No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Receipt, 1 Internal Put-away, 2 Production) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Completely Put Away` | Boolean |  | Completely put away |
| `Status` | Option |  | Stage the record is in (0 Open, 1 Released) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Posted Whse. Receipt Header`](#posted-whse-receipt-header) | Matches No.; when Document Type = Receipt |
| `Document No.` | [`Whse. Internal Put-away Header`](#whse-internal-put-away-header) | Matches No.; when Document Type = Internal Put-away |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Zone Code = '' |

## Warehouse Journal Template

Warehouse journal templates

> Table number 7309. SQL name: `[COMPANY NAME$Warehouse Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Journal Template]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Test Report ID` | Integer |  | Number of the test report |
| `Page ID` | Integer |  | Page number |
| `Registering Report ID` | Integer |  | Number of the posting report |
| `Force Registering Report` | Boolean |  | Always print the posting report |
| `Type` | Enum |  | Kind of record (0 Item, 1 Physical Inventory, 2 Reclassification) |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Test Report Caption` | Text | 250 | Name of the test report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Page Caption` | Text | 250 | Page name; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Registering Report Caption` | Text | 250 | Name of the posting report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Registering No. Series` | Code | 20 | Number series for posting |
| `Increment Batch Name` | Boolean |  | Increment the batch name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Registering No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Warehouse Journal Batch

Warehouse journal batches

> Table number 7310. SQL name: `[COMPANY NAME$Warehouse Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Journal Batch]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Name, Location Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Registering No. Series` | Code | 20 | Number series for posting |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Template Type` | Enum |  | Template type (0 Item, 1 Physical Inventory, 2 Reclassification); FlowField, not in SQL, calculated from Warehouse Journal Template |
| `Assigned User ID` | Code | 50 | Assigned user |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Warehouse Journal Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Warehouse Journal Template`](#warehouse-journal-template) | Matches Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Registering No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | Matches the key; Location Code = Location Code |

## Warehouse Journal Line

Unposted warehouse journal lines

> Table number 7311. SQL name: `[COMPANY NAME$Warehouse Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Journal Line]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Journal Batch Name, Location Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Registering Date` | Date |  | Date registered in the warehouse |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `From Zone Code` | Code | 10 | Zone code the goods are taken from |
| `From Bin Code` | Code | 20 | Bin code the goods are taken from |
| `Description` | Text | 100 | Text that describes the record |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. (Absolute)` | Decimal |  | Absolute quantity |
| `Qty. (Absolute, Base)` | Decimal |  | Absolute quantity (in base unit) |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Line No.` | Integer |  | Line number in the source |
| `Source Subline No.` | Integer |  | Subline number in the source |
| `Source Document` | Enum |  | Source document |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `To Zone Code` | Code | 10 | Destination zone code |
| `To Bin Code` | Code | 20 | Destination bin code |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Registering No. Series` | Code | 20 | Number series for posting |
| `From Bin Type Code` | Code | 10 | Type code of the bin the goods are taken from |
| `Cubage` | Decimal |  | Volume |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Whse. Document No.` | Code | 20 | Warehouse document number |
| `Whse. Document Type` | Enum |  | Warehouse document type (0 Whse. Journal, 1 Receipt, 2 Shipment, 3 Internal Put-away, 4 Internal Pick, 5 Production, 6 Whse. Phys. Inventory, 7 blank, 8 Assembly, 9 Project) |
| `Whse. Document Line No.` | Integer |  | Line number in the warehouse document |
| `Qty. (Calculated)` | Decimal |  | Calculated quantity |
| `Qty. (Phys. Inventory)` | Decimal |  | Quantity counted |
| `Entry Type` | Option |  | Entry type (0 Negative Adjmt., 1 Positive Adjmt., 2 Movement) |
| `Phys. Inventory` | Boolean |  | Physical inventory line |
| `Reference Document` | Enum |  | Reference document |
| `Reference No.` | Code | 20 | Reference number (barcodes are stored here) |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Qty. (Calculated) (Base)` | Decimal |  | Calculated quantity (in base unit) |
| `Qty. (Phys. Inventory) (Base)` | Decimal |  | Quantity counted (in base unit) |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Expiration Date` | Date |  | End date or expiration date |
| `New Serial No.` | Code | 50 | Serial number after reclassification |
| `New Lot No.` | Code | 50 | Lot number after reclassification |
| `New Expiration Date` | Date |  | New expiration date |
| `Package No.` | Code | 50 | Package used in item tracking |
| `New Package No.` | Code | 50 | Package number after reclassification |
| `Phys Invt Counting Period Code` | Code | 10 | Counting period code |
| `Phys Invt Counting Period Type` | Option |  | Type of the counting period (0 blank, 1 Item, 2 SKU) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Warehouse Journal Template`](#warehouse-journal-template) | Matches Name |
| `Journal Batch Name` | [`Warehouse Journal Batch`](#warehouse-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `From Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `From Bin Code` | [`Bin Content`](#bin-content) | Matches Bin Code; Location Code = Location Code; when Phys. Inventory = false; when Item No. = ''; when From Zone Code = '' |
| `From Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Phys. Inventory = true; when From Zone Code = '' |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when Zone Code = '' |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `To Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `To Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when To Zone Code = '' |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Registering No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `From Bin Type Code` | [`Bin Type`](#bin-type) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](08-stok.md#phys-invt-counting-period) | Matches Code |

## Warehouse Register

Warehouse registers

> Table number 7313. SQL name: `[COMPANY NAME$Warehouse Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Register]` in NAV (if that version has it).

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
| `From Entry No.` | [`Warehouse Entry`](#warehouse-entry) | Matches Entry No. |
| `To Entry No.` | [`Warehouse Entry`](#warehouse-entry) | Matches Entry No. |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Journal Batch Name` | [`Item Journal Batch`](08-stok.md#item-journal-batch) | Matches Name |

## Whse. Item Tracking Line

Serial, lot and package lines on warehouse documents

> Table number 6550. SQL name: `[COMPANY NAME$Whse_ Item Tracking Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Whse_ Item Tracking Line]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Item No.` | Code | 20 | Number of the item card |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Description` | Text | 100 | Text that describes the record |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source ID` | Code | 20 | Number of the source document |
| `Source Batch Name` | Code | 10 | Name of the source batch |
| `Source Prod. Order Line` | Integer |  | Source production order line |
| `Source Ref. No.` | Integer |  | Line number in the source |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Expiration Date` | Date |  | End date or expiration date |
| `Qty. to Handle (Base)` | Decimal |  | Quantity to handle (in base unit) |
| `Qty. to Invoice (Base)` | Decimal |  | Quantity to invoice (in base unit) |
| `Quantity Handled (Base)` | Decimal |  | Quantity handled (in base unit) |
| `Quantity Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `Qty. to Handle` | Decimal |  | Quantity to handle |
| `Buffer Status` | Option |  | Temporary status information (0 blank, 1 MODIFY) |
| `Buffer Status2` | Option |  | Second temporary status information (0 blank, 1 ExpDate blocked) |
| `New Serial No.` | Code | 50 | Serial number after reclassification |
| `New Lot No.` | Code | 50 | Lot number after reclassification |
| `Source Type Filter` | Option |  | Filter on source type (0 blank, 1 Receipt, 2 Shipment, 3 Internal Put-away, 4 Internal Pick, 5 Production, 6 Movement Worksheet, 7 Assembly, 8 Project); FlowFilter, not in SQL |
| `Qty. Registered (Base)` | Decimal |  | Quantity posted (in base unit) |
| `Put-away Qty. (Base)` | Decimal |  | Put-away quantity (in base unit); FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Pick Qty. (Base)` | Decimal |  | Pick quantity (in base unit); FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Created by Whse. Activity Line` | Boolean |  | Has created warehouse activity lines |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `New Expiration Date` | Date |  | New expiration date |
| `Package No.` | Code | 50 | Package used in item tracking |
| `New Package No.` | Code | 50 | Package number after reclassification |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |

## Whse. Item Entry Relation

Link between a warehouse document and an item ledger entry

> Table number 6509. SQL name: `[COMPANY NAME$Whse_ Item Entry Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Whse_ Item Entry Relation]` in NAV (if that version has it).

**Primary key:** `Item Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item Entry No.` | Integer |  | Item ledger entry it belongs to |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source ID` | Code | 20 | Number of the source document |
| `Source Batch Name` | Code | 10 | Name of the source batch |
| `Source Prod. Order Line` | Integer |  | Source production order line |
| `Source Ref. No.` | Integer |  | Line number in the source |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Package No.` | Code | 50 | Package used in item tracking |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Matches Entry No. |

## Whse. Worksheet Template

Warehouse worksheet templates

> Table number 7328. SQL name: `[COMPANY NAME$Whse_ Worksheet Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Whse_ Worksheet Template]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Type` | Enum |  | Kind of record (0 Put-away, 1 Pick, 2 Movement) |
| `Page ID` | Integer |  | Page number |
| `Page Caption` | Text | 250 | Page name; FlowField, not in SQL, calculated from AllObjWithCaption |

## Whse. Worksheet Name

Names of warehouse worksheets

> Table number 7327. SQL name: `[COMPANY NAME$Whse_ Worksheet Name$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Whse_ Worksheet Name]` in NAV (if that version has it).

**Primary key:** `Worksheet Template Name, Name, Location Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Name of the worksheet template |
| `Name` | Code | 10 | Name shown for the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Description` | Text | 100 | Text that describes the record |
| `Template Type` | Enum |  | Template type (0 Put-away, 1 Pick, 2 Movement); FlowField, not in SQL, calculated from Whse. Worksheet Template |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Worksheet Template Name` | [`Whse. Worksheet Template`](#whse-worksheet-template) | Matches Name |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |

## Whse. Worksheet Line

Warehouse worksheet lines

> Table number 7326. SQL name: `[COMPANY NAME$Whse_ Worksheet Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Whse_ Worksheet Line]` in NAV (if that version has it).

**Primary key:** `Worksheet Template Name, Name, Location Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Name of the worksheet template |
| `Name` | Code | 10 | Name shown for the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Line No.` | Integer |  | Line number in the source |
| `Source Subline No.` | Integer |  | Subline number in the source |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `From Zone Code` | Code | 10 | Zone code the goods are taken from |
| `From Bin Code` | Code | 20 | Bin code the goods are taken from |
| `To Bin Code` | Code | 20 | Destination bin code |
| `To Zone Code` | Code | 10 | Destination zone code |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. Outstanding` | Decimal |  | Quantity not yet shipped or received |
| `Qty. Outstanding (Base)` | Decimal |  | Outstanding quantity (in base unit) |
| `Qty. to Handle` | Decimal |  | Quantity to handle |
| `Qty. to Handle (Base)` | Decimal |  | Quantity to handle (in base unit) |
| `Qty. Handled` | Decimal |  | Quantity handled |
| `Qty. Handled (Base)` | Decimal |  | Quantity handled (in base unit) |
| `From Unit of Measure Code` | Code | 10 | Unit of measure code the goods are taken in |
| `Qty. per From Unit of Measure` | Decimal |  | Base quantity in the unit of measure the goods are taken in |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Sorting Sequence No.` | Integer |  | Sorting number |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Destination Type` | Enum |  | Destination type (0 blank, 1 Customer, 2 Vendor, 3 Location, 4 Item, 5 Family, 6 Sales Order) |
| `Destination No.` | Code | 20 | Customer, vendor or location the goods go to |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Whse. Document Type` | Enum |  | Warehouse document type (0 blank, 1 Receipt, 2 Shipment, 3 Internal Put-away, 4 Internal Pick, 5 Production, 6 Whse. Mov.-Worksheet, 7 Internal Movement, 8 Assembly, 9 Project) |
| `Whse. Document No.` | Code | 20 | Warehouse document number |
| `Whse. Document Line No.` | Integer |  | Line number in the warehouse document |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Worksheet Template Name` | [`Whse. Worksheet Template`](#whse-worksheet-template) | Matches Name |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `From Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `To Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; Code = To Bin Code; when To Zone Code = '' |
| `To Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `From Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Destination Type = Customer |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Destination Type = Vendor |
| `Destination No.` | [`Location`](08-stok.md#location) | Matches Code; when Destination Type = Location |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Whse. Document No.` | [`Posted Whse. Receipt Header`](#posted-whse-receipt-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Receipt |
| `Whse. Document No.` | [`Warehouse Shipment Header`](#warehouse-shipment-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Shipment |
| `Whse. Document No.` | [`Whse. Internal Put-away Header`](#whse-internal-put-away-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Internal Put-away |
| `Whse. Document No.` | [`Whse. Internal Pick Header`](#whse-internal-pick-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Internal Pick |
| `Whse. Document No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Job |
| `Whse. Document No.` | [`Assembly Header`](10-uretim.md#assembly-header) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Assembly |
| `Whse. Document No.` | [`Production Order`](10-uretim.md#production-order) | Matches No.; No. = Whse. Document No.; when Whse. Document Type = Production |
| `Whse. Document Line No.` | [`Posted Whse. Receipt Line`](#posted-whse-receipt-line) | Matches Line No.; No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Receipt |
| `Whse. Document Line No.` | [`Warehouse Shipment Line`](#warehouse-shipment-line) | Matches Line No.; No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Shipment |
| `Whse. Document Line No.` | [`Whse. Internal Put-away Line`](#whse-internal-put-away-line) | Matches Line No.; No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Internal Put-away |
| `Whse. Document Line No.` | [`Whse. Internal Pick Line`](#whse-internal-pick-line) | Matches Line No.; No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Internal Pick |
| `Whse. Document Line No.` | [`Job Planning Line`](12-proje-kaynak.md#job-planning-line) | Matches Job Contract Entry No.; Job No. = Whse. Document No.; Job Contract Entry No. = Whse. Document Line No.; when Whse. Document Type = Job |
| `Whse. Document Line No.` | [`Assembly Line`](10-uretim.md#assembly-line) | Matches Line No.; Document No. = Whse. Document No.; Line No. = Whse. Document Line No.; when Whse. Document Type = Assembly |
| `Whse. Document Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Whse. Document No.; Line No. = Line No.; when Whse. Document Type = Production |

## Whse. Internal Pick Header

Internal pick headers

> Table number 7333. SQL name: `[COMPANY NAME$Whse_ Internal Pick Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Whse_ Internal Pick Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Assignment Date` | Date |  | Date assigned |
| `Assignment Time` | Time |  | Time assigned |
| `Sorting Method` | Enum |  | Sorting method (0 None, 1 Item, 2 Shelf or Bin, 3 Due Date) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Warehouse Comment Line |
| `To Bin Code` | Code | 20 | Destination bin code |
| `To Zone Code` | Code | 10 | Destination zone code |
| `Document Status` | Option |  | Document status (0 blank, 1 Partially Picked, 2 Completely Picked) |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Status` | Option |  | Stage the record is in (0 Open, 1 Released) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | Matches the key; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `To Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when To Zone Code = '' |
| `To Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |

## Whse. Internal Pick Line

Internal pick lines

> Table number 7334. SQL name: `[COMPANY NAME$Whse_ Internal Pick Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Whse_ Internal Pick Line]` in NAV (if that version has it).

**Primary key:** `No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `To Bin Code` | Code | 20 | Destination bin code |
| `To Zone Code` | Code | 10 | Destination zone code |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. Outstanding` | Decimal |  | Quantity not yet shipped or received |
| `Qty. Outstanding (Base)` | Decimal |  | Outstanding quantity (in base unit) |
| `Qty. Picked` | Decimal |  | Quantity picked |
| `Qty. Picked (Base)` | Decimal |  | Quantity picked (in base unit) |
| `Pick Qty.` | Decimal |  | Pick quantity; FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Pick Qty. (Base)` | Decimal |  | Pick quantity (in base unit); FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Status` | Option |  | Stage the record is in (0 blank, 1 Partially Picked, 2 Completely Picked) |
| `Sorting Sequence No.` | Integer |  | Sorting number |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Cubage` | Decimal |  | Volume |
| `Weight` | Decimal |  | Weight of one unit or of the line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `To Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when To Zone Code = '' |
| `To Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |

## Whse. Internal Put-away Header

Internal put-away headers

> Table number 7331. SQL name: `[COMPANY NAME$Whse_ Internal Put-away Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Whse_ Internal Put-away Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Assignment Date` | Date |  | Date assigned |
| `Assignment Time` | Time |  | Time assigned |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Warehouse Comment Line |
| `From Bin Code` | Code | 20 | Bin code the goods are taken from |
| `From Zone Code` | Code | 10 | Zone code the goods are taken from |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Document Status` | Option |  | Document status (0 blank, 1 Partially Put Away, 2 Completely Put Away) |
| `Sorting Method` | Enum |  | Sorting method (0 None, 1 Item, 2 Shelf or Bin, 3 Due Date) |
| `Status` | Option |  | Stage the record is in (0 Open, 1 Released) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | Matches the key; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `From Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; when From Zone Code = '' |
| `From Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |

## Whse. Internal Put-away Line

Internal put-away lines

> Table number 7332. SQL name: `[COMPANY NAME$Whse_ Internal Put-away Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Whse_ Internal Put-away Line]` in NAV (if that version has it).

**Primary key:** `No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `From Bin Code` | Code | 20 | Bin code the goods are taken from |
| `From Zone Code` | Code | 10 | Zone code the goods are taken from |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. Outstanding` | Decimal |  | Quantity not yet shipped or received |
| `Qty. Outstanding (Base)` | Decimal |  | Outstanding quantity (in base unit) |
| `Qty. Put Away` | Decimal |  | Quantity put away |
| `Qty. Put Away (Base)` | Decimal |  | Quantity put away (in base unit) |
| `Put-away Qty.` | Decimal |  | Put-away quantity; FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Put-away Qty. (Base)` | Decimal |  | Put-away quantity (in base unit); FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Status` | Option |  | Stage the record is in (0 blank, 1 Partially Put Away, 2 Completely Put Away) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Sorting Sequence No.` | Integer |  | Sorting number |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Cubage` | Decimal |  | Volume |
| `Weight` | Decimal |  | Weight of one unit or of the line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |

## Internal Movement Header

Headers of internal movements

> Table number 7346. SQL name: `[COMPANY NAME$Internal Movement Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Internal Movement Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Assignment Date` | Date |  | Date assigned |
| `Assignment Time` | Time |  | Time assigned |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Warehouse Comment Line |
| `To Bin Code` | Code | 20 | Destination bin code |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Sorting Method` | Enum |  | Sorting method (0 None, 1 Item, 2 Shelf or Bin, 3 Due Date) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | Matches the key; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `To Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code |

## Internal Movement Line

Lines of internal movements

> Table number 7347. SQL name: `[COMPANY NAME$Internal Movement Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Internal Movement Line]` in NAV (if that version has it).

**Primary key:** `No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `From Bin Code` | Code | 20 | Bin code the goods are taken from |
| `To Bin Code` | Code | 20 | Destination bin code |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Sorting Sequence No.` | Integer |  | Sorting number |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Cubage` | Decimal |  | Volume |
| `Weight` | Decimal |  | Weight of one unit or of the line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `From Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code |
| `To Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |

## Posted Invt. Pick Header

Posted inventory pick headers

> Table number 7342. SQL name: `[COMPANY NAME$Posted Invt_ Pick Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Invt_ Pick Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Assignment Date` | Date |  | Date assigned |
| `Assignment Time` | Time |  | Time assigned |
| `Registering Date` | Date |  | Date registered in the warehouse |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Warehouse Comment Line |
| `Invt Pick No.` | Code | 20 | Inventory pick number |
| `No. Printed` | Integer |  | Number of times printed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Bin Mandatory` | Boolean |  | Bin is mandatory; FlowField, not in SQL, calculated from Location |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Destination Type` | Enum |  | Destination type (0 blank, 1 Customer, 2 Vendor, 3 Location, 4 Item, 5 Family, 6 Sales Order) |
| `Destination No.` | Code | 20 | Customer, vendor or location the goods go to |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `External Document No.2` | Code | 35 | Second external document number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | Matches the key; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Source No.` | [`Purch. Rcpt. Header`](06-satinalma.md#purch-rcpt-header) | Matches No.; No. = Source No.; when Source Type = 120 |
| `Source No.` | [`Sales Shipment Header`](05-satis.md#sales-shipment-header) | Matches No.; No. = Source No.; when Source Type = 110 |
| `Source No.` | [`Return Shipment Header`](06-satinalma.md#return-shipment-header) | Matches No.; No. = Source No.; when Source Type = 6650 |
| `Source No.` | [`Return Receipt Header`](05-satis.md#return-receipt-header) | Matches No.; No. = Source No.; when Source Type = 6660 |
| `Source No.` | [`Transfer Shipment Header`](08-stok.md#transfer-shipment-header) | Matches No.; No. = Source No.; when Source Type = 5744 |
| `Source No.` | [`Transfer Receipt Header`](08-stok.md#transfer-receipt-header) | Matches No.; No. = Source No.; when Source Type = 5746 |
| `Source No.` | [`Production Order`](10-uretim.md#production-order) | Matches No.; No. = Source No.; when Source Type = 5405 |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Destination Type = Vendor |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Destination Type = Customer |
| `Destination No.` | [`Location`](08-stok.md#location) | Matches Code; when Destination Type = Location |
| `Destination No.` | [`Item`](08-stok.md#item) | Matches No.; when Destination Type = Item |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Destination Type = Sales Order |
| `Destination No.` | [`Family`](10-uretim.md#family) | Matches No.; when Destination Type = Family |

## Posted Invt. Pick Line

Posted inventory pick lines

> Table number 7343. SQL name: `[COMPANY NAME$Posted Invt_ Pick Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Invt_ Pick Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Line No.` | Integer |  | Line number in the source |
| `Source Subline No.` | Integer |  | Subline number in the source |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Sorting Sequence No.` | Integer |  | Sorting number |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Destination Type` | Enum |  | Destination type (0 blank, 1 Customer, 2 Vendor, 3 Location, 4 Item, 5 Family, 6 Sales Order) |
| `Destination No.` | Code | 20 | Customer, vendor or location the goods go to |
| `Whse. Activity No.` | Code | 20 | Number of the warehouse activity |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Expiration Date` | Date |  | End date or expiration date |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Action Type` | Enum |  | Type of transaction or action (0 blank, 1 Take, 2 Place) |
| `Special Equipment Code` | Code | 10 | Equipment needed for handling, such as a forklift |
| `Subc. Purchase Line Type` | Enum |  | Subcontracting type of the purchase line; added by Subcontracting |
| `Subc. Transfer WIP Item` | Boolean |  | Transfer the WIP item to the subcontractor; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Destination Type = Vendor |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Destination Type = Customer |
| `Destination No.` | [`Location`](08-stok.md#location) | Matches Code; when Destination Type = Location |
| `Destination No.` | [`Item`](08-stok.md#item) | Matches No.; when Destination Type = Item |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Destination Type = Sales Order |
| `Destination No.` | [`Family`](10-uretim.md#family) | Matches No.; when Destination Type = Family |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; Zone Code = Zone Code; when Action Type ≠ Take |
| `Bin Code` | [`Bin Content`](#bin-content) | Matches Bin Code; Location Code = Location Code; Zone Code = Zone Code; when Action Type = Take |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Matches Code |

## Posted Invt. Put-away Header

Posted inventory put-away headers

> Table number 7340. SQL name: `[COMPANY NAME$Posted Invt_ Put-away Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Invt_ Put-away Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Assignment Date` | Date |  | Date assigned |
| `Assignment Time` | Time |  | Time assigned |
| `Registering Date` | Date |  | Date registered in the warehouse |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Warehouse Comment Line |
| `Invt. Put-away No.` | Code | 20 | Inventory put-away number |
| `No. Printed` | Integer |  | Number of times printed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Bin Mandatory` | Boolean |  | Bin is mandatory; FlowField, not in SQL, calculated from Location |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Destination Type` | Enum |  | Destination type (0 blank, 1 Customer, 2 Vendor, 3 Location, 4 Item, 5 Family, 6 Sales Order) |
| `Destination No.` | Code | 20 | Customer, vendor or location the goods go to |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `External Document No.2` | Code | 35 | Second external document number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | Matches the key; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Source No.` | [`Purch. Rcpt. Header`](06-satinalma.md#purch-rcpt-header) | Matches No.; No. = Source No.; when Source Type = 120 |
| `Source No.` | [`Sales Shipment Header`](05-satis.md#sales-shipment-header) | Matches No.; No. = Source No.; when Source Type = 110 |
| `Source No.` | [`Return Shipment Header`](06-satinalma.md#return-shipment-header) | Matches No.; No. = Source No.; when Source Type = 6650 |
| `Source No.` | [`Return Receipt Header`](05-satis.md#return-receipt-header) | Matches No.; No. = Source No.; when Source Type = 6660 |
| `Source No.` | [`Transfer Shipment Header`](08-stok.md#transfer-shipment-header) | Matches No.; No. = Source No.; when Source Type = 5744 |
| `Source No.` | [`Transfer Receipt Header`](08-stok.md#transfer-receipt-header) | Matches No.; No. = Source No.; when Source Type = 5746 |
| `Source No.` | [`Production Order`](10-uretim.md#production-order) | Matches No.; No. = Source No.; when Source Type = 5405 |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Destination Type = Vendor |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Destination Type = Customer |
| `Destination No.` | [`Location`](08-stok.md#location) | Matches Code; when Destination Type = Location |
| `Destination No.` | [`Item`](08-stok.md#item) | Matches No.; when Destination Type = Item |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Destination Type = Sales Order |
| `Destination No.` | [`Family`](10-uretim.md#family) | Matches No.; when Destination Type = Family |

## Posted Invt. Put-away Line

Posted inventory put-away lines

> Table number 7341. SQL name: `[COMPANY NAME$Posted Invt_ Put-away Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Invt_ Put-away Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Line No.` | Integer |  | Line number in the source |
| `Source Subline No.` | Integer |  | Subline number in the source |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Sorting Sequence No.` | Integer |  | Sorting number |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Destination Type` | Enum |  | Destination type (0 blank, 1 Customer, 2 Vendor, 3 Location, 4 Item, 5 Family, 6 Sales Order) |
| `Destination No.` | Code | 20 | Customer, vendor or location the goods go to |
| `Whse. Activity No.` | Code | 20 | Number of the warehouse activity |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Expiration Date` | Date |  | End date or expiration date |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Action Type` | Enum |  | Type of transaction or action (0 blank, 1 Take, 2 Place) |
| `Special Equipment Code` | Code | 10 | Equipment needed for handling, such as a forklift |
| `Subc. Purchase Line Type` | Enum |  | Subcontracting type of the purchase line; added by Subcontracting |
| `Transfer WIP Item` | Boolean |  | Transfer of work in process; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Destination Type = Vendor |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Destination Type = Customer |
| `Destination No.` | [`Location`](08-stok.md#location) | Matches Code; when Destination Type = Location |
| `Destination No.` | [`Item`](08-stok.md#item) | Matches No.; when Destination Type = Item |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Destination Type = Sales Order |
| `Destination No.` | [`Family`](10-uretim.md#family) | Matches No.; when Destination Type = Family |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; Zone Code = Zone Code; when Action Type ≠ Take |
| `Bin Code` | [`Bin Content`](#bin-content) | Matches Bin Code; Location Code = Location Code; Zone Code = Zone Code; when Action Type = Take |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Matches Code |

## Registered Invt. Movement Hdr.

Registered inventory movement headers

> Table number 7344. SQL name: `[COMPANY NAME$Registered Invt_ Movement Hdr_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Registered Invt_ Movement Hdr_]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Assignment Date` | Date |  | Date assigned |
| `Assignment Time` | Time |  | Time assigned |
| `Registering Date` | Date |  | Date registered in the warehouse |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Warehouse Comment Line |
| `Invt. Movement No.` | Code | 20 | Inventory movement number |
| `No. Printed` | Integer |  | Number of times printed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Destination Type` | Enum |  | Destination type (0 blank, 1 Customer, 2 Vendor, 3 Location, 4 Item, 5 Family, 6 Sales Order) |
| `Destination No.` | Code | 20 | Customer, vendor or location the goods go to |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `External Document No.2` | Code | 35 | Second external document number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | Matches the key; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Source No.` | [`Purch. Rcpt. Header`](06-satinalma.md#purch-rcpt-header) | Matches No.; No. = Source No.; when Source Type = 120 |
| `Source No.` | [`Sales Shipment Header`](05-satis.md#sales-shipment-header) | Matches No.; No. = Source No.; when Source Type = 110 |
| `Source No.` | [`Return Shipment Header`](06-satinalma.md#return-shipment-header) | Matches No.; No. = Source No.; when Source Type = 6650 |
| `Source No.` | [`Return Receipt Header`](05-satis.md#return-receipt-header) | Matches No.; No. = Source No.; when Source Type = 6660 |
| `Source No.` | [`Transfer Shipment Header`](08-stok.md#transfer-shipment-header) | Matches No.; No. = Source No.; when Source Type = 5744 |
| `Source No.` | [`Transfer Receipt Header`](08-stok.md#transfer-receipt-header) | Matches No.; No. = Source No.; when Source Type = 5746 |
| `Source No.` | [`Assembly Header`](10-uretim.md#assembly-header) | Matches No.; No. = Source No.; when Source Type = 900 |
| `Source No.` | [`Production Order`](10-uretim.md#production-order) | Matches No.; No. = Source No.; when Source Type = 5405 |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Destination Type = Vendor |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Destination Type = Customer |
| `Destination No.` | [`Location`](08-stok.md#location) | Matches Code; when Destination Type = Location |
| `Destination No.` | [`Item`](08-stok.md#item) | Matches No.; when Destination Type = Item |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Destination Type = Sales Order |
| `Destination No.` | [`Family`](10-uretim.md#family) | Matches No.; when Destination Type = Family |

## Registered Invt. Movement Line

Registered inventory movement lines

> Table number 7345. SQL name: `[COMPANY NAME$Registered Invt_ Movement Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Registered Invt_ Movement Line]` in NAV (if that version has it).

**Primary key:** `No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Source Line No.` | Integer |  | Line number in the source |
| `Source Subline No.` | Integer |  | Subline number in the source |
| `Source Document` | Enum |  | Source document (0 blank, 1 Sales Order, 4 Sales Return Order, 5 Purchase Order, 8 Purchase Return Order, 9 Inbound Transfer, 10 Outbound Transfer, 11 Prod. Consumption, 12 Prod. Output, 18 Service Order, 20 Assembly Consumption, 21 Assembly Order, 22 Project Usage) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Sorting Sequence No.` | Integer |  | Sorting number |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Qty. (Base)` | Decimal |  | Quantity (in base unit) |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Destination Type` | Enum |  | Destination type (0 blank, 1 Customer, 2 Vendor, 3 Location, 4 Item, 5 Family, 6 Sales Order) |
| `Destination No.` | Code | 20 | Customer, vendor or location the goods go to |
| `Whse. Activity No.` | Code | 20 | Number of the warehouse activity |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Expiration Date` | Date |  | End date or expiration date |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Action Type` | Enum |  | Type of transaction or action (0 blank, 1 Take, 2 Place) |
| `Special Equipment Code` | Code | 10 | Equipment needed for handling, such as a forklift |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Destination Type = Vendor |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Destination Type = Customer |
| `Destination No.` | [`Location`](08-stok.md#location) | Matches Code; when Destination Type = Location |
| `Destination No.` | [`Item`](08-stok.md#item) | Matches No.; when Destination Type = Item |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Destination Type = Sales Order |
| `Destination No.` | [`Family`](10-uretim.md#family) | Matches No.; when Destination Type = Family |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code; Zone Code = Zone Code; when Action Type ≠ Take |
| `Bin Code` | [`Bin Content`](#bin-content) | Matches Bin Code; Location Code = Location Code; when Action Type = Take |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Matches Code |

## Put-away Template Header

Put-away templates

> Table number 7307. SQL name: `[COMPANY NAME$Put-away Template Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Put-away Template Header]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Put-away Template Line

Bin search rules of a put-away template

> Table number 7308. SQL name: `[COMPANY NAME$Put-away Template Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Put-away Template Line]` in NAV (if that version has it).

**Primary key:** `Put-away Template Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Put-away Template Code` | Code | 10 | Rules for choosing the put-away bin |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Find Fixed Bin` | Boolean |  | Look for a fixed bin |
| `Find Floating Bin` | Boolean |  | Look for a floating bin |
| `Find Same Item` | Boolean |  | Look for a bin that holds the same item |
| `Find Unit of Measure Match` | Boolean |  | Look for a bin with the same unit of measure |
| `Find Bin w. Less than Min. Qty` | Boolean |  | Look for a bin below its minimum quantity |
| `Find Empty Bin` | Boolean |  | Look for an empty bin |

## Item Identifier

Item identifiers scanned on handheld terminals

> Table number 7704. SQL name: `[COMPANY NAME$Item Identifier$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Identifier]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |

## Whse. Cross-Dock Opportunity

Cross-dock opportunities: documents inbound goods can be shipped to directly

> Table number 5768. SQL name: `[COMPANY NAME$Whse_ Cross-Dock Opportunity$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Whse_ Cross-Dock Opportunity]` in NAV (if that version has it).

**Primary key:** `Source Template Name, Source Name/No., Source Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Source Template Name` | Code | 10 | Template of the source worksheet |
| `Source Name/No.` | Code | 20 | Source name or number |
| `Source Line No.` | Integer |  | Line number in the source |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `From Source Type` | Integer |  | Source type of the inbound goods (table number) |
| `From Source Subtype` | Option |  | Source subtype of the inbound goods |
| `From Source No.` | Code | 20 | Document number of the inbound goods |
| `From Source Line No.` | Integer |  | Document line number of the inbound goods |
| `From Source Subline No.` | Integer |  | Subline number of the inbound goods |
| `From Source Document` | Option |  | Source document of the inbound goods |
| `To Source Type` | Integer |  | Source type of the demand (table number) |
| `To Source Subtype` | Option |  | Source subtype of the demand |
| `To Source No.` | Code | 20 | Document number of the demand |
| `To Source Line No.` | Integer |  | Document line number of the demand |
| `To Source Subline No.` | Integer |  | Subline number of the demand |
| `To Source Document` | Option |  | Source document of the demand |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Qty. Needed` | Decimal |  | Quantity needed |
| `Qty. Needed (Base)` | Decimal |  | Quantity needed (in base unit) |
| `Qty. to Cross-Dock` | Decimal |  | Quantity to cross-dock |
| `Qty. to Cross-Dock (Base)` | Decimal |  | Quantity to cross-dock (in base unit) |
| `Qty. Cross-Docked (Base)` | Decimal |  | Quantity cross-docked (in base unit); FlowField, not in SQL, calculated from Whse. Cross-Dock Opportunity |
| `Total Qty. Needed (Base)` | Decimal |  | Total quantity needed (in base unit); FlowField, not in SQL, calculated from Whse. Cross-Dock Opportunity |
| `Reserved Quantity` | Decimal |  | Reserved quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `To-Src. Unit of Measure Code` | Code | 10 | Unit of measure code of the demand |
| `To-Src. Qty. per Unit of Meas.` | Decimal |  | Base quantity in the unit of measure of the demand |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Pick Qty.` | Decimal |  | Pick quantity |
| `Pick Qty. (Base)` | Decimal |  | Pick quantity (in base unit) |
| `Picked Qty.` | Decimal |  | Quantity picked |
| `Picked Qty. (Base)` | Decimal |  | Quantity picked (in base unit) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `To-Src. Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |

## Warehouse Comment Line

Comments on warehouse documents

> Table number 5770. SQL name: `[COMPANY NAME$Warehouse Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Comment Line]` in NAV (if that version has it).

**Primary key:** `Table Name, Type, No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Name` | Option |  | Name of the table referred to (0 Whse. Activity Header, 1 Whse. Receipt, 2 Whse. Shipment, 3 Internal Put-away, 4 Internal Pick, 5 Rgstrd. Whse. Activity Header, 6 Posted Whse. Receipt, 7 Posted Whse. Shipment, 8 Posted Invt. Put-Away, 9 Posted Invt. Pick, 10 Registered Invt. Movement, 11 Internal Movement) |
| `Type` | Enum |  | Kind of record (0 blank, 1 Put-away, 2 Pick, 3 Movement, 4 Invt. Put-away, 5 Invt. Pick, 6 Invt. Movement) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

## Warehouse Source Filter

Saved filters that select sources for a warehouse document

> Table number 5771. SQL name: `[COMPANY NAME$Warehouse Source Filter$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Source Filter]` in NAV (if that version has it).

**Primary key:** `Type, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Item No. Filter` | Code | 100 | Filter on item number |
| `Variant Code Filter` | Code | 100 | Filter on variant code |
| `Unit of Measure Filter` | Code | 100 | Filter on unit of measure |
| `Sell-to Customer No. Filter` | Code | 100 | Sell-to customer: filter on customer number |
| `Buy-from Vendor No. Filter` | Code | 100 | Buy-from vendor: filter on vendor number |
| `Customer No. Filter` | Code | 100 | Filter on customer number |
| `Planned Delivery Date Filter` | Date |  | Filter on planned delivery date; FlowFilter, not in SQL |
| `Shipment Method Code Filter` | Code | 100 | Filter on shipment method code |
| `Shipping Agent Code Filter` | Code | 100 | Filter on shipping agent code |
| `Shipping Advice Filter` | Code | 100 | Filter on shipping advice (partial or complete) |
| `Do Not Fill Qty. to Handle` | Boolean |  | Do not fill in the quantity to handle |
| `Show Filter Request` | Boolean |  | Show the filter window |
| `Shipping Agent Service Filter` | Code | 100 | Filter on shipping agent services |
| `In-Transit Code Filter` | Code | 100 | Filter on in-transit location code |
| `Transfer-from Code Filter` | Code | 100 | Transfer-from location: filter on location code |
| `Transfer-to Code Filter` | Code | 100 | Transfer-to location: filter on location code |
| `Planned Shipment Date Filter` | Date |  | Filter on planned shipment date; FlowFilter, not in SQL |
| `Planned Receipt Date Filter` | Date |  | Filter on planned receipt date; FlowFilter, not in SQL |
| `Expected Receipt Date Filter` | Date |  | Filter on expected receipt date; FlowFilter, not in SQL |
| `Shipment Date Filter` | Date |  | Filter on shipment date; FlowFilter, not in SQL |
| `Receipt Date Filter` | Date |  | Filter on receipt date; FlowFilter, not in SQL |
| `Sales Shipment Date Filter` | Date |  | Filter on sales shipment date; FlowFilter, not in SQL |
| `Job No.` | Code | 20 | Project number |
| `Reserved From Stock` | Enum |  | Condition for being reserved from stock (0 blank, 1 None, 2 Partial, 3 Full and Partial, 4 Full) |
| `Source No. Filter` | Code | 100 | Filter on source number |
| `Source Document` | Code | 250 | Source document |
| `Type` | Option |  | Kind of record (0 Inbound, 1 Outbound) |
| `Sales Orders` | Boolean |  | Get sales orders |
| `Sales Return Orders` | Boolean |  | Get sales return orders |
| `Purchase Orders` | Boolean |  | Get purchase orders |
| `Purchase Return Orders` | Boolean |  | Get purchase return orders |
| `Inbound Transfers` | Boolean |  | Get inbound transfers |
| `Outbound Transfers` | Boolean |  | Get outbound transfers |
| `Partial` | Boolean |  | Documents that accept partial shipment |
| `Complete` | Boolean |  | Documents that require complete shipment |
| `Job Task No. Filter` | Code | 100 | Filter on project task number |
| `Planned Delivery Date` | Text | 250 | Filter on planned delivery date |
| `Planned Shipment Date` | Text | 250 | Filter on planned shipment date |
| `Planned Receipt Date` | Text | 250 | Filter on planned receipt date |
| `Expected Receipt Date` | Text | 250 | Filter on expected receipt date |
| `Shipment Date` | Text | 250 | Filter on shipment date |
| `Receipt Date` | Text | 250 | Filter on receipt date |
| `Sales Shipment Date` | Text | 250 | Sales shipment date |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Prod. Order Line No. Filter` | Text | 100 | Filter on production order line number |
| `Service Orders` | Boolean |  | Get service orders |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No. Filter` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code Filter` | [`Item Variant`](08-stok.md#item-variant) | Matches Code |
| `Unit of Measure Filter` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Sell-to Customer No. Filter` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Buy-from Vendor No. Filter` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Customer No. Filter` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Shipment Method Code Filter` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Shipping Agent Code Filter` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Filter` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code |
| `In-Transit Code Filter` | [`Location`](08-stok.md#location) | Matches Code |
| `Transfer-from Code Filter` | [`Location`](08-stok.md#location) | Matches Code |
| `Transfer-to Code Filter` | [`Location`](08-stok.md#location) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No. Filter` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Prod. Order Line No. Filter` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Prod. Order No. |

## Warehouse Reason Code

Warehouse reason codes

> Table number 7389. SQL name: `[COMPANY NAME$Warehouse Reason Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warehouse Reason Code]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Bin Creation Wksh. Template

Templates of bin creation worksheets

> Table number 7336. SQL name: `[COMPANY NAME$Bin Creation Wksh_ Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bin Creation Wksh_ Template]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Page ID` | Integer |  | Page number |
| `Type` | Option |  | Kind of record (0 Bin, 1 Bin Content) |
| `Page Caption` | Text | 250 | Page name; FlowField, not in SQL, calculated from AllObjWithCaption |

## Bin Creation Wksh. Name

Names of bin creation worksheets

> Table number 7337. SQL name: `[COMPANY NAME$Bin Creation Wksh_ Name$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bin Creation Wksh_ Name]` in NAV (if that version has it).

**Primary key:** `Worksheet Template Name, Name, Location Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Name of the worksheet template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Template Type` | Option |  | Template type (0 Put-away, 1 Pick, 2 Movement); FlowField, not in SQL, calculated from Bin Creation Wksh. Template |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Bin Creation Worksheet Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Worksheet Template Name` | [`Bin Creation Wksh. Template`](#bin-creation-wksh-template) | Matches Name |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |

## Bin Creation Worksheet Line

Lines for creating bins in bulk

> Table number 7338. SQL name: `[COMPANY NAME$Bin Creation Worksheet Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bin Creation Worksheet Line]` in NAV (if that version has it).

**Primary key:** `Worksheet Template Name, Name, Location Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Name of the worksheet template |
| `Name` | Code | 10 | Name shown for the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Option |  | Kind of record (0 Bin, 1 Bin Content) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Zone Code` | Code | 10 | Area of the warehouse |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Item No.` | Code | 20 | Number of the item card |
| `Description` | Text | 100 | Text that describes the record |
| `Bin Type Code` | Code | 10 | What the bin can be used for |
| `Warehouse Class Code` | Code | 10 | Storage class, such as cold or hazardous |
| `Block Movement` | Option |  | Blocks movement in or out (0 blank, 1 Inbound, 2 Outbound, 3 All) |
| `Min. Qty.` | Decimal |  | Smallest quantity it applies to |
| `Max. Qty.` | Decimal |  | Maximum quantity |
| `Special Equipment Code` | Code | 10 | Equipment needed for handling, such as a forklift |
| `Bin Ranking` | Integer |  | Higher-ranked bins are used first |
| `Maximum Cubage` | Decimal |  | Maximum volume |
| `Maximum Weight` | Decimal |  | Maximum weight |
| `Fixed` | Boolean |  | Fixed bin |
| `Default` | Boolean |  | Used when nothing else is chosen |
| `Cross-Dock Bin` | Boolean |  | Cross-dock bin |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Dedicated` | Boolean |  | Dedicated to a specific use |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Worksheet Template Name` | [`Bin Creation Wksh. Template`](#bin-creation-wksh-template) | Matches Name; Type = Type |
| `Name` | [`Bin Creation Wksh. Name`](#bin-creation-wksh-name) | Matches Name; Worksheet Template Name = Worksheet Template Name |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Zone Code` | [`Zone`](#zone) | Matches Code; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Matches Code; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Matches Code |
| `Warehouse Class Code` | [`Warehouse Class`](#warehouse-class) | Matches Code |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |

## ADCS User

Handheld terminal users

> Table number 7710. SQL name: `[COMPANY NAME$ADCS User$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$ADCS User]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 50 | Name shown for the record |
| `Password` | Text | 250 | Handheld terminal password |

## Miniform Header

Handheld terminal screens (miniforms)

> Table number 7700. SQL name: `[COMPANY NAME$Miniform Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Miniform Header]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 30 | Text that describes the record |
| `No. of Records in List` | Integer |  | Number of records to show in the list |
| `Form Type` | Option |  | Form type (0 Card, 1 Selection List, 2 Data List, 3 Data List Input) |
| `Start Miniform` | Boolean |  | Start miniform |
| `Handling Codeunit` | Integer |  | Number of the codeunit that handles the form |
| `Next Miniform` | Code | 20 | Next miniform |
| `XMLin` | Blob |  | Incoming XML |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Next Miniform` | [`Miniform Header`](#miniform-header) | Matches Code |

## Miniform Line

Lines of a handheld terminal screen

> Table number 7701. SQL name: `[COMPANY NAME$Miniform Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Miniform Line]` in NAV (if that version has it).

**Primary key:** `Miniform Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Miniform Code` | Code | 20 | Miniform code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Area` | Option |  | Area of the screen (0 Header, 1 Body, 2 Footer) |
| `Field Type` | Option |  | Field type (0 Text, 1 Input, 2 Output, 3 Asterisk) |
| `Table No.` | Integer |  | Number of the table referred to |
| `Field No.` | Integer |  | Number of the field in its table |
| `Text` | Text | 30 | Content of the text line |
| `Field Length` | Integer |  | Field length |
| `Call Miniform` | Code | 20 | Miniform to call |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Miniform Code` | [`Miniform Header`](#miniform-header) | Matches Code |
| `Call Miniform` | [`Miniform Header`](#miniform-header) | Matches Code |

## Miniform Function

Functions of a handheld terminal screen

> Table number 7703. SQL name: `[COMPANY NAME$Miniform Function$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Miniform Function]` in NAV (if that version has it).

**Primary key:** `Miniform Code, Function Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Miniform Code` | Code | 20 | Miniform code |
| `Function Code` | Code | 20 | Function code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Miniform Code` | [`Miniform Header`](#miniform-header) | Matches Code |
| `Function Code` | [`Miniform Function Group`](#miniform-function-group) | Matches Code |

## Miniform Function Group

Function keys on handheld terminals

> Table number 7702. SQL name: `[COMPANY NAME$Miniform Function Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Miniform Function Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 30 | Text that describes the record |
| `KeyDef` | Option |  | Key definition (0 Input, 1 Esc, 2 First, 3 Last, 4 Code, 5 PgUp, 6 PgDn, 7 LnUp, 8 LnDn, 9 Reset, 10 Register) |

## Report Selection Warehouse

Reports to use for warehouse documents

> Table number 7355. SQL name: `[COMPANY NAME$Report Selection Warehouse$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Report Selection Warehouse]` in NAV (if that version has it).

**Primary key:** `Usage, Sequence`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Usage` | Enum |  | Where it is used (0 Put-away, 1 Pick, 2 Movement, 3 Invt. Put-away, 4 Invt. Pick, 5 Invt. Movement, 6 Receipt, 7 Shipment, 8 Posted Receipt, 9 Posted Shipment) |
| `Sequence` | Code | 10 | Position in the order |
| `Report ID` | Integer |  | Report number |
| `Report Caption` | Text | 250 | Name of the report object; FlowField, not in SQL, calculated from AllObjWithCaption |
