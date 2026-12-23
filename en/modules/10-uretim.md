# Production and Assembly

[← Home](../README.md) · [Türkçe](../../moduller/10-uretim.md) · 57 tables

| Table | Description |
|---|---|
| [`Production Order`](#production-order) | Production orders |
| [`Prod. Order Line`](#prod-order-line) | Production order lines (items to be produced) |
| [`Prod. Order Component`](#prod-order-component) | Production order components (raw materials needed) |
| [`Prod. Order Routing Line`](#prod-order-routing-line) | Operations of a production order |
| [`Prod. Order Capacity Need`](#prod-order-capacity-need) | Capacity need of production orders |
| [`Prod. Order Comment Line`](#prod-order-comment-line) | Production order comments |
| [`Production BOM Header`](#production-bom-header) | Production BOM headers (recipes) |
| [`Production BOM Line`](#production-bom-line) | Production BOM lines (components) |
| [`Production BOM Version`](#production-bom-version) | Production BOM versions |
| [`Routing Header`](#routing-header) | Routing headers |
| [`Routing Line`](#routing-line) | Routing operations |
| [`Routing Version`](#routing-version) | Routing versions |
| [`Routing Link`](#routing-link) | Codes that link components to routing operations |
| [`Work Center`](#work-center) | Work centers |
| [`Work Center Group`](#work-center-group) | Work center groups |
| [`Machine Center`](#machine-center) | Machine centers |
| [`Capacity Ledger Entry`](#capacity-ledger-entry) | Capacity ledger entries (run, stop, output) |
| [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Capacity units of measure |
| [`Calendar Entry`](#calendar-entry) | Calendar entries of work and machine centers |
| [`Calendar Absence Entry`](#calendar-absence-entry) | Absences recorded in the calendar |
| [`Shop Calendar`](#shop-calendar) | Shop calendars |
| [`Shop Calendar Working Days`](#shop-calendar-working-days) | Working days of a shop calendar |
| [`Shop Calendar Holiday`](#shop-calendar-holiday) | Holidays of a shop calendar |
| [`Work Shift`](#work-shift) | Work shifts |
| [`Capacity Constrained Resource`](#capacity-constrained-resource) | Work and machine centers with constrained capacity |
| [`Family`](#family) | Production families (items produced together) |
| [`Family Line`](#family-line) | Items of a production family |
| [`Standard Task`](#standard-task) | Standard tasks for operations |
| [`Scrap`](#scrap) | Scrap codes |
| [`Stop`](#stop) | Stop codes |
| [`Quality Measure`](#quality-measure) | Quality measures |
| [`Routing Quality Measure`](#routing-quality-measure) | Quality measures of routing operations |
| [`Routing Tool`](#routing-tool) | Tools of routing operations |
| [`Routing Personnel`](#routing-personnel) | Personnel of routing operations |
| [`Manufacturing Setup`](#manufacturing-setup) | Manufacturing setup (single row) |
| [`BOM Component`](#bom-component) | Components of assembly BOMs |
| [`Assembly Header`](#assembly-header) | Open assembly order headers |
| [`Assembly Line`](#assembly-line) | Open assembly order lines |
| [`Posted Assembly Header`](#posted-assembly-header) | Posted assembly order headers |
| [`Posted Assembly Line`](#posted-assembly-line) | Posted assembly order lines |
| [`Assemble-to-Order Link`](#assemble-to-order-link) | Link between a sales line and an assembly order |
| [`Assembly Setup`](#assembly-setup) | Assembly setup (single row) |
| [`Prod. Order Comp. Cmt Line`](#prod-order-comp-cmt-line) | Comments on production order components |
| [`Prod. Order Rtng Comment Line`](#prod-order-rtng-comment-line) | Comments on production order operations |
| [`Prod. Order Routing Personnel`](#prod-order-routing-personnel) | Personnel of production order operations |
| [`Prod. Order Routing Tool`](#prod-order-routing-tool) | Tools of production order operations |
| [`Prod. Order Rtng Qlty Meas.`](#prod-order-rtng-qlty-meas) | Quality measures of production order operations |
| [`Production BOM Comment Line`](#production-bom-comment-line) | Comments on production BOM lines |
| [`Routing Comment Line`](#routing-comment-line) | Comments on routing operations |
| [`Manufacturing Comment Line`](#manufacturing-comment-line) | Comments on work centers, machine centers, BOMs and routings |
| [`Standard Task Description`](#standard-task-description) | Description texts of standard tasks |
| [`Standard Task Personnel`](#standard-task-personnel) | Personnel of standard tasks |
| [`Standard Task Tool`](#standard-task-tool) | Tools of standard tasks |
| [`Standard Task Quality Measure`](#standard-task-quality-measure) | Quality measures of standard tasks |
| [`Registered Absence`](#registered-absence) | Absences registered for work and machine centers |
| [`Assembly Comment Line`](#assembly-comment-line) | Comments on assembly orders |
| [`Posted Assemble-to-Order Link`](#posted-assemble-to-order-link) | Link between a posted sales line and a posted assembly |

## Production Order

Production orders

> Table number 5405. SQL name: `[COMPANY NAME$Production Order$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Production Order]` in NAV (if that version has it).

> The key is `Status` plus `No.`. When the status changes, the record is written again under the new status.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Status, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Status` | Enum |  | Stage the record is in (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `No.` | Code | 20 | Production order number |
| `Description` | Text | 100 | Text that describes the record |
| `Search Description` | Code | 100 | Alternative description used when searching |
| `Description 2` | Text | 50 | Second description line |
| `Creation Date` | Date |  | Date created |
| `Last Date Modified` | Date |  | Date last changed |
| `Source Type` | Enum |  | Type of record it comes from (0 Item, 1 Family, 2 Sales Header) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Prod. Order Comment Line |
| `Starting Time` | Time |  | Time of day it starts |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Time` | Time |  | Time of day it ends |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Finished Date` | Date |  | Date it was finished |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Replan Ref. No.` | Code | 20 | Number of the replanned reference |
| `Replan Ref. Status` | Enum |  | Status of the replanned reference (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Low-Level Code` | Integer |  | Lowest level in the bill of materials |
| `Quantity` | Decimal |  | Number of units |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Cost Amount` | Decimal |  | Total cost of the quantity |
| `Work Center Filter` | Code | 20 | Filter on work centers; FlowFilter, not in SQL |
| `Capacity Type Filter` | Enum |  | Filter on capacity type (work center or machine center) (0 Work Center, 1 Machine Center); FlowFilter, not in SQL |
| `Capacity No. Filter` | Code | 20 | Filter on capacity number; FlowFilter, not in SQL |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Expected Operation Cost Amt.` | Decimal |  | Expected operation cost; FlowField, not in SQL, calculated from Prod. Order Routing Line |
| `Expected Component Cost Amt.` | Decimal |  | Expected component cost; FlowField, not in SQL, calculated from Prod. Order Component |
| `Actual Time Used` | Decimal |  | Actual time; FlowField, not in SQL, calculated from Capacity Ledger Entry |
| `Allocated Capacity Need` | Decimal |  | Allocated capacity need; FlowField, not in SQL, calculated from Prod. Order Capacity Need |
| `Expected Capacity Need` | Decimal |  | Expected capacity need; FlowField, not in SQL, calculated from Prod. Order Capacity Need |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Planned Order No.` | Code | 20 | Planned order number |
| `Firm Planned Order No.` | Code | 20 | Number of the firm planned order |
| `Simulated Order No.` | Code | 20 | Number of the simulated order |
| `Expected Material Ovhd. Cost` | Decimal |  | Expected material overhead cost; FlowField, not in SQL, calculated from Prod. Order Component |
| `Expected Capacity Ovhd. Cost` | Decimal |  | Expected capacity overhead cost; FlowField, not in SQL, calculated from Prod. Order Routing Line |
| `Inventory Adjmt. Entry Exists` | Boolean |  | Has item adjustment entries; FlowField, not in SQL, calculated from Production |
| `Starting Date-Time` | DateTime |  | Start date and time |
| `Ending Date-Time` | DateTime |  | End date and time |
| `Document Put-away Status` | Option |  | Put-away status of the document (0 blank, 1 Partially Put Away, 2 Completely Put Away) |
| `Reopened` | Boolean |  | Reopened |
| `Manual Scheduling` | Boolean |  | Manual scheduling |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Completely Picked` | Boolean |  | Everything on the line has been picked; FlowField, not in SQL, calculated from Prod. Order Component |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Sustainability Lines Exist` | Boolean |  | Has sustainability lines; FlowField, not in SQL, calculated from Prod. Order Line; added by Sustainability |
| `Created from Purch. Order` | Boolean |  | Created from a purchase order; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Production Order`](#production-order) | Matches No.; Status = Status |
| `Source No.` | [`Item`](08-stok.md#item) | Matches No.; when Source Type = Item |
| `Source No.` | [`Family`](#family) | Matches No.; when Source Type = Family |
| `Source No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Status = Simulated; when Source Type = Sales Header |
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Source No.; Code = Variant Code; when Source Type = Item |
| `Inventory Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = Source No.; when Source Type = Item |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |

## Prod. Order Line

Production order lines (items to be produced)

> Table number 5406. SQL name: `[COMPANY NAME$Prod_ Order Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Prod_ Order Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `Status, Prod. Order No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Status` | Enum |  | Stage the record is in (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Standard Task Code` | Code | 10 | Standard task the operation is based on; to be removed |
| `Quantity` | Decimal |  | Number of units |
| `Finished Quantity` | Decimal |  | Quantity produced |
| `Remaining Quantity` | Decimal |  | Quantity that is still open |
| `Scrap %` | Decimal |  | Share of material expected to be lost |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Starting Time` | Time |  | Time of day it starts |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Ending Time` | Time |  | Time of day it ends |
| `Planning Level Code` | Integer |  | Planning level |
| `Priority` | Integer |  | Order of importance |
| `Production BOM No.` | Code | 20 | Bill of materials used in production |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Cost Amount` | Decimal |  | Total cost of the quantity |
| `Reserved Quantity` | Decimal |  | Reserved quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Capacity Type Filter` | Enum |  | Filter on capacity type (work center or machine center) (0 Work Center, 1 Machine Center); FlowFilter, not in SQL |
| `Capacity No. Filter` | Code | 20 | Filter on capacity number; FlowFilter, not in SQL |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Manual Scheduling` | Boolean |  | Manual scheduling |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Finished Qty. (Base)` | Decimal |  | Quantity produced (in base unit) |
| `Remaining Qty. (Base)` | Decimal |  | Remaining quantity (in base unit) |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Expected Operation Cost Amt.` | Decimal |  | Expected operation cost; FlowField, not in SQL, calculated from Prod. Order Routing Line |
| `Total Exp. Oper. Output (Qty.)` | Decimal |  | Total expected operation output; FlowField, not in SQL, calculated from Prod. Order Line |
| `Expected Component Cost Amt.` | Decimal |  | Expected component cost; FlowField, not in SQL, calculated from Prod. Order Component |
| `Starting Date-Time` | DateTime |  | Start date and time |
| `Ending Date-Time` | DateTime |  | End date and time |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Cost Amount (ACY)` | Decimal |  | Cost amount, in additional reporting currency |
| `Unit Cost (ACY)` | Decimal |  | Unit cost, in additional reporting currency |
| `Qty. Put Away` | Decimal |  | Quantity put away |
| `Qty. Put Away (Base)` | Decimal |  | Quantity put away (in base unit) |
| `Put-away Qty.` | Decimal |  | Put-away quantity; FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Put-away Qty. (Base)` | Decimal |  | Put-away quantity (in base unit); FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Put-away Status` | Option |  | Put-away status (0 blank, 1 Partially Put Away, 2 Completely Put Away) |
| `Lot No. Filter` | Code | 50 | Filter on lot numbers; FlowFilter, not in SQL |
| `Serial No. Filter` | Code | 50 | Filter on serial numbers; FlowFilter, not in SQL |
| `Package No. Filter` | Code | 50 | Filter on package numbers; FlowFilter, not in SQL |
| `Production BOM Version Code` | Code | 20 | Production BOM version code |
| `Routing Version Code` | Code | 20 | Routing version code |
| `Routing Type` | Option |  | Routing type (0 Serial, 1 Parallel) |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `MPS Order` | Boolean |  | Master production schedule order |
| `Planning Flexibility` | Enum |  | Planning flexibility (0 Unlimited, 1 None) |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Posted Total CO2e` | Decimal |  | Total CO2 equivalent posted; added by Sustainability |
| `Expected Operation Total CO2e` | Decimal |  | Expected total CO2 equivalent of the operations; FlowField, not in SQL, calculated from Prod. Order Routing Line; added by Sustainability |
| `Expected Component Total CO2e` | Decimal |  | Expected total CO2 equivalent of the components; FlowField, not in SQL, calculated from Prod. Order Component; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Prod. Order No.` | [`Production Order`](#production-order) | Matches No.; Status = Status |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No.; Code = Variant Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Matches Bin Code; Location Code = Location Code; Item No. = Item No.; Variant Code = Variant Code; when Quantity = < 0 |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Standard Task Code` | [`Standard Task`](#standard-task) | Matches Code |
| `Production BOM No.` | [`Production BOM Header`](#production-bom-header) | Matches No. |
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `Inventory Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Production BOM Version Code` | [`Production BOM Version`](#production-bom-version) | Matches Version Code; Production BOM No. = Production BOM No. |
| `Routing Version Code` | [`Routing Version`](#routing-version) | Matches Version Code; Routing No. = Routing No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |

## Prod. Order Component

Production order components (raw materials needed)

> Table number 5407. SQL name: `[COMPANY NAME$Prod_ Order Component$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Prod_ Order Component]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Status, Prod. Order No., Prod. Order Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Status` | Enum |  | Stage the record is in (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Prod. Order Line No.` | Integer |  | Production order line number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Description` | Text | 100 | Text that describes the record |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Position` | Code | 10 | Position in the assembly |
| `Position 2` | Code | 10 | Second location |
| `Position 3` | Code | 10 | Third location |
| `Lead-Time Offset` | DateFormula |  | Days a component is needed later than the start |
| `Routing Link Code` | Code | 10 | Links a component to a routing operation |
| `Scrap %` | Decimal |  | Share of material expected to be lost |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Expected Quantity` | Decimal |  | Expected quantity |
| `Remaining Quantity` | Decimal |  | Quantity that is still open |
| `Act. Consumption (Qty)` | Decimal |  | Actual consumption quantity; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Flushing Method` | Enum |  | Flushing method (0 Manual, 1 Forward, 2 Backward, 3 Pick + Forward, 4 Pick + Backward, 6 Pick + Manual) |
| `Description 2` | Text | 50 | Second description line |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Supplied-by Line No.` | Integer |  | Number of the supplying line |
| `Planning Level Code` | Integer |  | Planning level |
| `Item Low-Level Code` | Integer |  | Low-level code of the item in BOMs |
| `Length` | Decimal |  | Number of characters or the measured length |
| `Width` | Decimal |  | Width |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Depth` | Decimal |  | Depth |
| `Calculation Formula` | Enum |  | Formula for calculating the quantity (0 blank, 1 Length, 2 Length * Width, 3 Length * Width * Depth, 4 Weight, 5 Fixed Quantity) |
| `Quantity per` | Decimal |  | Quantity per unit |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Cost Amount` | Decimal |  | Total cost of the quantity |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Due Time` | Time |  | Due time |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Remaining Qty. (Base)` | Decimal |  | Remaining quantity (in base unit) |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Quantity` | Decimal |  | Reserved quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Expected Qty. (Base)` | Decimal |  | Expected quantity (in base unit) |
| `Due Date-Time` | DateTime |  | Due date and time |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Substitution Available` | Boolean |  | Has a substitute; FlowField, not in SQL, calculated from Item Substitution |
| `Original Item No.` | Code | 20 | Original item number |
| `Original Variant Code` | Code | 10 | Original variant code |
| `Pick Qty.` | Decimal |  | Pick quantity; FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Qty. Picked` | Decimal |  | Quantity picked |
| `Qty. Picked (Base)` | Decimal |  | Quantity picked (in base unit) |
| `Completely Picked` | Boolean |  | Everything on the line has been picked |
| `Pick Qty. (Base)` | Decimal |  | Pick quantity (in base unit); FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Direct Cost Amount` | Decimal |  | Direct cost amount |
| `Overhead Amount` | Decimal |  | Overhead amount |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Posted Total CO2e` | Decimal |  | Total CO2 equivalent posted; added by Sustainability |
| `Component Supply Method` | Enum |  | How components are supplied to the subcontractor; added by Subcontracting |
| `Subc. Original Location Code` | Code | 10 | Original location code before subcontracting; added by Subcontracting |
| `Subc. Qty. transf. to Subcontr` | Decimal |  | Quantity sent to the subcontractor; FlowField, not in SQL, calculated from Item Ledger Entry; added by Subcontracting |
| `Subc. Qty. in Transit (Base)` | Decimal |  | Quantity in transit to the subcontractor (in base unit); FlowField, not in SQL, calculated from Transfer Line; added by Subcontracting |
| `Subc. Qty.on TransOrder (Base)` | Decimal |  | Quantity on subcontracting transfer orders (in base unit); FlowField, not in SQL, calculated from Transfer Line; added by Subcontracting |
| `Subc. Orig. Bin Code` | Code | 20 | Original bin code before subcontracting; added by Subcontracting |
| `RetQtyInTransit (Base)` | Decimal |  | Return quantity in transit (in base unit); FlowField, not in SQL, calculated from Transfer Line; added by Subcontracting |
| `RetQtyOnTransOrder (Base)` | Decimal |  | Return quantity on transfer orders (in base unit); FlowField, not in SQL, calculated from Transfer Line; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Prod. Order No.` | [`Production Order`](#production-order) | Matches No.; Status = Status |
| `Prod. Order Line No.` | [`Prod. Order Line`](#prod-order-line) | Matches Line No.; Status = Status; Prod. Order No. = Prod. Order No. |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Routing Link Code` | [`Routing Link`](#routing-link) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Supplied-by Line No.` | [`Prod. Order Line`](#prod-order-line) | Matches Line No.; Status = Status; Prod. Order No. = Prod. Order No.; Line No. = Supplied-by Line No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Original Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Original Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Original Item No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Subc. Original Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Subc. Orig. Bin Code` | [`Bin`](09-depo.md#bin) | Matches the key |

## Prod. Order Routing Line

Operations of a production order

> Table number 5409. SQL name: `[COMPANY NAME$Prod_ Order Routing Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Prod_ Order Routing Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Status, Prod. Order No., Routing Reference No., Routing No., Operation No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |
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
| `Sequence No. (Forward)` | Integer |  | Forward sequence number |
| `Sequence No. (Backward)` | Integer |  | Backward sequence number |
| `Fixed Scrap Qty. (Accum.)` | Decimal |  | Accumulated fixed scrap quantity |
| `Scrap Factor % (Accumulated)` | Decimal |  | Accumulated scrap percentage |
| `Sequence No. (Actual)` | Integer |  | Sequence number (actual) |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Starting Time` | Time |  | Time of day it starts |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Time` | Time |  | Time of day it ends |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Status` | Enum |  | Stage the record is in (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Unit Cost Calculation` | Enum |  | Account for unit cost (0 Time, 1 Units) |
| `Input Quantity` | Decimal |  | Input quantity |
| `Critical Path` | Boolean |  | Critical path |
| `Routing Status` | Enum |  | Status of the routing line (0 blank, 1 Planned, 2 In Progress, 3 Finished) |
| `Flushing Method` | Enum |  | Flushing method (0 Manual, 1 Forward, 2 Backward) |
| `Expected Operation Cost Amt.` | Decimal |  | Expected operation cost |
| `Expected Capacity Need` | Decimal |  | Expected capacity need |
| `Expected Capacity Ovhd. Cost` | Decimal |  | Expected capacity overhead cost |
| `Starting Date-Time` | DateTime |  | Start date and time |
| `Ending Date-Time` | DateTime |  | End date and time |
| `Schedule Manually` | Boolean |  | Schedule manually |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Open Shop Floor Bin Code` | Code | 20 | Open shop floor bin code |
| `To-Production Bin Code` | Code | 20 | Bin code goods are moved to for production |
| `From-Production Bin Code` | Code | 20 | Bin code goods come out of production to |
| `Posted Output Quantity` | Decimal |  | Output quantity posted; FlowField, not in SQL, calculated from Capacity Ledger Entry |
| `Posted Scrap Quantity` | Decimal |  | Scrap quantity posted; FlowField, not in SQL, calculated from Capacity Ledger Entry |
| `Posted Run Time` | Decimal |  | Run time posted; FlowField, not in SQL, calculated from Capacity Ledger Entry |
| `Posted Setup Time` | Decimal |  | Setup time posted; FlowField, not in SQL, calculated from Capacity Ledger Entry |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Posted Total CO2e` | Decimal |  | Total CO2 equivalent posted; added by Sustainability |
| `Vendor No. Subc. Price` | Code | 20 | Vendor number for the subcontractor price; added by Subcontracting |
| `Subcontracting` | Boolean |  | Subcontracting; FlowField, not in SQL, calculated from Work Center; added by Subcontracting |
| `Transfer WIP Item` | Boolean |  | Transfer of work in process; added by Subcontracting |
| `WIP Qty. (Base) at Subc.` | Decimal |  | Quantity of work in process at the subcontractor (in base unit); FlowField, not in SQL, calculated from Subcontractor WIP Ledger Entry; added by Subcontracting |
| `WIP Qty. (Base) in Transit` | Decimal |  | Quantity of work in process in transit (in base unit); FlowField, not in SQL, calculated from Subcontractor WIP Ledger Entry; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `No.` | [`Work Center`](#work-center) | Matches No.; when Type = Work Center |
| `No.` | [`Machine Center`](#machine-center) | Matches No.; when Type = Machine Center |
| `Work Center No.` | [`Work Center`](#work-center) | Matches No. |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Matches Code |
| `Setup Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Run Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Wait Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Move Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Routing Link Code` | [`Routing Link`](#routing-link) | Matches Code |
| `Standard Task Code` | [`Standard Task`](#standard-task) | Matches Code |
| `Prod. Order No.` | [`Production Order`](#production-order) | Matches No.; Status = Status |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Vendor No. Subc. Price` | [`Vendor`](03-satici.md#vendor) | Matches No. |

## Prod. Order Capacity Need

Capacity need of production orders

> Table number 5410. SQL name: `[COMPANY NAME$Prod_ Order Capacity Need$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Prod_ Order Capacity Need]` in NAV (if that version has it).

**Primary key:** `Status, Prod. Order No., Requested Only, Routing No., Routing Reference No., Operation No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Status` | Enum |  | Stage the record is in (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Operation No.` | Code | 10 | Step in the routing |
| `Type` | Enum |  | Kind of record (0 Work Center, 1 Machine Center) |
| `No.` | Code | 20 | Number that identifies the record |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Work Center Group Code` | Code | 10 | Group the work center belongs to |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |
| `Date` | Date |  | Date of the record |
| `Starting Time` | Time |  | Time of day it starts |
| `Ending Time` | Time |  | Time of day it ends |
| `Allocated Time` | Decimal |  | Allocated time |
| `Send-Ahead Type` | Option |  | Send-ahead type (0 blank, 1 Input, 2 Output, 3 Both) |
| `Time Type` | Enum |  | Time type (0 Setup Time, 1 Run Time, 2 Wait Time, 3 Move Time, 4 Queue Time) |
| `Needed Time` | Decimal |  | Time needed |
| `Needed Time (ms)` | Decimal |  | Time needed (milliseconds) |
| `Lot Size` | Decimal |  | Quantity the production times or costs are based on |
| `Concurrent Capacities` | Decimal |  | Number of concurrent capacities |
| `Efficiency` | Decimal |  | Efficiency (%) |
| `Starting Date-Time` | DateTime |  | Start date and time |
| `Ending Date-Time` | DateTime |  | End date and time |
| `Worksheet Template Name` | Code | 10 | Name of the worksheet template |
| `Worksheet Batch Name` | Code | 10 | Name of the worksheet batch |
| `Worksheet Line No.` | Integer |  | Worksheet line number |
| `Active` | Boolean |  | In use at the moment |
| `Requested Only` | Boolean |  | Requisition only |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Prod. Order No.` | [`Production Order`](#production-order) | Matches No.; Status = Status |
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `No.` | [`Work Center`](#work-center) | Matches No.; when Type = Work Center |
| `No.` | [`Machine Center`](#machine-center) | Matches No.; when Type = Machine Center |
| `Work Center No.` | [`Work Center`](#work-center) | Matches No. |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Matches Code |
| `Worksheet Template Name` | [`Req. Wksh. Template`](11-planlama.md#req-wksh-template) | Matches Name |
| `Worksheet Batch Name` | [`Requisition Wksh. Name`](11-planlama.md#requisition-wksh-name) | Matches Name; Worksheet Template Name = Worksheet Template Name |
| `Worksheet Line No.` | [`Requisition Line`](11-planlama.md#requisition-line) | Matches Line No.; Worksheet Template Name = Worksheet Template Name; Journal Batch Name = Worksheet Batch Name |

## Prod. Order Comment Line

Production order comments

> Table number 5414. SQL name: `[COMPANY NAME$Prod_ Order Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Prod_ Order Comment Line]` in NAV (if that version has it).

**Primary key:** `Status, Prod. Order No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Status` | Enum |  | Stage the record is in (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Prod. Order No.` | [`Production Order`](#production-order) | Matches No.; Status = Status |

## Production BOM Header

Production BOM headers (recipes)

> Table number 99000771. SQL name: `[COMPANY NAME$Production BOM Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Production BOM Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Bill of materials used in production |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Search Name` | Code | 100 | Alternative name used when searching |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Low-Level Code` | Integer |  | Lowest level in the bill of materials |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Manufacturing Comment Line |
| `Creation Date` | Date |  | Date created |
| `Last Date Modified` | Date |  | Date last changed |
| `Status` | Enum |  | Stage the record is in (0 New, 1 Certified, 2 Under Development, 3 Closed) |
| `Version Nos.` | Code | 20 | Number series for versions |
| `No. Series` | Code | 20 | Number series the number was taken from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Version Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Production BOM Line

Production BOM lines (components)

> Table number 99000772. SQL name: `[COMPANY NAME$Production BOM Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Production BOM Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Production BOM No., Version Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Production BOM No.` | Code | 20 | Bill of materials used in production |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Version Code` | Code | 20 | Code of the version |
| `Type` | Enum |  | Kind of record (0 blank, 1 Item, 2 Production BOM) |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Position` | Code | 10 | Position in the assembly |
| `Position 2` | Code | 10 | Second location |
| `Position 3` | Code | 10 | Third location |
| `Lead-Time Offset` | DateFormula |  | Days a component is needed later than the start |
| `Routing Link Code` | Code | 10 | Links a component to a routing operation |
| `Scrap %` | Decimal |  | Share of material expected to be lost |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Production BOM Comment Line |
| `Description 2` | Text | 50 | Second description line |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Length` | Decimal |  | Number of characters or the measured length |
| `Width` | Decimal |  | Width |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Depth` | Decimal |  | Depth |
| `Calculation Formula` | Enum |  | Formula for calculating the quantity (0 blank, 1 Length, 2 Length * Width, 3 Length * Width * Depth, 4 Weight, 5 Fixed Quantity) |
| `Quantity per` | Decimal |  | Quantity per unit |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `CO2e Last Date Modified` | Date |  | Date the CO2 equivalent was last changed; added by Sustainability |
| `Component Supply Method` | Enum |  | How components are supplied to the subcontractor; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Production BOM No.` | [`Production BOM Header`](#production-bom-header) | Matches No. |
| `Version Code` | [`Production BOM Version`](#production-bom-version) | Matches Version Code; Production BOM No. = Production BOM No. |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Production BOM Header`](#production-bom-header) | Matches No.; when Type = Production BOM |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code; when Type = Production BOM |
| `Routing Link Code` | [`Routing Link`](#routing-link) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |

## Production BOM Version

Production BOM versions

> Table number 99000779. SQL name: `[COMPANY NAME$Production BOM Version$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Production BOM Version]` in NAV (if that version has it).

**Primary key:** `Production BOM No., Version Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Production BOM No.` | Code | 20 | Bill of materials used in production |
| `Version Code` | Code | 20 | Code of the version |
| `Description` | Text | 100 | Text that describes the record |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Last Date Modified` | Date |  | Date last changed |
| `Status` | Enum |  | Stage the record is in (0 New, 1 Certified, 2 Under Development, 3 Closed) |
| `No. Series` | Code | 20 | Number series the number was taken from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Production BOM No.` | [`Production BOM Header`](#production-bom-header) | Matches No. |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Routing Header

Routing headers

> Table number 99000763. SQL name: `[COMPANY NAME$Routing Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Routing Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Routing (list of operations) used in production |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Search Description` | Code | 100 | Alternative description used when searching |
| `Last Date Modified` | Date |  | Date last changed |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Manufacturing Comment Line |
| `Status` | Enum |  | Stage the record is in (0 New, 1 Certified, 2 Under Development, 3 Closed) |
| `Type` | Option |  | Kind of record (0 Serial, 1 Parallel) |
| `Version Nos.` | Code | 20 | Number series for versions |
| `No. Series` | Code | 20 | Number series the number was taken from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Version Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Routing Line

Routing operations

> Table number 99000764. SQL name: `[COMPANY NAME$Routing Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Routing Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Routing No., Version Code, Operation No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Version Code` | Code | 20 | Code of the version |
| `Operation No.` | Code | 10 | Step in the routing |
| `Next Operation No.` | Code | 30 | Number of the next operation |
| `Previous Operation No.` | Code | 30 | Number of the previous operation |
| `Type` | Enum |  | Kind of record (0 Work Center, 1 Machine Center, 2 blank) |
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
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Routing Comment Line |
| `Sequence No. (Forward)` | Integer |  | Forward sequence number |
| `Sequence No. (Backward)` | Integer |  | Backward sequence number |
| `Fixed Scrap Qty. (Accum.)` | Decimal |  | Accumulated fixed scrap quantity |
| `Scrap Factor % (Accumulated)` | Decimal |  | Accumulated scrap percentage |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `CO2e Last Date Modified` | Date |  | Date the CO2 equivalent was last changed; added by Sustainability |
| `Subcontracting` | Boolean |  | Subcontracting; FlowField, not in SQL, calculated from Work Center; added by Subcontracting |
| `Transfer WIP Item` | Boolean |  | Transfer of work in process; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `Version Code` | [`Routing Version`](#routing-version) | Matches Version Code; Routing No. = Routing No. |
| `No.` | [`Work Center`](#work-center) | Matches No.; when Type = Work Center |
| `No.` | [`Machine Center`](#machine-center) | Matches No.; when Type = Machine Center |
| `Work Center No.` | [`Work Center`](#work-center) | Matches No. |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Matches Code |
| `Setup Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Run Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Wait Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Move Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Routing Link Code` | [`Routing Link`](#routing-link) | Matches Code |
| `Standard Task Code` | [`Standard Task`](#standard-task) | Matches Code |

## Routing Version

Routing versions

> Table number 99000786. SQL name: `[COMPANY NAME$Routing Version$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Routing Version]` in NAV (if that version has it).

**Primary key:** `Routing No., Version Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Version Code` | Code | 20 | Code of the version |
| `Description` | Text | 100 | Text that describes the record |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Status` | Enum |  | Stage the record is in (0 New, 1 Certified, 2 Under Development, 3 Closed) |
| `Type` | Option |  | Kind of record (0 Serial, 1 Parallel) |
| `Last Date Modified` | Date |  | Date last changed |
| `No. Series` | Code | 20 | Number series the number was taken from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Routing Link

Codes that link components to routing operations

> Table number 99000777. SQL name: `[COMPANY NAME$Routing Link$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Routing Link]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Work Center

Work centers

> Table number 99000754. SQL name: `[COMPANY NAME$Work Center$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Work Center]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Work center where the operation is done |
| `Name` | Text | 100 | Name shown for the record |
| `Search Name` | Code | 100 | Alternative name used when searching |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Post Code` | Code | 20 | Postal code |
| `Alternate Work Center` | Code | 20 | Alternative work center |
| `Work Center Group Code` | Code | 10 | Group the work center belongs to |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Subcontractor No.` | Code | 20 | Subcontractor (vendor) number |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Queue Time` | Decimal |  | Queue time |
| `Queue Time Unit of Meas. Code` | Code | 10 | Unit of the queue time |
| `Last Date Modified` | Date |  | Date last changed |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Manufacturing Comment Line |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Capacity` | Decimal |  | How much work it can do at the same time |
| `Efficiency` | Decimal |  | Efficiency (%) |
| `Maximum Efficiency` | Decimal |  | Maximum efficiency (%) |
| `Minimum Efficiency` | Decimal |  | Minimum efficiency (%) |
| `Calendar Rounding Precision` | Decimal |  | Rounding precision for the calendar |
| `Simulation Type` | Option |  | Simulation type (0 Moves, 1 Moves When Necessary, 2 Critical) |
| `Shop Calendar Code` | Code | 10 | Shop calendar code |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Work Shift Filter` | Code | 10 | Filter on work shifts; FlowFilter, not in SQL |
| `Capacity (Total)` | Decimal |  | Total capacity; FlowField, not in SQL, calculated from Calendar Entry |
| `Capacity (Effective)` | Decimal |  | Effective capacity; FlowField, not in SQL, calculated from Calendar Entry |
| `Prod. Order Need (Qty.)` | Decimal |  | Capacity need of the production order; FlowField, not in SQL, calculated from Prod. Order Capacity Need |
| `Prod. Order Need Amount` | Decimal |  | Amount of capacity need of the production order; FlowField, not in SQL, calculated from Prod. Order Routing Line |
| `Prod. Order Status Filter` | Enum |  | Filter on production order status (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished); FlowFilter, not in SQL |
| `Unit Cost Calculation` | Enum |  | Account for unit cost (0 Time, 1 Units) |
| `Specific Unit Cost` | Boolean |  | Unit cost specific to the operation |
| `Consolidated Calendar` | Boolean |  | Merged calendar |
| `Flushing Method` | Enum |  | Flushing method (0 Manual, 1 Forward, 2 Backward) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `County` | Text | 30 | County or state |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Open Shop Floor Bin Code` | Code | 20 | Open shop floor bin code |
| `To-Production Bin Code` | Code | 20 | Bin code goods are moved to for production |
| `From-Production Bin Code` | Code | 20 | Bin code goods come out of production to |
| `Calendar Entries Avail. Until` | Date |  | Last date the calendar was calculated; FlowField, not in SQL, calculated from Calendar Entry |
| `Default Sust. Account` | Code | 20 | Default sustainability account; added by Sustainability |
| `Default CO2 Emission` | Decimal |  | Default CO2 emission; added by Sustainability |
| `Default CH4 Emission` | Decimal |  | Default CH4 emission; added by Sustainability |
| `Default N2O Emission` | Decimal |  | Default N2O emission; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `CO2e Last Date Modified` | Date |  | Date the CO2 equivalent was last changed; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `Alternate Work Center` | [`Work Center`](#work-center) | Matches No. |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Subcontractor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Queue Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Unit of Measure Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Shop Calendar Code` | [`Shop Calendar`](#shop-calendar) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Open Shop Floor Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `To-Production Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `From-Production Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |

## Work Center Group

Work center groups

> Table number 99000756. SQL name: `[COMPANY NAME$Work Center Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Work Center Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Work Shift Filter` | Code | 10 | Filter on work shifts; FlowFilter, not in SQL |
| `Capacity (Total)` | Decimal |  | Total capacity; FlowField, not in SQL, calculated from Calendar Entry |
| `Capacity (Effective)` | Decimal |  | Effective capacity; FlowField, not in SQL, calculated from Calendar Entry |
| `Prod. Order Need (Qty.)` | Decimal |  | Capacity need of the production order; FlowField, not in SQL, calculated from Prod. Order Capacity Need |
| `Prod. Order Status Filter` | Enum |  | Filter on production order status (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished); FlowFilter, not in SQL |

## Machine Center

Machine centers

> Table number 99000758. SQL name: `[COMPANY NAME$Machine Center$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Machine Center]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Machine center number |
| `Name` | Text | 100 | Name shown for the record |
| `Search Name` | Code | 100 | Alternative name used when searching |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Post Code` | Code | 20 | Postal code |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Queue Time` | Decimal |  | Queue time |
| `Queue Time Unit of Meas. Code` | Code | 10 | Unit of the queue time |
| `Last Date Modified` | Date |  | Date last changed |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Manufacturing Comment Line |
| `Capacity` | Decimal |  | How much work it can do at the same time |
| `Efficiency` | Decimal |  | Efficiency (%) |
| `Maximum Efficiency` | Decimal |  | Maximum efficiency (%) |
| `Minimum Efficiency` | Decimal |  | Minimum efficiency (%) |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Work Shift Filter` | Code | 10 | Filter on work shifts; FlowFilter, not in SQL |
| `Capacity (Total)` | Decimal |  | Total capacity; FlowField, not in SQL, calculated from Calendar Entry |
| `Capacity (Effective)` | Decimal |  | Effective capacity; FlowField, not in SQL, calculated from Calendar Entry |
| `Prod. Order Need (Qty.)` | Decimal |  | Capacity need of the production order; FlowField, not in SQL, calculated from Prod. Order Capacity Need |
| `Prod. Order Need Amount` | Decimal |  | Amount of capacity need of the production order; FlowField, not in SQL, calculated from Prod. Order Routing Line |
| `Prod. Order Status Filter` | Enum |  | Filter on production order status (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished); FlowFilter, not in SQL |
| `Setup Time` | Decimal |  | Time needed to prepare the operation |
| `Wait Time` | Decimal |  | Wait time |
| `Move Time` | Decimal |  | Move time |
| `Fixed Scrap Quantity` | Decimal |  | Fixed scrap quantity |
| `Scrap %` | Decimal |  | Share of material expected to be lost |
| `Setup Time Unit of Meas. Code` | Code | 10 | Unit of the setup time |
| `Wait Time Unit of Meas. Code` | Code | 10 | Unit of the wait time |
| `Send-Ahead Quantity` | Decimal |  | Send-ahead quantity |
| `Move Time Unit of Meas. Code` | Code | 10 | Unit of the move time |
| `Flushing Method` | Enum |  | Flushing method (0 Manual, 1 Forward, 2 Backward) |
| `Minimum Process Time` | Decimal |  | Minimum processing time |
| `Maximum Process Time` | Decimal |  | Maximum processing time |
| `Concurrent Capacities` | Decimal |  | Number of concurrent capacities |
| `Item Filter` | Code | 20 | Filter on items; FlowFilter, not in SQL |
| `Stop Code Filter` | Code | 10 | Filter on stop codes; FlowFilter, not in SQL |
| `Scrap Code Filter` | Code | 10 | Filter on scrap codes; FlowFilter, not in SQL |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `County` | Text | 30 | County or state |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Open Shop Floor Bin Code` | Code | 20 | Open shop floor bin code |
| `To-Production Bin Code` | Code | 20 | Bin code goods are moved to for production |
| `From-Production Bin Code` | Code | 20 | Bin code goods come out of production to |
| `Calendar Entries Avail. Until` | Date |  | Last date the calendar was calculated; FlowField, not in SQL, calculated from Calendar Entry |
| `Default Sust. Account` | Code | 20 | Default sustainability account; added by Sustainability |
| `Default CO2 Emission` | Decimal |  | Default CO2 emission; added by Sustainability |
| `Default CH4 Emission` | Decimal |  | Default CH4 emission; added by Sustainability |
| `Default N2O Emission` | Decimal |  | Default N2O emission; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `CO2e Last Date Modified` | Date |  | Date the CO2 equivalent was last changed; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `Work Center No.` | [`Work Center`](#work-center) | Matches No. |
| `Queue Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Setup Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Wait Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Move Time Unit of Meas. Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Open Shop Floor Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `To-Production Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `From-Production Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |

## Capacity Ledger Entry

Capacity ledger entries (run, stop, output)

> Table number 5832. SQL name: `[COMPANY NAME$Capacity Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Capacity Ledger Entry]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `No.` | Code | 20 | Number that identifies the record |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Type` | Enum |  | Kind of record (0 Work Center, 1 Machine Center, 2 blank, 3 Resource) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Invoiced Quantity` | Decimal |  | Quantity that has been invoiced |
| `Item Register No.` | Integer |  | Item register the entry belongs to |
| `SIFT Bucket No.` | Integer |  | Number of the totals (SIFT) bucket |
| `Cap. Unit of Measure Code` | Code | 10 | Capacity unit of measure code |
| `Qty. per Cap. Unit of Measure` | Decimal |  | Base quantity per capacity unit of measure |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Completely Invoiced` | Boolean |  | Completely invoiced |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Direct Cost` | Decimal |  | Direct cost; FlowField, not in SQL, calculated from Value Entry |
| `Overhead Cost` | Decimal |  | Overhead cost; FlowField, not in SQL, calculated from Value Entry |
| `Direct Cost (ACY)` | Decimal |  | Direct cost, in additional reporting currency; FlowField, not in SQL, calculated from Value Entry |
| `Overhead Cost (ACY)` | Decimal |  | Overhead cost, in additional reporting currency; FlowField, not in SQL, calculated from Value Entry |
| `Subcontracting` | Boolean |  | Subcontracting |
| `Reversed` | Boolean |  | The entry has been reversed |
| `Reversed by Entry No.` | Integer |  | Number of the entry that reverses this one |
| `Reversed Entry No.` | Integer |  | Number of the entry that was reversed |
| `Order Type` | Enum |  | Order type (0 blank, 1 Production, 2 Transfer, 3 Service, 4 Assembly) |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Operation No.` | Code | 10 | Step in the routing |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Setup Time` | Decimal |  | Time needed to prepare the operation |
| `Run Time` | Decimal |  | Time needed per unit or lot |
| `Stop Time` | Decimal |  | Stop time |
| `Output Quantity` | Decimal |  | Output quantity |
| `Scrap Quantity` | Decimal |  | Scrap quantity |
| `Concurrent Capacity` | Decimal |  | Concurrent capacities |
| `Last Output Line` | Boolean |  | Last output line |
| `Starting Time` | Time |  | Time of day it starts |
| `Ending Time` | Time |  | Time of day it ends |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |
| `Stop Code` | Code | 10 | Stop code |
| `Scrap Code` | Code | 10 | Scrap code |
| `Work Center Group Code` | Code | 10 | Group the work center belongs to |
| `Work Shift Code` | Code | 10 | Work shift code |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Subc. Subcontractor No.` | Code | 20 | Vendor number of the subcontractor; added by Subcontracting |
| `Subc. Purch. Order No.` | Code | 20 | Number of the subcontracting purchase order; added by Subcontracting |
| `Subc. Purch. Order Line No.` | Integer |  | Line number of the subcontracting purchase order; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Machine Center`](#machine-center) | Matches No.; when Type = Machine Center |
| `No.` | [`Work Center`](#work-center) | Matches No.; when Type = Work Center |
| `Item Register No.` | [`Item Register`](08-stok.md#item-register) | Matches No. |
| `Cap. Unit of Measure Code` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Reversed by Entry No.` | [`Capacity Ledger Entry`](#capacity-ledger-entry) | Matches Entry No. |
| `Reversed Entry No.` | [`Capacity Ledger Entry`](#capacity-ledger-entry) | Matches Entry No. |
| `Order No.` | [`Production Order`](#production-order) | Matches No.; when Order Type = Production |
| `Order Line No.` | [`Prod. Order Line`](#prod-order-line) | Matches Line No.; Prod. Order No. = Order No.; when Order Type = Production |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Work Center No.` | [`Work Center`](#work-center) | Matches No. |
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `Stop Code` | [`Stop`](#stop) | Matches Code |
| `Scrap Code` | [`Scrap`](#scrap) | Matches Code |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Matches Code |
| `Work Shift Code` | [`Work Shift`](#work-shift) | Matches Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Subc. Purch. Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No. |
| `Subc. Purch. Order Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Matches Line No.; Document No. = Subc. Purch. Order No. |

## Capacity Unit of Measure

Capacity units of measure

> Table number 99000780. SQL name: `[COMPANY NAME$Capacity Unit of Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Capacity Unit of Measure]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Type` | Enum |  | Kind of record (0 Milliseconds, 1 100/Hour, 2 Minutes, 3 Hours, 4 Days, 5 Seconds) |

## Calendar Entry

Calendar entries of work and machine centers

> Table number 99000757. SQL name: `[COMPANY NAME$Calendar Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Calendar Entry]` in NAV (if that version has it).

**Primary key:** `Capacity Type, No., Date, Starting Time, Ending Time, Work Shift Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Capacity Type` | Enum |  | Capacity type (0 Work Center, 1 Machine Center) |
| `No.` | Code | 20 | Number that identifies the record |
| `Date` | Date |  | Date of the record |
| `Work Shift Code` | Code | 10 | Work shift code |
| `Starting Time` | Time |  | Time of day it starts |
| `Ending Time` | Time |  | Time of day it ends |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Work Center Group Code` | Code | 10 | Group the work center belongs to |
| `Capacity (Total)` | Decimal |  | Total capacity |
| `Capacity (Effective)` | Decimal |  | Effective capacity |
| `Efficiency` | Decimal |  | Efficiency (%) |
| `Capacity` | Decimal |  | How much work it can do at the same time |
| `Absence Efficiency` | Decimal |  | Efficiency during absence (%) |
| `Absence Capacity` | Decimal |  | Capacity lost to absence |
| `Starting Date-Time` | DateTime |  | Start date and time |
| `Ending Date-Time` | DateTime |  | End date and time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Work Center`](#work-center) | Matches No.; when Capacity Type = Work Center |
| `No.` | [`Machine Center`](#machine-center) | Matches No.; when Capacity Type = Machine Center |
| `Work Shift Code` | [`Work Shift`](#work-shift) | Matches Code |
| `Work Center No.` | [`Work Center`](#work-center) | Matches No. |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Matches Code |

## Calendar Absence Entry

Absences recorded in the calendar

> Table number 99000760. SQL name: `[COMPANY NAME$Calendar Absence Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Calendar Absence Entry]` in NAV (if that version has it).

**Primary key:** `Capacity Type, No., Date, Starting Time, Ending Time`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Capacity Type` | Enum |  | Capacity type (0 Work Center, 1 Machine Center) |
| `No.` | Code | 20 | Number that identifies the record |
| `Date` | Date |  | Date of the record |
| `Starting Time` | Time |  | Time of day it starts |
| `Ending Time` | Time |  | Time of day it ends |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Work Center Group Code` | Code | 10 | Group the work center belongs to |
| `Capacity` | Decimal |  | How much work it can do at the same time |
| `Starting Date-Time` | DateTime |  | Start date and time |
| `Ending Date-Time` | DateTime |  | End date and time |
| `Description` | Text | 100 | Text that describes the record |
| `Updated` | Boolean |  | Updated |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Work Center`](#work-center) | Matches No.; when Capacity Type = Work Center |
| `No.` | [`Machine Center`](#machine-center) | Matches No.; when Capacity Type = Machine Center |
| `Work Center No.` | [`Work Center`](#work-center) | Matches No. |
| `Work Center Group Code` | [`Work Center Group`](#work-center-group) | Matches Code |

## Shop Calendar

Shop calendars

> Table number 99000751. SQL name: `[COMPANY NAME$Shop Calendar$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Shop Calendar]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Shop Calendar Working Days

Working days of a shop calendar

> Table number 99000752. SQL name: `[COMPANY NAME$Shop Calendar Working Days$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Shop Calendar Working Days]` in NAV (if that version has it).

**Primary key:** `Shop Calendar Code, Day, Starting Time, Ending Time, Work Shift Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shop Calendar Code` | Code | 10 | Shop calendar code |
| `Day` | Option |  | Day (0 Monday, 1 Tuesday, 2 Wednesday, 3 Thursday, 4 Friday, 5 Saturday, 6 Sunday) |
| `Work Shift Code` | Code | 10 | Work shift code |
| `Starting Time` | Time |  | Time of day it starts |
| `Ending Time` | Time |  | Time of day it ends |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Calendar Code` | [`Shop Calendar`](#shop-calendar) | Matches Code |
| `Work Shift Code` | [`Work Shift`](#work-shift) | Matches Code |

## Shop Calendar Holiday

Holidays of a shop calendar

> Table number 99000753. SQL name: `[COMPANY NAME$Shop Calendar Holiday$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Shop Calendar Holiday]` in NAV (if that version has it).

**Primary key:** `Shop Calendar Code, Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shop Calendar Code` | Code | 10 | Shop calendar code |
| `Date` | Date |  | Date of the record |
| `Starting Time` | Time |  | Time of day it starts |
| `Ending Time` | Time |  | Time of day it ends |
| `Starting Date-Time` | DateTime |  | Start date and time |
| `Ending Date-Time` | DateTime |  | End date and time |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Calendar Code` | [`Shop Calendar`](#shop-calendar) | Matches Code |

## Work Shift

Work shifts

> Table number 99000750. SQL name: `[COMPANY NAME$Work Shift$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Work Shift]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Capacity Constrained Resource

Work and machine centers with constrained capacity

> Table number 99000866. SQL name: `[COMPANY NAME$Capacity Constrained Resource$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Capacity Constrained Resource]` in NAV (if that version has it).

**Primary key:** `Capacity Type, Capacity No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Capacity No.` | Code | 20 | Capacity number |
| `Capacity Type` | Enum |  | Capacity type (0 Work Center, 1 Machine Center) |
| `Name` | Text | 100 | Name shown for the record |
| `Critical Load %` | Decimal |  | Critical load (%) |
| `Dampener (% of Total Capacity)` | Decimal |  | Tolerance (percentage of total capacity) |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Work Shift Filter` | Code | 10 | Filter on work shifts; FlowFilter, not in SQL |
| `Capacity (Effective)` | Decimal |  | Effective capacity; FlowField, not in SQL, calculated from Calendar Entry |
| `Prod. Order Need Qty.` | Decimal |  | Capacity need of the production order; FlowField, not in SQL, calculated from Prod. Order Capacity Need |
| `Work Center Load Qty.` | Decimal |  | Work center load; FlowField, not in SQL, calculated from Prod. Order Capacity Need |
| `Prod. Order Need Qty. for Plan` | Decimal |  | Capacity need of production orders for the schedule; FlowField, not in SQL, calculated from Prod. Order Capacity Need |
| `Work Center Load Qty. for Plan` | Decimal |  | Work center load for the schedule; FlowField, not in SQL, calculated from Prod. Order Capacity Need |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Capacity No.` | [`Work Center`](#work-center) | Matches No.; when Capacity Type = Work Center |
| `Capacity No.` | [`Machine Center`](#machine-center) | Matches No.; when Capacity Type = Machine Center |
| `Work Center No.` | [`Work Center`](#work-center) | Matches No. |

## Family

Production families (items produced together)

> Table number 99000773. SQL name: `[COMPANY NAME$Family$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Family]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Search Name` | Code | 100 | Alternative name used when searching |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Last Date Modified` | Date |  | Date last changed |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |

## Family Line

Items of a production family

> Table number 99000774. SQL name: `[COMPANY NAME$Family Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Family Line]` in NAV (if that version has it).

**Primary key:** `Family No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Family No.` | Code | 20 | Production family number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Low-Level Code` | Integer |  | Lowest level in the bill of materials |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Family No.` | [`Family`](#family) | Matches No. |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |

## Standard Task

Standard tasks for operations

> Table number 99000778. SQL name: `[COMPANY NAME$Standard Task$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Task]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |

## Scrap

Scrap codes

> Table number 99000762. SQL name: `[COMPANY NAME$Scrap$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Scrap]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Stop

Stop codes

> Table number 99000761. SQL name: `[COMPANY NAME$Stop$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Stop]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Quality Measure

Quality measures

> Table number 99000785. SQL name: `[COMPANY NAME$Quality Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Quality Measure]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Routing Quality Measure

Quality measures of routing operations

> Table number 99000805. SQL name: `[COMPANY NAME$Routing Quality Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Routing Quality Measure]` in NAV (if that version has it).

**Primary key:** `Routing No., Version Code, Operation No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Qlty Measure Code` | Code | 10 | Quality measure code |
| `Description` | Text | 100 | Text that describes the record |
| `Min. Value` | Decimal |  | Minimum value |
| `Max. Value` | Decimal |  | Maximum value |
| `Mean Tolerance` | Decimal |  | Average tolerance |
| `Version Code` | Code | 20 | Code of the version |
| `Operation No.` | Code | 10 | Step in the routing |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `Qlty Measure Code` | [`Quality Measure`](#quality-measure) | Matches Code |
| `Version Code` | [`Routing Version`](#routing-version) | Matches Version Code; Routing No. = Routing No. |
| `Operation No.` | [`Routing Line`](#routing-line) | Matches Operation No.; Routing No. = Routing No.; Version Code = Version Code |

## Routing Tool

Tools of routing operations

> Table number 99000802. SQL name: `[COMPANY NAME$Routing Tool$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Routing Tool]` in NAV (if that version has it).

**Primary key:** `Routing No., Version Code, Operation No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Version Code` | Code | 20 | Code of the version |
| `Operation No.` | Code | 10 | Step in the routing |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `Version Code` | [`Routing Version`](#routing-version) | Matches Version Code; Routing No. = Routing No. |
| `Operation No.` | [`Routing Line`](#routing-line) | Matches Operation No.; Routing No. = Routing No.; Version Code = Version Code |

## Routing Personnel

Personnel of routing operations

> Table number 99000803. SQL name: `[COMPANY NAME$Routing Personnel$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Routing Personnel]` in NAV (if that version has it).

**Primary key:** `Routing No., Version Code, Operation No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Version Code` | Code | 20 | Code of the version |
| `Operation No.` | Code | 10 | Step in the routing |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `Version Code` | [`Routing Version`](#routing-version) | Matches Version Code; Routing No. = Routing No. |
| `Operation No.` | [`Routing Line`](#routing-line) | Matches Operation No.; Routing No. = Routing No.; Version Code = Version Code |

## Manufacturing Setup

Manufacturing setup (single row)

> Table number 99000765. SQL name: `[COMPANY NAME$Manufacturing Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Manufacturing Setup]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Normal Starting Time` | Time |  | Normal starting time |
| `Normal Ending Time` | Time |  | Normal ending time |
| `Doc. No. Is Prod. Order No.` | Boolean |  | Document number is the production order number |
| `Cost Incl. Setup` | Boolean |  | Cost includes setup |
| `Dynamic Low-Level Code` | Boolean |  | Calculate the low-level code immediately |
| `Planning Warning` | Boolean |  | Planning warning |
| `Simulated Order Nos.` | Code | 20 | Number series for simulated orders |
| `Planned Order Nos.` | Code | 20 | Number series for planned orders |
| `Firm Planned Order Nos.` | Code | 20 | Number series for firm planned orders |
| `Released Order Nos.` | Code | 20 | Number series for released orders |
| `Work Center Nos.` | Code | 20 | Number series for work centers |
| `Machine Center Nos.` | Code | 20 | Number series for machine centers |
| `Production BOM Nos.` | Code | 20 | Number series for production BOMs |
| `Routing Nos.` | Code | 20 | Number series for routings |
| `Current Production Forecast` | Code | 10 | Current production forecast; to be removed |
| `Use Forecast on Variants` | Boolean |  | Use the forecast by variant; to be removed |
| `Use Forecast on Locations` | Boolean |  | Use the forecast by location; to be removed |
| `Combined MPS/MRP Calculation` | Boolean |  | Calculate MPS and MRP together; to be removed |
| `Components at Location` | Code | 10 | Location where the components are held |
| `Default Dampener Period` | DateFormula |  | Default time for small changes; to be removed |
| `Default Dampener %` | Decimal |  | Default threshold for small changes (%); to be removed |
| `Default Safety Lead Time` | DateFormula |  | Default safety lead time; to be removed |
| `Blank Overflow Level` | Option |  | Meaning of a blank overflow level (0 Allow Default Calculation, 1 Use Item/SKU Values Only); to be removed |
| `Show Capacity In` | Code | 10 | Unit for showing capacity |
| `Default Consum. Calc. Based on` | Option |  | Default basis for calculating consumption (0 Actual Output, 1 Expected Output) |
| `Finish Order without Output` | Boolean |  | Allow orders to be finished without output |
| `Inc. Non. Inv. Cost To Prod` | Boolean |  | Include non-inventory cost in production |
| `Load SKU Cost on Manufacturing` | Boolean |  | Use the stockkeeping unit cost in production |
| `Manual Scheduling` | Boolean |  | Manual scheduling |
| `Safety Lead Time for Man. Sch.` | DateFormula |  | Safety lead time for manual scheduling |
| `Default Gen. Bus. Post. Group` | Code | 20 | Default general business posting group |
| `Copy Loc. to Cap. Val. Entries` | Boolean |  | Copy the location to the capacity value entry |
| `Default Flushing Method` | Enum |  | Default flushing method (0 Manual, 1 Forward, 2 Backward, 3 Pick + Forward, 4 Pick + Backward, 6 Pick + Manual) |
| `Preset Output Quantity` | Option |  | How the output quantity is prefilled (0 Expected Quantity, 1 Zero on All Operations, 2 Zero on Last Operation) |
| `Legacy Subcontracting` | Boolean |  | Use the legacy subcontracting setup; to be removed |
| `Create Prod. Order Info Line` | Boolean |  | Create an information line for the production order; added by Subcontracting |
| `Subcontracting Template Name` | Code | 10 | Template of the subcontracting worksheet; added by Subcontracting |
| `Subcontracting Batch Name` | Code | 10 | Batch of the subcontracting worksheet; added by Subcontracting |
| `Component Direct Unit Cost` | Option |  | Direct unit cost of the component; added by Subcontracting |
| `Subc. Comp. Transfer Lead Time` | DateFormula |  | Lead time for sending components to the subcontractor; added by Subcontracting |
| `Subc. Default Comp. Location` | Enum |  | Default location for subcontracting components; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Simulated Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Planned Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Firm Planned Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Released Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Work Center Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Machine Center Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Production BOM Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Routing Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Current Production Forecast` | [`Production Forecast Name`](11-planlama.md#production-forecast-name) | Matches Name |
| `Components at Location` | [`Location`](08-stok.md#location) | Matches Code |
| `Show Capacity In` | [`Capacity Unit of Measure`](#capacity-unit-of-measure) | Matches Code |
| `Default Gen. Bus. Post. Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Subcontracting Template Name` | [`Req. Wksh. Template`](11-planlama.md#req-wksh-template) | Matches Name |
| `Subcontracting Batch Name` | [`Requisition Wksh. Name`](11-planlama.md#requisition-wksh-name) | Matches Name; Worksheet Template Name = Subcontracting Template Name |

## BOM Component

Components of assembly BOMs

> Table number 90. SQL name: `[COMPANY NAME$BOM Component$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$BOM Component]` in NAV (if that version has it).

**Primary key:** `Parent Item No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Parent Item No.` | Code | 20 | Number of the parent item |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 Item, 2 Resource) |
| `No.` | Code | 20 | Number that identifies the record |
| `Assembly BOM` | Boolean |  | Has an assembly BOM; FlowField, not in SQL, calculated from BOM Component |
| `Description` | Text | 100 | Text that describes the record |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity per` | Decimal |  | Quantity per unit |
| `Position` | Code | 10 | Position in the assembly |
| `Position 2` | Code | 10 | Second location |
| `Position 3` | Code | 10 | Third location |
| `Machine No.` | Code | 10 | Machine center number |
| `Lead-Time Offset` | DateFormula |  | Days a component is needed later than the start |
| `BOM Description` | Text | 100 | Description of the bill of materials; FlowField, not in SQL, calculated from Item |
| `Resource Usage Type` | Option |  | How resource usage is handled (0 Direct, 1 Fixed) |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Installed in Line No.` | Integer |  | Line number it is installed in |
| `Installed in Item No.` | Code | 20 | Item number it is installed in |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Parent Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Installed in Item No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |

## Assembly Header

Open assembly order headers

> Table number 900. SQL name: `[COMPANY NAME$Assembly Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Assembly Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `Document Type, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 4 Blanket Order) |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Search Description` | Code | 100 | Alternative description used when searching |
| `Description 2` | Text | 50 | Second description line |
| `Creation Date` | Date |  | Date created |
| `Last Date Modified` | Date |  | Date last changed |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Assembly Comment Line |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Quantity` | Decimal |  | Number of units |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Remaining Quantity` | Decimal |  | Quantity that is still open |
| `Remaining Quantity (Base)` | Decimal |  | Remaining quantity (in base unit) |
| `Assembled Quantity` | Decimal |  | Quantity assembled |
| `Assembled Quantity (Base)` | Decimal |  | Quantity assembled (in base unit) |
| `Quantity to Assemble` | Decimal |  | Quantity to assemble |
| `Quantity to Assemble (Base)` | Decimal |  | Quantity to assemble (in base unit) |
| `Reserved Quantity` | Decimal |  | Reserved quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Planning Flexibility` | Enum |  | Planning flexibility (0 Unlimited, 1 None) |
| `MPS Order` | Boolean |  | Master production schedule order |
| `Assemble to Order` | Boolean |  | Assembled to order; FlowField, not in SQL, calculated from Assemble-to-Order Link |
| `Posting No.` | Code | 20 | Number of the posted document to be created |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Cost Amount` | Decimal |  | Total cost of the quantity |
| `Rolled-up Assembly Cost` | Decimal |  | Rolled-up assembly cost; FlowField, not in SQL, calculated from Assembly Line |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Status` | Option |  | Stage the record is in (0 Open, 1 Released) |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Posted Total CO2e` | Decimal |  | Total CO2 equivalent posted; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No.; Code = Variant Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Matches Bin Code; Location Code = Location Code; Item No. = Item No.; Variant Code = Variant Code; when Quantity = < 0 |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |

## Assembly Line

Open assembly order lines

> Table number 901. SQL name: `[COMPANY NAME$Assembly Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Assembly Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `Document Type, Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 4 Blanket Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 Item, 2 Resource) |
| `No.` | Code | 20 | Number that identifies the record |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Lead-Time Offset` | DateFormula |  | Days a component is needed later than the start |
| `Resource Usage Type` | Option |  | How resource usage is handled (0 blank, 1 Direct, 2 Fixed) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Position` | Code | 10 | Position in the assembly |
| `Position 2` | Code | 10 | Second location |
| `Position 3` | Code | 10 | Third location |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Appl.-from Item Entry` | Integer |  | Number of the source item entry (for the cost on returns) |
| `Quantity` | Decimal |  | Number of units |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Remaining Quantity` | Decimal |  | Quantity that is still open |
| `Remaining Quantity (Base)` | Decimal |  | Remaining quantity (in base unit) |
| `Consumed Quantity` | Decimal |  | Quantity consumed |
| `Consumed Quantity (Base)` | Decimal |  | Quantity consumed (in base unit) |
| `Quantity to Consume` | Decimal |  | Quantity to consume |
| `Quantity to Consume (Base)` | Decimal |  | Quantity to consume (in base unit) |
| `Reserved Quantity` | Decimal |  | Reserved quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Avail. Warning` | Boolean |  | Insufficient stock warning |
| `Substitution Available` | Boolean |  | Has a substitute; FlowField, not in SQL, calculated from Item Substitution |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `Quantity per` | Decimal |  | Quantity per unit |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Cost Amount` | Decimal |  | Total cost of the quantity |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Pick Qty.` | Decimal |  | Pick quantity; FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Pick Qty. (Base)` | Decimal |  | Pick quantity (in base unit); FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Qty. Picked` | Decimal |  | Quantity picked |
| `Qty. Picked (Base)` | Decimal |  | Quantity picked (in base unit) |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Posted Total CO2e` | Decimal |  | Total CO2 equivalent posted; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Assembly Header`](#assembly-header) | Matches No.; Document Type = Document Type |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; Code = Variant Code; when Type = Item |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |

## Posted Assembly Header

Posted assembly order headers

> Table number 910. SQL name: `[COMPANY NAME$Posted Assembly Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Assembly Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Search Description` | Code | 100 | Alternative description used when searching |
| `Description 2` | Text | 50 | Second description line |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Assembly Comment Line |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Item Rcpt. Entry No.` | Integer |  | Number of the item ledger entry for the receipt |
| `Quantity` | Decimal |  | Number of units |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Assemble to Order` | Boolean |  | Assembled to order; FlowField, not in SQL, calculated from Posted Assemble-to-Order Link |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Cost Amount` | Decimal |  | Total cost of the quantity |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Reversed` | Boolean |  | The entry has been reversed |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Order No. Series` | Code | 20 | Number series for orders |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No.; Code = Variant Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |

## Posted Assembly Line

Posted assembly order lines

> Table number 911. SQL name: `[COMPANY NAME$Posted Assembly Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Assembly Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Type` | Enum |  | Kind of record (0 blank, 1 Item, 2 Resource) |
| `No.` | Code | 20 | Number that identifies the record |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Lead-Time Offset` | DateFormula |  | Days a component is needed later than the start |
| `Resource Usage Type` | Option |  | How resource usage is handled (0 blank, 1 Direct, 2 Fixed) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Position` | Code | 10 | Position in the assembly |
| `Position 2` | Code | 10 | Second location |
| `Position 3` | Code | 10 | Third location |
| `Item Shpt. Entry No.` | Integer |  | Number of the item entry for the shipment |
| `Quantity` | Decimal |  | Number of units |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Quantity per` | Decimal |  | Quantity per unit |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Cost Amount` | Decimal |  | Total cost of the quantity |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; Code = Variant Code; when Type = Item |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Inventory Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |

## Assemble-to-Order Link

Link between a sales line and an assembly order

> Table number 904. SQL name: `[COMPANY NAME$Assemble-to-Order Link$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Assemble-to-Order Link]` in NAV (if that version has it).

**Primary key:** `Assembly Document Type, Assembly Document No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Assembly Document Type` | Enum |  | Assembly document type (0 Quote, 1 Order, 4 Blanket Order) |
| `Assembly Document No.` | Code | 20 | Assembly document number |
| `Type` | Enum |  | Kind of record (0 blank, 1 Sale, 2 Project) |
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Assembled Quantity` | Decimal |  | Quantity assembled |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Assembly Document No.` | [`Assembly Header`](#assembly-header) | Matches the key; Document Type = Assembly Document Type; No. = Assembly Document No. |
| `Document No.` | [`Sales Line`](05-satis.md#sales-line) | Matches Document No.; Document Type = Document Type; Document No. = Document No.; Line No. = Document Line No.; when Type = Sale |
| `Document No.` | [`Job Planning Line`](12-proje-kaynak.md#job-planning-line) | Matches Document No.; Job No. = Job No.; Job Task No. = Job Task No.; Line No. = Document Line No.; when Type = Job |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |

## Assembly Setup

Assembly setup (single row)

> Table number 905. SQL name: `[COMPANY NAME$Assembly Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Assembly Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Stockout Warning` | Boolean |  | Stockout warning |
| `Assembly Order Nos.` | Code | 20 | Number series for assembly orders |
| `Assembly Quote Nos.` | Code | 20 | Number series for assembly quotes |
| `Blanket Assembly Order Nos.` | Code | 20 | Number series for blanket assembly orders |
| `Posted Assembly Order Nos.` | Code | 20 | Number series for posted assembly orders |
| `Copy Component Dimensions from` | Option |  | Where component dimensions are copied from (0 Item/Resource Card, 1 Order Header) |
| `Default Location for Orders` | Code | 10 | Default location for orders |
| `Copy Comments when Posting` | Boolean |  | Copy comments when posting |
| `Create Movements Automatically` | Boolean |  | Create movements automatically |
| `Default Gen. Bus. Post. Group` | Code | 20 | Default general business posting group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Assembly Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Assembly Quote Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Blanket Assembly Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Assembly Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Default Location for Orders` | [`Location`](08-stok.md#location) | Matches Code |
| `Default Gen. Bus. Post. Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |

## Prod. Order Comp. Cmt Line

Comments on production order components

> Table number 5416. SQL name: `[COMPANY NAME$Prod_ Order Comp_ Cmt Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Prod_ Order Comp_ Cmt Line]` in NAV (if that version has it).

**Primary key:** `Status, Prod. Order No., Prod. Order Line No., Prod. Order BOM Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Prod. Order BOM Line No.` | Integer |  | Line of the production order component |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Comment` | Text | 80 | Free text comment |
| `Code` | Code | 10 | Short code that identifies the record |
| `Status` | Enum |  | Stage the record is in (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Prod. Order Line No.` | Integer |  | Production order line number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Prod. Order BOM Line No.` | [`Prod. Order Component`](#prod-order-component) | Matches Line No.; Status = Status; Prod. Order No. = Prod. Order No.; Prod. Order Line No. = Prod. Order Line No. |
| `Prod. Order No.` | [`Production Order`](#production-order) | Matches No.; Status = Status |
| `Prod. Order Line No.` | [`Prod. Order Line`](#prod-order-line) | Matches Line No.; Status = Status; Prod. Order No. = Prod. Order No. |

## Prod. Order Rtng Comment Line

Comments on production order operations

> Table number 5415. SQL name: `[COMPANY NAME$Prod_ Order Rtng Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Prod_ Order Rtng Comment Line]` in NAV (if that version has it).

**Primary key:** `Status, Prod. Order No., Routing Reference No., Routing No., Operation No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Operation No.` | Code | 10 | Step in the routing |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Comment` | Text | 80 | Free text comment |
| `Code` | Code | 10 | Short code that identifies the record |
| `Status` | Enum |  | Stage the record is in (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `Operation No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Matches Operation No.; Status = Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Prod. Order No.` | [`Production Order`](#production-order) | Matches No.; Status = Status |
| `Routing Reference No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Matches Routing Reference No.; Routing No. = Routing No.; Operation No. = Operation No.; Prod. Order No. = Prod. Order No.; Status = Status |

## Prod. Order Routing Personnel

Personnel of production order operations

> Table number 5412. SQL name: `[COMPANY NAME$Prod_ Order Routing Personnel$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Prod_ Order Routing Personnel]` in NAV (if that version has it).

**Primary key:** `Status, Prod. Order No., Routing Reference No., Routing No., Operation No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Operation No.` | Code | 10 | Step in the routing |
| `Status` | Enum |  | Stage the record is in (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `Operation No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Matches Operation No.; Status = Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Prod. Order No.` | [`Production Order`](#production-order) | Matches No.; Status = Status |
| `Routing Reference No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Matches Routing Reference No.; Routing No. = Routing No.; Operation No. = Operation No.; Prod. Order No. = Prod. Order No.; Status = Status |

## Prod. Order Routing Tool

Tools of production order operations

> Table number 5411. SQL name: `[COMPANY NAME$Prod_ Order Routing Tool$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Prod_ Order Routing Tool]` in NAV (if that version has it).

**Primary key:** `Status, Prod. Order No., Routing Reference No., Routing No., Operation No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Operation No.` | Code | 10 | Step in the routing |
| `Status` | Enum |  | Stage the record is in (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `Operation No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Matches Operation No.; Status = Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Prod. Order No.` | [`Production Order`](#production-order) | Matches No.; Status = Status |
| `Routing Reference No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Matches Routing Reference No.; Routing No. = Routing No.; Operation No. = Operation No.; Prod. Order No. = Prod. Order No.; Status = Status |

## Prod. Order Rtng Qlty Meas.

Quality measures of production order operations

> Table number 5413. SQL name: `[COMPANY NAME$Prod_ Order Rtng Qlty Meas_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Prod_ Order Rtng Qlty Meas_]` in NAV (if that version has it).

**Primary key:** `Status, Prod. Order No., Routing Reference No., Routing No., Operation No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Qlty Measure Code` | Code | 10 | Quality measure code |
| `Description` | Text | 100 | Text that describes the record |
| `Min. Value` | Decimal |  | Minimum value |
| `Max. Value` | Decimal |  | Maximum value |
| `Mean Tolerance` | Decimal |  | Average tolerance |
| `Operation No.` | Code | 10 | Step in the routing |
| `Status` | Enum |  | Stage the record is in (0 Simulated, 1 Planned, 2 Firm Planned, 3 Released, 4 Finished) |
| `Prod. Order No.` | Code | 20 | Production order number |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `Qlty Measure Code` | [`Quality Measure`](#quality-measure) | Matches Code |
| `Operation No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Matches Operation No.; Status = Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Prod. Order No.` | [`Production Order`](#production-order) | Matches No.; Status = Status |
| `Routing Reference No.` | [`Prod. Order Routing Line`](#prod-order-routing-line) | Matches Routing Reference No.; Routing No. = Routing No.; Operation No. = Operation No.; Prod. Order No. = Prod. Order No.; Status = Status |

## Production BOM Comment Line

Comments on production BOM lines

> Table number 99000776. SQL name: `[COMPANY NAME$Production BOM Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Production BOM Comment Line]` in NAV (if that version has it).

**Primary key:** `Production BOM No., BOM Line No., Version Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Production BOM No.` | Code | 20 | Bill of materials used in production |
| `BOM Line No.` | Integer |  | Line number in the bill of materials |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Version Code` | Code | 20 | Code of the version |
| `Date` | Date |  | Date of the record |
| `Comment` | Text | 80 | Free text comment |
| `Code` | Code | 10 | Short code that identifies the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Production BOM No.` | [`Production BOM Header`](#production-bom-header) | Matches No. |
| `BOM Line No.` | [`Production BOM Line`](#production-bom-line) | Matches Line No.; Production BOM No. = Production BOM No. |
| `Version Code` | [`Production BOM Version`](#production-bom-version) | Matches Version Code; Production BOM No. = Production BOM No.; Version Code = Version Code |

## Routing Comment Line

Comments on routing operations

> Table number 99000775. SQL name: `[COMPANY NAME$Routing Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Routing Comment Line]` in NAV (if that version has it).

**Primary key:** `Routing No., Version Code, Operation No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Operation No.` | Code | 10 | Step in the routing |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Version Code` | Code | 20 | Code of the version |
| `Date` | Date |  | Date of the record |
| `Comment` | Text | 80 | Free text comment |
| `Code` | Code | 10 | Short code that identifies the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Routing No.` | [`Routing Header`](#routing-header) | Matches No. |
| `Operation No.` | [`Routing Line`](#routing-line) | Matches Operation No.; Routing No. = Routing No.; Version Code = Version Code |
| `Version Code` | [`Routing Version`](#routing-version) | Matches Version Code; Routing No. = Routing No. |

## Manufacturing Comment Line

Comments on work centers, machine centers, BOMs and routings

> Table number 99000770. SQL name: `[COMPANY NAME$Manufacturing Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Manufacturing Comment Line]` in NAV (if that version has it).

**Primary key:** `Table Name, No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Name` | Enum |  | Name of the table referred to (0 Work Center, 1 Machine Center, 2 Routing Header, 3 Production BOM Header) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Work Center`](#work-center) | Matches No.; when Table Name = Work Center |
| `No.` | [`Machine Center`](#machine-center) | Matches No.; when Table Name = Machine Center |
| `No.` | [`Routing Header`](#routing-header) | Matches No.; when Table Name = Routing Header |
| `No.` | [`Production BOM Header`](#production-bom-header) | Matches No.; when Table Name = Production BOM Header |

## Standard Task Description

Description texts of standard tasks

> Table number 99000783. SQL name: `[COMPANY NAME$Standard Task Description$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Task Description]` in NAV (if that version has it).

**Primary key:** `Standard Task Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Standard Task Code` | Code | 10 | Standard task the operation is based on |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Text` | Text | 50 | Content of the text line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Standard Task Code` | [`Standard Task`](#standard-task) | Matches Code |

## Standard Task Personnel

Personnel of standard tasks

> Table number 99000782. SQL name: `[COMPANY NAME$Standard Task Personnel$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Task Personnel]` in NAV (if that version has it).

**Primary key:** `Standard Task Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Standard Task Code` | Code | 10 | Standard task the operation is based on |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Standard Task Code` | [`Standard Task`](#standard-task) | Matches Code |

## Standard Task Tool

Tools of standard tasks

> Table number 99000781. SQL name: `[COMPANY NAME$Standard Task Tool$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Task Tool]` in NAV (if that version has it).

**Primary key:** `Standard Task Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Standard Task Code` | Code | 10 | Standard task the operation is based on |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Standard Task Code` | [`Standard Task`](#standard-task) | Matches Code |

## Standard Task Quality Measure

Quality measures of standard tasks

> Table number 99000784. SQL name: `[COMPANY NAME$Standard Task Quality Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Task Quality Measure]` in NAV (if that version has it).

**Primary key:** `Standard Task Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Standard Task Code` | Code | 10 | Standard task the operation is based on |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Qlty Measure Code` | Code | 10 | Quality measure code |
| `Description` | Text | 100 | Text that describes the record |
| `Min. Value` | Decimal |  | Minimum value |
| `Max. Value` | Decimal |  | Maximum value |
| `Mean Tolerance` | Decimal |  | Average tolerance |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Standard Task Code` | [`Standard Task`](#standard-task) | Matches Code |
| `Qlty Measure Code` | [`Quality Measure`](#quality-measure) | Matches Code |

## Registered Absence

Absences registered for work and machine centers

> Table number 99000848. SQL name: `[COMPANY NAME$Registered Absence$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Registered Absence]` in NAV (if that version has it).

**Primary key:** `Capacity Type, No., Date, Starting Time, Ending Time`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Capacity Type` | Enum |  | Capacity type (0 Work Center, 1 Machine Center) |
| `No.` | Code | 20 | Number that identifies the record |
| `Date` | Date |  | Date of the record |
| `Starting Time` | Time |  | Time of day it starts |
| `Ending Time` | Time |  | Time of day it ends |
| `Description` | Text | 100 | Text that describes the record |
| `Capacity` | Decimal |  | How much work it can do at the same time |
| `Starting Date-Time` | DateTime |  | Start date and time |
| `Ending Date-Time` | DateTime |  | End date and time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Work Center`](#work-center) | Matches No.; when Capacity Type = Work Center |
| `No.` | [`Machine Center`](#machine-center) | Matches No.; when Capacity Type = Machine Center |

## Assembly Comment Line

Comments on assembly orders

> Table number 906. SQL name: `[COMPANY NAME$Assembly Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Assembly Comment Line]` in NAV (if that version has it).

**Primary key:** `Document Type, Document No., Document Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Assembly Order, 4 Blanket Order, 5 Posted Assembly) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Posted Assembly Header`](#posted-assembly-header) | Matches No.; when Document Type = Posted Assembly |
| `Document No.` | [`Assembly Header`](#assembly-header) | Matches No.; Document Type = Document Type |

## Posted Assemble-to-Order Link

Link between a posted sales line and a posted assembly

> Table number 914. SQL name: `[COMPANY NAME$Posted Assemble-to-Order Link$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Assemble-to-Order Link]` in NAV (if that version has it).

**Primary key:** `Assembly Document Type, Assembly Document No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Assembly Document Type` | Option |  | Assembly document type (0 blank, 1 Assembly) |
| `Assembly Document No.` | Code | 20 | Assembly document number |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Sales Shipment) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Assembled Quantity` | Decimal |  | Quantity assembled |
| `Assembled Quantity (Base)` | Decimal |  | Quantity assembled (in base unit) |
| `Assembly Order No.` | Code | 20 | Assembly order it belongs to |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Assembly Document No.` | [`Posted Assembly Header`](#posted-assembly-header) | Matches No.; No. = Assembly Document No.; when Assembly Document Type = Assembly |
| `Document No.` | [`Sales Shipment Line`](05-satis.md#sales-shipment-line) | Matches Document No.; Document No. = Document No.; Line No. = Document Line No.; when Document Type = Sales Shipment |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
