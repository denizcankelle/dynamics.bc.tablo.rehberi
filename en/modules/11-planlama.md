# Planning and Reservations

[← Home](../README.md) · [Türkçe](../../moduller/11-planlama.md) · 18 tables

| Table | Description |
|---|---|
| [`Requisition Line`](#requisition-line) | Requisition and planning worksheet lines |
| [`Requisition Wksh. Name`](#requisition-wksh-name) | Names of requisition and planning worksheets |
| [`Req. Wksh. Template`](#req-wksh-template) | Requisition and planning worksheet templates |
| [`Planning Component`](#planning-component) | Components of a planning line |
| [`Planning Routing Line`](#planning-routing-line) | Operations of a planning line |
| [`Planning Assignment`](#planning-assignment) | Items to be replanned |
| [`Planning Error Log`](#planning-error-log) | Errors from planning runs |
| [`Untracked Planning Element`](#untracked-planning-element) | Untracked sources of a planning line |
| [`Action Message Entry`](#action-message-entry) | Action messages from order tracking |
| [`Reservation Entry`](#reservation-entry) | Reservations, tracking entries and serial/lot details of document lines |
| [`Production Forecast Name`](#production-forecast-name) | Demand forecast headers |
| [`Production Forecast Entry`](#production-forecast-entry) | Demand forecast entries |
| [`Order Promising Setup`](#order-promising-setup) | Order promising setup (single row) |
| [`Manufacturing User Template`](#manufacturing-user-template) | User settings for creating orders in order planning |
| [`Reservation Wksh. Batch`](#reservation-wksh-batch) | Reservation worksheet batches |
| [`Reservation Wksh. Line`](#reservation-wksh-line) | Reservation worksheet lines |
| [`Reservation Worksheet Log`](#reservation-worksheet-log) | Log of reservations made on the reservation worksheet |
| [`Allocation Policy`](#allocation-policy) | Rules for allocating limited stock to demand |

## Requisition Line

Requisition and planning worksheet lines

> Table number 246. SQL name: `[COMPANY NAME$Requisition Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Requisition Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Worksheet Template Name, Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Name of the worksheet template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item) |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Quantity` | Decimal |  | Number of units |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Requester ID` | Code | 50 | Requested by |
| `Confirmed` | Boolean |  | Confirmed |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Recurring Method` | Option |  | Recurring method (0 blank, 1 Fixed, 2 Variable) |
| `Expiration Date` | Date |  | End date or expiration date |
| `Recurring Frequency` | DateFormula |  | How often it is repeated, as a date formula |
| `Order Date` | Date |  | Date the order was placed |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Sales Order No.` | Code | 20 | Sales order it is linked to |
| `Sales Order Line No.` | Integer |  | Line number of the sales order |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Order Address Code` | Code | 10 | Alternative address of the vendor for orders |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Reserved Quantity` | Decimal |  | Reserved quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Purchaser Code` | Code | 20 | Purchaser responsible |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Demand Type` | Integer |  | Source type of the demand |
| `Demand Subtype` | Option |  | Subtype of the demand |
| `Demand Order No.` | Code | 20 | Order number of the demand |
| `Demand Line No.` | Integer |  | Line number of the demand |
| `Demand Ref. No.` | Integer |  | Reference number of the demand |
| `Status` | Option |  | Stage the record is in |
| `Demand Date` | Date |  | Demand date |
| `Demand Quantity` | Decimal |  | Demand quantity |
| `Demand Quantity (Base)` | Decimal |  | Demand quantity (in base unit) |
| `Needed Quantity` | Decimal |  | Quantity needed |
| `Needed Quantity (Base)` | Decimal |  | Quantity needed (in base unit) |
| `Reserve` | Boolean |  | Reserve |
| `Qty. per UOM (Demand)` | Decimal |  | Base quantity in the unit of measure of the demand |
| `Unit Of Measure Code (Demand)` | Code | 10 | Unit of measure code of the demand |
| `Supply From` | Code | 20 | Where it is supplied from |
| `Original Item No.` | Code | 20 | Original item number |
| `Original Variant Code` | Code | 10 | Original variant code |
| `Level` | Integer |  | Position in the hierarchy |
| `Demand Qty. Available` | Decimal |  | Quantity available for the demand |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Transfer-from Code` | Code | 10 | Location code the goods are taken from |
| `Transfer Shipment Date` | Date |  | Transfer shipment date |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Blanket Purch. Order Exists` | Boolean |  | Has blanket purchase orders; FlowField, not in SQL, calculated from Purchase Line |
| `Custom Sorting Order` | Code | 50 | Custom sorting |
| `MPS Order` | Boolean |  | Master production schedule order |
| `Planning Flexibility` | Enum |  | Planning flexibility (0 Unlimited, 1 None) |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Gen. Business Posting Group` | Code | 20 | General business posting group |
| `Low-Level Code` | Integer |  | Lowest level in the bill of materials |
| `Original Quantity` | Decimal |  | Original quantity |
| `Finished Quantity` | Decimal |  | Quantity produced |
| `Remaining Quantity` | Decimal |  | Quantity that is still open |
| `Original Due Date` | Date |  | Original due date |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Starting Time` | Time |  | Time of day it starts |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Ending Time` | Time |  | Time of day it ends |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Cost Amount` | Decimal |  | Total cost of the quantity |
| `Replenishment System` | Enum |  | Replenishment system (0 Purchase, 1 Prod. Order, 2 Transfer, 3 Assembly, 4 blank) |
| `Ref. Order No.` | Code | 20 | Number of the reference order |
| `Ref. Order Type` | Enum |  | Type of the reference order (0 blank, 1 Purchase, 2 Prod. Order, 3 Transfer, 4 Assembly) |
| `Ref. Order Status` | Enum |  | Status of the reference order (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Ref. Line No.` | Integer |  | Line number of the reference |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Expected Component Cost Amt.` | Decimal |  | Expected component cost; FlowField, not in SQL, calculated from Planning Component |
| `Finished Qty. (Base)` | Decimal |  | Quantity produced (in base unit) |
| `Remaining Qty. (Base)` | Decimal |  | Remaining quantity (in base unit) |
| `Related to Planning Line` | Integer |  | Linked planning line |
| `Planning Level` | Integer |  | Planning level |
| `Planning Line Origin` | Enum |  | Where the planning line came from (0 blank, 1 Action Message, 2 Planning, 3 Order Planning) |
| `Action Message` | Enum |  | Action message (0 blank, 1 New, 2 Change Qty., 3 Reschedule, 4 Resched. & Chg. Qty., 5 Cancel) |
| `Accept Action Message` | Boolean |  | Accept the action message |
| `Net Quantity (Base)` | Decimal |  | Net quantity (in base unit) |
| `Starting Date-Time` | DateTime |  | Start date and time |
| `Ending Date-Time` | DateTime |  | End date and time |
| `Order Promising ID` | Code | 20 | Number of the order promising run |
| `Order Promising Line No.` | Integer |  | Line number for order promising |
| `Order Promising Line ID` | Integer |  | Line identifier for order promising |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Operation No.` | Code | 10 | Step in the routing |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Prod. Order Line No.` | Integer |  | Production order line number |
| `Production BOM Version Code` | Code | 20 | Production BOM version code |
| `Routing Version Code` | Code | 20 | Routing version code |
| `Routing Type` | Option |  | Routing type (0 Serial, 1 Parallel) |
| `Scrap %` | Decimal |  | Share of material expected to be lost |
| `Production BOM No.` | Code | 20 | Bill of materials used in production |
| `Expected Operation Cost Amt.` | Decimal |  | Expected operation cost; FlowField, not in SQL, calculated from Planning Routing Line |
| `Subc. Standard Task Code` | Code | 10 | Standard task code (subcontracting); added by Subcontracting |
| `Base UM Qty/PL UM Qty` | Decimal |  | Ratio of the base unit quantity to the price list unit; added by Subcontracting |
| `PL UM Qty/Base UM Qty` | Decimal |  | Ratio of the price list unit quantity to the base unit; added by Subcontracting |
| `Subc. UoM for Pricelist` | Code | 10 | Unit of measure for the subcontractor price; added by Subcontracting |
| `Subc. Pricelist Cost` | Decimal |  | Cost from the subcontractor price list; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Worksheet Template Name` | [`Req. Wksh. Template`](#req-wksh-template) | Matches Name |
| `Journal Batch Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Matches Name; Worksheet Template Name = Worksheet Template Name |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Requester ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Sales Order No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No. |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Order Address Code` | [`Order Address`](03-satici.md#order-address) | Matches Code; Vendor No. = Vendor No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Unit Of Measure Code (Demand)` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Supply From` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Replenishment System = Purchase |
| `Supply From` | [`Location`](08-stok.md#location) | Matches Code; when Replenishment System = Transfer |
| `Original Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Original Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Original Item No. |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code; when Type = Item |
| `Purchasing Code` | [`Purchasing`](08-stok.md#purchasing) | Matches Code |
| `Transfer-from Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Gen. Business Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Ref. Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No.; when Ref. Order Type = Purchase |
| `Ref. Order No.` | [`Transfer Header`](08-stok.md#transfer-header) | Matches No.; No. = Ref. Order No.; when Ref. Order Type = Transfer |
| `Ref. Order No.` | [`Assembly Header`](10-uretim.md#assembly-header) | Matches No.; when Ref. Order Type = Assembly |
| `Ref. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No.; Status = Ref. Order Status; when Ref. Order Type = Prod. Order |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Prod. Order No. |
| `Production BOM Version Code` | [`Production BOM Version`](10-uretim.md#production-bom-version) | Matches Version Code; Production BOM No. = Production BOM No. |
| `Routing Version Code` | [`Routing Version`](10-uretim.md#routing-version) | Matches Version Code; Routing No. = Routing No. |
| `Production BOM No.` | [`Production BOM Header`](10-uretim.md#production-bom-header) | Matches No. |
| `Subc. Standard Task Code` | [`Standard Task`](10-uretim.md#standard-task) | Matches Code |
| `Subc. UoM for Pricelist` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## Requisition Wksh. Name

Names of requisition and planning worksheets

> Table number 245. SQL name: `[COMPANY NAME$Requisition Wksh_ Name$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Requisition Wksh_ Name]` in NAV (if that version has it).

**Primary key:** `Worksheet Template Name, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Name of the worksheet template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Template Type` | Enum |  | Template type (0 Requisition, 1 Subcontracting (Obsolete), 2 Planning, 20500 Subcontracting); FlowField, not in SQL, calculated from Req. Wksh. Template |
| `Recurring` | Boolean |  | Recurring or duplicate; FlowField, not in SQL, calculated from Req. Wksh. Template |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Requisition Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Worksheet Template Name` | [`Req. Wksh. Template`](#req-wksh-template) | Matches Name |

## Req. Wksh. Template

Requisition and planning worksheet templates

> Table number 244. SQL name: `[COMPANY NAME$Req_ Wksh_ Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Req_ Wksh_ Template]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Page ID` | Integer |  | Page number |
| `Recurring` | Boolean |  | Recurring or duplicate |
| `Page Caption` | Text | 250 | Page name; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Increment Batch Name` | Boolean |  | Increment the batch name |
| `Type` | Enum |  | Kind of record (0 Requisition, 1 Subcontracting (Obsolete), 2 Planning, 20500 Subcontracting) |

## Planning Component

Components of a planning line

> Table number 99000829. SQL name: `[COMPANY NAME$Planning Component$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Planning Component]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Worksheet Template Name, Worksheet Batch Name, Worksheet Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Name of the worksheet template |
| `Worksheet Batch Name` | Code | 10 | Name of the worksheet batch |
| `Worksheet Line No.` | Integer |  | Worksheet line number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Description` | Text | 100 | Text that describes the record |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Position` | Code | 10 | Position in the assembly |
| `Position 2` | Code | 10 | Second location |
| `Position 3` | Code | 10 | Third location |
| `Lead-Time Offset` | DateFormula |  | Days a component is needed later than the start |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Expected Quantity` | Decimal |  | Expected quantity |
| `Description 2` | Text | 50 | Second description line |
| `Flushing Method` | Enum |  | Flushing method (0 Manual, 1 Forward, 2 Backward, 3 Pick + Forward, 4 Pick + Backward, 6 Pick + Manual) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Supplied-by Line No.` | Integer |  | Number of the supplying line |
| `Planning Level Code` | Integer |  | Planning level |
| `Ref. Order Status` | Enum |  | Status of the reference order (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Ref. Order No.` | Code | 20 | Number of the reference order |
| `Ref. Order Line No.` | Integer |  | Line number of the reference order |
| `Length` | Decimal |  | Number of characters or the measured length |
| `Width` | Decimal |  | Width |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Depth` | Decimal |  | Depth |
| `Calculation Formula` | Enum |  | Formula for calculating the quantity (0 blank, 1 Length, 2 Length * Width, 3 Length * Width * Depth, 4 Weight, 5 Fixed Quantity) |
| `Quantity per` | Decimal |  | Quantity per unit |
| `Ref. Order Type` | Enum |  | Type of the reference order (0 blank, 1 Purchase, 2 Prod. Order, 3 Transfer, 4 Assembly) |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Cost Amount` | Decimal |  | Total cost of the quantity |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Due Time` | Time |  | Due time |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Direct Cost Amount` | Decimal |  | Direct cost amount |
| `Overhead Amount` | Decimal |  | Overhead amount |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Quantity` | Decimal |  | Reserved quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Expected Quantity (Base)` | Decimal |  | Expected quantity (in base unit) |
| `Original Expected Qty. (Base)` | Decimal |  | Original expected quantity (in base unit) |
| `Net Quantity (Base)` | Decimal |  | Net quantity (in base unit) |
| `Due Date-Time` | DateTime |  | Due date and time |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Critical` | Boolean |  | Critical component |
| `Planning Line Origin` | Enum |  | Where the planning line came from (0 blank, 1 Action Message, 2 Planning, 3 Order Planning) |
| `Routing Link Code` | Code | 10 | Links a component to a routing operation |
| `Scrap %` | Decimal |  | Share of material expected to be lost |
| `Component Supply Method` | Enum |  | How components are supplied to the subcontractor; added by Subcontracting |
| `Orig. Location Code` | Code | 10 | Original location code; added by Subcontracting |
| `Orig. Bin Code` | Code | 20 | Original bin code; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Worksheet Template Name` | [`Req. Wksh. Template`](#req-wksh-template) | Matches Name |
| `Worksheet Batch Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Matches Name; Worksheet Template Name = Worksheet Template Name; when Worksheet Template Name ≠ '' |
| `Worksheet Line No.` | [`Requisition Line`](#requisition-line) | Matches Line No.; Worksheet Template Name = Worksheet Template Name; Journal Batch Name = Worksheet Batch Name |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Supplied-by Line No.` | [`Requisition Line`](#requisition-line) | Matches Line No.; Worksheet Template Name = Worksheet Template Name; Journal Batch Name = Worksheet Batch Name; Line No. = Supplied-by Line No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Routing Link Code` | [`Routing Link`](10-uretim.md#routing-link) | Matches Code |
| `Orig. Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Orig. Bin Code` | [`Bin`](09-depo.md#bin) | Matches the key |

## Planning Routing Line

Operations of a planning line

> Table number 99000830. SQL name: `[COMPANY NAME$Planning Routing Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Planning Routing Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Worksheet Template Name, Worksheet Batch Name, Worksheet Line No., Operation No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Name of the worksheet template |
| `Worksheet Batch Name` | Code | 10 | Name of the worksheet batch |
| `Worksheet Line No.` | Integer |  | Worksheet line number |
| `Operation No.` | Code | 10 | Step in the routing |
| `Next Operation No.` | Code | 30 | Number of the next operation |
| `Previous Operation No.` | Code | 30 | Number of the previous operation |
| `Type` | Enum |  | Kind of record (0 Work Center, 1 Machine Center) |
| `No.` | Code | 20 | Number that identifies the record |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Work Center Group Code` | Code | 10 | Group the work center belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Setup Time` | Decimal |  | Time needed to prepare the operation |
| `Run Time` | Decimal |  | Time needed per unit or lot |
| `Wait Time` | Decimal |  | Wait time |
| `Move Time` | Decimal |  | Move time |
| `Fixed Scrap Quantity` | Decimal |  | Fixed scrap quantity |
| `Lot Size` | Decimal |  | Quantity the production times or costs are based on |
| `Scrap Factor %` | Decimal |  | Scrap percentage |
| `Setup Time Unit of Meas. Code` | Code | 10 | Unit of the setup time |
| `Run Time Unit of Meas. Code` | Code | 10 | Unit of the run time |
| `Wait Time Unit of Meas. Code` | Code | 10 | Unit of the wait time |
| `Move Time Unit of Meas. Code` | Code | 10 | Unit of the move time |
| `Description 2` | Text | 50 | Second description line |
| `Minimum Process Time` | Decimal |  | Minimum processing time |
| `Maximum Process Time` | Decimal |  | Maximum processing time |
| `Concurrent Capacities` | Decimal |  | Number of concurrent capacities |
| `Send-Ahead Quantity` | Decimal |  | Send-ahead quantity |
| `Routing Link Code` | Code | 10 | Links a component to a routing operation |
| `Standard Task Code` | Code | 10 | Standard task the operation is based on |
| `Unit Cost per` | Decimal |  | Cost per unit |
| `Recalculate` | Boolean |  | To be recalculated |
| `Sequence No.(Forward)` | Integer |  | Forward sequence number |
| `Sequence No.(Backward)` | Integer |  | Backward sequence number |
| `Fixed Scrap Qty. (Accum.)` | Decimal |  | Accumulated fixed scrap quantity |
| `Scrap Factor % (Accumulated)` | Decimal |  | Accumulated scrap percentage |
| `Sequence No. (Actual)` | Integer |  | Sequence number (actual) |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Output Quantity` | Decimal |  | Output quantity |
| `Starting Time` | Time |  | Time of day it starts |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Time` | Time |  | Time of day it ends |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Unit Cost Calculation` | Enum |  | Account for unit cost (0 Time, 1 Units) |
| `Input Quantity` | Decimal |  | Input quantity |
| `Critical Path` | Boolean |  | Critical path |
| `Starting Date-Time` | DateTime |  | Start date and time |
| `Ending Date-Time` | DateTime |  | End date and time |
| `Expected Operation Cost Amt.` | Decimal |  | Expected operation cost |
| `Expected Capacity Ovhd. Cost` | Decimal |  | Expected capacity overhead cost |
| `Expected Capacity Need` | Decimal |  | Expected capacity need |
| `Transfer WIP Item` | Boolean |  | Transfer of work in process; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Worksheet Template Name` | [`Req. Wksh. Template`](#req-wksh-template) | Matches Name |
| `Worksheet Batch Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Matches Name; Worksheet Template Name = Worksheet Template Name; when Worksheet Template Name ≠ '' |
| `Worksheet Line No.` | [`Requisition Line`](#requisition-line) | Matches Line No.; Worksheet Template Name = Worksheet Template Name; Journal Batch Name = Worksheet Batch Name |
| `No.` | [`Work Center`](10-uretim.md#work-center) | Matches No.; when Type = Work Center |
| `No.` | [`Machine Center`](10-uretim.md#machine-center) | Matches No.; when Type = Machine Center |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Work Center Group Code` | [`Work Center Group`](10-uretim.md#work-center-group) | Matches Code |
| `Setup Time Unit of Meas. Code` | [`Capacity Unit of Measure`](10-uretim.md#capacity-unit-of-measure) | Matches Code |
| `Run Time Unit of Meas. Code` | [`Capacity Unit of Measure`](10-uretim.md#capacity-unit-of-measure) | Matches Code |
| `Wait Time Unit of Meas. Code` | [`Capacity Unit of Measure`](10-uretim.md#capacity-unit-of-measure) | Matches Code |
| `Move Time Unit of Meas. Code` | [`Capacity Unit of Measure`](10-uretim.md#capacity-unit-of-measure) | Matches Code |
| `Routing Link Code` | [`Routing Link`](10-uretim.md#routing-link) | Matches Code |
| `Standard Task Code` | [`Standard Task`](10-uretim.md#standard-task) | Matches Code |

## Planning Assignment

Items to be replanned

> Table number 99000850. SQL name: `[COMPANY NAME$Planning Assignment$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Planning Assignment]` in NAV (if that version has it).

**Primary key:** `Item No., Variant Code, Location Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Latest Date` | Date |  | Latest date |
| `Inactive` | Boolean |  | Not in use at the moment |
| `Action Msg. Response Planning` | Boolean |  | Included in action message planning |
| `Net Change Planning` | Boolean |  | Included in net change planning |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |

## Planning Error Log

Errors from planning runs

> Table number 5430. SQL name: `[COMPANY NAME$Planning Error Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Planning Error Log]` in NAV (if that version has it).

**Primary key:** `Worksheet Template Name, Journal Batch Name, Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Name of the worksheet template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Item No.` | Code | 20 | Number of the item card |
| `Error Description` | Text | 250 | Error description |
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Position` | Text | 250 | Location of the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Worksheet Template Name` | [`Req. Wksh. Template`](#req-wksh-template) | Matches Name |
| `Journal Batch Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Matches Name; Worksheet Template Name = Worksheet Template Name |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |

## Untracked Planning Element

Untracked sources of a planning line

> Table number 99000855. SQL name: `[COMPANY NAME$Untracked Planning Element$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Untracked Planning Element]` in NAV (if that version has it).

**Primary key:** `Worksheet Template Name, Worksheet Batch Name, Worksheet Line No., Track Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Name of the worksheet template |
| `Worksheet Batch Name` | Code | 10 | Name of the worksheet batch |
| `Worksheet Line No.` | Integer |  | Worksheet line number |
| `Track Line No.` | Integer |  | Tracking line number |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source ID` | Code | 20 | Number of the source document |
| `Parameter Value` | Decimal |  | Parameter value |
| `Untracked Quantity` | Decimal |  | Untracked quantity |
| `Track Quantity From` | Decimal |  | Start of the tracked quantity |
| `Track Quantity To` | Decimal |  | End of the tracked quantity |
| `Source` | Text | 200 | Where the data comes from |
| `Warning Level` | Option |  | Warning level (0 blank, 1 Emergency, 2 Exception, 3 Attention) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Worksheet Template Name` | [`Req. Wksh. Template`](#req-wksh-template) | Matches Name |
| `Worksheet Batch Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Matches Name; Worksheet Template Name = Worksheet Template Name |
| `Worksheet Line No.` | [`Requisition Line`](#requisition-line) | Matches Line No.; Worksheet Template Name = Worksheet Template Name; Journal Batch Name = Worksheet Batch Name |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No.; Code = Variant Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |

## Action Message Entry

Action messages from order tracking

> Table number 99000849. SQL name: `[COMPANY NAME$Action Message Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Action Message Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Type` | Enum |  | Kind of record (0 blank, 1 New, 2 Change Qty., 3 Reschedule, 4 Resched. & Chg. Qty., 5 Cancel) |
| `Reservation Entry` | Integer |  | Reservation entry |
| `Quantity` | Decimal |  | Number of units |
| `New Date` | Date |  | New date |
| `Calculation` | Option |  | Calculation (0 Sum, 1 None) |
| `Suppressed Action Msg.` | Boolean |  | Undisplayed action message |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source ID` | Code | 20 | Number of the source document |
| `Source Batch Name` | Code | 10 | Name of the source batch |
| `Source Prod. Order Line` | Integer |  | Source production order line |
| `Source Ref. No.` | Integer |  | Line number in the source |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Item No.` | Code | 20 | Number of the item card |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Reservation Entry` | [`Reservation Entry`](#reservation-entry) | Matches Entry No. |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |

## Reservation Entry

Reservations, tracking entries and serial/lot details of document lines

> Table number 337. SQL name: `[COMPANY NAME$Reservation Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reservation Entry]` in NAV (if that version has it).

> Serial and lot numbers of unposted documents are kept here too. Find the source document by `Source Type` (table number), `Source Subtype` and `Source ID`.

**Primary key:** `Entry No., Positive`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Item No.` | Code | 20 | Number of the item card |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Reservation Status` | Enum |  | Reservation status (0 Reservation, 1 Tracking, 2 Surplus, 3 Prospect) |
| `Description` | Text | 100 | Text that describes the record |
| `Creation Date` | Date |  | Date created |
| `Transferred from Entry No.` | Integer |  | Entry number it was transferred to |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source ID` | Code | 20 | Number of the source document |
| `Source Batch Name` | Code | 10 | Name of the source batch |
| `Source Prod. Order Line` | Integer |  | Source production order line |
| `Source Ref. No.` | Integer |  | Line number in the source |
| `Item Ledger Entry No.` | Integer |  | Item ledger entry it belongs to |
| `Expected Receipt Date` | Date |  | Date the goods are expected to arrive |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Created By` | Code | 50 | User who created it |
| `Changed By` | Code | 50 | User who made the change |
| `Positive` | Boolean |  | Whether the amount is positive |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Quantity` | Decimal |  | Number of units |
| `Action Message Adjustment` | Decimal |  | Adjustment for action messages; FlowField, not in SQL, calculated from Action Message Entry |
| `Binding` | Enum |  | Commitment type (0 blank, 1 Order-to-Order) |
| `Suppressed Action Msg.` | Boolean |  | Undisplayed action message |
| `Planning Flexibility` | Enum |  | Planning flexibility (0 Unlimited, 1 None) |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Expiration Date` | Date |  | End date or expiration date |
| `Qty. to Handle (Base)` | Decimal |  | Quantity to handle (in base unit) |
| `Qty. to Invoice (Base)` | Decimal |  | Quantity to invoice (in base unit) |
| `Quantity Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `New Serial No.` | Code | 50 | Serial number after reclassification |
| `New Lot No.` | Code | 50 | Lot number after reclassification |
| `Disallow Cancellation` | Boolean |  | Do not allow cancellation |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Appl.-from Item Entry` | Integer |  | Number of the source item entry (for the cost on returns) |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `New Expiration Date` | Date |  | New expiration date |
| `Item Tracking` | Enum |  | Type of tracking (0 None, 1 Lot No., 2 Lot and Serial No., 3 Serial No., 4 Package No., 5 Lot and Package No., 6 Serial and Package No., 7 Lot and Serial and Package No.) |
| `Untracked Surplus` | Boolean |  | Untracked surplus |
| `Package No.` | Code | 50 | Package used in item tracking |
| `New Package No.` | Code | 50 | Package number after reclassification |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Transferred from Entry No.` | [`Reservation Entry`](#reservation-entry) | Matches the key |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Matches Entry No. |
| `Created By` | [`User`](30-platform.md#user) | Matches User Name |
| `Changed By` | [`User`](30-platform.md#user) | Matches User Name |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |

## Production Forecast Name

Demand forecast headers

> Table number 99000851. SQL name: `[COMPANY NAME$Production Forecast Name$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Production Forecast Name]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `View By` | Enum |  | Period to view by (0 Day, 1 Week, 2 Month, 3 Quarter, 4 Year, 5 Accounting Period) |
| `Forecast Type` | Enum |  | Forecast type (0 Sales Item, 1 Component, 2 Both) |
| `Location Filter` | Blob |  | Filter on locations |
| `Variant Filter` | Blob |  | Filter on variants |
| `Item Filter` | Blob |  | Filter on items |
| `Forecast By Locations` | Boolean |  | Forecast by location |
| `Forecast By Variants` | Boolean |  | Forecast by variant |
| `Quantity Type` | Enum |  | Quantity type (0 Net Change, 1 Balance at Date) |
| `Date Filter` | Text | 1024 | Date filter (text, stored) |

## Production Forecast Entry

Demand forecast entries

> Table number 99000852. SQL name: `[COMPANY NAME$Production Forecast Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Production Forecast Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Production Forecast Name` | Code | 10 | Production forecast name |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Item No.` | Code | 20 | Number of the item card |
| `Forecast Date` | Date |  | Forecast date |
| `Forecast Quantity` | Decimal |  | Forecast quantity |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Forecast Quantity (Base)` | Decimal |  | Forecast quantity (in base unit) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Component Forecast` | Boolean |  | Component forecast |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Production Forecast Name` | [`Production Forecast Name`](#production-forecast-name) | Matches Name |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |

## Order Promising Setup

Order promising setup (single row)

> Table number 99000875. SQL name: `[COMPANY NAME$Order Promising Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Order Promising Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Offset (Time)` | DateFormula |  | Duration offset |
| `Order Promising Nos.` | Code | 20 | Number series for order promising |
| `Order Promising Template` | Code | 10 | Template for order promising |
| `Order Promising Worksheet` | Code | 10 | Order promising worksheet |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Order Promising Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Order Promising Template` | [`Req. Wksh. Template`](#req-wksh-template) | Matches Name |
| `Order Promising Worksheet` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Matches Name; Worksheet Template Name = Order Promising Template |

## Manufacturing User Template

User settings for creating orders in order planning

> Table number 5525. SQL name: `[COMPANY NAME$Manufacturing User Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Manufacturing User Template]` in NAV (if that version has it).

**Primary key:** `User ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Create Purchase Order` | Enum |  | How the purchase order is created (0 blank, 1 Make Purch. Orders, 2 Make Purch. Orders & Print, 3 Copy to Req. Wksh) |
| `Create Production Order` | Enum |  | How the production order is created (0 blank, 1 Planned, 2 Firm Planned, 3 Firm Planned & Print, 4 Copy to Planning Worksheet, 5 Released, 6 Released & Print) |
| `Create Transfer Order` | Enum |  | How the transfer order is created (0 blank, 1 Make Trans. Orders, 2 Make Trans. Order & Print, 3 Copy to Req. Wksh) |
| `Create Assembly Order` | Enum |  | How the assembly order is created (0 blank, 1 Make Assembly Orders, 2 Make Assembly Orders & Print) |
| `Purchase Req. Wksh. Template` | Code | 10 | Template of the requisition worksheet |
| `Purchase Wksh. Name` | Code | 10 | Name of the requisition worksheet |
| `Prod. Req. Wksh. Template` | Code | 10 | Template of the production requisition worksheet |
| `Prod. Wksh. Name` | Code | 10 | Name of the production requisition worksheet |
| `Transfer Req. Wksh. Template` | Code | 10 | Template of the transfer requisition worksheet |
| `Transfer Wksh. Name` | Code | 10 | Name of the transfer requisition worksheet |
| `Make Orders` | Option |  | Which orders to create (0 The Active Line, 1 The Active Order, 2 All Lines) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Purchase Req. Wksh. Template` | [`Req. Wksh. Template`](#req-wksh-template) | Matches Name |
| `Purchase Wksh. Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Matches Name; Worksheet Template Name = Purchase Req. Wksh. Template |
| `Prod. Req. Wksh. Template` | [`Req. Wksh. Template`](#req-wksh-template) | Matches Name |
| `Prod. Wksh. Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Matches Name; Worksheet Template Name = Prod. Req. Wksh. Template |
| `Transfer Req. Wksh. Template` | [`Req. Wksh. Template`](#req-wksh-template) | Matches Name |
| `Transfer Wksh. Name` | [`Requisition Wksh. Name`](#requisition-wksh-name) | Matches Name; Worksheet Template Name = Transfer Req. Wksh. Template |

## Reservation Wksh. Batch

Reservation worksheet batches

> Table number 345. SQL name: `[COMPANY NAME$Reservation Wksh_ Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reservation Wksh_ Batch]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Demand Type` | Enum |  | Source type of the demand (0 All, 1 Sales Orders, 2 Transfer Orders, 3 Service Orders, 4 Project Usage, 5 Production Components, 6 Assembly Components) |
| `Start Date Formula` | DateFormula |  | Starting date formula |
| `End Date Formula` | DateFormula |  | Ending date formula |
| `Item Filter` | Blob |  | Filter on items |
| `Variant Filter` | Blob |  | Filter on variants |
| `Location Filter` | Blob |  | Filter on locations |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Reservation Wksh. Line |

## Reservation Wksh. Line

Reservation worksheet lines

> Table number 346. SQL name: `[COMPANY NAME$Reservation Wksh_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reservation Wksh_ Line]` in NAV (if that version has it).

**Primary key:** `Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Integer |  | Source subtype (document type) |
| `Source ID` | Code | 20 | Number of the source document |
| `Source Batch Name` | Code | 10 | Name of the source batch |
| `Source Prod. Order Line` | Integer |  | Source production order line |
| `Source Ref. No.` | Integer |  | Line number in the source |
| `Record ID` | RecordId |  | RecordID of the record |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name |
| `Priority` | Integer |  | Order of importance |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 100 | Second description line |
| `Demand Date` | Date |  | Demand date |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Remaining Qty. to Reserve` | Decimal |  | Quantity still to be reserved |
| `Rem. Qty. to Reserve (Base)` | Decimal |  | Quantity still to be reserved (in base unit) |
| `Qty. to Reserve` | Decimal |  | Quantity to reserve |
| `Qty. to Reserve (Base)` | Decimal |  | Quantity to reserve (in base unit) |
| `Available Qty. to Reserve` | Decimal |  | Quantity that can be reserved |
| `Avail. Qty. to Reserve (Base)` | Decimal |  | Quantity that can be reserved (in base unit) |
| `Qty. in Stock` | Decimal |  | Quantity in stock |
| `Qty. in Stock (Base)` | Decimal |  | Quantity in stock (in base unit) |
| `Qty. Reserved in Stock` | Decimal |  | Quantity reserved from stock |
| `Qty. Reserv. in Stock (Base)` | Decimal |  | Quantity reserved from stock (in base unit) |
| `Qty. in Whse. Handling` | Decimal |  | Quantity in the warehouse activity |
| `Qty. in Whse. Handling (Base)` | Decimal |  | Quantity in the warehouse activity (in base unit) |
| `Accept` | Boolean |  | Accept |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Package No.` | Code | 50 | Package used in item tracking |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Batch Name` | [`Reservation Wksh. Batch`](#reservation-wksh-batch) | Matches Name |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |

## Reservation Worksheet Log

Log of reservations made on the reservation worksheet

> Table number 359. SQL name: `[COMPANY NAME$Reservation Worksheet Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reservation Worksheet Log]` in NAV (if that version has it).

**Primary key:** `Journal Batch Name, Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Record ID` | RecordId |  | RecordID of the record |
| `Quantity` | Decimal |  | Number of units |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Batch Name` | [`Reservation Wksh. Batch`](#reservation-wksh-batch) | Matches Name |

## Allocation Policy

Rules for allocating limited stock to demand

> Table number 387. SQL name: `[COMPANY NAME$Allocation Policy$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Allocation Policy]` in NAV (if that version has it).

**Primary key:** `Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Batch Name` | Text | 10 | Name of the journal batch |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Allocation Rule` | Enum |  | Allocation rule (0 blank, 1 Basic (No Conflicts), 2 Equally, 3 By Customer Priority) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Batch Name` | [`Reservation Wksh. Batch`](#reservation-wksh-batch) | Matches Name |
