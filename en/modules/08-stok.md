# Inventory

[← Home](../README.md) · [Türkçe](../../moduller/08-stok.md) · 108 tables

| Table | Description |
|---|---|
| [`Item`](#item) | Item card (goods, services) |
| [`Item Ledger Entry`](#item-ledger-entry) | Item ledger entries (quantities) |
| [`Value Entry`](#value-entry) | Value entries: cost and sales amounts of item ledger entries |
| [`Item Application Entry`](#item-application-entry) | Application of inbound to outbound item entries |
| [`Item Journal Line`](#item-journal-line) | Unposted item journal lines |
| [`Item Journal Batch`](#item-journal-batch) | Item journal batches |
| [`Item Journal Template`](#item-journal-template) | Item journal templates |
| [`Standard Item Journal`](#standard-item-journal) | Headers of reusable item journals |
| [`Standard Item Journal Line`](#standard-item-journal-line) | Lines of reusable item journals |
| [`Item Register`](#item-register) | Item registers: first and last entry numbers of each posting |
| [`Item Variant`](#item-variant) | Item variants (color, size and so on) |
| [`Item Unit of Measure`](#item-unit-of-measure) | Units of measure of an item and their conversion factors |
| [`Item Category`](#item-category) | Item categories |
| [`Item Translation`](#item-translation) | Translations of item descriptions |
| [`Item Reference`](#item-reference) | Item references: barcodes, customer and vendor item numbers |
| [`Item Vendor`](#item-vendor) | Vendors of an item and their lead times |
| [`Item Substitution`](#item-substitution) | Item substitutes |
| [`Item Charge`](#item-charge) | Item charge types (freight, insurance, customs) |
| [`Item Templ.`](#item-templ) | Templates for creating new items |
| [`Item Attribute`](#item-attribute) | Item attributes |
| [`Item Attribute Value`](#item-attribute-value) | Values of item attributes |
| [`Item Attribute Value Mapping`](#item-attribute-value-mapping) | Attribute values linked to an item or category |
| [`Nonstock Item`](#nonstock-item) | Catalog items (no item card yet) |
| [`Manufacturer`](#manufacturer) | Manufacturers |
| [`Purchasing`](#purchasing) | Purchasing codes (drop shipment, special order) |
| [`Location`](#location) | Locations (warehouses) |
| [`Stockkeeping Unit`](#stockkeeping-unit) | Stockkeeping units: item settings by location and variant |
| [`Responsibility Center`](#responsibility-center) | Responsibility centers |
| [`Inventory Posting Group`](#inventory-posting-group) | Inventory posting groups |
| [`Inventory Posting Setup`](#inventory-posting-setup) | Inventory posting setup: inventory accounts by location and group |
| [`Inventory Setup`](#inventory-setup) | Inventory setup (single row) |
| [`Inventory Period`](#inventory-period) | Inventory periods |
| [`Inventory Comment Line`](#inventory-comment-line) | Comments on inventory documents |
| [`Transfer Header`](#transfer-header) | Open transfer order headers |
| [`Transfer Line`](#transfer-line) | Open transfer order lines |
| [`Transfer Shipment Header`](#transfer-shipment-header) | Posted transfer shipment headers |
| [`Transfer Shipment Line`](#transfer-shipment-line) | Posted transfer shipment lines |
| [`Transfer Receipt Header`](#transfer-receipt-header) | Posted transfer receipt headers |
| [`Transfer Receipt Line`](#transfer-receipt-line) | Posted transfer receipt lines |
| [`Direct Trans. Header`](#direct-trans-header) | Posted direct transfer headers |
| [`Direct Trans. Line`](#direct-trans-line) | Posted direct transfer lines |
| [`Transfer Route`](#transfer-route) | Transfer routes between locations |
| [`Invt. Document Header`](#invt-document-header) | Headers of open inventory receipts and shipments |
| [`Invt. Document Line`](#invt-document-line) | Lines of open inventory receipts and shipments |
| [`Invt. Receipt Header`](#invt-receipt-header) | Posted inventory receipt headers |
| [`Invt. Receipt Line`](#invt-receipt-line) | Posted inventory receipt lines |
| [`Invt. Shipment Header`](#invt-shipment-header) | Posted inventory shipment headers |
| [`Invt. Shipment Line`](#invt-shipment-line) | Posted inventory shipment lines |
| [`Phys. Inventory Ledger Entry`](#phys-inventory-ledger-entry) | Physical inventory ledger entries |
| [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Physical inventory counting periods |
| [`Phys. Invt. Order Header`](#phys-invt-order-header) | Physical inventory order headers |
| [`Phys. Invt. Order Line`](#phys-invt-order-line) | Physical inventory order lines |
| [`Phys. Invt. Record Header`](#phys-invt-record-header) | Physical inventory recording headers |
| [`Phys. Invt. Record Line`](#phys-invt-record-line) | Physical inventory recording lines |
| [`Item Tracking Code`](#item-tracking-code) | Rules for tracking serial, lot and package numbers |
| [`Serial No. Information`](#serial-no-information) | Serial number information cards |
| [`Lot No. Information`](#lot-no-information) | Lot information cards |
| [`Package No. Information`](#package-no-information) | Package information cards |
| [`Tracking Specification`](#tracking-specification) | Serial, lot and package details entered for document lines |
| [`Item Entry Relation`](#item-entry-relation) | Link between an item entry and a posted document line (tracked items) |
| [`Value Entry Relation`](#value-entry-relation) | Link between a value entry and a posted invoice line (tracked items) |
| [`G/L - Item Ledger Relation`](#gl---item-ledger-relation) | Link between a G/L entry and a value entry |
| [`Post Value Entry to G/L`](#post-value-entry-to-gl) | Value entries waiting to be posted to G/L |
| [`Avg. Cost Adjmt. Entry Point`](#avg-cost-adjmt-entry-point) | Items and dates whose average cost has to be adjusted |
| [`Inventory Adjmt. Entry (Order)`](#inventory-adjmt-entry-order) | Cost adjustment status of production and assembly orders |
| [`Item Budget Name`](#item-budget-name) | Sales and purchase budget headers |
| [`Item Budget Entry`](#item-budget-entry) | Sales and purchase budget entries |
| [`Item Analysis View`](#item-analysis-view) | Item analysis views |
| [`Item Analysis View Entry`](#item-analysis-view-entry) | Entries summarized for item analysis |
| [`Tariff Number`](#tariff-number) | Customs tariff numbers (HS codes) |
| [`Unit of Measure`](#unit-of-measure) | Units of measure |
| [`Unit of Measure Translation`](#unit-of-measure-translation) | Translations of unit of measure descriptions |
| [`Item Attribute Translation`](#item-attribute-translation) | Translations of item attribute names |
| [`Item Attr. Value Translation`](#item-attr-value-translation) | Translations of item attribute values |
| [`Item Var. Attr. Value Mapping`](#item-var-attr-value-mapping) | Attribute values linked to an item variant |
| [`Substitution Condition`](#substitution-condition) | Conditions for using a substitute |
| [`Nonstock Item Setup`](#nonstock-item-setup) | How item numbers are built from catalog items (single row) |
| [`Unit Group`](#unit-group) | Unit of measure groups mapped to Dataverse |
| [`Item Application Entry History`](#item-application-entry-history) | History of deleted or changed item applications |
| [`Stockkeeping Unit Comment Line`](#stockkeeping-unit-comment-line) | Comments on stockkeeping units |
| [`Item Tracking Comment`](#item-tracking-comment) | Comments on serial, lot and package information cards |
| [`Phys. Invt. Comment Line`](#phys-invt-comment-line) | Comments on physical inventory orders |
| [`Pstd. Phys. Invt. Order Hdr`](#pstd-phys-invt-order-hdr) | Posted physical inventory order headers |
| [`Pstd. Phys. Invt. Order Line`](#pstd-phys-invt-order-line) | Posted physical inventory order lines |
| [`Pstd. Phys. Invt. Record Hdr`](#pstd-phys-invt-record-hdr) | Posted physical inventory recording headers |
| [`Pstd. Phys. Invt. Record Line`](#pstd-phys-invt-record-line) | Posted physical inventory recording lines |
| [`Pstd. Phys. Invt. Tracking`](#pstd-phys-invt-tracking) | Differences by serial and lot number in posted physical inventory |
| [`Exp. Invt. Order Tracking`](#exp-invt-order-tracking) | Expected serial, lot and package numbers on a physical inventory order |
| [`Pstd.Exp.Invt.Order.Tracking`](#pstdexpinvtordertracking) | Expected serial, lot and package numbers of a posted physical inventory order |
| [`Invt. Order Tracking`](#invt-order-tracking) | Recorded and expected quantity by serial, lot and package number on a physical inventory order |
| [`Inventory Period Entry`](#inventory-period-entry) | History of closing and reopening inventory periods |
| [`Standard Cost Worksheet Name`](#standard-cost-worksheet-name) | Names of standard cost worksheets |
| [`Standard Cost Worksheet`](#standard-cost-worksheet) | Lines of the worksheet for changing standard costs in bulk |
| [`Cost Adjustment Log`](#cost-adjustment-log) | Log of cost adjustment runs |
| [`Cost Adjmt. Action Message`](#cost-adjmt-action-message) | Warnings and suggestions about cost adjustment |
| [`Inventory Report Header`](#inventory-report-header) | Header of the inventory to G/L reconciliation report |
| [`Inventory Report Entry`](#inventory-report-entry) | Lines of the inventory to G/L reconciliation report |
| [`Item Analysis View Filter`](#item-analysis-view-filter) | Dimension filters of item analysis views |
| [`Item Analysis View Budg. Entry`](#item-analysis-view-budg-entry) | Budget entries summarized for item analysis |
| [`Analysis Report Name`](#analysis-report-name) | Sales, purchase and inventory analysis reports |
| [`Analysis Line Template`](#analysis-line-template) | Row templates of analysis reports |
| [`Analysis Line`](#analysis-line) | Row definitions of analysis reports |
| [`Analysis Column Template`](#analysis-column-template) | Column templates of analysis reports |
| [`Analysis Column`](#analysis-column) | Column definitions of analysis reports |
| [`Analysis Type`](#analysis-type) | Measures used in analysis columns |
| [`ABC Analysis Setup`](#abc-analysis-setup) | Class shares for ABC analysis (single row) |
| [`Matched Order Line`](#matched-order-line) | Link between an invoice line and its matched order lines |
| [`Posted Matched Order Line`](#posted-matched-order-line) | Link between a posted invoice line and order lines |

## Item

Item card (goods, services)

> Table number 27. SQL name: `[COMPANY NAME$Item$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item]` in NAV (if that version has it).

> The quantity on hand (`Inventory`) is a FlowField: sum `Quantity` in `Item Ledger Entry`.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Sales and Inventory Forecast `$c526b3e9-b8ca-4683-81ba-fcd5f6b1472a`; Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number of the item card |
| `No. 2` | Code | 20 | Second number |
| `Description` | Text | 100 | Text that describes the record |
| `Search Description` | Code | 100 | Alternative description used when searching |
| `Description 2` | Text | 50 | Second description line |
| `Assembly BOM` | Boolean |  | Has an assembly BOM; FlowField, not in SQL, calculated from BOM Component |
| `Base Unit of Measure` | Code | 10 | Unit the inventory is kept in |
| `Price Unit Conversion` | Integer |  | Price unit conversion |
| `Type` | Enum |  | Item type (0 Inventory, 1 Service, 2 Non-Inventory) |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Item Disc. Group` | Code | 20 | Item discount group |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Statistics Group` | Integer |  | Group used in statistics |
| `Commission Group` | Integer |  | Commission group |
| `Unit Price` | Decimal |  | Unit sales price |
| `Price/Profit Calculation` | Enum |  | Relation used to calculate price and profit (0 Profit=Price-Cost, 1 Price=Cost+Profit, 2 No Relationship) |
| `Profit %` | Decimal |  | Profit percentage |
| `Costing Method` | Enum |  | Costing method (0 FIFO, 1 LIFO, 2 Specific, 3 Average, 4 Standard) |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Standard Cost` | Decimal |  | Standard cost |
| `Last Direct Cost` | Decimal |  | Last direct cost |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Cost is Adjusted` | Boolean |  | Cost has been adjusted |
| `Allow Online Adjustment` | Boolean |  | Allow online cost adjustment |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Lead Time Calculation` | DateFormula |  | Lead time formula |
| `Reorder Point` | Decimal |  | Reorder point |
| `Maximum Inventory` | Decimal |  | Maximum inventory |
| `Reorder Quantity` | Decimal |  | Reorder quantity |
| `Alternative Item No.` | Code | 20 | Alternative item number |
| `Unit List Price` | Decimal |  | List price per unit |
| `Duty Due %` | Decimal |  | Customs duty (%) |
| `Duty Code` | Code | 10 | Customs duty code |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Durability` | Code | 10 | Durability |
| `Freight Type` | Code | 10 | Freight type |
| `Tariff No.` | Code | 20 | Customs tariff number |
| `Duty Unit Conversion` | Decimal |  | Conversion to the customs unit |
| `Country/Region Purchased Code` | Code | 10 | Country/region code it was purchased from |
| `Budget Quantity` | Decimal |  | Budget quantity |
| `Budgeted Amount` | Decimal |  | Amount planned in the budget |
| `Budget Profit` | Decimal |  | Budget profit |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Comment Line |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Cost is Posted to G/L` | Boolean |  | Cost has been posted to G/L; FlowField, not in SQL, calculated from Post Value Entry to G/L |
| `Block Reason` | Text | 250 | Reason it is blocked |
| `Last DateTime Modified` | DateTime |  | Date and time last changed |
| `Last Date Modified` | Date |  | Date last changed |
| `Last Time Modified` | Time |  | Time last changed |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Inventory` | Decimal |  | Quantity on hand; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Net Invoiced Qty.` | Decimal |  | Net quantity invoiced; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Net Change` | Decimal |  | Net change in the period; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Purchases (Qty.)` | Decimal |  | Purchase quantity; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Sales (Qty.)` | Decimal |  | Sales quantity; FlowField, not in SQL, calculated from Value Entry |
| `Positive Adjmt. (Qty.)` | Decimal |  | Quantity of positive adjustments; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Negative Adjmt. (Qty.)` | Decimal |  | Quantity of negative adjustments; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Purchases (LCY)` | Decimal |  | Purchase amount, in local currency; FlowField, not in SQL, calculated from Value Entry |
| `Sales (LCY)` | Decimal |  | Sales amount, in local currency; FlowField, not in SQL, calculated from Value Entry |
| `Positive Adjmt. (LCY)` | Decimal |  | Positive adjustment, in local currency; FlowField, not in SQL, calculated from Value Entry |
| `Negative Adjmt. (LCY)` | Decimal |  | Negative adjustment, in local currency; FlowField, not in SQL, calculated from Value Entry |
| `COGS (LCY)` | Decimal |  | Cost of goods sold, in local currency; FlowField, not in SQL, calculated from Value Entry |
| `Qty. on Purch. Order` | Decimal |  | Quantity on purchase orders; FlowField, not in SQL, calculated from Purchase Line |
| `Qty. on Sales Order` | Decimal |  | Quantity on sales orders; FlowField, not in SQL, calculated from Sales Line |
| `Price Includes VAT` | Boolean |  | The price already contains VAT |
| `Drop Shipment Filter` | Boolean |  | Filter on drop shipments (vendor to customer); FlowFilter, not in SQL |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | VAT business posting group used for the price |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Picture` | MediaSet |  | Image |
| `Transferred (Qty.)` | Decimal |  | Quantity transferred; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Transferred (LCY)` | Decimal |  | Transferred, in local currency; FlowField, not in SQL, calculated from Value Entry |
| `Country/Region of Origin Code` | Code | 10 | Country/region code of origin |
| `Automatic Ext. Texts` | Boolean |  | Whether extended texts are added automatically |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `Reserved Qty. on Inventory` | Decimal |  | Quantity reserved from stock; FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Qty. on Purch. Orders` | Decimal |  | Quantity reserved from purchase orders; FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Qty. on Sales Orders` | Decimal |  | Quantity reserved for sales orders; FlowField, not in SQL, calculated from Reservation Entry |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Res. Qty. on Outbound Transfer` | Decimal |  | Quantity reserved for outbound transfers; FlowField, not in SQL, calculated from Reservation Entry |
| `Res. Qty. on Inbound Transfer` | Decimal |  | Quantity reserved from inbound transfers; FlowField, not in SQL, calculated from Reservation Entry |
| `Res. Qty. on Sales Returns` | Decimal |  | Quantity reserved from sales returns; FlowField, not in SQL, calculated from Reservation Entry |
| `Res. Qty. on Purch. Returns` | Decimal |  | Quantity reserved for purchase returns; FlowField, not in SQL, calculated from Reservation Entry |
| `Stockout Warning` | Option |  | Stockout warning (0 Default, 1 No, 2 Yes) |
| `Prevent Negative Inventory` | Option |  | Prevent negative inventory (0 Default, 1 No, 2 Yes) |
| `Variant Mandatory if Exists` | Option |  | Mandatory if variants exist (0 Default, 1 No, 2 Yes) |
| `Application Wksh. User ID` | Code | 128 | User who is using the application worksheet |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Assembly Policy` | Enum |  | Assembly policy (0 Assemble-to-Stock, 1 Assemble-to-Order) |
| `Qty. on Job Order` | Decimal |  | Quantity on projects; FlowField, not in SQL, calculated from Job Planning Line |
| `Res. Qty. on Job Order` | Decimal |  | Quantity reserved for projects; FlowField, not in SQL, calculated from Reservation Entry |
| `GTIN` | Code | 14 | Global Trade Item Number (GTIN, barcode) |
| `Default Deferral Template Code` | Code | 10 | Default deferral template code |
| `Low-Level Code` | Integer |  | Lowest level in the bill of materials |
| `Lot Size` | Decimal |  | Quantity the production times or costs are based on |
| `Serial Nos.` | Code | 20 | Number series for serial numbers |
| `Last Unit Cost Calc. Date` | Date |  | Date the unit cost was last calculated |
| `Rolled-up Material Cost` | Decimal |  | Rolled-up material cost |
| `Rolled-up Capacity Cost` | Decimal |  | Rolled-up capacity cost |
| `Scrap %` | Decimal |  | Share of material expected to be lost |
| `Rolled-up Mat. Non-Invt. Cost` | Decimal |  | Rolled-up non-inventory material cost |
| `Inventory Value Zero` | Boolean |  | Inventory value is zero |
| `Discrete Order Quantity` | Integer |  | Quantity on special orders |
| `Minimum Order Quantity` | Decimal |  | Minimum order quantity |
| `Maximum Order Quantity` | Decimal |  | Maximum order quantity |
| `Safety Stock Quantity` | Decimal |  | Safety stock quantity |
| `Order Multiple` | Decimal |  | Order multiple |
| `Safety Lead Time` | DateFormula |  | Extra time added to protect against delays |
| `Flushing Method` | Enum |  | Flushing method (0 Manual, 1 Forward, 2 Backward, 3 Pick + Forward, 4 Pick + Backward, 6 Pick + Manual) |
| `Replenishment System` | Enum |  | Replenishment system (0 Purchase, 1 Prod. Order, 2 Transfer, 3 Assembly, 4 blank) |
| `Rounding Precision` | Decimal |  | Rounding precision |
| `Bin Filter` | Code | 20 | Filter on bins; FlowFilter, not in SQL |
| `Variant Filter` | Code | 10 | Filter on variants; FlowFilter, not in SQL |
| `Sales Unit of Measure` | Code | 10 | Sales unit of measure |
| `Purch. Unit of Measure` | Code | 10 | Purchase unit of measure |
| `Unit of Measure Filter` | Code | 10 | Filter on unit of measure; FlowFilter, not in SQL |
| `Time Bucket` | DateFormula |  | Time bucket |
| `Res. Qty. on Req. Line` | Decimal |  | Quantity reserved from requisition lines; FlowField, not in SQL, calculated from Reservation Entry |
| `Reordering Policy` | Enum |  | Reordering policy (0 blank, 1 Fixed Reorder Qty., 2 Maximum Qty., 3 Order, 4 Lot-for-Lot) |
| `Include Inventory` | Boolean |  | Consider inventory on hand in planning |
| `Manufacturing Policy` | Enum |  | Manufacturing policy (0 Make-to-Stock, 1 Make-to-Order) |
| `Rescheduling Period` | DateFormula |  | Rescheduling period |
| `Lot Accumulation Period` | DateFormula |  | Lot accumulation period |
| `Dampener Period` | DateFormula |  | Threshold for small changes (time) |
| `Dampener Quantity` | Decimal |  | Threshold for small changes (quantity) |
| `Overflow Level` | Decimal |  | Overflow level |
| `Planning Transfer Ship. (Qty).` | Decimal |  | Planned transfer shipment quantity; FlowField, not in SQL, calculated from Requisition Line |
| `Planning Worksheet (Qty.)` | Decimal |  | Quantity on the planning worksheet; FlowField, not in SQL, calculated from Requisition Line |
| `Stockkeeping Unit Exists` | Boolean |  | Has stockkeeping units; FlowField, not in SQL, calculated from Stockkeeping Unit |
| `Manufacturer Code` | Code | 10 | Manufacturer code |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Created From Nonstock Item` | Boolean |  | Created from a catalog item |
| `Substitutes Exist` | Boolean |  | Has a substitute; FlowField, not in SQL, calculated from Item Substitution |
| `Qty. in Transit` | Decimal |  | Quantity in transit; FlowField, not in SQL, calculated from Transfer Line |
| `Trans. Ord. Receipt (Qty.)` | Decimal |  | Receipt quantity on transfer orders; FlowField, not in SQL, calculated from Transfer Line |
| `Trans. Ord. Shipment (Qty.)` | Decimal |  | Shipment quantity on transfer orders; FlowField, not in SQL, calculated from Transfer Line |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Qty. Assigned to ship` | Decimal |  | Quantity assigned to shipments; FlowField, not in SQL, calculated from Warehouse Shipment Line |
| `Qty. Picked` | Decimal |  | Quantity picked; FlowField, not in SQL, calculated from Warehouse Shipment Line |
| `Excluded from Cost Adjustment` | Boolean |  | Excluded from cost adjustment |
| `Item Tracking Code` | Code | 10 | Item tracking code |
| `Lot Nos.` | Code | 20 | Number series for lots |
| `Expiration Calculation` | DateFormula |  | Expiration date formula |
| `Lot No. Filter` | Code | 50 | Filter on lot numbers; FlowFilter, not in SQL |
| `Serial No. Filter` | Code | 50 | Filter on serial numbers; FlowFilter, not in SQL |
| `Package No. Filter` | Code | 50 | Filter on package numbers; FlowFilter, not in SQL |
| `Qty. on Purch. Return` | Decimal |  | Quantity on purchase returns; FlowField, not in SQL, calculated from Purchase Line |
| `Qty. on Sales Return` | Decimal |  | Quantity on sales returns; FlowField, not in SQL, calculated from Sales Line |
| `No. of Substitutes` | Integer |  | Number of substitutes; FlowField, not in SQL, calculated from Item Substitution |
| `Warehouse Class Code` | Code | 10 | Storage class, such as cold or hazardous |
| `Special Equipment Code` | Code | 10 | Equipment needed for handling, such as a forklift |
| `Put-away Template Code` | Code | 10 | Rules for choosing the put-away bin |
| `Put-away Unit of Measure Code` | Code | 10 | Put-away unit of measure code |
| `Phys Invt Counting Period Code` | Code | 10 | Counting period code |
| `Last Counting Period Update` | Date |  | Last update of the counting period |
| `Last Phys. Invt. Date` | Date |  | Last physical inventory date; FlowField, not in SQL, calculated from Phys. Inventory Ledger Entry |
| `Use Cross-Docking` | Boolean |  | Use cross-docking |
| `Next Counting Start Date` | Date |  | Start of the next count |
| `Next Counting End Date` | Date |  | End of the next count |
| `Unit Group Exists` | Boolean |  | Has a unit group; FlowField, not in SQL, calculated from Unit Group |
| `Identifier Code` | Code | 20 | Identifier (barcode) code; FlowField, not in SQL, calculated from Item Identifier |
| `Unit of Measure Id` | Guid |  | SystemId of the unit of measure |
| `Tax Group Id` | Guid |  | SystemId of the tax group |
| `Sales Blocked` | Boolean |  | Blocked for sales |
| `Purchasing Blocked` | Boolean |  | Blocked for purchasing |
| `Item Category Id` | Guid |  | SystemId of the item category |
| `Inventory Posting Group Id` | Guid |  | SystemId of the inventory posting group |
| `Gen. Prod. Posting Group Id` | Guid |  | SystemId of the general product posting group |
| `Service Blocked` | Boolean |  | Blocked for service |
| `Over-Receipt Code` | Code | 20 | Rule that allows receiving more than ordered |
| `Qty. on Blanket Sales Order` | Decimal |  | Quantity on blanket sales orders; FlowField, not in SQL, calculated from Sales Line |
| `Qty. on Blanket Purch. Order` | Decimal |  | Quantity on blanket purchase orders; FlowField, not in SQL, calculated from Purchase Line |
| `Single-Level Material Cost` | Decimal |  | Single-level material cost |
| `Single-Level Capacity Cost` | Decimal |  | Single-level capacity cost |
| `Single-Level Subcontrd. Cost` | Decimal |  | Single-level subcontracting cost |
| `Single-Level Cap. Ovhd Cost` | Decimal |  | Single-level capacity overhead |
| `Single-Level Mfg. Ovhd Cost` | Decimal |  | Single-level manufacturing overhead |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Rolled-up Subcontracted Cost` | Decimal |  | Rolled-up subcontracting cost |
| `Rolled-up Mfg. Ovhd Cost` | Decimal |  | Rolled-up manufacturing overhead |
| `Rolled-up Cap. Overhead Cost` | Decimal |  | Rolled-up capacity overhead |
| `Planning Issues (Qty.)` | Decimal |  | Planned consumption quantity; FlowField, not in SQL, calculated from Planning Component |
| `Planning Receipt (Qty.)` | Decimal |  | Planned receipt quantity; FlowField, not in SQL, calculated from Requisition Line |
| `Planning Release (Qty.)` | Decimal |  | Planned release quantity; FlowField, not in SQL, calculated from Requisition Line |
| `Purch. Req. Receipt (Qty.)` | Decimal |  | Receipt quantity from purchase requisitions; FlowField, not in SQL, calculated from Requisition Line |
| `Purch. Req. Release (Qty.)` | Decimal |  | Release quantity from purchase requisitions; FlowField, not in SQL, calculated from Requisition Line |
| `Order Tracking Policy` | Enum |  | Order tracking policy (0 None, 1 Tracking Only, 2 Tracking & Action Msg.) |
| `Prod. Forecast Quantity (Base)` | Decimal |  | Production forecast quantity (in base unit); FlowField, not in SQL |
| `Production Forecast Name` | Code | 10 | Production forecast name; FlowFilter, not in SQL |
| `Component Forecast` | Boolean |  | Component forecast; FlowFilter, not in SQL |
| `Critical` | Boolean |  | Critical component |
| `Single-Lvl Mat. Non-Invt. Cost` | Decimal |  | Single-level non-inventory material cost |
| `Allow Whse. Overpick` | Boolean |  | Allow overpicking in the warehouse |
| `Common Item No.` | Code | 20 | Common item number |
| `Res. Qty. on Assembly Order` | Decimal |  | Quantity reserved from assembly orders; FlowField, not in SQL, calculated from Reservation Entry |
| `Res. Qty. on  Asm. Comp.` | Decimal |  | Quantity reserved for assembly components; FlowField, not in SQL, calculated from Reservation Entry |
| `Qty. on Assembly Order` | Decimal |  | Quantity on assembly orders; FlowField, not in SQL, calculated from Assembly Header |
| `Qty. on Asm. Component` | Decimal |  | Quantity on assembly components; FlowField, not in SQL, calculated from Assembly Line |
| `Cost of Open Production Orders` | Decimal |  | Cost of open production orders; FlowField, not in SQL, calculated from Prod. Order Line |
| `Scheduled Receipt (Qty.)` | Decimal |  | Receipt quantity expected from production; FlowField, not in SQL, calculated from Prod. Order Line |
| `Reserved Qty. on Prod. Order` | Decimal |  | Quantity reserved from the production order; FlowField, not in SQL, calculated from Reservation Entry |
| `Res. Qty. on Prod. Order Comp.` | Decimal |  | Quantity reserved for production components; FlowField, not in SQL, calculated from Reservation Entry |
| `Production Blocked` | Enum |  | Blocked for production (0 blank, 1 Output) |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Production BOM No.` | Code | 20 | Bill of materials used in production |
| `Planned Order Receipt (Qty.)` | Decimal |  | Planned order receipt; FlowField, not in SQL, calculated from Prod. Order Line |
| `FP Order Receipt (Qty.)` | Decimal |  | Receipt quantity from firm planned orders; FlowField, not in SQL, calculated from Prod. Order Line |
| `Rel. Order Receipt (Qty.)` | Decimal |  | Receipt quantity from released orders; FlowField, not in SQL, calculated from Prod. Order Line |
| `Planned Order Release (Qty.)` | Decimal |  | Release quantity of planned orders; FlowField, not in SQL, calculated from Prod. Order Line |
| `Qty. on Prod. Order` | Decimal |  | Quantity on production orders; FlowField, not in SQL, calculated from Prod. Order Line |
| `Qty. on Component Lines` | Decimal |  | Quantity on production component lines; FlowField, not in SQL, calculated from Prod. Order Component |
| `Service Item Group` | Code | 10 | Service item group |
| `Qty. on Service Order` | Decimal |  | Quantity on service orders; FlowField, not in SQL, calculated from Service Line |
| `Res. Qty. on Service Orders` | Decimal |  | Quantity reserved for service orders; FlowField, not in SQL, calculated from Reservation Entry |
| `Subscription Option` | Enum |  | How the item is used in subscriptions; added by Subscription Billing |
| `Sust. Cert. No.` | Code | 50 | Number of the sustainability certificate; added by Sustainability |
| `Sust. Cert. Name` | Text | 100 | Name of the sustainability certificate; added by Sustainability |
| `GHG Credit` | Boolean |  | Item with carbon credits; added by Sustainability |
| `Carbon Credit Per UOM` | Decimal |  | Carbon credit per unit; added by Sustainability |
| `Default Sust. Account` | Code | 20 | Default sustainability account; added by Sustainability |
| `Default CO2 Emission` | Decimal |  | Default CO2 emission; added by Sustainability |
| `Default CH4 Emission` | Decimal |  | Default CH4 emission; added by Sustainability |
| `Default N2O Emission` | Decimal |  | Default N2O emission; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `CO2e Last Date Modified` | Date |  | Date the CO2 equivalent was last changed; added by Sustainability |
| `Source of Emission Data` | Enum |  | Source of the emission data (0 blank, 1 Vendor, 2 Calculation, 3 Other); added by Sustainability |
| `Emission Verified` | Boolean |  | Emission is verified; added by Sustainability |
| `CBAM Compliance` | Boolean |  | Complies with the carbon border adjustment mechanism (CBAM); added by Sustainability |
| `EPR Category` | Enum |  | Extended producer responsibility category; added by Sustainability |
| `Material Composition No.` | Code | 20 | Material composition number; added by Sustainability |
| `Total EPR Weight` | Decimal |  | Total weight subject to extended producer responsibility; FlowField, not in SQL, calculated from Sust. Item Mat. Comp. Line; added by Sustainability |
| `EPR Fees Per Unit` | Decimal |  | Extended producer responsibility fee per unit; added by Sustainability |
| `End-of-Life Disposal Req.` | Text | 50 | End-of-life disposal is required; added by Sustainability |
| `Item of Concern` | Boolean |  | Item of concern (sustainability); added by Sustainability |
| `Recyclability Percentage` | Decimal |  | Recyclability percentage; added by Sustainability |
| `Energy Efficiency Rating` | Code | 10 | Energy efficiency rating; added by Sustainability |
| `End-of-Life Information` | Text | 50 | End-of-life information; added by Sustainability |
| `Product Classification Type` | Enum |  | Product classification type (0 blank, 1 UNSPSC - UN Standard Products and Services Code); added by Sustainability |
| `Product Classification Code` | Code | 50 | Product classification code; added by Sustainability |
| `Product Classification Name` | Text | 250 | Name of the product classification; FlowField, not in SQL, calculated from Product Classification Code; added by Sustainability |
| `Carbon Tracking Method` | Enum |  | Carbon tracking method (0 Average, 1 Specific); added by Sustainability |
| `Exclude from Intrastat Report` | Boolean |  | Leave out of the Intrastat report; added by Intrastat Core |
| `Supplementary Unit of Measure` | Code | 10 | Supplementary unit of measure (Intrastat); added by Intrastat Core |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Exclude From Service Decl.` | Boolean |  | Leave out of the service declaration; added by Service Declaration |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Withholding tax product posting group; added by Withholding Tax |
| `Has Sales Forecast` | Boolean |  | Has a sales forecast; added by Sales and Inventory Forecast |
| `Excise Tax Type` | Code | 20 | Excise tax type; added by Excise Taxes |
| `Quantity for Excise Tax` | Decimal |  | Taxable quantity; added by Excise Taxes |
| `Excise Unit of Measure Code` | Code | 10 | Unit of measure for the taxable quantity; added by Excise Taxes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Base Unit of Measure` | [`Unit of Measure`](#unit-of-measure) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Item Disc. Group` | [`Item Discount Group`](07-fiyat.md#item-discount-group) | Matches Code |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Alternative Item No.` | [`Item`](#item) | Matches No. |
| `Tariff No.` | [`Tariff Number`](#tariff-number) | Matches No. |
| `Country/Region Purchased Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Country/Region of Origin Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Default Deferral Template Code` | [`Deferral Template`](01-finans.md#deferral-template) | Matches Deferral Code |
| `Serial Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Sales Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = No. |
| `Purch. Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = No. |
| `Manufacturer Code` | [`Manufacturer`](#manufacturer) | Matches Code |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Matches Code |
| `Item Tracking Code` | [`Item Tracking Code`](#item-tracking-code) | Matches Code |
| `Lot Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Warehouse Class Code` | [`Warehouse Class`](09-depo.md#warehouse-class) | Matches Code |
| `Special Equipment Code` | [`Special Equipment`](09-depo.md#special-equipment) | Matches Code |
| `Put-away Template Code` | [`Put-away Template Header`](09-depo.md#put-away-template-header) | Matches Code |
| `Put-away Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = No.; when No. ≠ '' |
| `Put-away Unit of Measure Code` | [`Unit of Measure`](#unit-of-measure) | Matches Code |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Matches Code |
| `Unit of Measure Id` | [`Unit of Measure`](#unit-of-measure) | Matches SystemId |
| `Tax Group Id` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches SystemId |
| `Item Category Id` | [`Item Category`](#item-category) | Matches SystemId |
| `Inventory Posting Group Id` | [`Inventory Posting Group`](#inventory-posting-group) | Matches SystemId |
| `Gen. Prod. Posting Group Id` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches SystemId |
| `Over-Receipt Code` | [`Over-Receipt Code`](06-satinalma.md#over-receipt-code) | Matches Code |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Production BOM No.` | [`Production BOM Header`](10-uretim.md#production-bom-header) | Matches No. |
| `Service Item Group` | [`Service Item Group`](15-servis.md#service-item-group) | Matches Code |
| `Sust. Cert. No.` | [`Sustainability Certificate`](27-surdurulebilirlik.md#sustainability-certificate) | Matches No. |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Material Composition No.` | [`Sust. Item Mat. Comp. Header`](27-surdurulebilirlik.md#sust-item-mat-comp-header) | Matches No. |
| `Product Classification Code` | [`Product Classification Code`](27-surdurulebilirlik.md#product-classification-code) | Matches Code; Type = Product Classification Type |
| `Supplementary Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = No. |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Matches Code |
| `Excise Tax Type` | [`Excise Tax Type`](29-diger-eklentiler.md#excise-tax-type) | Matches Code |
| `Excise Unit of Measure Code` | [`Unit of Measure`](#unit-of-measure) | Matches Code |

## Item Ledger Entry

Item ledger entries (quantities)

> Table number 32. SQL name: `[COMPANY NAME$Item Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Ledger Entry]` in NAV (if that version has it).

> Holds quantities only. Cost and sales amounts are in `Value Entry`; the amount fields here are FlowFields.

> Inbound quantities are positive and outbound quantities negative, so sales show a negative quantity.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Item No.` | Code | 20 | Number of the item card |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Entry Type` | Enum |  | Entry type (0 Purchase, 1 Sale, 2 Positive Adjmt., 3 Negative Adjmt., 4 Transfer, 5 Consumption, 6 Output, 7 blank, 8 Assembly Consumption, 9 Assembly Output) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Quantity` | Decimal |  | Quantity (inbound positive, outbound negative) |
| `Remaining Quantity` | Decimal |  | Quantity that is still open |
| `Invoiced Quantity` | Decimal |  | Quantity that has been invoiced |
| `Item Register No.` | Integer |  | Item register the entry belongs to |
| `SIFT Bucket No.` | Integer |  | Number of the totals (SIFT) bucket |
| `Applies-to Entry` | Integer |  | Number of the inbound entry it is applied to |
| `Open` | Boolean |  | Whether it is open |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Positive` | Boolean |  | Whether the amount is positive |
| `Shpt. Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Customer, 2 Vendor, 3 Item) |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Entry/Exit Point` | Code | 10 | Port or airport the goods pass through |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Reserved Quantity` | Decimal |  | Reserved quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Document Type` | Enum |  | Type of document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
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
| `Assemble to Order` | Boolean |  | Assembled to order |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Purchase` | Boolean |  | Purchase for the project |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Derived from Blanket Order` | Boolean |  | Derived from a blanket order |
| `Originally Ordered No.` | Code | 20 | Item number ordered originally |
| `Originally Ordered Var. Code` | Code | 10 | Variant code ordered originally |
| `Out-of-Stock Substitution` | Boolean |  | Substituted because the item was not available |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Completely Invoiced` | Boolean |  | Completely invoiced |
| `Last Invoice Date` | Date |  | Last invoice date |
| `Applied Entry to Adjust` | Boolean |  | Costs of applied entries still have to be adjusted |
| `Cost Amount (Expected)` | Decimal |  | Cost amount (expected); FlowField, not in SQL, calculated from Value Entry |
| `Cost Amount (Actual)` | Decimal |  | Cost amount (actual); FlowField, not in SQL, calculated from Value Entry |
| `Cost Amount (Non-Invtbl.)` | Decimal |  | Non-inventoriable cost amount; FlowField, not in SQL, calculated from Value Entry |
| `Cost Amount (Expected) (ACY)` | Decimal |  | Cost amount (expected), in additional reporting currency; FlowField, not in SQL, calculated from Value Entry |
| `Cost Amount (Actual) (ACY)` | Decimal |  | Cost amount (actual), in additional reporting currency; FlowField, not in SQL, calculated from Value Entry |
| `Cost Amount (Non-Invtbl.)(ACY)` | Decimal |  | Non-inventoriable cost amount, in additional reporting currency; FlowField, not in SQL, calculated from Value Entry |
| `Purchase Amount (Expected)` | Decimal |  | Purchase amount (expected); FlowField, not in SQL, calculated from Value Entry |
| `Purchase Amount (Actual)` | Decimal |  | Purchase amount (actual); FlowField, not in SQL, calculated from Value Entry |
| `Sales Amount (Expected)` | Decimal |  | Sales amount (expected); FlowField, not in SQL, calculated from Value Entry |
| `Sales Amount (Actual)` | Decimal |  | Sales amount (actual); FlowField, not in SQL, calculated from Value Entry |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Shipped Qty. Not Returned` | Decimal |  | Quantity shipped but not returned |
| `Item Ledger Entry Quantity` | Decimal |  | Quantity of the item ledger entry; FlowField, not in SQL, calculated from Value Entry |
| `Remaining Qty. by Date` | Decimal |  | Remaining quantity at date; FlowField, not in SQL, calculated from Item Application Entry |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Prod. Order Comp. Line No.` | Integer |  | Component line number of the production order |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Expiration Date` | Date |  | End date or expiration date |
| `Item Tracking` | Enum |  | Type of tracking (0 None, 1 Lot No., 2 Lot and Serial No., 3 Serial No., 4 Package No., 5 Lot and Package No., 6 Serial and Package No., 7 Lot and Serial and Package No.) |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Item Description` | Text | 100 | Item description; FlowField, not in SQL, calculated from Item |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `EPR Fee per Unit` | Decimal |  | Extended producer responsibility fee per unit; added by Sustainability |
| `Total EPR Fee` | Decimal |  | Total extended producer responsibility fee; added by Sustainability |
| `EPR Reported` | Boolean |  | Included in the extended producer responsibility report; added by Sustainability |
| `Subc. Prod. Order No.` | Code | 20 | Production order number (subcontracting); added by Subcontracting |
| `Subc. Prod. Order Line No.` | Integer |  | Production order line number (subcontracting); added by Subcontracting |
| `Subc. Purch. Order No.` | Code | 20 | Number of the subcontracting purchase order; added by Subcontracting |
| `Subc. Purch. Order Line No.` | Integer |  | Line number of the subcontracting purchase order; added by Subcontracting |
| `Subc. Operation No.` | Code | 10 | Operation number for subcontracting; added by Subcontracting |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Excise Tax Posted` | Boolean |  | Excise tax has been posted; added by Excise Taxes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Source No.` | [`Item`](#item) | Matches No.; when Source Type = Item |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Item Register No.` | [`Item Register`](#item-register) | Matches No. |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Shpt. Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Originally Ordered No.` | [`Item`](#item) | Matches No. |
| `Originally Ordered Var. Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Originally Ordered No. |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Matches Code |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Subc. Purch. Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No. |
| `Subc. Purch. Order Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Matches Line No.; Document No. = Subc. Purch. Order No. |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |

## Value Entry

Value entries: cost and sales amounts of item ledger entries

> Table number 5802. SQL name: `[COMPANY NAME$Value Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Value Entry]` in NAV (if that version has it).

> One item ledger entry can have several value entries: expected cost, invoice, revaluation, adjustment.

> For sales, `Sales Amount (Actual)` is positive and `Cost Amount (Actual)` is negative.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Item No.` | Code | 20 | Number of the item card |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Item Ledger Entry Type` | Enum |  | Item ledger entry type (0 Purchase, 1 Sale, 2 Positive Adjmt., 3 Negative Adjmt., 4 Transfer, 5 Consumption, 6 Output, 7 blank, 8 Assembly Consumption, 9 Assembly Output) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Source Posting Group` | Code | 20 | Posting group of the source |
| `Item Ledger Entry No.` | Integer |  | Item ledger entry it belongs to |
| `Valued Quantity` | Decimal |  | Valued quantity |
| `Item Ledger Entry Quantity` | Decimal |  | Quantity of the item ledger entry |
| `Invoiced Quantity` | Decimal |  | Quantity that has been invoiced |
| `Cost per Unit` | Decimal |  | Cost per unit |
| `Sales Amount (Actual)` | Decimal |  | Sales amount (actual) |
| `Item Register No.` | Integer |  | Item register the entry belongs to |
| `SIFT Bucket No.` | Integer |  | Number of the totals (SIFT) bucket |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Applies-to Entry` | Integer |  | Number of the inbound entry it is applied to |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Customer, 2 Vendor, 3 Item) |
| `Cost Amount (Actual)` | Decimal |  | Cost amount (actual) |
| `Cost Posted to G/L` | Decimal |  | Cost posted to G/L |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Cost Amount (Actual) (ACY)` | Decimal |  | Cost amount (actual), in additional reporting currency |
| `Cost Posted to G/L (ACY)` | Decimal |  | Cost posted to G/L, in additional reporting currency |
| `Cost per Unit (ACY)` | Decimal |  | Cost per unit, in additional reporting currency |
| `Document Type` | Enum |  | Type of document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Order Type` | Enum |  | Order type (0 blank, 1 Production, 2 Transfer, 3 Service, 4 Assembly) |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Expected Cost` | Boolean |  | Expected cost (not final) |
| `Item Charge No.` | Code | 20 | Item charge such as freight or insurance |
| `Valued By Average Cost` | Boolean |  | Valued at average cost |
| `Partial Revaluation` | Boolean |  | Partial revaluation |
| `Inventoriable` | Boolean |  | Included in the inventory value |
| `Valuation Date` | Date |  | Valuation date |
| `Entry Type` | Enum |  | Entry type (0 Direct Cost, 1 Revaluation, 2 Rounding, 3 Indirect Cost, 4 Variance, 5 Total, 10 Direct Cost - Non Inventory) |
| `Variance Type` | Enum |  | Variance type (0 blank, 1 Purchase, 2 Material, 3 Capacity, 4 Capacity Overhead, 5 Manufacturing Overhead, 6 Subcontracted, 7 Material - Non Inventory) |
| `Purchase Amount (Actual)` | Decimal |  | Purchase amount (actual) |
| `Purchase Amount (Expected)` | Decimal |  | Purchase amount (expected) |
| `Sales Amount (Expected)` | Decimal |  | Sales amount (expected) |
| `Cost Amount (Expected)` | Decimal |  | Cost amount (expected) |
| `Cost Amount (Non-Invtbl.)` | Decimal |  | Non-inventoriable cost amount |
| `Cost Amount (Expected) (ACY)` | Decimal |  | Cost amount (expected), in additional reporting currency |
| `Cost Amount (Non-Invtbl.)(ACY)` | Decimal |  | Non-inventoriable cost amount, in additional reporting currency |
| `Expected Cost Posted to G/L` | Decimal |  | Expected cost posted to G/L |
| `Exp. Cost Posted to G/L (ACY)` | Decimal |  | Expected cost posted to G/L, in additional reporting currency |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Ledger Entry No.` | Integer |  | Project ledger entry number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Adjustment` | Boolean |  | Adjustment entry for costs |
| `Average Cost Exception` | Boolean |  | Exception to the average cost |
| `Capacity Ledger Entry No.` | Integer |  | Capacity ledger entry number |
| `Type` | Enum |  | Kind of record (0 Work Center, 1 Machine Center, 2 blank, 3 Resource) |
| `No.` | Code | 20 | Number that identifies the record |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Item Description` | Text | 100 | Item description; FlowField, not in SQL, calculated from Item |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Source No.` | [`Item`](#item) | Matches No.; when Source Type = Item |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Source Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code; when Source Type = Customer |
| `Source Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Matches Code; when Source Type = Vendor |
| `Source Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code; when Source Type = Item |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Item Register No.` | [`Item Register`](#item-register) | Matches No. |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Item Charge No.` | [`Item Charge`](#item-charge) | Matches No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Job Ledger Entry No.` | [`Job Ledger Entry`](12-proje-kaynak.md#job-ledger-entry) | Matches Entry No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Capacity Ledger Entry No.` | [`Capacity Ledger Entry`](10-uretim.md#capacity-ledger-entry) | Matches Entry No. |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Machine Center`](10-uretim.md#machine-center) | Matches No.; when Type = Machine Center |
| `No.` | [`Work Center`](10-uretim.md#work-center) | Matches No.; when Type = Work Center |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |

## Item Application Entry

Application of inbound to outbound item entries

> Table number 339. SQL name: `[COMPANY NAME$Item Application Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Application Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Item Ledger Entry No.` | Integer |  | Item ledger entry it belongs to |
| `Inbound Item Entry No.` | Integer |  | Number of the inbound entry |
| `Outbound Item Entry No.` | Integer |  | Number of the outbound entry |
| `Quantity` | Decimal |  | Number of units |
| `Item Register No.` | Integer |  | Item register the entry belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Transferred-from Entry No.` | Integer |  | Number of the entry it was transferred from |
| `Creation Date` | DateTime |  | Date created |
| `Created By User` | Code | 50 | User who created it |
| `Last Modified Date` | DateTime |  | Date last changed |
| `Last Modified By User` | Code | 50 | User who last changed it |
| `Item No.` | Code | 20 | Number of the item card; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Location Code` | Code | 10 | Location (warehouse) code; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on); FlowField, not in SQL, calculated from Item Ledger Entry |
| `Latest Valuation Date` | Date |  | Last revaluation date; FlowField, not in SQL, calculated from Value Entry |
| `Cost Application` | Boolean |  | Cost application |
| `Output Completely Invd. Date` | Date |  | Date the production output was completely invoiced |
| `Outbound Entry is Updated` | Boolean |  | Outbound entry has been updated |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Inbound Item Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Outbound Item Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Item Register No.` | [`Item Register`](#item-register) | Matches No. |
| `Transferred-from Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Created By User` | [`User`](30-platform.md#user) | Matches User Name |
| `Last Modified By User` | [`User`](30-platform.md#user) | Matches User Name |

## Item Journal Line

Unposted item journal lines

> Table number 83. SQL name: `[COMPANY NAME$Item Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Journal Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Primary key:** `Journal Template Name, Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Entry Type` | Enum |  | Entry type (0 Purchase, 1 Sale, 2 Positive Adjmt., 3 Negative Adjmt., 4 Transfer, 5 Consumption, 6 Output, 7 blank, 8 Assembly Consumption, 9 Assembly Output) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Source Posting Group` | Code | 20 | Posting group of the source |
| `Quantity` | Decimal |  | Number of units |
| `Invoiced Quantity` | Decimal |  | Quantity that has been invoiced |
| `Unit Amount` | Decimal |  | Amount for one unit |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Applies-to Entry` | Integer |  | Number of the inbound entry it is applied to |
| `Item Shpt. Entry No.` | Integer |  | Number of the item entry for the shipment |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Customer, 2 Vendor, 3 Item) |
| `Shpt. Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Recurring Method` | Option |  | Recurring method (0 blank, 1 Fixed, 2 Variable) |
| `Expiration Date` | Date |  | End date or expiration date |
| `Recurring Frequency` | DateFormula |  | How often it is repeated, as a date formula |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `New Location Code` | Code | 10 | New location code |
| `New Shortcut Dimension 1 Code` | Code | 20 | New value code of shortcut dimension 1 |
| `New Shortcut Dimension 2 Code` | Code | 20 | New value code of shortcut dimension 2 |
| `Qty. (Calculated)` | Decimal |  | Calculated quantity |
| `Qty. (Phys. Inventory)` | Decimal |  | Quantity counted |
| `Last Item Ledger Entry No.` | Integer |  | Last item ledger entry included |
| `Phys. Inventory` | Boolean |  | Physical inventory line |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Entry/Exit Point` | Code | 10 | Port or airport the goods pass through |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Reserved Quantity` | Decimal |  | Reserved quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Unit Cost (ACY)` | Decimal |  | Unit cost, in additional reporting currency |
| `Source Currency Code` | Code | 10 | Currency of the original transaction |
| `Document Type` | Enum |  | Type of document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Order Type` | Enum |  | Order type (0 blank, 1 Production, 2 Transfer, 3 Service, 4 Assembly) |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Applies-to Rem. Quantity` | Decimal |  | Remaining quantity of the entry to apply; FlowField, not in SQL, calculated from Item Application Entry |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `New Dimension Set ID` | Integer |  | Number of the new dimension set |
| `Assemble to Order` | Boolean |  | Assembled to order |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Purchase` | Boolean |  | Purchase for the project |
| `Job Contract Entry No.` | Integer |  | Project contract entry number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `New Bin Code` | Code | 20 | New bin code |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Derived from Blanket Order` | Boolean |  | Derived from a blanket order |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Invoiced Qty. (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Level` | Integer |  | Position in the hierarchy |
| `Flushing Method` | Enum |  | Flushing method (0 Manual, 1 Forward, 2 Backward, 3 Pick + Forward, 4 Pick + Backward, 6 Pick + Manual) |
| `Changed by User` | Boolean |  | Changed by the user |
| `Originally Ordered No.` | Code | 20 | Item number ordered originally |
| `Originally Ordered Var. Code` | Code | 10 | Variant code ordered originally |
| `Out-of-Stock Substitution` | Boolean |  | Substituted because the item was not available |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Planned Delivery Date` | Date |  | Date the goods are planned to reach the customer |
| `Order Date` | Date |  | Date the order was placed |
| `Value Entry Type` | Enum |  | Type of the value entry (0 Direct Cost, 1 Revaluation, 2 Rounding, 3 Indirect Cost, 4 Variance, 5 Total, 10 Direct Cost - Non Inventory) |
| `Item Charge No.` | Code | 20 | Item charge such as freight or insurance |
| `Inventory Value (Calculated)` | Decimal |  | Calculated inventory value |
| `Inventory Value (Revalued)` | Decimal |  | Revalued inventory value |
| `Variance Type` | Enum |  | Variance type (0 blank, 1 Purchase, 2 Material, 3 Capacity, 4 Capacity Overhead, 5 Manufacturing Overhead, 6 Subcontracted, 7 Material - Non Inventory) |
| `Inventory Value Per` | Option |  | Level of detail for the inventory value (0 blank, 1 Item, 2 Location, 3 Variant, 4 Location and Variant) |
| `Partial Revaluation` | Boolean |  | Partial revaluation |
| `Applies-from Entry` | Integer |  | Number of the entry it is applied from |
| `Invoice No.` | Code | 20 | Invoice number |
| `Unit Cost (Calculated)` | Decimal |  | Calculated unit cost |
| `Unit Cost (Revalued)` | Decimal |  | Revalued unit cost |
| `Applied Amount` | Decimal |  | Amount settled against other entries |
| `Update Standard Cost` | Boolean |  | Update the standard cost |
| `Amount (ACY)` | Decimal |  | Amount, in additional reporting currency |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Adjustment` | Boolean |  | Adjustment entry for costs |
| `Applies-to Value Entry` | Integer |  | Value entry to apply to |
| `Invoice-to Source No.` | Code | 20 | Number of the billed party |
| `Type` | Enum |  | Kind of record (0 Work Center, 1 Machine Center, 2 blank, 3 Resource) |
| `No.` | Code | 20 | Number that identifies the record |
| `Cap. Unit of Measure Code` | Code | 10 | Capacity unit of measure code |
| `Qty. per Cap. Unit of Measure` | Decimal |  | Base quantity per capacity unit of measure |
| `Unit Cost Calculation` | Enum |  | Account for unit cost (0 Time, 1 Units) |
| `Subcontracting` | Boolean |  | Subcontracting |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Warranty Date` | Date |  | Warranty expiration date |
| `New Serial No.` | Code | 50 | Serial number after reclassification |
| `New Lot No.` | Code | 50 | Lot number after reclassification |
| `New Item Expiration Date` | Date |  | New expiration date |
| `Item Expiration Date` | Date |  | Expiration date |
| `Package No.` | Code | 50 | Package used in item tracking |
| `New Package No.` | Code | 50 | Package number after reclassification |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Warehouse Adjustment` | Boolean |  | Warehouse adjustment |
| `Direct Transfer` | Boolean |  | Moved without an in-transit location |
| `Phys Invt Counting Period Code` | Code | 10 | Counting period code |
| `Phys Invt Counting Period Type` | Option |  | Type of the counting period (0 blank, 1 Item, 2 SKU) |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Single-Level Material Cost` | Decimal |  | Single-level material cost |
| `Single-Level Capacity Cost` | Decimal |  | Single-level capacity cost |
| `Single-Level Subcontrd. Cost` | Decimal |  | Single-level subcontracting cost |
| `Single-Level Cap. Ovhd Cost` | Decimal |  | Single-level capacity overhead |
| `Single-Level Mfg. Ovhd Cost` | Decimal |  | Single-level manufacturing overhead |
| `Rolled-up Material Cost` | Decimal |  | Rolled-up material cost |
| `Rolled-up Capacity Cost` | Decimal |  | Rolled-up capacity cost |
| `Rolled-up Subcontracted Cost` | Decimal |  | Rolled-up subcontracting cost |
| `Rolled-up Mfg. Ovhd Cost` | Decimal |  | Rolled-up manufacturing overhead |
| `Rolled-up Cap. Overhead Cost` | Decimal |  | Rolled-up capacity overhead |
| `Single-Lvl Mat. Non-Invt. Cost` | Decimal |  | Single-level non-inventory material cost |
| `Rolled-up Mat. Non-Invt. Cost` | Decimal |  | Rolled-up non-inventory material cost |
| `Operation No.` | Code | 10 | Step in the routing |
| `Concurrent Capacity` | Decimal |  | Concurrent capacities |
| `Work Center No.` | Code | 20 | Work center where the operation is done |
| `Setup Time` | Decimal |  | Time needed to prepare the operation |
| `Run Time` | Decimal |  | Time needed per unit or lot |
| `Stop Time` | Decimal |  | Stop time |
| `Output Quantity` | Decimal |  | Output quantity |
| `Scrap Quantity` | Decimal |  | Scrap quantity |
| `Setup Time (Base)` | Decimal |  | Setup time (in base unit) |
| `Run Time (Base)` | Decimal |  | Run time (in base unit) |
| `Stop Time (Base)` | Decimal |  | Stop time (in base unit) |
| `Output Quantity (Base)` | Decimal |  | Output quantity (in base unit) |
| `Scrap Quantity (Base)` | Decimal |  | Scrap quantity (in base unit) |
| `Starting Time` | Time |  | Time of day it starts |
| `Ending Time` | Time |  | Time of day it ends |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |
| `Prod. Order Comp. Line No.` | Integer |  | Component line number of the production order |
| `Finished` | Boolean |  | Finished |
| `Stop Code` | Code | 10 | Stop code |
| `Scrap Code` | Code | 10 | Scrap code |
| `Work Center Group Code` | Code | 10 | Group the work center belongs to |
| `Work Shift Code` | Code | 10 | Work shift code |
| `Rev. Capacity Ledger Entry No.` | Integer |  | Number of the capacity entry that was reversed |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `Emission CO2` | Decimal |  | CO2 emission; added by Sustainability |
| `Emission CH4` | Decimal |  | CH4 emission; added by Sustainability |
| `Emission N2O` | Decimal |  | N2O emission; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `EPR Fee per Unit` | Decimal |  | Extended producer responsibility fee per unit; added by Sustainability |
| `Total EPR Fee` | Decimal |  | Total extended producer responsibility fee; added by Sustainability |
| `Subc. Prod. Order No.` | Code | 20 | Production order number (subcontracting); added by Subcontracting |
| `Subc. Prod. Order Line No.` | Integer |  | Production order line number (subcontracting); added by Subcontracting |
| `Subc. Purch. Order No.` | Code | 20 | Number of the subcontracting purchase order; added by Subcontracting |
| `Subc. Purch. Order Line No.` | Integer |  | Line number of the subcontracting purchase order; added by Subcontracting |
| `Subc. Operation No.` | Code | 10 | Operation number for subcontracting; added by Subcontracting |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Item Journal Template`](#item-journal-template) | Matches Name |
| `Item No.` | [`Item`](#item) | Matches No. |
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Source No.` | [`Item`](#item) | Matches No.; when Source Type = Item |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Source Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code; when Source Type = Customer |
| `Source Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Matches Code; when Source Type = Vendor |
| `Source Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code; when Source Type = Item |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Shpt. Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Journal Batch Name` | [`Item Journal Batch`](#item-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `New Location Code` | [`Location`](#location) | Matches Code |
| `New Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `New Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Source Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No.; when Order Type = Production |
| `Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Order No.; when Order Type = Production |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `New Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches the key |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = Item No.; Variant Filter = Variant Code; Entry Type = Purchase |
| `Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Matches Bin Code; Location Code = Location Code; Item No. = Item No.; Variant Code = Variant Code; Entry Type = Purchase |
| `New Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = New Location Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Originally Ordered No.` | [`Item`](#item) | Matches No. |
| `Originally Ordered Var. Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Originally Ordered No. |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Item Charge No.` | [`Item Charge`](#item-charge) | Matches No. |
| `Invoice-to Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Invoice-to Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Machine Center`](10-uretim.md#machine-center) | Matches No.; when Type = Machine Center |
| `No.` | [`Work Center`](10-uretim.md#work-center) | Matches No.; when Type = Work Center |
| `Cap. Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource |
| `Cap. Unit of Measure Code` | [`Capacity Unit of Measure`](10-uretim.md#capacity-unit-of-measure) | Matches Code |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Matches Code |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Order No.; Routing No. = Routing No.; Routing Reference No. = Routing Reference No.; when Order Type = Production |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Prod. Order Comp. Line No.` | [`Prod. Order Component`](10-uretim.md#prod-order-component) | Matches Line No.; Prod. Order No. = Order No.; Prod. Order Line No. = Order Line No.; when Order Type = Production |
| `Stop Code` | [`Stop`](10-uretim.md#stop) | Matches Code |
| `Scrap Code` | [`Scrap`](10-uretim.md#scrap) | Matches Code |
| `Work Center Group Code` | [`Work Center Group`](10-uretim.md#work-center-group) | Matches Code |
| `Work Shift Code` | [`Work Shift`](10-uretim.md#work-shift) | Matches Code |
| `Rev. Capacity Ledger Entry No.` | [`Capacity Ledger Entry`](10-uretim.md#capacity-ledger-entry) | Matches Entry No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Subc. Purch. Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No. |
| `Subc. Purch. Order Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Matches Line No.; Document No. = Subc. Purch. Order No. |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |

## Item Journal Batch

Item journal batches

> Table number 233. SQL name: `[COMPANY NAME$Item Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Journal Batch]` in NAV (if that version has it).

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
| `Template Type` | Enum |  | Template type (0 Item, 1 Transfer, 2 Phys. Inventory, 3 Revaluation, 4 Consumption, 5 Output, 6 Capacity, 7 Prod. Order); FlowField, not in SQL, calculated from Item Journal Template |
| `Recurring` | Boolean |  | Recurring or duplicate; FlowField, not in SQL, calculated from Item Journal Template |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Item Journal Line |
| `Item Tracking on Lines` | Boolean |  | Item tracking on lines |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Item Journal Template`](#item-journal-template) | Matches Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Item Journal Template

Item journal templates

> Table number 82. SQL name: `[COMPANY NAME$Item Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Journal Template]` in NAV (if that version has it).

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
| `Type` | Enum |  | Kind of record (0 Item, 1 Transfer, 2 Phys. Inventory, 3 Revaluation, 4 Consumption, 5 Output, 6 Capacity, 7 Prod. Order) |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Recurring` | Boolean |  | Recurring or duplicate |
| `Test Report Caption` | Text | 250 | Name of the test report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Page Caption` | Text | 250 | Page name; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Posting Report Caption` | Text | 250 | Name of the posting report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Whse. Register Report ID` | Integer |  | Number of the warehouse register report |
| `Whse. Register Report Caption` | Text | 250 | Name of the warehouse register report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Increment Batch Name` | Boolean |  | Increment the batch name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Standard Item Journal

Headers of reusable item journals

> Table number 752. SQL name: `[COMPANY NAME$Standard Item Journal$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Item Journal]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Item Journal Template`](#item-journal-template) | Matches Name |

## Standard Item Journal Line

Lines of reusable item journals

> Table number 753. SQL name: `[COMPANY NAME$Standard Item Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Item Journal Line]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Standard Journal Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Entry Type` | Enum |  | Entry type (0 Purchase, 1 Sale, 2 Positive Adjmt., 3 Negative Adjmt., 4 Transfer, 5 Consumption, 6 Output, 7 blank, 8 Assembly Consumption, 9 Assembly Output) |
| `Description` | Text | 100 | Text that describes the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Quantity` | Decimal |  | Number of units |
| `Unit Amount` | Decimal |  | Amount for one unit |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Standard Journal Code` | Code | 10 | Standard journal code |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Qty. (Calculated)` | Decimal |  | Calculated quantity |
| `Qty. (Phys. Inventory)` | Decimal |  | Quantity counted |
| `Phys. Inventory` | Boolean |  | Physical inventory line |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Entry/Exit Point` | Code | 10 | Port or airport the goods pass through |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Originally Ordered No.` | Code | 20 | Item number ordered originally |
| `Originally Ordered Var. Code` | Code | 10 | Variant code ordered originally |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Value Entry Type` | Enum |  | Type of the value entry (0 Direct Cost, 1 Revaluation, 2 Rounding, 3 Indirect Cost, 4 Variance, 5 Total, 10 Direct Cost - Non Inventory) |
| `Item Charge No.` | Code | 20 | Item charge such as freight or insurance |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Work Center No.` | Code | 20 | Work center where the operation is done |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Item Journal Template`](#item-journal-template) | Matches Name |
| `Item No.` | [`Item`](#item) | Matches No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Standard Journal Code` | [`Standard Item Journal`](#standard-item-journal) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = Item No.; Variant Filter = Variant Code; Entry Type = Purchase |
| `Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Matches Bin Code; Location Code = Location Code; Item No. = Item No.; Variant Code = Variant Code; Entry Type = Purchase |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Originally Ordered No.` | [`Item`](#item) | Matches No. |
| `Originally Ordered Var. Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Originally Ordered No. |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Matches Code |
| `Item Charge No.` | [`Item Charge`](#item-charge) | Matches No. |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |

## Item Register

Item registers: first and last entry numbers of each posting

> Table number 46. SQL name: `[COMPANY NAME$Item Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Register]` in NAV (if that version has it).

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
| `From Phys. Inventory Entry No.` | Integer |  | First physical inventory entry number |
| `To Phys. Inventory Entry No.` | Integer |  | Last physical inventory entry number |
| `From Value Entry No.` | Integer |  | First value entry number |
| `To Value Entry No.` | Integer |  | Last value entry number |
| `From Capacity Entry No.` | Integer |  | First capacity entry number |
| `To Capacity Entry No.` | Integer |  | Last capacity entry number |
| `Cost Adjustment Run Guid` | Guid |  | GUID of the cost adjustment run |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `From Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `To Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Journal Batch Name` | [`Item Journal Batch`](#item-journal-batch) | Matches Name |
| `From Phys. Inventory Entry No.` | [`Phys. Inventory Ledger Entry`](#phys-inventory-ledger-entry) | Matches Entry No. |
| `To Phys. Inventory Entry No.` | [`Phys. Inventory Ledger Entry`](#phys-inventory-ledger-entry) | Matches Entry No. |
| `From Value Entry No.` | [`Value Entry`](#value-entry) | Matches Entry No. |
| `To Value Entry No.` | [`Value Entry`](#value-entry) | Matches Entry No. |
| `From Capacity Entry No.` | [`Capacity Ledger Entry`](10-uretim.md#capacity-ledger-entry) | Matches Entry No. |
| `To Capacity Entry No.` | [`Capacity Ledger Entry`](10-uretim.md#capacity-ledger-entry) | Matches Entry No. |

## Item Variant

Item variants (color, size and so on)

> Table number 5401. SQL name: `[COMPANY NAME$Item Variant$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Variant]` in NAV (if that version has it).

**Primary key:** `Item No., Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Item No.` | Code | 20 | Number of the item card |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Item Id` | Guid |  | SystemId of the item |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Picture` | MediaSet |  | Image |
| `Sales Blocked` | Boolean |  | Blocked for sales |
| `Purchasing Blocked` | Boolean |  | Blocked for purchasing |
| `Service Blocked` | Boolean |  | Blocked for service |
| `Production Blocked` | Enum |  | Blocked for production (0 blank, 1 Output) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Item Id` | [`Item`](#item) | Matches SystemId |

## Item Unit of Measure

Units of measure of an item and their conversion factors

> Table number 5404. SQL name: `[COMPANY NAME$Item Unit of Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Unit of Measure]` in NAV (if that version has it).

**Primary key:** `Item No., Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Code` | Code | 10 | Short code that identifies the record |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Length` | Decimal |  | Number of characters or the measured length |
| `Width` | Decimal |  | Width |
| `Height` | Decimal |  | Height |
| `Cubage` | Decimal |  | Volume |
| `Weight` | Decimal |  | Weight of one unit or of the line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Code` | [`Unit of Measure`](#unit-of-measure) | Matches Code |

## Item Category

Item categories

> Table number 5722. SQL name: `[COMPANY NAME$Item Category$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Category]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Parent Category` | Code | 20 | Parent category |
| `Description` | Text | 100 | Text that describes the record |
| `Indentation` | Integer |  | Indentation level |
| `Presentation Order` | Integer |  | Display order |
| `Has Children` | Boolean |  | Has child records |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |
| `Default Sust. Account` | Code | 20 | Default sustainability account; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Parent Category` | [`Item Category`](#item-category) | Matches Code |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |

## Item Translation

Translations of item descriptions

> Table number 30. SQL name: `[COMPANY NAME$Item Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Translation]` in NAV (if that version has it).

**Primary key:** `Item No., Variant Code, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |

## Item Reference

Item references: barcodes, customer and vendor item numbers

> Table number 5777. SQL name: `[COMPANY NAME$Item Reference$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Reference]` in NAV (if that version has it).

> Barcodes are the rows with `Reference Type` = 3. This table replaces the old `Item Cross Reference` table.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`.

**Primary key:** `Item No., Variant Code, Unit of Measure, Reference Type, Reference Type No., Reference No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Unit of Measure` | Code | 10 | Unit the quantity is in |
| `Reference Type` | Enum |  | Reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Reference Type No.` | Code | 20 | Number of the customer or vendor |
| `Reference No.` | Code | 50 | Reference number (barcodes are stored here) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Supplier Ref. Entry No.` | Integer |  | Entry number of the supplier reference; added by Subscription Billing |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Reference Type No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Reference Type = Customer |
| `Reference Type No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Reference Type = Vendor |
| `Supplier Ref. Entry No.` | [`Usage Data Supplier Reference`](25-abonelik.md#usage-data-supplier-reference) | Matches Entry No. |

## Item Vendor

Vendors of an item and their lead times

> Table number 99. SQL name: `[COMPANY NAME$Item Vendor$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Vendor]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`.

**Primary key:** `Vendor No., Item No., Variant Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Lead Time Calculation` | DateFormula |  | Lead time formula |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Supplier Ref. Entry No.` | Integer |  | Entry number of the supplier reference; added by Subscription Billing |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Supplier Ref. Entry No.` | [`Usage Data Supplier Reference`](25-abonelik.md#usage-data-supplier-reference) | Matches Entry No. |

## Item Substitution

Item substitutes

> Table number 5715. SQL name: `[COMPANY NAME$Item Substitution$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Substitution]` in NAV (if that version has it).

**Primary key:** `Type, No., Variant Code, Substitute Type, Substitute No., Substitute Variant Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Substitute No.` | Code | 20 | Number of the substitute |
| `Substitute Variant Code` | Code | 10 | Variant code of the substitute |
| `Description` | Text | 100 | Text that describes the record |
| `Inventory` | Decimal |  | Quantity on hand |
| `Interchangeable` | Boolean |  | Interchangeable in both directions |
| `Condition` | Boolean |  | Has a condition; FlowField, not in SQL, calculated from Substitution Condition |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Type` | Enum |  | Kind of record (0 Item, 1 Catalog Item) |
| `Substitute Type` | Enum |  | Substitute type (0 Item, 1 Catalog Item) |
| `Sub. Item No.` | Code | 20 | Item number of the substitute; FlowField, not in SQL, calculated from Nonstock Item |
| `Relations Level` | Integer |  | Relationship level |
| `Quantity Avail. on Shpt. Date` | Decimal |  | Quantity available on the shipment date |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Item`](#item) | Matches No.; when Type = Item |
| `No.` | [`Nonstock Item`](#nonstock-item) | Matches Entry No.; when Type = Nonstock Item |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = No. |
| `Substitute No.` | [`Item`](#item) | Matches No.; when Substitute Type = Item |
| `Substitute No.` | [`Nonstock Item`](#nonstock-item) | Matches Entry No.; when Substitute Type = Nonstock Item |
| `Substitute Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Substitute No.; when Substitute Type = Item |

## Item Charge

Item charge types (freight, insurance, customs)

> Table number 5800. SQL name: `[COMPANY NAME$Item Charge$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Charge]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Item charge such as freight or insurance |
| `Description` | Text | 100 | Text that describes the record |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Search Description` | Code | 100 | Alternative description used when searching |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `E-Invoice Mapping` | Enum |  | How it is shown on e-invoices (0 blank, 1 Automatic, 2 Document Level Allowance/Charge, 3 Invoice Line Allowance/Charge, 4 Invoice Line with Unit Code); added by E-Document Core |
| `E-Invoice Reason Text` | Text | 100 | Reason text for e-invoices; added by E-Document Core |
| `E-Invoice Reason Code` | Code | 10 | Reason code for e-invoices; added by E-Document Core |
| `E-Invoice Unit Code` | Code | 10 | Unit code for e-invoices; added by E-Document Core |
| `Default Sust. Account` | Code | 20 | Default sustainability account; added by Sustainability |
| `Default CO2 Emission` | Decimal |  | Default CO2 emission; added by Sustainability |
| `Default CH4 Emission` | Decimal |  | Default CH4 emission; added by Sustainability |
| `Default N2O Emission` | Decimal |  | Default N2O emission; added by Sustainability |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Exclude From Service Decl.` | Boolean |  | Leave out of the service declaration; added by Service Declaration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |

## Item Templ.

Templates for creating new items

> Table number 1382. SQL name: `[COMPANY NAME$Item Templ_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Templ_]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Base Unit of Measure` | Code | 10 | Unit the inventory is kept in |
| `Price Unit Conversion` | Integer |  | Price unit conversion |
| `Type` | Enum |  | Kind of record (0 Inventory, 1 Service, 2 Non-Inventory) |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Item Disc. Group` | Code | 20 | Item discount group |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Statistics Group` | Integer |  | Group used in statistics |
| `Commission Group` | Integer |  | Commission group |
| `Unit Price` | Decimal |  | Unit sales price |
| `Price/Profit Calculation` | Enum |  | Relation used to calculate price and profit (0 Profit=Price-Cost, 1 Price=Cost+Profit, 2 No Relationship) |
| `Profit %` | Decimal |  | Profit percentage |
| `Costing Method` | Enum |  | Costing method (0 FIFO, 1 LIFO, 2 Specific, 3 Average, 4 Standard) |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Standard Cost` | Decimal |  | Standard cost |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Lead Time Calculation` | DateFormula |  | Lead time formula |
| `Reorder Point` | Decimal |  | Reorder point |
| `Maximum Inventory` | Decimal |  | Maximum inventory |
| `Reorder Quantity` | Decimal |  | Reorder quantity |
| `Alternative Item No.` | Code | 20 | Alternative item number |
| `Unit List Price` | Decimal |  | List price per unit |
| `Duty Due %` | Decimal |  | Customs duty (%) |
| `Duty Code` | Code | 10 | Customs duty code |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Durability` | Code | 10 | Durability |
| `Freight Type` | Code | 10 | Freight type |
| `Tariff No.` | Code | 20 | Customs tariff number |
| `Duty Unit Conversion` | Decimal |  | Conversion to the customs unit |
| `Country/Region Purchased Code` | Code | 10 | Country/region code it was purchased from |
| `Budget Quantity` | Decimal |  | Budget quantity |
| `Budgeted Amount` | Decimal |  | Amount planned in the budget |
| `Budget Profit` | Decimal |  | Budget profit |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Block Reason` | Text | 250 | Reason it is blocked |
| `Price Includes VAT` | Boolean |  | The price already contains VAT |
| `VAT Bus. Posting Gr. (Price)` | Code | 20 | VAT business posting group used for the price |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Country/Region of Origin Code` | Code | 10 | Country/region code of origin |
| `Automatic Ext. Texts` | Boolean |  | Whether extended texts are added automatically |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Stockout Warning` | Option |  | Stockout warning (0 Default, 1 No, 2 Yes) |
| `Prevent Negative Inventory` | Option |  | Prevent negative inventory (0 Default, 1 No, 2 Yes) |
| `Variant Mandatory if Exists` | Option |  | Mandatory if variants exist (0 Default, 1 No, 2 Yes) |
| `Assembly Policy` | Enum |  | Assembly policy (0 Assemble-to-Stock, 1 Assemble-to-Order) |
| `GTIN` | Code | 14 | Global Trade Item Number (GTIN, barcode) |
| `Default Deferral Template Code` | Code | 10 | Default deferral template code |
| `Lot Size` | Decimal |  | Quantity the production times or costs are based on |
| `Serial Nos.` | Code | 20 | Number series for serial numbers |
| `Scrap %` | Decimal |  | Share of material expected to be lost |
| `Rolled-up Mat. Non-Invt. Cost` | Decimal |  | Rolled-up non-inventory material cost |
| `Inventory Value Zero` | Boolean |  | Inventory value is zero |
| `Discrete Order Quantity` | Integer |  | Quantity on special orders |
| `Minimum Order Quantity` | Decimal |  | Minimum order quantity |
| `Maximum Order Quantity` | Decimal |  | Maximum order quantity |
| `Safety Stock Quantity` | Decimal |  | Safety stock quantity |
| `Order Multiple` | Decimal |  | Order multiple |
| `Safety Lead Time` | DateFormula |  | Extra time added to protect against delays |
| `Flushing Method` | Enum |  | Flushing method (0 Manual, 1 Forward, 2 Backward, 3 Pick + Forward, 4 Pick + Backward, 6 Pick + Manual) |
| `Replenishment System` | Enum |  | Replenishment system (0 Purchase, 1 Prod. Order, 2 Transfer, 3 Assembly, 4 blank) |
| `Rounding Precision` | Decimal |  | Rounding precision |
| `Time Bucket` | DateFormula |  | Time bucket |
| `Reordering Policy` | Enum |  | Reordering policy (0 blank, 1 Fixed Reorder Qty., 2 Maximum Qty., 3 Order, 4 Lot-for-Lot) |
| `Include Inventory` | Boolean |  | Consider inventory on hand in planning |
| `Manufacturing Policy` | Enum |  | Manufacturing policy (0 Make-to-Stock, 1 Make-to-Order) |
| `Rescheduling Period` | DateFormula |  | Rescheduling period |
| `Lot Accumulation Period` | DateFormula |  | Lot accumulation period |
| `Dampener Period` | DateFormula |  | Threshold for small changes (time) |
| `Dampener Quantity` | Decimal |  | Threshold for small changes (quantity) |
| `Overflow Level` | Decimal |  | Overflow level |
| `Manufacturer Code` | Code | 10 | Manufacturer code |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Expiration Calculation` | DateFormula |  | Expiration date formula |
| `Item Tracking Code` | Code | 10 | Item tracking code |
| `Lot Nos.` | Code | 20 | Number series for lots |
| `Special Equipment Code` | Code | 10 | Equipment needed for handling, such as a forklift |
| `Put-away Template Code` | Code | 10 | Rules for choosing the put-away bin |
| `Warehouse Class Code` | Code | 10 | Storage class, such as cold or hazardous |
| `Phys Invt Counting Period Code` | Code | 10 | Counting period code |
| `Use Cross-Docking` | Boolean |  | Use cross-docking |
| `Sales Blocked` | Boolean |  | Blocked for sales |
| `Purchasing Blocked` | Boolean |  | Blocked for purchasing |
| `Service Blocked` | Boolean |  | Blocked for service |
| `Over-Receipt Code` | Code | 20 | Rule that allows receiving more than ordered |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Order Tracking Policy` | Enum |  | Order tracking policy (0 None, 1 Tracking Only, 2 Tracking & Action Msg.) |
| `Critical` | Boolean |  | Critical component |
| `Common Item No.` | Code | 20 | Common item number |
| `Production Blocked` | Enum |  | Blocked for production (0 blank, 1 Output) |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Production BOM No.` | Code | 20 | Bill of materials used in production |
| `Single-Lvl Mat. Non-Invt. Cost` | Decimal |  | Single-level non-inventory material cost |
| `Allow Whse. Overpick` | Boolean |  | Allow overpicking in the warehouse |
| `Service Item Group` | Code | 10 | Service item group |
| `Subscription Option` | Enum |  | How the item is used in subscriptions; added by Subscription Billing |
| `Exclude from Intrastat Report` | Boolean |  | Leave out of the Intrastat report; added by Intrastat Core |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Base Unit of Measure` | [`Unit of Measure`](#unit-of-measure) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Item Disc. Group` | [`Item Discount Group`](07-fiyat.md#item-discount-group) | Matches Code |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Alternative Item No.` | [`Item`](#item) | Matches No. |
| `Tariff No.` | [`Tariff Number`](#tariff-number) | Matches No. |
| `Country/Region Purchased Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `VAT Bus. Posting Gr. (Price)` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Country/Region of Origin Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Default Deferral Template Code` | [`Deferral Template`](01-finans.md#deferral-template) | Matches Deferral Code |
| `Serial Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Manufacturer Code` | [`Manufacturer`](#manufacturer) | Matches Code |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Matches Code |
| `Item Tracking Code` | [`Item Tracking Code`](#item-tracking-code) | Matches Code |
| `Lot Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Special Equipment Code` | [`Special Equipment`](09-depo.md#special-equipment) | Matches Code |
| `Put-away Template Code` | [`Put-away Template Header`](09-depo.md#put-away-template-header) | Matches Code |
| `Warehouse Class Code` | [`Warehouse Class`](09-depo.md#warehouse-class) | Matches Code |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Matches Code |
| `Over-Receipt Code` | [`Over-Receipt Code`](06-satinalma.md#over-receipt-code) | Matches Code |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Production BOM No.` | [`Production BOM Header`](10-uretim.md#production-bom-header) | Matches No. |
| `Service Item Group` | [`Service Item Group`](15-servis.md#service-item-group) | Matches Code |

## Item Attribute

Item attributes

> Table number 7500. SQL name: `[COMPANY NAME$Item Attribute$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Attribute]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`.

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Name` | Text | 250 | Name shown for the record |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Type` | Option |  | Kind of record (0 Option, 1 Text, 2 Integer, 3 Decimal, 4 Date) |
| `Unit of Measure` | Text | 30 | Unit the quantity is in |
| `Shpfy Incl. in Product Sync` | Enum |  | Included in Shopify product synchronization; added by Shopify Connector |

## Item Attribute Value

Values of item attributes

> Table number 7501. SQL name: `[COMPANY NAME$Item Attribute Value$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Attribute Value]` in NAV (if that version has it).

**Primary key:** `Attribute ID, ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Attribute ID` | Integer |  | Attribute number |
| `ID` | Integer |  | Identification number |
| `Value` | Text | 250 | Stored value |
| `Numeric Value` | Decimal |  | Numeric value |
| `Date Value` | Date |  | Date value |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Attribute Name` | Text | 250 | Attribute name; FlowField, not in SQL, calculated from Item Attribute |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Attribute ID` | [`Item Attribute`](#item-attribute) | Matches ID |

## Item Attribute Value Mapping

Attribute values linked to an item or category

> Table number 7505. SQL name: `[COMPANY NAME$Item Attribute Value Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Attribute Value Mapping]` in NAV (if that version has it).

**Primary key:** `Table ID, No., Item Attribute ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `No.` | Code | 20 | Number that identifies the record |
| `Item Attribute ID` | Integer |  | Item attribute number |
| `Item Attribute Value ID` | Integer |  | Item attribute value number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item Attribute ID` | [`Item Attribute`](#item-attribute) | Matches ID |
| `Item Attribute Value ID` | [`Item Attribute Value`](#item-attribute-value) | Matches ID |

## Nonstock Item

Catalog items (no item card yet)

> Table number 5718. SQL name: `[COMPANY NAME$Nonstock Item$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Nonstock Item]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Code | 20 | Running number that identifies the entry |
| `Manufacturer Code` | Code | 10 | Manufacturer code |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Vendor Item No.` | Code | 50 | Item number used by the vendor |
| `Description` | Text | 100 | Text that describes the record |
| `Unit of Measure` | Code | 10 | Unit the quantity is in |
| `Published Cost` | Decimal |  | List cost |
| `Negotiated Cost` | Decimal |  | Agreed cost |
| `Unit Price` | Decimal |  | Unit sales price |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Last Date Modified` | Date |  | Date last changed |
| `Bar Code` | Code | 20 | Barcode |
| `Item No.` | Code | 20 | Number of the item card |
| `Item No. Series` | Code | 20 | Number series for items |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Comment Line |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Item Templ. Code` | Code | 20 | Item template code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Manufacturer Code` | [`Manufacturer`](#manufacturer) | Matches Code |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Unit of Measure` | [`Unit of Measure`](#unit-of-measure) | Matches Code |
| `Item No.` | [`Item`](#item) | Matches No. |
| `Item No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Item Templ. Code` | [`Item Templ.`](#item-templ) | Matches Code |

## Manufacturer

Manufacturers

> Table number 5720. SQL name: `[COMPANY NAME$Manufacturer$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Manufacturer]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |

## Purchasing

Purchasing codes (drop shipment, special order)

> Table number 5721. SQL name: `[COMPANY NAME$Purchasing$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Purchasing]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Drop Shipment` | Boolean |  | Drop shipment (vendor to customer) |
| `Special Order` | Boolean |  | Bought for one specific sales order |

## Location

Locations (warehouses)

> Table number 14. SQL name: `[COMPANY NAME$Location$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Location]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`; Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Default Bin Code` | Code | 20 | Default bin code |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Phone No.` | Text | 30 | Phone |
| `Phone No. 2` | Text | 30 | Second phone number |
| `Telex No.` | Text | 30 | Telex number (old field) |
| `Fax No.` | Text | 30 | Fax |
| `Contact` | Text | 100 | Name of the contact person |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Use As In-Transit` | Boolean |  | Used for goods in transit |
| `Require Put-away` | Boolean |  | Put-away document is required |
| `Require Pick` | Boolean |  | Pick document is required |
| `Cross-Dock Due Date Calc.` | DateFormula |  | Due date calculation for cross-docking |
| `Use Cross-Docking` | Boolean |  | Use cross-docking |
| `Require Receive` | Boolean |  | Warehouse receipt is required |
| `Require Shipment` | Boolean |  | Warehouse shipment is required |
| `Bin Mandatory` | Boolean |  | Bin is mandatory |
| `Directed Put-away and Pick` | Boolean |  | Directed put-away and pick |
| `Default Bin Selection` | Enum |  | How the default bin is chosen (0 blank, 1 Fixed Bin, 2 Last-Used Bin) |
| `Outbound Whse. Handling Time` | DateFormula |  | Handling time for outbound goods |
| `Inbound Whse. Handling Time` | DateFormula |  | Handling time for inbound goods |
| `Put-away Template Code` | Code | 10 | Rules for choosing the put-away bin |
| `Use Put-away Worksheet` | Boolean |  | Use the put-away worksheet |
| `Pick According to FEFO` | Boolean |  | Pick by expiration date (FEFO) |
| `Allow Breakbulk` | Boolean |  | Allow breakbulk |
| `Bin Capacity Policy` | Option |  | Bin capacity policy (0 Never Check Capacity, 1 Allow More Than Max. Capacity, 2 Prohibit More Than Max. Cap.) |
| `Pick Bin Policy` | Enum |  | Bin policy for picks (100 Default Bin, 200 Bin Ranking) |
| `Check Whse. Class` | Boolean |  | Check the warehouse class |
| `Put-away Bin Policy` | Enum |  | Bin policy for put-aways (100 Default Bin, 200 Put-away Template) |
| `Open Shop Floor Bin Code` | Code | 20 | Open shop floor bin code |
| `Adjustment Bin Code` | Code | 20 | Adjustment bin code |
| `Always Create Put-away Line` | Boolean |  | Always create a put-away line |
| `Always Create Pick Line` | Boolean |  | Always create a pick line |
| `Special Equipment` | Option |  | Rule for special equipment (0 blank, 1 According to Bin, 2 According to SKU/Item) |
| `Receipt Bin Code` | Code | 20 | Receipt bin code |
| `Shipment Bin Code` | Code | 20 | Shipment bin code |
| `Cross-Dock Bin Code` | Code | 20 | Cross-dock bin code |
| `To-Assembly Bin Code` | Code | 20 | Bin code goods are moved to for assembly |
| `From-Assembly Bin Code` | Code | 20 | Bin code goods come out of assembly to |
| `Asm.-to-Order Shpt. Bin Code` | Code | 20 | Shipment bin code for assemble-to-order |
| `To-Job Bin Code` | Code | 20 | Bin code goods are moved to for projects |
| `Asm. Consump. Whse. Handling` | Enum |  | Warehouse handling for assembly consumption (0 No Warehouse Handling, 10 Warehouse Pick (optional), 20 Inventory Movement, 30 Warehouse Pick (mandatory)) |
| `Job Consump. Whse. Handling` | Enum |  | Warehouse handling for project consumption (0 No Warehouse Handling, 10 Warehouse Pick (optional), 20 Inventory Pick, 30 Warehouse Pick (mandatory)) |
| `Base Calendar Code` | Code | 10 | Calendar that defines working days |
| `Use ADCS` | Boolean |  | Use handheld terminals (ADCS) |
| `To-Production Bin Code` | Code | 20 | Bin code goods are moved to for production |
| `From-Production Bin Code` | Code | 20 | Bin code goods come out of production to |
| `Prod. Consump. Whse. Handling` | Enum |  | Warehouse handling for production consumption (0 No Warehouse Handling, 10 Warehouse Pick (optional), 20 Inventory Pick/Movement, 30 Warehouse Pick (mandatory)) |
| `Prod. Output Whse. Handling` | Enum |  | Warehouse handling for production output (0 No Warehouse Handling, 20 Inventory Put-away, 40 Warehouse Put-away) |
| `Missing SKU Planning Policy` | Enum |  | Planning rule when there is no stockkeeping unit (0 Minimal, 1 Item Card, 3 Don't Plan) |
| `SKU Creation Policy` | Enum |  | Rule for creating stockkeeping units (0 Allowed, 1 Blocked) |
| `Transfer Doc. Sending Profile` | Code | 20 | Sending profile for transfer documents; added by E-Document Core |
| `Coupled to FS` | Boolean |  | Coupled to a Field Service record; FlowField, not in SQL, calculated from CRM Integration Record; added by Field Service Integration |
| `Excise Bonded Location` | Enum |  | Location where excise tax is suspended (bonded); added by Excise Taxes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Default Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Code |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Put-away Template Code` | [`Put-away Template Header`](09-depo.md#put-away-template-header) | Matches Code |
| `Open Shop Floor Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Code |
| `Adjustment Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Code |
| `Receipt Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Code |
| `Shipment Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Code |
| `Cross-Dock Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Code |
| `To-Assembly Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Code |
| `From-Assembly Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Code |
| `Asm.-to-Order Shpt. Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Code |
| `To-Job Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Code |
| `Base Calendar Code` | [`Base Calendar`](20-genel.md#base-calendar) | Matches Code |
| `To-Production Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Code |
| `From-Production Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Code |
| `Transfer Doc. Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Matches Code |

## Stockkeeping Unit

Stockkeeping units: item settings by location and variant

> Table number 5700. SQL name: `[COMPANY NAME$Stockkeeping Unit$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Stockkeeping Unit]` in NAV (if that version has it).

**Primary key:** `Location Code, Item No., Variant Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Description` | Text | 100 | Text that describes the record; FlowField, not in SQL, calculated from Item |
| `Description 2` | Text | 50 | Second description line; FlowField, not in SQL, calculated from Item |
| `Assembly BOM` | Boolean |  | Has an assembly BOM; FlowField, not in SQL, calculated from BOM Component |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Standard Cost` | Decimal |  | Standard cost |
| `Last Direct Cost` | Decimal |  | Last direct cost |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Lead Time Calculation` | DateFormula |  | Lead time formula |
| `Reorder Point` | Decimal |  | Reorder point |
| `Maximum Inventory` | Decimal |  | Maximum inventory |
| `Reorder Quantity` | Decimal |  | Reorder quantity |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Stockkeeping Unit Comment Line |
| `Last Date Modified` | Date |  | Date last changed |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Inventory` | Decimal |  | Quantity on hand; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Qty. on Purch. Order` | Decimal |  | Quantity on purchase orders; FlowField, not in SQL, calculated from Purchase Line |
| `Qty. on Sales Order` | Decimal |  | Quantity on sales orders; FlowField, not in SQL, calculated from Sales Line |
| `Drop Shipment Filter` | Boolean |  | Filter on drop shipments (vendor to customer); FlowFilter, not in SQL |
| `Assembly Policy` | Enum |  | Assembly policy (0 Assemble-to-Stock, 1 Assemble-to-Order) |
| `Qty. on Assembly Order` | Decimal |  | Quantity on assembly orders; FlowField, not in SQL, calculated from Assembly Header |
| `Qty. on Asm. Component` | Decimal |  | Quantity on assembly components; FlowField, not in SQL, calculated from Assembly Line |
| `Qty. on Job Order` | Decimal |  | Quantity on projects; FlowField, not in SQL, calculated from Job Planning Line |
| `Transfer-Level Code` | Integer |  | Transfer level code |
| `Lot Size` | Decimal |  | Quantity the production times or costs are based on |
| `Discrete Order Quantity` | Integer |  | Quantity on special orders |
| `Minimum Order Quantity` | Decimal |  | Minimum order quantity |
| `Maximum Order Quantity` | Decimal |  | Maximum order quantity |
| `Safety Stock Quantity` | Decimal |  | Safety stock quantity |
| `Order Multiple` | Decimal |  | Order multiple |
| `Safety Lead Time` | DateFormula |  | Extra time added to protect against delays |
| `Components at Location` | Code | 10 | Location where the components are held |
| `Flushing Method` | Enum |  | Flushing method (0 Manual, 1 Forward, 2 Backward, 3 Pick + Forward, 4 Pick + Backward, 6 Pick + Manual) |
| `Replenishment System` | Enum |  | Replenishment system (0 Purchase, 1 Prod. Order, 2 Transfer, 3 Assembly, 4 blank) |
| `Bin Filter` | Code | 20 | Filter on bins; FlowFilter, not in SQL |
| `Time Bucket` | DateFormula |  | Time bucket |
| `Reordering Policy` | Enum |  | Reordering policy (0 blank, 1 Fixed Reorder Qty., 2 Maximum Qty., 3 Order, 4 Lot-for-Lot) |
| `Include Inventory` | Boolean |  | Consider inventory on hand in planning |
| `Manufacturing Policy` | Enum |  | Manufacturing policy (0 Make-to-Stock, 1 Make-to-Order) |
| `Rescheduling Period` | DateFormula |  | Rescheduling period |
| `Lot Accumulation Period` | DateFormula |  | Lot accumulation period |
| `Dampener Period` | DateFormula |  | Threshold for small changes (time) |
| `Dampener Quantity` | Decimal |  | Threshold for small changes (quantity) |
| `Overflow Level` | Decimal |  | Overflow level |
| `Plan Minimal Supply` | Boolean |  | Plan the minimum supply |
| `Transfer-from Code` | Code | 10 | Location code the goods are taken from |
| `Qty. in Transit` | Decimal |  | Quantity in transit; FlowField, not in SQL, calculated from Transfer Line |
| `Trans. Ord. Receipt (Qty.)` | Decimal |  | Receipt quantity on transfer orders; FlowField, not in SQL, calculated from Transfer Line |
| `Trans. Ord. Shipment (Qty.)` | Decimal |  | Shipment quantity on transfer orders; FlowField, not in SQL, calculated from Transfer Line |
| `Special Equipment Code` | Code | 10 | Equipment needed for handling, such as a forklift |
| `Put-away Template Code` | Code | 10 | Rules for choosing the put-away bin |
| `Put-away Unit of Measure Code` | Code | 10 | Put-away unit of measure code |
| `Phys Invt Counting Period Code` | Code | 10 | Counting period code |
| `Last Counting Period Update` | Date |  | Last update of the counting period |
| `Last Phys. Invt. Date` | Date |  | Last physical inventory date; FlowField, not in SQL, calculated from Phys. Inventory Ledger Entry |
| `Use Cross-Docking` | Boolean |  | Use cross-docking |
| `Next Counting Start Date` | Date |  | Start of the next count |
| `Next Counting End Date` | Date |  | End of the next count |
| `Qty. on Blanket Sales Order` | Decimal |  | Quantity on blanket sales orders; FlowField, not in SQL, calculated from Sales Line |
| `Qty. on Blanket Purch. Order` | Decimal |  | Quantity on blanket purchase orders; FlowField, not in SQL, calculated from Purchase Line |
| `Purch. Req. Receipt (Qty.)` | Decimal |  | Receipt quantity from purchase requisitions; FlowField, not in SQL, calculated from Requisition Line |
| `Purch. Req. Release (Qty.)` | Decimal |  | Release quantity from purchase requisitions; FlowField, not in SQL, calculated from Requisition Line |
| `Rolled-up Material Cost` | Decimal |  | Rolled-up material cost |
| `Rolled-up Capacity Cost` | Decimal |  | Rolled-up capacity cost |
| `Scrap %` | Decimal |  | Share of material expected to be lost |
| `Rolled-up Mat. Non-Invt. Cost` | Decimal |  | Rolled-up non-inventory material cost |
| `Single-Level Material Cost` | Decimal |  | Single-level material cost |
| `Single-Level Capacity Cost` | Decimal |  | Single-level capacity cost |
| `Single-Level Subcontrd. Cost` | Decimal |  | Single-level subcontracting cost |
| `Single-Level Cap. Ovhd Cost` | Decimal |  | Single-level capacity overhead |
| `Single-Level Mfg. Ovhd Cost` | Decimal |  | Single-level manufacturing overhead |
| `Rolled-up Subcontracted Cost` | Decimal |  | Rolled-up subcontracting cost |
| `Rolled-up Mfg. Ovhd Cost` | Decimal |  | Rolled-up manufacturing overhead |
| `Rolled-up Cap. Overhead Cost` | Decimal |  | Rolled-up capacity overhead |
| `Single-Lvl Mat. Non-Invt. Cost` | Decimal |  | Single-level non-inventory material cost |
| `Scheduled Receipt (Qty.)` | Decimal |  | Receipt quantity expected from production; FlowField, not in SQL, calculated from Prod. Order Line |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Production BOM No.` | Code | 20 | Bill of materials used in production |
| `Planned Order Receipt (Qty.)` | Decimal |  | Planned order receipt; FlowField, not in SQL, calculated from Prod. Order Line |
| `FP Order Receipt (Qty.)` | Decimal |  | Receipt quantity from firm planned orders; FlowField, not in SQL, calculated from Prod. Order Line |
| `Rel. Order Receipt (Qty.)` | Decimal |  | Receipt quantity from released orders; FlowField, not in SQL, calculated from Prod. Order Line |
| `Planned Order Release (Qty.)` | Decimal |  | Release quantity of planned orders; FlowField, not in SQL, calculated from Prod. Order Line |
| `Qty. on Prod. Order` | Decimal |  | Quantity on production orders; FlowField, not in SQL, calculated from Prod. Order Line |
| `Qty. on Component Lines` | Decimal |  | Quantity on production component lines; FlowField, not in SQL, calculated from Prod. Order Component |
| `Qty. on Service Order` | Decimal |  | Quantity on service orders; FlowField, not in SQL, calculated from Service Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Components at Location` | [`Location`](#location) | Matches Code |
| `Transfer-from Code` | [`Location`](#location) | Matches Code |
| `Special Equipment Code` | [`Special Equipment`](09-depo.md#special-equipment) | Matches Code |
| `Put-away Template Code` | [`Put-away Template Header`](09-depo.md#put-away-template-header) | Matches Code |
| `Put-away Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Matches Code |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Production BOM No.` | [`Production BOM Header`](10-uretim.md#production-bom-header) | Matches No. |

## Responsibility Center

Responsibility centers

> Table number 5714. SQL name: `[COMPANY NAME$Responsibility Center$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Responsibility Center]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Post Code` | Code | 20 | Postal code |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Phone No.` | Text | 30 | Phone |
| `Fax No.` | Text | 30 | Fax |
| `Name 2` | Text | 50 | Second name line |
| `Contact` | Text | 100 | Name of the contact person |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `County` | Text | 30 | County or state |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Contract Gain/Loss Amount` | Decimal |  | Contract gain/loss amount; FlowField, not in SQL, calculated from Contract Gain/Loss Entry |
| `Water Capacity Unit` | Code | 10 | Unit of the water capacity; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Water Capacity Unit` | [`Unit of Measure`](#unit-of-measure) | Matches Code |

## Inventory Posting Group

Inventory posting groups

> Table number 94. SQL name: `[COMPANY NAME$Inventory Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Inventory Posting Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Inventory Posting Setup

Inventory posting setup: inventory accounts by location and group

> Table number 5813. SQL name: `[COMPANY NAME$Inventory Posting Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Inventory Posting Setup]` in NAV (if that version has it).

**Primary key:** `Location Code, Invt. Posting Group Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Invt. Posting Group Code` | Code | 20 | Inventory posting group code |
| `Inventory Account` | Code | 20 | Account for inventory |
| `Description` | Text | 100 | Text that describes the record |
| `View All Accounts on Lookup` | Boolean |  | Show all accounts in lookups |
| `Inventory Account (Interim)` | Code | 20 | Interim inventory account (expected cost) |
| `WIP Account` | Code | 20 | Account for work in process |
| `Material Variance Account` | Code | 20 | Account for material variance |
| `Capacity Variance Account` | Code | 20 | Account for capacity variance |
| `Mfg. Overhead Variance Account` | Code | 20 | Account for manufacturing overhead variance |
| `Cap. Overhead Variance Account` | Code | 20 | Account for capacity overhead variance |
| `Subcontracted Variance Account` | Code | 20 | Account for subcontracted variance |
| `Mat. Non-Inv. Variance Acc.` | Code | 20 | Account for non-inventory material variance |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](#location) | Matches Code |
| `Invt. Posting Group Code` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Inventory Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Inventory Account (Interim)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `WIP Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Material Variance Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Capacity Variance Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Mfg. Overhead Variance Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Cap. Overhead Variance Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Subcontracted Variance Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Mat. Non-Inv. Variance Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Inventory Setup

Inventory setup (single row)

> Table number 313. SQL name: `[COMPANY NAME$Inventory Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Inventory Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Automatic Cost Posting` | Boolean |  | Post costs to G/L automatically |
| `Location Mandatory` | Boolean |  | Location is mandatory |
| `Item Nos.` | Code | 20 | Number series for items |
| `Automatic Cost Adjustment` | Enum |  | Automatic cost adjustment (0 Never, 1 Day, 2 Week, 3 Month, 4 Quarter, 5 Year, 6 Always) |
| `Cost Adjustment Logging` | Enum |  | Cost adjustment logging (0 Disabled, 1 Errors Only, 2 All) |
| `Earliest Allowed Val. Date` | Date |  | Earliest valuation date allowed |
| `Current Demand Forecast` | Code | 10 | Current demand forecast |
| `Use Forecast on Variants` | Boolean |  | Use the forecast by variant |
| `Use Forecast on Locations` | Boolean |  | Use the forecast by location |
| `Combined MPS/MRP Calculation` | Boolean |  | Calculate MPS and MRP together |
| `Prevent Negative Inventory` | Boolean |  | Prevent negative inventory |
| `Default Dampener %` | Decimal |  | Default threshold for small changes (%) |
| `Default Safety Lead Time` | DateFormula |  | Default safety lead time |
| `Blank Overflow Level` | Option |  | Meaning of a blank overflow level (0 Allow Default Calculation, 1 Use Item/SKU Values Only) |
| `Default Dampener Period` | DateFormula |  | Default time for small changes |
| `Variant Mandatory if Exists` | Boolean |  | Mandatory if variants exist |
| `Skip Prompt to Create Item` | Boolean |  | Skip the prompt to create an item |
| `Copy Item Descr. to Entries` | Boolean |  | Copy the item description to entries |
| `Allow Inventory Adjustment` | Boolean |  | Inventory adjustment allowed |
| `Invt. Cost Jnl. Template Name` | Code | 10 | Journal template for posting inventory cost |
| `Invt. Cost Jnl. Batch Name` | Code | 10 | Journal batch for posting inventory cost |
| `Transfer Order Nos.` | Code | 20 | Number series for transfer orders |
| `Posted Transfer Shpt. Nos.` | Code | 20 | Number series for posted transfer shipments |
| `Posted Transfer Rcpt. Nos.` | Code | 20 | Number series for posted transfer receipts |
| `Copy Comments Order to Shpt.` | Boolean |  | Copy comments from the order to the shipment |
| `Copy Comments Order to Rcpt.` | Boolean |  | Copy comments from the order to the receipt |
| `Nonstock Item Nos.` | Code | 20 | Number series for catalog items |
| `Outbound Whse. Handling Time` | DateFormula |  | Handling time for outbound goods |
| `Inbound Whse. Handling Time` | DateFormula |  | Handling time for inbound goods |
| `Expected Cost Posting to G/L` | Boolean |  | Post the expected cost to G/L |
| `Default Costing Method` | Enum |  | Default costing method (0 FIFO, 1 LIFO, 2 Specific, 3 Average, 4 Standard) |
| `Average Cost Calc. Type` | Enum |  | How the average cost is calculated (0 blank, 1 Item, 2 Item & Location & Variant) |
| `Average Cost Period` | Enum |  | Average cost period (0 blank, 1 Day, 2 Week, 3 Month, 4 Quarter, 5 Year, 6 Accounting Period) |
| `Allow Invt. Doc. Reservation` | Boolean |  | Allow reservations on inventory documents |
| `Invt. Receipt Nos.` | Code | 20 | Number series for inventory receipts |
| `Posted Invt. Receipt Nos.` | Code | 20 | Number series for posted inventory receipts |
| `Invt. Shipment Nos.` | Code | 20 | Number series for inventory shipments |
| `Posted Invt. Shipment Nos.` | Code | 20 | Number series for posted inventory shipments |
| `Copy Comments to Invt. Doc.` | Boolean |  | Copy comments to the inventory document |
| `Direct Transfer Posting` | Option |  | Posting of the direct transfer (0 Receipt and Shipment, 1 Direct Transfer); to be removed |
| `Posted Direct Trans. Nos.` | Code | 20 | Number series for posted direct transfers |
| `Direct Transfer Posting Type` | Enum |  | How direct transfers are posted (0 blank, 10 Shipment and Receipt, 20 Direct Transfer) |
| `Package Nos.` | Code | 20 | Number series for package numbers |
| `Phys. Invt. Order Nos.` | Code | 20 | Number series for physical inventory orders |
| `Posted Phys. Invt. Order Nos.` | Code | 20 | Number series for posted physical inventory orders |
| `Package Caption` | Text | 30 | Caption of the package field |
| `Item Group Dimension Code` | Code | 20 | Dimension code of the item group |
| `Inventory Put-away Nos.` | Code | 20 | Number series for inventory put-aways |
| `Inventory Pick Nos.` | Code | 20 | Number series for inventory picks |
| `Posted Invt. Put-away Nos.` | Code | 20 | Number series for registered put-aways |
| `Posted Invt. Pick Nos.` | Code | 20 | Number series for registered picks |
| `Inventory Movement Nos.` | Code | 20 | Number series for inventory movements |
| `Registered Invt. Movement Nos.` | Code | 20 | Number series for registered inventory movements |
| `Internal Movement Nos.` | Code | 20 | Number series for internal movements |
| `Disable Cost Adjmt. Signals` | Boolean |  | Turn off cost adjustment alerts |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Current Demand Forecast` | [`Production Forecast Name`](11-planlama.md#production-forecast-name) | Matches Name |
| `Invt. Cost Jnl. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Invt. Cost Jnl. Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Matches Name; Journal Template Name = Invt. Cost Jnl. Template Name; when Invt. Cost Jnl. Template Name ≠ '' |
| `Transfer Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Transfer Shpt. Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Transfer Rcpt. Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Nonstock Item Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Invt. Receipt Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Invt. Receipt Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Invt. Shipment Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Invt. Shipment Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Direct Trans. Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Package Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Phys. Invt. Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Phys. Invt. Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Item Group Dimension Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |
| `Inventory Put-away Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Inventory Pick Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Invt. Put-away Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Invt. Pick Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Inventory Movement Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Registered Invt. Movement Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Internal Movement Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Inventory Period

Inventory periods

> Table number 5814. SQL name: `[COMPANY NAME$Inventory Period$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Inventory Period]` in NAV (if that version has it).

**Primary key:** `Ending Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Name` | Text | 50 | Name shown for the record |
| `Closed` | Boolean |  | No longer open for processing |

## Inventory Comment Line

Comments on inventory documents

> Table number 5748. SQL name: `[COMPANY NAME$Inventory Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Inventory Comment Line]` in NAV (if that version has it).

**Primary key:** `Document Type, No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Transfer Order, 2 Posted Transfer Shipment, 3 Posted Transfer Receipt, 4 Inventory Receipt, 5 Inventory Shipment, 6 Posted Inventory Receipt, 7 Posted Inventory Shipment, 8 Posted Direct Transfer) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

## Transfer Header

Open transfer order headers

> Table number 5740. SQL name: `[COMPANY NAME$Transfer Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Transfer Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Transfer order it belongs to |
| `Transfer-from Code` | Code | 10 | Location code the goods are taken from |
| `Transfer-from Name` | Text | 100 | Transfer-from location: name |
| `Transfer-from Name 2` | Text | 50 | Transfer-from location: second name line |
| `Transfer-from Address` | Text | 100 | Transfer-from location: street address |
| `Transfer-from Address 2` | Text | 50 | Transfer-from location: second address line |
| `Transfer-from Post Code` | Code | 20 | Transfer-from location: postal code |
| `Transfer-from City` | Text | 30 | Transfer-from location: city |
| `Transfer-from County` | Text | 30 | Transfer-from location: county or state |
| `Trsf.-from Country/Region Code` | Code | 10 | Country/region code of departure |
| `Transfer-to Code` | Code | 10 | Destination location code |
| `Transfer-to Name` | Text | 100 | Transfer-to location: name |
| `Transfer-to Name 2` | Text | 50 | Transfer-to location: second name line |
| `Transfer-to Address` | Text | 100 | Transfer-to location: street address |
| `Transfer-to Address 2` | Text | 50 | Transfer-to location: second address line |
| `Transfer-to Post Code` | Code | 20 | Transfer-to location: postal code |
| `Transfer-to City` | Text | 30 | Transfer-to location: city |
| `Transfer-to County` | Text | 30 | Transfer-to location: county or state |
| `Trsf.-to Country/Region Code` | Code | 10 | Destination country/region code |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Receipt Date` | Date |  | Date the goods are received |
| `Status` | Option |  | Stage the record is in (0 Open, 1 Released) |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Inventory Comment Line |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `In-Transit Code` | Code | 10 | In-transit location code |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Last Shipment No.` | Code | 20 | Last shipment number |
| `Last Receipt No.` | Code | 20 | Last receipt number |
| `Transfer-from Contact` | Text | 100 | Transfer-from location: contact |
| `Transfer-to Contact` | Text | 100 | Transfer-to location: contact |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Partner VAT ID` | Code | 20 | VAT registration number of the partner |
| `Entry/Exit Point` | Code | 10 | Port or airport the goods pass through |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Direct Transfer` | Boolean |  | Moved without an in-transit location |
| `Direct Transfer Posting` | Enum |  | Posting of the direct transfer (0 blank, 10 Shipment and Receipt, 20 Direct Transfer) |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Posting from Whse. Ref.` | Integer |  | Posted from the warehouse |
| `Completely Shipped` | Boolean |  | Everything has been shipped; FlowField, not in SQL, calculated from Transfer Line |
| `Completely Received` | Boolean |  | Completely received; FlowField, not in SQL, calculated from Transfer Line |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Outbound Whse. Handling Time` | DateFormula |  | Handling time for outbound goods |
| `Inbound Whse. Handling Time` | DateFormula |  | Handling time for inbound goods |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Has Shipped Lines` | Boolean |  | Has shipped lines; FlowField, not in SQL, calculated from Transfer Line |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Qlty. Inspection No.` | Code | 20 | Quality inspection number; added by Quality Management |
| `Qlty. Re-inspection No.` | Integer |  | Number of the re-inspection; added by Quality Management |
| `Sustainability Lines Exist` | Boolean |  | Has sustainability lines; FlowField, not in SQL, calculated from Transfer Line; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; FlowField, not in SQL, calculated from Transfer Line; added by Sustainability |
| `Posted Shipped Total CO2e` | Decimal |  | Total CO2 equivalent of the posted shipment; FlowField, not in SQL, calculated from Transfer Line; added by Sustainability |
| `Subcontr. Purch. Order No.` | Code | 20 | Number of the subcontracting purchase order; added by Subcontracting |
| `Subcontr. PO Line No.` | Integer |  | Line number of the subcontracting purchase order; added by Subcontracting |
| `Source ID` | Code | 20 | Number of the source document; added by Subcontracting |
| `Source Ref. No.` | Integer |  | Line number in the source; added by Subcontracting |
| `Subc. Return Order` | Boolean |  | Whether it is a subcontracting return order; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Transfer-from Code` | [`Location`](#location) | Matches Code |
| `Transfer-from Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Trsf.-from Country/Region Code = '' |
| `Transfer-from City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Trsf.-from Country/Region Code = '' |
| `Trsf.-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Transfer-to Code` | [`Location`](#location) | Matches Code |
| `Transfer-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Transfer-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Trsf.-to Country/Region Code = '' |
| `Trsf.-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `In-Transit Code` | [`Location`](#location) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Last Shipment No.` | [`Transfer Shipment Header`](#transfer-shipment-header) | Matches No. |
| `Last Receipt No.` | [`Transfer Receipt Header`](#transfer-receipt-header) | Matches No. |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Qlty. Inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | Matches No. |
| `Qlty. Re-inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | Matches Re-inspection No.; No. = Qlty. Inspection No. |

## Transfer Line

Open transfer order lines

> Table number 5741. SQL name: `[COMPANY NAME$Transfer Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Transfer Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Qty. to Ship` | Decimal |  | Quantity to ship |
| `Qty. to Receive` | Decimal |  | Quantity to receive |
| `Quantity Shipped` | Decimal |  | Quantity shipped so far |
| `Quantity Received` | Decimal |  | Quantity received |
| `Status` | Option |  | Stage the record is in (0 Open, 1 Released) |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Description` | Text | 100 | Text that describes the record |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Outstanding Qty. (Base)` | Decimal |  | Outstanding quantity (in base unit) |
| `Qty. to Ship (Base)` | Decimal |  | Quantity to ship (in base unit) |
| `Qty. Shipped (Base)` | Decimal |  | Quantity shipped (in base unit) |
| `Qty. to Receive (Base)` | Decimal |  | Quantity to receive (in base unit) |
| `Qty. Received (Base)` | Decimal |  | Quantity received (in base unit) |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Outstanding Quantity` | Decimal |  | Quantity not yet shipped or received |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Description 2` | Text | 50 | Second description line |
| `In-Transit Code` | Code | 10 | In-transit location code |
| `Qty. in Transit` | Decimal |  | Quantity in transit |
| `Qty. in Transit (Base)` | Decimal |  | Quantity in transit (in base unit) |
| `Transfer-from Code` | Code | 10 | Location code the goods are taken from |
| `Transfer-to Code` | Code | 10 | Destination location code |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Receipt Date` | Date |  | Date the goods are received |
| `Derived From Line No.` | Integer |  | Line number it was derived from |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Reserved Quantity Inbnd.` | Decimal |  | Reserved inbound quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Quantity Outbnd.` | Decimal |  | Reserved outbound quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Qty. Inbnd. (Base)` | Decimal |  | Reserved inbound quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Qty. Outbnd. (Base)` | Decimal |  | Reserved outbound quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Reserved Quantity Shipped` | Decimal |  | Reserved quantity shipped; FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Qty. Shipped (Base)` | Decimal |  | Reserved quantity shipped (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Direct Transfer` | Boolean |  | Moved without an in-transit location |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Whse. Inbnd. Otsdg. Qty (Base)` | Decimal |  | Quantity outstanding on warehouse receipts (in base unit); FlowField, not in SQL, calculated from Warehouse Receipt Line |
| `Whse Outbnd. Otsdg. Qty (Base)` | Decimal |  | Quantity outstanding on warehouse shipments (in base unit); FlowField, not in SQL, calculated from Warehouse Shipment Line |
| `Completely Shipped` | Boolean |  | Everything has been shipped |
| `Completely Received` | Boolean |  | Completely received |
| `Outbound Whse. Handling Time` | DateFormula |  | Handling time for outbound goods |
| `Inbound Whse. Handling Time` | DateFormula |  | Handling time for inbound goods |
| `Transfer-from Bin Code` | Code | 20 | Transfer-from location: bin code |
| `Transfer-To Bin Code` | Code | 20 | Destination bin code |
| `Planning Flexibility` | Enum |  | Planning flexibility (0 Unlimited, 1 None) |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Posted Shipped Total CO2e` | Decimal |  | Total CO2 equivalent of the posted shipment; added by Sustainability |
| `Subc. Purch. Order No.` | Code | 20 | Number of the subcontracting purchase order; added by Subcontracting |
| `Subc. Purch. Order Line No.` | Integer |  | Line number of the subcontracting purchase order; added by Subcontracting |
| `Subc. Prod. Order No.` | Code | 20 | Production order number (subcontracting); added by Subcontracting |
| `Subc. Prod. Order Line No.` | Integer |  | Production order line number (subcontracting); added by Subcontracting |
| `Subc. Prod. Ord. Comp Line No.` | Integer |  | Component line number of the production order (subcontracting); added by Subcontracting |
| `Subc. Routing No.` | Code | 20 | Routing number (subcontracting); added by Subcontracting |
| `Subc. Routing Reference No.` | Integer |  | Routing reference number (subcontracting); added by Subcontracting |
| `Subc. Work Center No.` | Code | 20 | Number of the subcontracting work center; added by Subcontracting |
| `Subc. Operation No.` | Code | 10 | Operation number for subcontracting; added by Subcontracting |
| `Subc. Return Order` | Boolean |  | Whether it is a subcontracting return order; added by Subcontracting |
| `Transfer WIP Item` | Boolean |  | Transfer of work in process; added by Subcontracting |
| `Whse. Inbnd. Otsdg. Qty` | Decimal |  | Quantity outstanding on warehouse receipts; FlowField, not in SQL, calculated from Warehouse Receipt Line; added by Subcontracting |
| `Whse Outbnd. Otsdg. Qty` | Decimal |  | Quantity outstanding on warehouse shipments; FlowField, not in SQL, calculated from Warehouse Shipment Line; added by Subcontracting |
| `Prev. Operation No.` | Code | 10 | Number of the previous operation; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Description` | [`Item`](#item) | Matches No. |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `In-Transit Code` | [`Location`](#location) | Matches Code |
| `Transfer-from Code` | [`Location`](#location) | Matches Code |
| `Transfer-to Code` | [`Location`](#location) | Matches Code |
| `Derived From Line No.` | [`Transfer Line`](#transfer-line) | Matches Line No.; Document No. = Document No. |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Transfer-from Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Matches Bin Code; Location Code = Transfer-from Code; Item No. = Item No.; Variant Code = Variant Code |
| `Transfer-To Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Transfer-to Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Prod. Ord. Comp Line No.` | [`Prod. Order Component`](10-uretim.md#prod-order-component) | Matches Line No.; Prod. Order No. = Subc. Prod. Order No.; Prod. Order Line No. = Subc. Prod. Order Line No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Subc. Prod. Order No.; Routing No. = Subc. Routing No. |
| `Prev. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Subc. Prod. Order No.; Routing No. = Subc. Routing No. |

## Transfer Shipment Header

Posted transfer shipment headers

> Table number 5744. SQL name: `[COMPANY NAME$Transfer Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Transfer Shipment Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Transfer-from Code` | Code | 10 | Location code the goods are taken from |
| `Transfer-from Name` | Text | 100 | Transfer-from location: name |
| `Transfer-from Name 2` | Text | 50 | Transfer-from location: second name line |
| `Transfer-from Address` | Text | 100 | Transfer-from location: street address |
| `Transfer-from Address 2` | Text | 50 | Transfer-from location: second address line |
| `Transfer-from Post Code` | Code | 20 | Transfer-from location: postal code |
| `Transfer-from City` | Text | 30 | Transfer-from location: city |
| `Transfer-from County` | Text | 30 | Transfer-from location: county or state |
| `Trsf.-from Country/Region Code` | Code | 10 | Country/region code of departure |
| `Transfer-to Code` | Code | 10 | Destination location code |
| `Transfer-to Name` | Text | 100 | Transfer-to location: name |
| `Transfer-to Name 2` | Text | 50 | Transfer-to location: second name line |
| `Transfer-to Address` | Text | 100 | Transfer-to location: street address |
| `Transfer-to Address 2` | Text | 50 | Transfer-to location: second address line |
| `Transfer-to Post Code` | Code | 20 | Transfer-to location: postal code |
| `Transfer-to City` | Text | 30 | Transfer-to location: city |
| `Transfer-to County` | Text | 30 | Transfer-to location: county or state |
| `Trsf.-to Country/Region Code` | Code | 10 | Destination country/region code |
| `Transfer Order Date` | Date |  | Date of the transfer order |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Inventory Comment Line |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Transfer Order No.` | Code | 20 | Transfer order it belongs to |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Receipt Date` | Date |  | Date the goods are received |
| `In-Transit Code` | Code | 10 | In-transit location code |
| `Transfer-from Contact` | Text | 100 | Transfer-from location: contact |
| `Transfer-to Contact` | Text | 100 | Transfer-to location: contact |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Partner VAT ID` | Code | 20 | VAT registration number of the partner |
| `Entry/Exit Point` | Code | 10 | Port or airport the goods pass through |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Direct Transfer` | Boolean |  | Moved without an in-transit location |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Qlty. Inspection No.` | Code | 20 | Quality inspection number; added by Quality Management |
| `Qlty. Re-inspection No.` | Integer |  | Number of the re-inspection; added by Quality Management |
| `Sustainability Lines Exist` | Boolean |  | Has sustainability lines; FlowField, not in SQL, calculated from Transfer Shipment Line; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; FlowField, not in SQL, calculated from Sustainability Value Entry; added by Sustainability |
| `Subcontr. Purch. Order No.` | Code | 20 | Number of the subcontracting purchase order; added by Subcontracting |
| `Subcontr. PO Line No.` | Integer |  | Line number of the subcontracting purchase order; added by Subcontracting |
| `Source ID` | Code | 20 | Number of the source document; added by Subcontracting |
| `Source Ref. No.` | Integer |  | Line number in the source; added by Subcontracting |
| `Subc. Return Order` | Boolean |  | Whether it is a subcontracting return order; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Transfer-from Code` | [`Location`](#location) | Matches Code |
| `Transfer-from Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Transfer-from City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Trsf.-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Transfer-to Code` | [`Location`](#location) | Matches Code |
| `Transfer-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Transfer-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Trsf.-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Transfer Order No.` | [`Transfer Header`](#transfer-header) | Matches No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `In-Transit Code` | [`Location`](#location) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Qlty. Inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | Matches No. |
| `Qlty. Re-inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | Matches Re-inspection No.; No. = Qlty. Inspection No. |

## Transfer Shipment Line

Posted transfer shipment lines

> Table number 5745. SQL name: `[COMPANY NAME$Transfer Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Transfer Shipment Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Description` | Text | 100 | Text that describes the record |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Description 2` | Text | 50 | Second description line |
| `Transfer Order No.` | Code | 20 | Transfer order it belongs to |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `In-Transit Code` | Code | 10 | In-transit location code |
| `Transfer-from Code` | Code | 10 | Location code the goods are taken from |
| `Transfer-to Code` | Code | 10 | Destination location code |
| `Item Shpt. Entry No.` | Integer |  | Number of the item entry for the shipment |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Trans. Order Line No.` | Integer |  | Line number of the transfer order |
| `Derived Trans. Order Line No.` | Integer |  | Line number of the derived transfer order |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Correction Line` | Boolean |  | Adjustment line |
| `Transfer-from Bin Code` | Code | 20 | Transfer-from location: bin code |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Subc. Purch. Order No.` | Code | 20 | Number of the subcontracting purchase order; added by Subcontracting |
| `Subc. Purch. Order Line No.` | Integer |  | Line number of the subcontracting purchase order; added by Subcontracting |
| `Subc. Prod. Order No.` | Code | 20 | Production order number (subcontracting); added by Subcontracting |
| `Subc. Prod. Order Line No.` | Integer |  | Production order line number (subcontracting); added by Subcontracting |
| `Subc. Prod. Ord. Comp Line No.` | Integer |  | Component line number of the production order (subcontracting); added by Subcontracting |
| `Subc. Routing No.` | Code | 20 | Routing number (subcontracting); added by Subcontracting |
| `Subc. Routing Reference No.` | Integer |  | Routing reference number (subcontracting); added by Subcontracting |
| `Subc. Work Center No.` | Code | 20 | Number of the subcontracting work center; added by Subcontracting |
| `Subc. Operation No.` | Code | 10 | Operation number for subcontracting; added by Subcontracting |
| `Subc. Return Order` | Boolean |  | Whether it is a subcontracting return order; added by Subcontracting |
| `Transfer WIP Item` | Boolean |  | Transfer of work in process; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Transfer Order No.` | [`Transfer Header`](#transfer-header) | Matches No. |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `In-Transit Code` | [`Location`](#location) | Matches Code |
| `Transfer-from Code` | [`Location`](#location) | Matches Code |
| `Transfer-to Code` | [`Location`](#location) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Transfer-from Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Transfer-from Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Prod. Ord. Comp Line No.` | [`Prod. Order Component`](10-uretim.md#prod-order-component) | Matches Line No.; Prod. Order No. = Subc. Prod. Order No.; Prod. Order Line No. = Subc. Prod. Order Line No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Subc. Prod. Order No.; Routing No. = Subc. Routing No. |

## Transfer Receipt Header

Posted transfer receipt headers

> Table number 5746. SQL name: `[COMPANY NAME$Transfer Receipt Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Transfer Receipt Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Transfer-from Code` | Code | 10 | Location code the goods are taken from |
| `Transfer-from Name` | Text | 100 | Transfer-from location: name |
| `Transfer-from Name 2` | Text | 50 | Transfer-from location: second name line |
| `Transfer-from Address` | Text | 100 | Transfer-from location: street address |
| `Transfer-from Address 2` | Text | 50 | Transfer-from location: second address line |
| `Transfer-from Post Code` | Code | 20 | Transfer-from location: postal code |
| `Transfer-from City` | Text | 30 | Transfer-from location: city |
| `Transfer-from County` | Text | 30 | Transfer-from location: county or state |
| `Trsf.-from Country/Region Code` | Code | 10 | Country/region code of departure |
| `Transfer-to Code` | Code | 10 | Destination location code |
| `Transfer-to Name` | Text | 100 | Transfer-to location: name |
| `Transfer-to Name 2` | Text | 50 | Transfer-to location: second name line |
| `Transfer-to Address` | Text | 100 | Transfer-to location: street address |
| `Transfer-to Address 2` | Text | 50 | Transfer-to location: second address line |
| `Transfer-to Post Code` | Code | 20 | Transfer-to location: postal code |
| `Transfer-to City` | Text | 30 | Transfer-to location: city |
| `Transfer-to County` | Text | 30 | Transfer-to location: county or state |
| `Trsf.-to Country/Region Code` | Code | 10 | Destination country/region code |
| `Transfer Order Date` | Date |  | Date of the transfer order |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Inventory Comment Line |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Transfer Order No.` | Code | 20 | Transfer order it belongs to |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Shipment Date` | Date |  | Date the goods leave the warehouse |
| `Receipt Date` | Date |  | Date the goods are received |
| `In-Transit Code` | Code | 10 | In-transit location code |
| `Transfer-from Contact` | Text | 100 | Transfer-from location: contact |
| `Transfer-to Contact` | Text | 100 | Transfer-to location: contact |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Partner VAT ID` | Code | 20 | VAT registration number of the partner |
| `Entry/Exit Point` | Code | 10 | Port or airport the goods pass through |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Direct Transfer` | Boolean |  | Moved without an in-transit location |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Qlty. Inspection No.` | Code | 20 | Quality inspection number; added by Quality Management |
| `Qlty. Re-inspection No.` | Integer |  | Number of the re-inspection; added by Quality Management |
| `Subcontr. Purch. Order No.` | Code | 20 | Number of the subcontracting purchase order; added by Subcontracting |
| `Subcontr. PO Line No.` | Integer |  | Line number of the subcontracting purchase order; added by Subcontracting |
| `Source ID` | Code | 20 | Number of the source document; added by Subcontracting |
| `Source Ref. No.` | Integer |  | Line number in the source; added by Subcontracting |
| `Subc. Return Order` | Boolean |  | Whether it is a subcontracting return order; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Transfer-from Code` | [`Location`](#location) | Matches Code |
| `Transfer-from Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Transfer-from City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Trsf.-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Transfer-to Code` | [`Location`](#location) | Matches Code |
| `Transfer-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Transfer-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Trsf.-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Transfer Order No.` | [`Transfer Header`](#transfer-header) | Matches No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `In-Transit Code` | [`Location`](#location) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Qlty. Inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | Matches No. |
| `Qlty. Re-inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | Matches Re-inspection No.; No. = Qlty. Inspection No. |

## Transfer Receipt Line

Posted transfer receipt lines

> Table number 5747. SQL name: `[COMPANY NAME$Transfer Receipt Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Transfer Receipt Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Description` | Text | 100 | Text that describes the record |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Description 2` | Text | 50 | Second description line |
| `Transfer Order No.` | Code | 20 | Transfer order it belongs to |
| `Receipt Date` | Date |  | Date the goods are received |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `In-Transit Code` | Code | 10 | In-transit location code |
| `Transfer-from Code` | Code | 10 | Location code the goods are taken from |
| `Transfer-to Code` | Code | 10 | Destination location code |
| `Item Rcpt. Entry No.` | Integer |  | Number of the item ledger entry for the receipt |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Transfer-To Bin Code` | Code | 20 | Destination bin code |
| `Subc. Purch. Order No.` | Code | 20 | Number of the subcontracting purchase order; added by Subcontracting |
| `Subc. Purch. Order Line No.` | Integer |  | Line number of the subcontracting purchase order; added by Subcontracting |
| `Subc. Prod. Order No.` | Code | 20 | Production order number (subcontracting); added by Subcontracting |
| `Subc. Prod. Order Line No.` | Integer |  | Production order line number (subcontracting); added by Subcontracting |
| `Subc. Prod. Ord. Comp Line No.` | Integer |  | Component line number of the production order (subcontracting); added by Subcontracting |
| `Subc. Routing No.` | Code | 20 | Routing number (subcontracting); added by Subcontracting |
| `Subc. Routing Reference No.` | Integer |  | Routing reference number (subcontracting); added by Subcontracting |
| `Subc. Work Center No.` | Code | 20 | Number of the subcontracting work center; added by Subcontracting |
| `Subc. Operation No.` | Code | 10 | Operation number for subcontracting; added by Subcontracting |
| `Subc. Return Order` | Boolean |  | Whether it is a subcontracting return order; added by Subcontracting |
| `Transfer WIP Item` | Boolean |  | Transfer of work in process; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Transfer Order No.` | [`Transfer Header`](#transfer-header) | Matches No. |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `In-Transit Code` | [`Location`](#location) | Matches Code |
| `Transfer-from Code` | [`Location`](#location) | Matches Code |
| `Transfer-to Code` | [`Location`](#location) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Transfer-To Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Transfer-to Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Subc. Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Subc. Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Subc. Prod. Order No. |
| `Subc. Prod. Ord. Comp Line No.` | [`Prod. Order Component`](10-uretim.md#prod-order-component) | Matches Line No.; Prod. Order No. = Subc. Prod. Order No.; Prod. Order Line No. = Subc. Prod. Order Line No. |
| `Subc. Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Subc. Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Subc. Prod. Order No.; Routing No. = Subc. Routing No. |

## Direct Trans. Header

Posted direct transfer headers

> Table number 5856. SQL name: `[COMPANY NAME$Direct Trans_ Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Direct Trans_ Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Transfer-from Code` | Code | 10 | Location code the goods are taken from |
| `Transfer-from Name` | Text | 100 | Transfer-from location: name |
| `Transfer-from Name 2` | Text | 50 | Transfer-from location: second name line |
| `Transfer-from Address` | Text | 100 | Transfer-from location: street address |
| `Transfer-from Address 2` | Text | 50 | Transfer-from location: second address line |
| `Transfer-from Post Code` | Code | 20 | Transfer-from location: postal code |
| `Transfer-from City` | Text | 30 | Transfer-from location: city |
| `Transfer-from County` | Text | 30 | Transfer-from location: county or state |
| `Trsf.-from Country/Region Code` | Code | 10 | Country/region code of departure |
| `Transfer-to Code` | Code | 10 | Destination location code |
| `Transfer-to Name` | Text | 100 | Transfer-to location: name |
| `Transfer-to Name 2` | Text | 50 | Transfer-to location: second name line |
| `Transfer-to Address` | Text | 100 | Transfer-to location: street address |
| `Transfer-to Address 2` | Text | 50 | Transfer-to location: second address line |
| `Transfer-to Post Code` | Code | 20 | Transfer-to location: postal code |
| `Transfer-to City` | Text | 30 | Transfer-to location: city |
| `Transfer-to County` | Text | 30 | Transfer-to location: county or state |
| `Trsf.-to Country/Region Code` | Code | 10 | Destination country/region code |
| `Transfer Order Date` | Date |  | Date of the transfer order |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Inventory Comment Line |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Transfer Order No.` | Code | 20 | Transfer order it belongs to |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Transfer-from Contact` | Text | 100 | Transfer-from location: contact |
| `Transfer-to Contact` | Text | 100 | Transfer-to location: contact |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Qlty. Inspection No.` | Code | 20 | Quality inspection number; added by Quality Management |
| `Qlty. Re-inspection No.` | Integer |  | Number of the re-inspection; added by Quality Management |
| `Subcontr. Purch. Order No.` | Code | 20 | Number of the subcontracting purchase order; added by Subcontracting |
| `Subcontr. PO Line No.` | Integer |  | Line number of the subcontracting purchase order; added by Subcontracting |
| `Source ID` | Code | 20 | Number of the source document; added by Subcontracting |
| `Source Ref. No.` | Integer |  | Line number in the source; added by Subcontracting |
| `Source Type` | Enum |  | Type of record it comes from; added by Subcontracting |
| `Return Order` | Boolean |  | Whether it is a return order; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Transfer-from Code` | [`Location`](#location) | Matches Code |
| `Transfer-from Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Trsf.-from Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Transfer-to Code` | [`Location`](#location) | Matches Code |
| `Transfer-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Trsf.-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Transfer Order No.` | [`Transfer Header`](#transfer-header) | Matches No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Qlty. Inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | Matches No. |
| `Qlty. Re-inspection No.` | [`Qlty. Inspection Header`](26-kalite.md#qlty-inspection-header) | Matches Re-inspection No.; No. = Qlty. Inspection No. |

## Direct Trans. Line

Posted direct transfer lines

> Table number 5857. SQL name: `[COMPANY NAME$Direct Trans_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Direct Trans_ Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Quantity` | Decimal |  | Number of units |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Description` | Text | 100 | Text that describes the record |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Description 2` | Text | 50 | Second description line |
| `Transfer Order No.` | Code | 20 | Transfer order it belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Transfer-from Code` | Code | 10 | Location code the goods are taken from |
| `Transfer-to Code` | Code | 10 | Destination location code |
| `Item Shpt. Entry No.` | Integer |  | Number of the item entry for the shipment |
| `Item Rcpt. Entry No.` | Integer |  | Number of the item ledger entry for the receipt |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Transfer-from Bin Code` | Code | 20 | Transfer-from location: bin code |
| `Transfer-To Bin Code` | Code | 20 | Destination bin code |
| `Subcontr. Purch. Order No.` | Code | 20 | Number of the subcontracting purchase order; added by Subcontracting |
| `Subcontr. PO Line No.` | Integer |  | Line number of the subcontracting purchase order; added by Subcontracting |
| `Prod. Order No.` | Code | 20 | Production order number; added by Subcontracting |
| `Prod. Order Line No.` | Integer |  | Production order line number; added by Subcontracting |
| `Prod. Order Comp. Line No.` | Integer |  | Component line number of the production order; added by Subcontracting |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production; added by Subcontracting |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines; added by Subcontracting |
| `Work Center No.` | Code | 20 | Work center where the operation is done; added by Subcontracting |
| `Operation No.` | Code | 10 | Step in the routing; added by Subcontracting |
| `Return Order` | Boolean |  | Whether it is a return order; added by Subcontracting |
| `Transfer WIP Item` | Boolean |  | Transfer of work in process; added by Subcontracting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Transfer Order No.` | [`Transfer Header`](#transfer-header) | Matches No. |
| `Transfer-from Code` | [`Location`](#location) | Matches Code |
| `Transfer-to Code` | [`Location`](#location) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Transfer-from Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Transfer-from Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Transfer-To Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Transfer-to Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | Matches No. |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Matches Line No.; Prod. Order No. = Prod. Order No. |
| `Prod. Order Comp. Line No.` | [`Prod. Order Component`](10-uretim.md#prod-order-component) | Matches Line No.; Prod. Order No. = Prod. Order No.; Prod. Order Line No. = Prod. Order Line No. |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | Matches No. |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Matches Operation No.; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |

## Transfer Route

Transfer routes between locations

> Table number 5742. SQL name: `[COMPANY NAME$Transfer Route$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Transfer Route]` in NAV (if that version has it).

**Primary key:** `Transfer-from Code, Transfer-to Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Transfer-from Code` | Code | 10 | Location code the goods are taken from |
| `Transfer-to Code` | Code | 10 | Destination location code |
| `In-Transit Code` | Code | 10 | In-transit location code |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Direct Transfer` | Boolean |  | Moved without an in-transit location |
| `Direct Transfer Posting` | Enum |  | Posting of the direct transfer (0 blank, 10 Shipment and Receipt, 20 Direct Transfer) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Transfer-from Code` | [`Location`](#location) | Matches Code |
| `Transfer-to Code` | [`Location`](#location) | Matches Code |
| `In-Transit Code` | [`Location`](#location) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |

## Invt. Document Header

Headers of open inventory receipts and shipments

> Table number 5850. SQL name: `[COMPANY NAME$Invt_ Document Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Invt_ Document Header]` in NAV (if that version has it).

**Primary key:** `Document Type, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Receipt, 1 Shipment) |
| `No.` | Code | 20 | Number that identifies the record |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Document Date` | Date |  | Date on the document itself |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Salesperson/Purchaser Code` | Code | 20 | Salesperson/purchaser code |
| `Receipt Comment` | Boolean |  | Has inbound comments; FlowField, not in SQL, calculated from Inventory Comment Line |
| `Shipment Comment` | Boolean |  | Has outbound comments; FlowField, not in SQL, calculated from Inventory Comment Line |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Whse. Adj. Bin Code` | Code | 20 | Code of the warehouse adjustment bin |
| `Posting No.` | Code | 20 | Number of the posted document to be created |
| `Status` | Option |  | Stage the record is in (0 Open, 1 Released) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `No. Printed` | Integer |  | Number of times printed |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson/Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Whse. Adj. Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Invt. Document Line

Lines of open inventory receipts and shipments

> Table number 5851. SQL name: `[COMPANY NAME$Invt_ Document Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Invt_ Document Line]` in NAV (if that version has it).

**Primary key:** `Document Type, Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Receipt, 1 Shipment) |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Date` | Date |  | Date on the document itself |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Quantity` | Decimal |  | Number of units |
| `Unit Amount` | Decimal |  | Amount for one unit |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Applies-to Entry` | Integer |  | Number of the inbound entry it is applied to |
| `Item Shpt. Entry No.` | Integer |  | Number of the item entry for the shipment |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Last Item Ledger Entry No.` | Integer |  | Last item ledger entry included |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Unit Cost (ACY)` | Decimal |  | Unit cost, in additional reporting currency |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Reserved Quantity Inbnd.` | Decimal |  | Reserved inbound quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Quantity Outbnd.` | Decimal |  | Reserved outbound quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Qty. Inbnd. (Base)` | Decimal |  | Reserved inbound quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Qty. Outbnd. (Base)` | Decimal |  | Reserved outbound quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Item Charge No.` | Code | 20 | Item charge such as freight or insurance |
| `Applies-from Entry` | Integer |  | Number of the entry it is applied from |
| `Applied Amount` | Decimal |  | Amount settled against other entries |
| `Update Standard Cost` | Boolean |  | Update the standard cost |
| `Amount (ACY)` | Decimal |  | Amount, in additional reporting currency |
| `Applies-to Value Entry` | Integer |  | Value entry to apply to |
| `FA No.` | Code | 20 | Fixed asset number |
| `FA Entry No.` | Integer |  | Number of the fixed asset entry |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Item Charge No.` | [`Item Charge`](#item-charge) | Matches No. |
| `FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No. |
| `FA Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Matches Entry No.; Entry No. = FA Entry No. |
| `Depreciation Book Code` | [`FA Depreciation Book`](13-duran-varlik.md#fa-depreciation-book) | Matches Depreciation Book Code; FA No. = FA No. |

## Invt. Receipt Header

Posted inventory receipt headers

> Table number 5852. SQL name: `[COMPANY NAME$Invt_ Receipt Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Invt_ Receipt Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Document Date` | Date |  | Date on the document itself |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Purchaser Code` | Code | 20 | Purchaser responsible |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Inventory Comment Line |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Posting No.` | Code | 10 | Number of the posted document to be created |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Receipt No.` | Code | 20 | Posted receipt it refers to |
| `No. Printed` | Integer |  | Number of times printed |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Invt. Receipt Line

Posted inventory receipt lines

> Table number 5853. SQL name: `[COMPANY NAME$Invt_ Receipt Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Invt_ Receipt Line]` in NAV (if that version has it).

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Date` | Date |  | Date on the document itself |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Quantity` | Decimal |  | Number of units |
| `Unit Amount` | Decimal |  | Amount for one unit |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `Receipt No.` | Code | 20 | Posted receipt it refers to |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Applies-to Entry` | Integer |  | Number of the inbound entry it is applied to |
| `Item Rcpt. Entry No.` | Integer |  | Number of the item ledger entry for the receipt |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Last Item Ledger Entry No.` | Integer |  | Last item ledger entry included |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Unit Cost (ACY)` | Decimal |  | Unit cost, in additional reporting currency |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Applies-from Entry` | Integer |  | Number of the entry it is applied from |
| `Amount (ACY)` | Decimal |  | Amount, in additional reporting currency |
| `Applies-to Value Entry` | Integer |  | Value entry to apply to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |

## Invt. Shipment Header

Posted inventory shipment headers

> Table number 5854. SQL name: `[COMPANY NAME$Invt_ Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Invt_ Shipment Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Document Date` | Date |  | Date on the document itself |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Inventory Comment Line |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Posting No.` | Code | 10 | Number of the posted document to be created |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Shipment No.` | Code | 20 | Posted shipment it refers to |
| `No. Printed` | Integer |  | Number of times printed |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Invt. Shipment Line

Posted inventory shipment lines

> Table number 5855. SQL name: `[COMPANY NAME$Invt_ Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Invt_ Shipment Line]` in NAV (if that version has it).

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Item No.` | Code | 20 | Number of the item card |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Date` | Date |  | Date on the document itself |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Quantity` | Decimal |  | Number of units |
| `Unit Amount` | Decimal |  | Amount for one unit |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `Shipment No.` | Code | 20 | Posted shipment it refers to |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Applies-to Entry` | Integer |  | Number of the inbound entry it is applied to |
| `Item Shpt. Entry No.` | Integer |  | Number of the item entry for the shipment |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Last Item Ledger Entry No.` | Integer |  | Last item ledger entry included |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Unit Cost (ACY)` | Decimal |  | Unit cost, in additional reporting currency |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Purchasing Code` | Code | 10 | Marks drop shipments and special orders |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Applies-from Entry` | Integer |  | Number of the entry it is applied from |
| `Amount (ACY)` | Decimal |  | Amount, in additional reporting currency |
| `Applies-to Value Entry` | Integer |  | Value entry to apply to |
| `FA No.` | Code | 20 | Fixed asset number |
| `FA Entry No.` | Integer |  | Number of the fixed asset entry |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; Item Filter = Item No.; Variant Filter = Variant Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Purchasing Code` | [`Purchasing`](#purchasing) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No. |
| `FA Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Matches Entry No.; Entry No. = FA Entry No. |
| `Depreciation Book Code` | [`FA Depreciation Book`](13-duran-varlik.md#fa-depreciation-book) | Matches Depreciation Book Code; FA No. = FA No. |

## Phys. Inventory Ledger Entry

Physical inventory ledger entries

> Table number 281. SQL name: `[COMPANY NAME$Phys_ Inventory Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Phys_ Inventory Ledger Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Item No.` | Code | 20 | Number of the item card |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Entry Type` | Enum |  | Entry type (0 Purchase, 1 Sale, 2 Positive Adjmt., 3 Negative Adjmt., 4 Transfer, 5 Consumption, 6 Output, 7 blank, 8 Assembly Consumption, 9 Assembly Output) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Quantity` | Decimal |  | Number of units |
| `Unit Amount` | Decimal |  | Amount for one unit |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Item Register No.` | Integer |  | Item register the entry belongs to |
| `SIFT Bucket No.` | Integer |  | Number of the totals (SIFT) bucket |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Qty. (Calculated)` | Decimal |  | Calculated quantity |
| `Qty. (Phys. Inventory)` | Decimal |  | Quantity counted |
| `Last Item Ledger Entry No.` | Integer |  | Last item ledger entry included |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Phys Invt Counting Period Code` | Code | 10 | Counting period code |
| `Phys Invt Counting Period Type` | Option |  | Type of the counting period (0 blank, 1 Item, 2 SKU) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Item Register No.` | [`Item Register`](#item-register) | Matches No. |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Matches Code |

## Phys. Invt. Counting Period

Physical inventory counting periods

> Table number 7381. SQL name: `[COMPANY NAME$Phys_ Invt_ Counting Period$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Phys_ Invt_ Counting Period]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Count Frequency per Year` | Integer |  | Number of counts per year |

## Phys. Invt. Order Header

Physical inventory order headers

> Table number 5875. SQL name: `[COMPANY NAME$Phys_ Invt_ Order Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Phys_ Invt_ Order Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Finished) |
| `Order Date` | Date |  | Date the order was placed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Phys. Invt. Comment Line |
| `Person Responsible` | Code | 20 | Employee in charge |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No.` | Code | 20 | Number of the posted document to be created |
| `Last Posting No.` | Code | 20 | Number of the last posted document |
| `No. Finished Recordings` | Integer |  | Number of finished recordings; FlowField, not in SQL, calculated from Phys. Invt. Record Header |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Person Responsible` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Last Posting No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | Matches No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Phys. Invt. Order Line

Physical inventory order lines

> Table number 5876. SQL name: `[COMPANY NAME$Phys_ Invt_ Order Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Phys_ Invt_ Order Line]` in NAV (if that version has it).

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `On Recording Lines` | Boolean |  | Included in a recording |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Base Unit of Measure Code` | Code | 10 | Base unit of measure code |
| `Qty. Expected (Base)` | Decimal |  | Expected quantity (in base unit) |
| `Qty. Exp. Calculated` | Boolean |  | Expected quantity has been calculated |
| `Use Item Tracking` | Boolean |  | Use item tracking |
| `Qty. Exp. Tracking (Base)` | Decimal |  | Expected quantity with tracking (in base unit); FlowField, not in SQL, calculated from Exp. Invt. Order Tracking |
| `Last Item Ledger Entry No.` | Integer |  | Last item ledger entry included |
| `Unit Amount` | Decimal |  | Amount for one unit |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `No. Finished Rec.-Lines` | Integer |  | Number of finished recording lines |
| `Qty. Recorded (Base)` | Decimal |  | Quantity counted (in base unit) |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Entry Type` | Option |  | Entry type (0 blank, 1 Positive Adjmt., 2 Negative Adjmt.) |
| `Pos. Qty. (Base)` | Decimal |  | Quantity of positive differences (in base unit) |
| `Neg. Qty. (Base)` | Decimal |  | Quantity of negative differences (in base unit) |
| `Without Difference` | Boolean |  | No difference |
| `Recorded Without Order` | Boolean |  | Recorded without being on the order |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Phys Invt Counting Period Code` | Code | 10 | Counting period code |
| `Phys Invt Counting Period Type` | Option |  | Type of the counting period (0 blank, 1 Item, 2 SKU) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Phys. Invt. Order Header`](#phys-invt-order-header) | Matches No. |
| `Item No.` | [`Item`](#item) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Base Unit of Measure Code` | [`Unit of Measure`](#unit-of-measure) | Matches Code |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Matches Code |

## Phys. Invt. Record Header

Physical inventory recording headers

> Table number 5877. SQL name: `[COMPANY NAME$Phys_ Invt_ Record Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Phys_ Invt_ Record Header]` in NAV (if that version has it).

**Primary key:** `Order No., Recording No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Recording No.` | Integer |  | Physical inventory recording it belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Status` | Option |  | Stage the record is in (0 Open, 1 Finished) |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Phys. Invt. Comment Line |
| `Person Responsible` | Code | 20 | Employee in charge |
| `Allow Recording Without Order` | Boolean |  | Allow recording of items that are not on the order |
| `Date Recorded` | Date |  | Date recorded |
| `Time Recorded` | Time |  | Time recorded |
| `Person Recorded` | Code | 20 | Person who did the count |
| `Recorded by User ID` | Code | 50 | User who entered the recording |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Order No.` | [`Phys. Invt. Order Header`](#phys-invt-order-header) | Matches No. |
| `Person Responsible` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |
| `Person Recorded` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |
| `Recorded by User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |

## Phys. Invt. Record Line

Physical inventory recording lines

> Table number 5878. SQL name: `[COMPANY NAME$Phys_ Invt_ Record Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Phys_ Invt_ Record Line]` in NAV (if that version has it).

**Primary key:** `Order No., Recording No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Recording No.` | Integer |  | Physical inventory recording it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Recorded Without Order` | Boolean |  | Recorded without being on the order |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Recorded` | Boolean |  | Recorded |
| `Use Item Tracking` | Boolean |  | Use item tracking |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Date Recorded` | Date |  | Date recorded |
| `Time Recorded` | Time |  | Time recorded |
| `Person Recorded` | Code | 20 | Person who did the count |
| `Recorded by User ID` | Code | 50 | User who entered the recording |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Order No.` | [`Phys. Invt. Record Header`](#phys-invt-record-header) | Matches Order No. |
| `Recording No.` | [`Phys. Invt. Record Header`](#phys-invt-record-header) | Matches Recording No.; Order No. = Order No. |
| `Order Line No.` | [`Phys. Invt. Order Line`](#phys-invt-order-line) | Matches Line No.; Document No. = Order No. |
| `Item No.` | [`Item`](#item) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Person Recorded` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |
| `Recorded by User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |

## Item Tracking Code

Rules for tracking serial, lot and package numbers

> Table number 6502. SQL name: `[COMPANY NAME$Item Tracking Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Tracking Code]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Warranty Date Formula` | DateFormula |  | Warranty date formula |
| `Man. Warranty Date Entry Reqd.` | Boolean |  | Warranty date must be entered manually |
| `Man. Expir. Date Entry Reqd.` | Boolean |  | Expiration date must be entered manually |
| `Strict Expiration Posting` | Boolean |  | Strict check of expiration dates when posting |
| `Use Expiration Dates` | Boolean |  | Use expiration dates |
| `SN Specific Tracking` | Boolean |  | Specific tracking by serial number |
| `SN Info. Inbound Must Exist` | Boolean |  | Serial number information card is required for inbound goods |
| `SN Info. Outbound Must Exist` | Boolean |  | Serial number information card is required for outbound goods |
| `SN Warehouse Tracking` | Boolean |  | Serial number tracking in the warehouse |
| `SN Purchase Inbound Tracking` | Boolean |  | Serial number tracking: purchase inbound |
| `SN Purchase Outbound Tracking` | Boolean |  | Serial number tracking: purchase outbound |
| `SN Sales Inbound Tracking` | Boolean |  | Serial number tracking: sales inbound |
| `SN Sales Outbound Tracking` | Boolean |  | Serial number tracking: sales outbound |
| `SN Pos. Adjmt. Inb. Tracking` | Boolean |  | Serial number tracking: positive adjustment inbound |
| `SN Pos. Adjmt. Outb. Tracking` | Boolean |  | Serial number tracking: positive adjustment outbound |
| `SN Neg. Adjmt. Inb. Tracking` | Boolean |  | Serial number tracking: negative adjustment inbound |
| `SN Neg. Adjmt. Outb. Tracking` | Boolean |  | Serial number tracking: negative adjustment outbound |
| `SN Transfer Tracking` | Boolean |  | Serial number tracking: transfer |
| `Create SN Info on Posting` | Boolean |  | Create a serial number information card when posting |
| `Lot Specific Tracking` | Boolean |  | Specific tracking by lot number |
| `Lot Info. Inbound Must Exist` | Boolean |  | Lot information card is required for inbound goods |
| `Lot Info. Outbound Must Exist` | Boolean |  | Lot information card is required for outbound goods |
| `Lot Warehouse Tracking` | Boolean |  | Lot tracking in the warehouse |
| `Lot Purchase Inbound Tracking` | Boolean |  | Lot tracking: purchase inbound |
| `Lot Purchase Outbound Tracking` | Boolean |  | Lot tracking: purchase outbound |
| `Lot Sales Inbound Tracking` | Boolean |  | Lot tracking: sales inbound |
| `Lot Sales Outbound Tracking` | Boolean |  | Lot tracking: sales outbound |
| `Lot Pos. Adjmt. Inb. Tracking` | Boolean |  | Lot tracking: positive adjustment inbound |
| `Lot Pos. Adjmt. Outb. Tracking` | Boolean |  | Lot tracking: positive adjustment outbound |
| `Lot Neg. Adjmt. Inb. Tracking` | Boolean |  | Lot tracking: negative adjustment inbound |
| `Lot Neg. Adjmt. Outb. Tracking` | Boolean |  | Lot tracking: negative adjustment outbound |
| `Lot Transfer Tracking` | Boolean |  | Lot tracking: transfer |
| `Create Lot No. Info on posting` | Boolean |  | Create a lot information card when posting |
| `Package Specific Tracking` | Boolean |  | Specific tracking by package number |
| `Package Warehouse Tracking` | Boolean |  | Package tracking in the warehouse |
| `Package Info. Inb. Must Exist` | Boolean |  | Package information card is required for inbound goods |
| `Package Info. Outb. Must Exist` | Boolean |  | Package information card is required for outbound goods |
| `Package Purchase Inb. Tracking` | Boolean |  | Package tracking: purchase inbound |
| `Package Purch. Outb. Tracking` | Boolean |  | Package tracking: purchase outbound |
| `Package Sales Inbound Tracking` | Boolean |  | Package tracking: sales inbound |
| `Package Sales Outb. Tracking` | Boolean |  | Package tracking: sales outbound |
| `Package Pos. Inb. Tracking` | Boolean |  | Package tracking: positive adjustment inbound |
| `Package Pos. Outb. Tracking` | Boolean |  | Package tracking: positive adjustment outbound |
| `Package Neg. Inb. Tracking` | Boolean |  | Package tracking: negative adjustment inbound |
| `Package Neg. Outb. Tracking` | Boolean |  | Package tracking: negative adjustment outbound |
| `Package Transfer Tracking` | Boolean |  | Package tracking: transfer |
| `SN Assembly Inbound Tracking` | Boolean |  | Serial number tracking: assembly inbound |
| `SN Assembly Outbound Tracking` | Boolean |  | Serial number tracking: assembly outbound |
| `Lot Assembly Inbound Tracking` | Boolean |  | Lot tracking: assembly inbound |
| `Lot Assembly Outbound Tracking` | Boolean |  | Lot tracking: assembly outbound |
| `Package Assembly Inb. Tracking` | Boolean |  | Package tracking: assembly inbound |
| `Package Assembly Out. Tracking` | Boolean |  | Package tracking: assembly outbound |
| `SN Manuf. Inbound Tracking` | Boolean |  | Serial number tracking: production inbound |
| `SN Manuf. Outbound Tracking` | Boolean |  | Serial number tracking: production outbound |
| `Lot Manuf. Inbound Tracking` | Boolean |  | Lot tracking: production inbound |
| `Lot Manuf. Outbound Tracking` | Boolean |  | Lot tracking: production outbound |
| `Package Manuf. Inb. Tracking` | Boolean |  | Package tracking: production inbound |
| `Package Manuf. Outb. Tracking` | Boolean |  | Package tracking: production outbound |

## Serial No. Information

Serial number information cards

> Table number 6504. SQL name: `[COMPANY NAME$Serial No_ Information$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Serial No_ Information]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`.

**Primary key:** `Item No., Variant Code, Serial No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Description` | Text | 100 | Text that describes the record |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Item Tracking Comment |
| `Inventory` | Decimal |  | Quantity on hand; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Bin Filter` | Code | 20 | Filter on bins; FlowFilter, not in SQL |
| `Expired Inventory` | Decimal |  | Expired inventory; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Qlty. Inspection Count` | Integer |  | Number of quality inspections; FlowField, not in SQL, calculated from Qlty. Inspection Header; added by Quality Management |
| `Country/Region Code` | Code | 10 | Country or region in the address; added by Intrastat Core |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## Lot No. Information

Lot information cards

> Table number 6505. SQL name: `[COMPANY NAME$Lot No_ Information$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Lot No_ Information]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`.

**Primary key:** `Item No., Variant Code, Lot No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Description` | Text | 100 | Text that describes the record |
| `Test Quality` | Option |  | Quality rating of the test (0 blank, 1 Good, 2 Average, 3 Bad) |
| `Certificate Number` | Code | 20 | Certificate number |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Item Tracking Comment |
| `Inventory` | Decimal |  | Quantity on hand; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Bin Filter` | Code | 20 | Filter on bins; FlowFilter, not in SQL |
| `Expired Inventory` | Decimal |  | Expired inventory; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Qlty. Inspection Count` | Integer |  | Number of quality inspections; FlowField, not in SQL, calculated from Qlty. Inspection Header; added by Quality Management |
| `Country/Region Code` | Code | 10 | Country or region in the address; added by Intrastat Core |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## Package No. Information

Package information cards

> Table number 6515. SQL name: `[COMPANY NAME$Package No_ Information$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Package No_ Information]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Quality Management `$bc7b3891-f61b-4883-bbb3-384cdef88bec`.

**Primary key:** `Item No., Variant Code, Package No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Description` | Text | 100 | Text that describes the record |
| `Certificate Number` | Code | 20 | Certificate number |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Item Tracking Comment |
| `Inventory` | Decimal |  | Quantity on hand; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Bin Filter` | Code | 20 | Filter on bins; FlowFilter, not in SQL |
| `Expired Inventory` | Decimal |  | Expired inventory; FlowField, not in SQL, calculated from Item Ledger Entry |
| `Qlty. Inspection Count` | Integer |  | Number of quality inspections; FlowField, not in SQL, calculated from Qlty. Inspection Header; added by Quality Management |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## Tracking Specification

Serial, lot and package details entered for document lines

> Table number 336. SQL name: `[COMPANY NAME$Tracking Specification$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Tracking Specification]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Item No.` | Code | 20 | Number of the item card |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Description` | Text | 100 | Text that describes the record |
| `Creation Date` | Date |  | Date created |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Subtype` | Option |  | Source subtype (document type) |
| `Source ID` | Code | 20 | Number of the source document |
| `Source Batch Name` | Code | 10 | Name of the source batch |
| `Source Prod. Order Line` | Integer |  | Source production order line |
| `Source Ref. No.` | Integer |  | Line number in the source |
| `Item Ledger Entry No.` | Integer |  | Item ledger entry it belongs to |
| `Transfer Item Entry No.` | Integer |  | Item entry number of the transfer |
| `Receipt/Shipment No.` | Code | 20 | Receipt/shipment number |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Positive` | Boolean |  | Whether the amount is positive |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Expiration Date` | Date |  | End date or expiration date |
| `Qty. to Handle (Base)` | Decimal |  | Quantity to handle (in base unit) |
| `Qty. to Invoice (Base)` | Decimal |  | Quantity to invoice (in base unit) |
| `Quantity Handled (Base)` | Decimal |  | Quantity handled (in base unit) |
| `Quantity Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `Qty. to Handle` | Decimal |  | Quantity to handle |
| `Qty. to Invoice` | Decimal |  | Quantity to invoice |
| `Buffer Status` | Option |  | Temporary status information (0 blank, 1 MODIFY, 2 INSERT) |
| `Buffer Status2` | Option |  | Second temporary status information (0 blank, 1 ExpDate blocked) |
| `Buffer Value1` | Decimal |  | Temporary value 1 |
| `Buffer Value2` | Decimal |  | Temporary value 2 |
| `Buffer Value3` | Decimal |  | Temporary value 3 |
| `Buffer Value4` | Decimal |  | Temporary value 4 |
| `Buffer Value5` | Decimal |  | Temporary value 5 |
| `New Serial No.` | Code | 50 | Serial number after reclassification |
| `New Lot No.` | Code | 50 | Lot number after reclassification |
| `Prohibit Cancellation` | Boolean |  | Cancellation is prohibited |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Appl.-from Item Entry` | Integer |  | Number of the source item entry (for the cost on returns) |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `New Expiration Date` | Date |  | New expiration date |
| `Package No.` | Code | 50 | Package used in item tracking |
| `New Package No.` | Code | 50 | Package number after reclassification |
| `Quantity actual Handled (Base)` | Decimal |  | Quantity actually handled (in base unit) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Transfer Item Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |

## Item Entry Relation

Link between an item entry and a posted document line (tracked items)

> Table number 6507. SQL name: `[COMPANY NAME$Item Entry Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Entry Relation]` in NAV (if that version has it).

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
| `Item Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |

## Value Entry Relation

Link between a value entry and a posted invoice line (tracked items)

> Table number 6508. SQL name: `[COMPANY NAME$Value Entry Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Value Entry Relation]` in NAV (if that version has it).

**Primary key:** `Value Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Value Entry No.` | Integer |  | Number of the value entry |
| `Source RowId` | Text | 250 | Text ID of the source line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Value Entry No.` | [`Value Entry`](#value-entry) | Matches Entry No. |

## G/L - Item Ledger Relation

Link between a G/L entry and a value entry

> Table number 5823. SQL name: `[COMPANY NAME$G_L - Item Ledger Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$G_L - Item Ledger Relation]` in NAV (if that version has it).

**Primary key:** `G/L Entry No., Value Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `G/L Entry No.` | Integer |  | Entry in the general ledger |
| `Value Entry No.` | Integer |  | Number of the value entry |
| `G/L Register No.` | Integer |  | Number of the G/L register |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No. |
| `Value Entry No.` | [`Value Entry`](#value-entry) | Matches Entry No. |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | Matches No. |

## Post Value Entry to G/L

Value entries waiting to be posted to G/L

> Table number 5811. SQL name: `[COMPANY NAME$Post Value Entry to G_L$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Post Value Entry to G_L]` in NAV (if that version has it).

**Primary key:** `Value Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Value Entry No.` | Integer |  | Number of the value entry |
| `Item No.` | Code | 20 | Number of the item card |
| `Posting Date` | Date |  | Date the entry is posted on |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Value Entry No.` | [`Value Entry`](#value-entry) | Matches Entry No. |
| `Item No.` | [`Item`](#item) | Matches No. |

## Avg. Cost Adjmt. Entry Point

Items and dates whose average cost has to be adjusted

> Table number 5804. SQL name: `[COMPANY NAME$Avg_ Cost Adjmt_ Entry Point$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Avg_ Cost Adjmt_ Entry Point]` in NAV (if that version has it).

**Primary key:** `Item No., Variant Code, Location Code, Valuation Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Valuation Date` | Date |  | Valuation date |
| `Cost Is Adjusted` | Boolean |  | Cost has been adjusted |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Matches Code |

## Inventory Adjmt. Entry (Order)

Cost adjustment status of production and assembly orders

> Table number 5896. SQL name: `[COMPANY NAME$Inventory Adjmt_ Entry (Order)$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Inventory Adjmt_ Entry (Order)]` in NAV (if that version has it).

**Primary key:** `Order Type, Order No., Order Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Order Type` | Enum |  | Order type (0 blank, 1 Production, 2 Transfer, 3 Service, 4 Assembly) |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Item No.` | Code | 20 | Number of the item card |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `Cost is Adjusted` | Boolean |  | Cost has been adjusted |
| `Allow Online Adjustment` | Boolean |  | Allow online cost adjustment |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Direct Cost` | Decimal |  | Direct cost |
| `Indirect Cost` | Decimal |  | Indirect cost |
| `Single-Level Material Cost` | Decimal |  | Single-level material cost |
| `Single-Level Capacity Cost` | Decimal |  | Single-level capacity cost |
| `Single-Level Subcontrd. Cost` | Decimal |  | Single-level subcontracting cost |
| `Single-Level Cap. Ovhd Cost` | Decimal |  | Single-level capacity overhead |
| `Single-Level Mfg. Ovhd Cost` | Decimal |  | Single-level manufacturing overhead |
| `Direct Cost (ACY)` | Decimal |  | Direct cost, in additional reporting currency |
| `Indirect Cost (ACY)` | Decimal |  | Indirect cost, in additional reporting currency |
| `Single-Lvl Material Cost (ACY)` | Decimal |  | Single-level material cost, in additional reporting currency |
| `Single-Lvl Capacity Cost (ACY)` | Decimal |  | Single-level capacity cost, in additional reporting currency |
| `Single-Lvl Subcontrd Cost(ACY)` | Decimal |  | Single-level subcontracting cost, in additional reporting currency |
| `Single-Lvl Cap. Ovhd Cost(ACY)` | Decimal |  | Single-level capacity overhead, in additional reporting currency |
| `Single-Lvl Mfg. Ovhd Cost(ACY)` | Decimal |  | Single-level manufacturing overhead, in additional reporting currency |
| `Completely Invoiced` | Boolean |  | Completely invoiced |
| `Is Finished` | Boolean |  | Finished |
| `Direct Cost Non-Inventory` | Decimal |  | Direct cost of non-inventory items |
| `Direct Cost Non-Inv. (ACY)` | Decimal |  | Direct cost of non-inventory items, in additional reporting currency |
| `Single-Lvl Mat. Non-Invt. Cost` | Decimal |  | Single-level non-inventory material cost |
| `Single-Lvl Mat.NonInvCost(ACY)` | Decimal |  | Single-level non-inventory material cost, in additional reporting currency |
| `Routing No.` | Code | 20 | Routing (list of operations) used in production |
| `Routing Reference No.` | Integer |  | Links the operation to the production order lines |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | Matches No. |

## Item Budget Name

Sales and purchase budget headers

> Table number 7132. SQL name: `[COMPANY NAME$Item Budget Name$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Budget Name]` in NAV (if that version has it).

**Primary key:** `Analysis Area, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Analysis Area` | Enum |  | Analysis area (0 Sales, 1 Purchase, 2 Inventory) |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Budget Dimension 1 Code` | Code | 20 | Code of budget dimension 1 |
| `Budget Dimension 2 Code` | Code | 20 | Code of budget dimension 2 |
| `Budget Dimension 3 Code` | Code | 20 | Code of budget dimension 3 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Budget Dimension 1 Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |
| `Budget Dimension 2 Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |
| `Budget Dimension 3 Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |

## Item Budget Entry

Sales and purchase budget entries

> Table number 7134. SQL name: `[COMPANY NAME$Item Budget Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Budget Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Analysis Area` | Enum |  | Analysis area (0 Sales, 1 Purchase, 2 Inventory) |
| `Budget Name` | Code | 10 | Budget it belongs to |
| `Date` | Date |  | Date of the record |
| `Item No.` | Code | 20 | Number of the item card |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Customer, 2 Vendor, 3 Item) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Cost Amount` | Decimal |  | Total cost of the quantity |
| `Sales Amount` | Decimal |  | Sales amount |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Budget Dimension 1 Code` | Code | 20 | Code of budget dimension 1 |
| `Budget Dimension 2 Code` | Code | 20 | Code of budget dimension 2 |
| `Budget Dimension 3 Code` | Code | 20 | Code of budget dimension 3 |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Budget Name` | [`Item Budget Name`](#item-budget-name) | Matches Name; Analysis Area = Analysis Area |
| `Item No.` | [`Item`](#item) | Matches No. |
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Source No.` | [`Item`](#item) | Matches No.; when Source Type = Item |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Item Analysis View

Item analysis views

> Table number 7152. SQL name: `[COMPANY NAME$Item Analysis View$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Analysis View]` in NAV (if that version has it).

**Primary key:** `Analysis Area, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Analysis Area` | Enum |  | Analysis area (0 Sales, 1 Purchase, 2 Inventory) |
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Last Entry No.` | Integer |  | Last record processed |
| `Last Budget Entry No.` | Integer |  | Last budget entry processed |
| `Last Date Updated` | Date |  | Date last updated |
| `Update on Posting` | Boolean |  | Update when posting |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Item Filter` | Code | 250 | Filter on items |
| `Location Filter` | Code | 250 | Filter on locations |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Date Compression` | Option |  | Date compression period (0 None, 1 Day, 2 Week, 3 Month, 4 Quarter, 5 Year, 6 Period) |
| `Dimension 1 Code` | Code | 20 | Code of dimension 1 |
| `Dimension 2 Code` | Code | 20 | Code of dimension 2 |
| `Dimension 3 Code` | Code | 20 | Code of dimension 3 |
| `Include Budgets` | Boolean |  | Includes budgets |
| `Refresh When Unblocked` | Boolean |  | Renew when unblocked |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item Filter` | [`Item`](#item) | Matches No. |
| `Location Filter` | [`Location`](#location) | Matches Code |
| `Dimension 1 Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |
| `Dimension 2 Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |
| `Dimension 3 Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |

## Item Analysis View Entry

Entries summarized for item analysis

> Table number 7154. SQL name: `[COMPANY NAME$Item Analysis View Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Analysis View Entry]` in NAV (if that version has it).

**Primary key:** `Analysis Area, Analysis View Code, Item No., Item Ledger Entry Type, Entry Type, Source Type, Source No., Dimension 1 Value Code, Dimension 2 Value Code, Dimension 3 Value Code, Location Code, Posting Date, Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Analysis Area` | Enum |  | Analysis area (0 Sales, 1 Purchase, 2 Inventory) |
| `Analysis View Code` | Code | 10 | Code of the analysis view |
| `Item No.` | Code | 20 | Number of the item card |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Customer, 2 Vendor, 3 Item) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Dimension 1 Value Code` | Code | 20 | Value code of dimension 1 |
| `Dimension 2 Value Code` | Code | 20 | Value code of dimension 2 |
| `Dimension 3 Value Code` | Code | 20 | Value code of dimension 3 |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Item Ledger Entry Type` | Enum |  | Item ledger entry type (0 Purchase, 1 Sale, 2 Positive Adjmt., 3 Negative Adjmt., 4 Transfer, 5 Consumption, 6 Output, 7 blank, 8 Assembly Consumption, 9 Assembly Output) |
| `Entry Type` | Enum |  | Entry type (0 Direct Cost, 1 Revaluation, 2 Rounding, 3 Indirect Cost, 4 Variance, 5 Total, 10 Direct Cost - Non Inventory) |
| `Invoiced Quantity` | Decimal |  | Quantity that has been invoiced |
| `Sales Amount (Actual)` | Decimal |  | Sales amount (actual) |
| `Cost Amount (Actual)` | Decimal |  | Cost amount (actual) |
| `Cost Amount (Non-Invtbl.)` | Decimal |  | Non-inventoriable cost amount |
| `Quantity` | Decimal |  | Number of units |
| `Sales Amount (Expected)` | Decimal |  | Sales amount (expected) |
| `Cost Amount (Expected)` | Decimal |  | Cost amount (expected) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Analysis View Code` | [`Item Analysis View`](#item-analysis-view) | Matches Code; Analysis Area = Analysis Area; Code = Analysis View Code |
| `Item No.` | [`Item`](#item) | Matches No. |
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Source No.` | [`Item`](#item) | Matches No.; when Source Type = Item |
| `Location Code` | [`Location`](#location) | Matches Code |

## Tariff Number

Customs tariff numbers (HS codes)

> Table number 260. SQL name: `[COMPANY NAME$Tariff Number$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Tariff Number]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Supplementary Units` | Boolean |  | Supplementary units are required |
| `Suppl. Conversion Factor` | Decimal |  | Conversion factor to the supplementary unit; added by Intrastat Core |
| `Suppl. Unit of Measure` | Text | 10 | Supplementary unit of measure; added by Intrastat Core |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Suppl. Unit of Measure` | [`Unit of Measure`](#unit-of-measure) | Matches Code |

## Unit of Measure

Units of measure

> Table number 204. SQL name: `[COMPANY NAME$Unit of Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Unit of Measure]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 50 | Text that describes the record |
| `International Standard Code` | Code | 10 | International standard code |
| `Symbol` | Text | 10 | Symbol |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |

## Unit of Measure Translation

Translations of unit of measure descriptions

> Table number 5402. SQL name: `[COMPANY NAME$Unit of Measure Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Unit of Measure Translation]` in NAV (if that version has it).

**Primary key:** `Code, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Description` | Text | 50 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`Unit of Measure`](#unit-of-measure) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Item Attribute Translation

Translations of item attribute names

> Table number 7502. SQL name: `[COMPANY NAME$Item Attribute Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Attribute Translation]` in NAV (if that version has it).

**Primary key:** `Attribute ID, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Attribute ID` | Integer |  | Attribute number |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Name` | Text | 250 | Name shown for the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Attribute ID` | [`Item Attribute`](#item-attribute) | Matches ID |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Item Attr. Value Translation

Translations of item attribute values

> Table number 7503. SQL name: `[COMPANY NAME$Item Attr_ Value Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Attr_ Value Translation]` in NAV (if that version has it).

**Primary key:** `Attribute ID, ID, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Attribute ID` | Integer |  | Attribute number |
| `ID` | Integer |  | Identification number |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Name` | Text | 250 | Name shown for the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Item Var. Attr. Value Mapping

Attribute values linked to an item variant

> Table number 7507. SQL name: `[COMPANY NAME$Item Var_ Attr_ Value Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Var_ Attr_ Value Mapping]` in NAV (if that version has it).

**Primary key:** `Item No., Variant Code, Item Attribute ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Item Attribute ID` | Integer |  | Item attribute number |
| `Item Attribute Value ID` | Integer |  | Item attribute value number |
| `Inherited-From Table ID` | Integer |  | Number of the table the value is inherited from |
| `Inherited-From Key Value` | Code | 20 | Key of the record the value is inherited from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Item Attribute ID` | [`Item Attribute`](#item-attribute) | Matches ID |
| `Item Attribute Value ID` | [`Item Attribute Value`](#item-attribute-value) | Matches ID |

## Substitution Condition

Conditions for using a substitute

> Table number 5716. SQL name: `[COMPANY NAME$Substitution Condition$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Substitution Condition]` in NAV (if that version has it).

**Primary key:** `Type, No., Variant Code, Substitute Type, Substitute No., Substitute Variant Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Substitute No.` | Code | 20 | Number of the substitute |
| `Substitute Variant Code` | Code | 10 | Variant code of the substitute |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Condition` | Text | 80 | Condition |
| `Type` | Enum |  | Kind of record (0 Item, 1 Catalog Item) |
| `Substitute Type` | Enum |  | Substitute type (0 Item, 1 Catalog Item) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Item Substitution`](#item-substitution) | Matches No.; No. = No. |
| `Variant Code` | [`Item Substitution`](#item-substitution) | Matches Variant Code; No. = No.; Variant Code = Variant Code |
| `Substitute No.` | [`Item Substitution`](#item-substitution) | Matches Substitute No.; No. = No.; Variant Code = Variant Code; Substitute No. = Substitute No. |
| `Substitute Variant Code` | [`Item Substitution`](#item-substitution) | Matches Substitute Variant Code; No. = No.; Variant Code = Variant Code; Substitute No. = Substitute No.; Substitute Variant Code = Substitute Variant Code |

## Nonstock Item Setup

How item numbers are built from catalog items (single row)

> Table number 5719. SQL name: `[COMPANY NAME$Nonstock Item Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Nonstock Item Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `No. Format` | Enum |  | How the item number is built (0 Vendor Item No., 1 Mfr. + Vendor Item No., 2 Vendor Item No. + Mfr., 3 Entry No., 4 Item No. Series) |
| `No. Format Separator` | Code | 1 | Separator between the parts of the number |

## Unit Group

Unit of measure groups mapped to Dataverse

> Table number 5400. SQL name: `[COMPANY NAME$Unit Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Unit Group]` in NAV (if that version has it).

**Primary key:** `Source Type, Source Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Source Type` | Enum |  | Type of record it comes from (0 Item, 1 Resource) |
| `Source Id` | Guid |  | SystemId of the source record |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Source Id` | [`Item`](#item) | Matches SystemId; when Source Type = Item |
| `Source Id` | [`Resource`](12-proje-kaynak.md#resource) | Matches SystemId |
| `Source No.` | [`Item`](#item) | Matches No.; when Source Type = Item |
| `Source No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No. |

## Item Application Entry History

History of deleted or changed item applications

> Table number 343. SQL name: `[COMPANY NAME$Item Application Entry History$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Application Entry History]` in NAV (if that version has it).

**Primary key:** `Primary Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Item Ledger Entry No.` | Integer |  | Item ledger entry it belongs to |
| `Inbound Item Entry No.` | Integer |  | Number of the inbound entry |
| `Outbound Item Entry No.` | Integer |  | Number of the outbound entry |
| `Primary Entry No.` | Integer |  | Number of the original application entry |
| `Quantity` | Decimal |  | Number of units |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Transferred-from Entry No.` | Integer |  | Number of the entry it was transferred from |
| `Creation Date` | DateTime |  | Date created |
| `Created By User` | Code | 50 | User who created it |
| `Last Modified Date` | DateTime |  | Date last changed |
| `Last Modified By User` | Code | 50 | User who last changed it |
| `Deleted Date` | DateTime |  | Date deleted |
| `Deleted By User` | Code | 50 | User who deleted it |
| `Cost Application` | Boolean |  | Cost application |
| `Output Completely Invd. Date` | Date |  | Date the production output was completely invoiced |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Inbound Item Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Outbound Item Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Transferred-from Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Created By User` | [`User`](30-platform.md#user) | Matches User Name |
| `Last Modified By User` | [`User`](30-platform.md#user) | Matches User Name |
| `Deleted By User` | [`User`](30-platform.md#user) | Matches User Name |

## Stockkeeping Unit Comment Line

Comments on stockkeeping units

> Table number 5701. SQL name: `[COMPANY NAME$Stockkeeping Unit Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Stockkeeping Unit Comment Line]` in NAV (if that version has it).

**Primary key:** `Item No., Variant Code, Location Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Matches Code |

## Item Tracking Comment

Comments on serial, lot and package information cards

> Table number 6506. SQL name: `[COMPANY NAME$Item Tracking Comment$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Tracking Comment]` in NAV (if that version has it).

**Primary key:** `Type, Item No., Variant Code, Serial/Lot No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Enum |  | Kind of record (0 blank, 1 Serial No., 2 Lot No., 3 Package No.) |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Serial/Lot No.` | Code | 50 | Serial, lot or package number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |

## Phys. Invt. Comment Line

Comments on physical inventory orders

> Table number 5883. SQL name: `[COMPANY NAME$Phys_ Invt_ Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Phys_ Invt_ Comment Line]` in NAV (if that version has it).

**Primary key:** `Document Type, Order No., Recording No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Option |  | Type of document the record belongs to (0 Order, 1 Recording, 2 Posted Order, 3 Posted Recording) |
| `Order No.` | Code | 20 | Physical inventory order number |
| `Recording No.` | Integer |  | Physical inventory recording it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Order No.` | [`Phys. Invt. Order Header`](#phys-invt-order-header) | Matches No.; when Document Type = Order |
| `Order No.` | [`Phys. Invt. Record Header`](#phys-invt-record-header) | Matches Order No.; when Document Type = Recording |
| `Order No.` | [`Pstd. Phys. Invt. Order Hdr`](#pstd-phys-invt-order-hdr) | Matches No.; when Document Type = Posted Order |
| `Order No.` | [`Pstd. Phys. Invt. Record Hdr`](#pstd-phys-invt-record-hdr) | Matches Order No.; when Document Type = Posted Recording |
| `Recording No.` | [`Phys. Invt. Record Header`](#phys-invt-record-header) | Matches Recording No.; Order No. = Order No.; when Document Type = Recording |
| `Recording No.` | [`Pstd. Phys. Invt. Record Hdr`](#pstd-phys-invt-record-hdr) | Matches Recording No.; Order No. = Order No.; when Document Type = Posted Recording |

## Pstd. Phys. Invt. Order Hdr

Posted physical inventory order headers

> Table number 5879. SQL name: `[COMPANY NAME$Pstd_ Phys_ Invt_ Order Hdr$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Pstd_ Phys_ Invt_ Order Hdr]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Status` | Option |  | Stage the record is in (0 Open, 1 Finished) |
| `Order Date` | Date |  | Date of the physical inventory order |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Phys. Invt. Comment Line |
| `Person Responsible` | Code | 20 | Employee in charge |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Pre-Assigned No. Series` | Code | 20 | Number series of the draft document |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Pre-Assigned No.` | Code | 20 | Number of the draft document |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `No. Finished Recordings` | Integer |  | Number of finished recordings; FlowField, not in SQL, calculated from Pstd. Phys. Invt. Record Hdr |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Person Responsible` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Pstd. Phys. Invt. Order Line

Posted physical inventory order lines

> Table number 5880. SQL name: `[COMPANY NAME$Pstd_ Phys_ Invt_ Order Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Pstd_ Phys_ Invt_ Order Line]` in NAV (if that version has it).

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `On Recording Lines` | Boolean |  | Included in a recording |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Base Unit of Measure Code` | Code | 10 | Base unit of measure code |
| `Qty. Expected (Base)` | Decimal |  | Expected quantity (in base unit) |
| `Qty. Exp. Calculated` | Boolean |  | Expected quantity has been calculated |
| `Use Item Tracking` | Boolean |  | Use item tracking |
| `Qty. Exp. Tracking (Base)` | Decimal |  | Expected quantity with tracking (in base unit); FlowField, not in SQL, calculated from Pstd.Exp.Invt.Order.Tracking |
| `Last Item Ledger Entry No.` | Integer |  | Last item ledger entry included |
| `Unit Amount` | Decimal |  | Amount for one unit |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `No. Finished Rec.-Lines` | Integer |  | Number of finished recording lines |
| `Qty. Recorded (Base)` | Decimal |  | Quantity counted (in base unit) |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Entry Type` | Option |  | Entry type (0 blank, 1 Positive Adjmt., 2 Negative Adjmt.) |
| `Pos. Qty. (Base)` | Decimal |  | Quantity of positive differences (in base unit) |
| `Neg. Qty. (Base)` | Decimal |  | Quantity of negative differences (in base unit) |
| `Without Difference` | Boolean |  | No difference |
| `Recorded Without Order` | Boolean |  | Recorded without being on the order |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Inventory Posting Group` | Code | 20 | Group that decides the inventory account |
| `Intern Item Track. Pos. Qut.` | Integer |  | Positive difference of tracked quantity (internal use) |
| `Intern Item Track. Neg. Qut.` | Integer |  | Negative difference of tracked quantity (internal use) |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Phys Invt Counting Period Code` | Code | 10 | Counting period code |
| `Phys Invt Counting Period Type` | Option |  | Type of the counting period (0 blank, 1 Item, 2 SKU) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Pstd. Phys. Invt. Order Hdr`](#pstd-phys-invt-order-hdr) | Matches No. |
| `Item No.` | [`Item`](#item) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Base Unit of Measure Code` | [`Unit of Measure`](#unit-of-measure) | Matches Code |
| `Last Item Ledger Entry No.` | [`Item Ledger Entry`](#item-ledger-entry) | Matches Entry No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Inventory Posting Group` | [`Inventory Posting Group`](#inventory-posting-group) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Item Category Code` | [`Item Category`](#item-category) | Matches Code |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](#phys-invt-counting-period) | Matches Code |

## Pstd. Phys. Invt. Record Hdr

Posted physical inventory recording headers

> Table number 5881. SQL name: `[COMPANY NAME$Pstd_ Phys_ Invt_ Record Hdr$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Pstd_ Phys_ Invt_ Record Hdr]` in NAV (if that version has it).

**Primary key:** `Order No., Recording No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Order No.` | Code | 20 | Physical inventory order number |
| `Recording No.` | Integer |  | Physical inventory recording it belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Status` | Option |  | Stage the record is in (0 Open, 1 Finished) |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Phys. Invt. Comment Line |
| `Person Responsible` | Code | 20 | Employee in charge |
| `Allow Recording Without Order` | Boolean |  | Allow recording of items that are not on the order |
| `Date Recorded` | Date |  | Date recorded |
| `Time Recorded` | Time |  | Time recorded |
| `Person Recorded` | Code | 20 | Person who did the count |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Order No.` | [`Phys. Invt. Order Header`](#phys-invt-order-header) | Matches No. |
| `Person Responsible` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |
| `Person Recorded` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |

## Pstd. Phys. Invt. Record Line

Posted physical inventory recording lines

> Table number 5882. SQL name: `[COMPANY NAME$Pstd_ Phys_ Invt_ Record Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Pstd_ Phys_ Invt_ Record Line]` in NAV (if that version has it).

**Primary key:** `Order No., Recording No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Order No.` | Code | 20 | Physical inventory order number |
| `Recording No.` | Integer |  | Physical inventory recording it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Recorded without Order` | Boolean |  | Recorded without being on the order |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Recorded` | Boolean |  | Recorded |
| `Use Item Tracking` | Boolean |  | Use item tracking |
| `Shelf No.` | Code | 10 | Where the item is kept on the shelf |
| `Date Recorded` | Date |  | Date recorded |
| `Time Recorded` | Time |  | Time recorded |
| `Person Recorded` | Code | 20 | Person who did the count |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Package No.` | Code | 50 | Package used in item tracking |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Order No.` | [`Pstd. Phys. Invt. Order Hdr`](#pstd-phys-invt-order-hdr) | Matches No. |
| `Recording No.` | [`Pstd. Phys. Invt. Record Hdr`](#pstd-phys-invt-record-hdr) | Matches Recording No.; Order No. = Order No. |
| `Order Line No.` | [`Phys. Invt. Order Line`](#phys-invt-order-line) | Matches Line No.; Document No. = Order No. |
| `Item No.` | [`Item`](#item) | Matches No. |
| `Variant Code` | [`Item Variant`](#item-variant) | Matches Code; Item No. = Item No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Person Recorded` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |

## Pstd. Phys. Invt. Tracking

Differences by serial and lot number in posted physical inventory

> Table number 5884. SQL name: `[COMPANY NAME$Pstd_ Phys_ Invt_ Tracking$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Pstd_ Phys_ Invt_ Tracking]` in NAV (if that version has it).

**Primary key:** `Document No., Item Tracking No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Item Tracking No.` | Integer |  | Tracking number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Item No.` | Code | 20 | Number of the item card |
| `Description` | Text | 100 | Text that describes the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Quantity` | Decimal |  | Number of units |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Positive` | Boolean |  | Whether the amount is positive |
| `Warranty Date` | Date |  | Warranty expiration date |
| `Expiration Date` | Date |  | End date or expiration date |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Entry Type` | Option |  | Entry type (0 blank, 1 Positive Adjmt., 2 Negative Adjmt.) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](#item) | Matches No. |
| `Location Code` | [`Location`](#location) | Matches Code |
| `Serial No.` | [`Serial No. Information`](#serial-no-information) | Matches Serial No.; Item No. = Item No.; Variant Code = Variant Code |
| `Lot No.` | [`Lot No. Information`](#lot-no-information) | Matches Lot No.; Item No. = Item No.; Variant Code = Variant Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |

## Exp. Invt. Order Tracking

Expected serial, lot and package numbers on a physical inventory order

> Table number 6026. SQL name: `[COMPANY NAME$Exp_ Invt_ Order Tracking$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Exp_ Invt_ Order Tracking]` in NAV (if that version has it).

**Primary key:** `Order No, Order Line No., Serial No., Lot No., Package No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Order No` | Code | 20 | Physical inventory order number |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Expiration Date` | Date |  | End date or expiration date |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Order No` | [`Phys. Invt. Order Header`](#phys-invt-order-header) | Matches No. |
| `Order Line No.` | [`Phys. Invt. Order Line`](#phys-invt-order-line) | Matches Line No.; Document No. = Order No |

## Pstd.Exp.Invt.Order.Tracking

Expected serial, lot and package numbers of a posted physical inventory order

> Table number 6027. SQL name: `[COMPANY NAME$Pstd_Exp_Invt_Order_Tracking$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Pstd_Exp_Invt_Order_Tracking]` in NAV (if that version has it).

**Primary key:** `Order No, Order Line No., Serial No., Lot No., Package No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Order No` | Code | 20 | Physical inventory order number |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Expiration Date` | Date |  | End date or expiration date |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Order No` | [`Pstd. Phys. Invt. Order Hdr`](#pstd-phys-invt-order-hdr) | Matches No. |
| `Order Line No.` | [`Pstd. Phys. Invt. Order Line`](#pstd-phys-invt-order-line) | Matches Line No.; Document No. = Order No |

## Invt. Order Tracking

Recorded and expected quantity by serial, lot and package number on a physical inventory order

> Table number 6025. SQL name: `[COMPANY NAME$Invt_ Order Tracking$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Invt_ Order Tracking]` in NAV (if that version has it).

**Primary key:** `Serial No., Lot No., Package No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Expiration Date` | Date |  | End date or expiration date |
| `Qty. Recorded (Base)` | Decimal |  | Quantity counted (in base unit) |
| `Qty. Expected (Base)` | Decimal |  | Expected quantity (in base unit) |
| `Qty. To Transfer` | Decimal |  | Quantity to transfer |
| `Outstanding Quantity` | Decimal |  | Quantity not yet shipped or received |
| `Open` | Boolean |  | Whether it is open |
| `Line No.` | Integer |  | Line number that keeps the lines in order |

## Inventory Period Entry

History of closing and reopening inventory periods

> Table number 5815. SQL name: `[COMPANY NAME$Inventory Period Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Inventory Period Entry]` in NAV (if that version has it).

**Primary key:** `Ending Date, Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Creation Date` | Date |  | Date created |
| `Creation Time` | Time |  | Time created |
| `Closing Item Register No.` | Integer |  | Last item register at closing |
| `Entry Type` | Option |  | Entry type |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Ending Date` | [`Inventory Period`](#inventory-period) | Matches Ending Date |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Closing Item Register No.` | [`Item Register`](#item-register) | Matches No. |

## Standard Cost Worksheet Name

Names of standard cost worksheets

> Table number 5840. SQL name: `[COMPANY NAME$Standard Cost Worksheet Name$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Cost Worksheet Name]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |

## Standard Cost Worksheet

Lines of the worksheet for changing standard costs in bulk

> Table number 5841. SQL name: `[COMPANY NAME$Standard Cost Worksheet$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Cost Worksheet]` in NAV (if that version has it).

**Primary key:** `Standard Cost Worksheet Name, Type, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Standard Cost Worksheet Name` | Code | 10 | Name of the standard cost worksheet |
| `Type` | Enum |  | Kind of record (0 Item, 1 Work Center, 2 Machine Center, 3 Resource) |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Implemented` | Boolean |  | Applied to the card |
| `Replenishment System` | Enum |  | Replenishment system (0 Purchase, 1 Prod. Order, 2 Transfer, 3 Assembly, 4 blank) |
| `Standard Cost` | Decimal |  | Standard cost |
| `New Standard Cost` | Decimal |  | New standard cost |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `New Indirect Cost %` | Decimal |  | New indirect cost (%) |
| `Overhead Rate` | Decimal |  | Fixed overhead amount added per unit |
| `New Overhead Rate` | Decimal |  | New overhead rate |
| `Single-Lvl Material Cost` | Decimal |  | Single-level material cost |
| `New Single-Lvl Material Cost` | Decimal |  | New single-level material cost |
| `Single-Lvl Cap. Cost` | Decimal |  | Single-level capacity cost |
| `New Single-Lvl Cap. Cost` | Decimal |  | New single-level capacity cost |
| `Single-Lvl Subcontrd Cost` | Decimal |  | Single-level subcontracting cost |
| `New Single-Lvl Subcontrd Cost` | Decimal |  | New single-level subcontracting cost |
| `Single-Lvl Cap. Ovhd Cost` | Decimal |  | Single-level capacity overhead |
| `New Single-Lvl Cap. Ovhd Cost` | Decimal |  | New single-level capacity overhead |
| `Single-Lvl Mfg. Ovhd Cost` | Decimal |  | Single-level manufacturing overhead |
| `New Single-Lvl Mfg. Ovhd Cost` | Decimal |  | New single-level manufacturing overhead |
| `Rolled-up Material Cost` | Decimal |  | Rolled-up material cost |
| `New Rolled-up Material Cost` | Decimal |  | New rolled-up material cost |
| `Rolled-up Cap. Cost` | Decimal |  | Rolled-up capacity cost |
| `New Rolled-up Cap. Cost` | Decimal |  | New rolled-up capacity cost |
| `Rolled-up Subcontrd Cost` | Decimal |  | Rolled-up subcontracting cost |
| `New Rolled-up Subcontrd Cost` | Decimal |  | New rolled-up subcontracting cost |
| `Rolled-up Cap. Ovhd Cost` | Decimal |  | Rolled-up capacity overhead |
| `New Rolled-up Cap. Ovhd Cost` | Decimal |  | New rolled-up capacity overhead |
| `Rolled-up Mfg. Ovhd Cost` | Decimal |  | Rolled-up manufacturing overhead |
| `New Rolled-up Mfg. Ovhd Cost` | Decimal |  | New rolled-up manufacturing overhead |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Standard Cost Worksheet Name` | [`Standard Cost Worksheet Name`](#standard-cost-worksheet-name) | Matches Name |
| `No.` | [`Item`](#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Machine Center`](10-uretim.md#machine-center) | Matches No.; when Type = Machine Center |
| `No.` | [`Work Center`](10-uretim.md#work-center) | Matches No.; when Type = Work Center |

## Cost Adjustment Log

Log of cost adjustment runs

> Table number 5806. SQL name: `[COMPANY NAME$Cost Adjustment Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Adjustment Log]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Cost Adjustment Run Guid` | Guid |  | GUID of the cost adjustment run |
| `Status` | Enum |  | Stage the record is in (0 Not started, 1 Running, 2 Success, 3 Failed, 4 Timed out, 5 Canceled) |
| `Starting Date-Time` | DateTime |  | Start date and time |
| `Ending Date-Time` | DateTime |  | End date and time |
| `Item Register No.` | Integer |  | Item register the entry belongs to |
| `Item Filter` | Text | 2048 | Filter on items |
| `Last Error` | Text | 2048 | Last error message |
| `Last Error Call Stack` | Text | 2048 | Call stack of the last error |
| `Failed Item No.` | Code | 20 | Item that caused the error |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item Register No.` | [`Item Register`](#item-register) | Matches No. |

## Cost Adjmt. Action Message

Warnings and suggestions about cost adjustment

> Table number 5842. SQL name: `[COMPANY NAME$Cost Adjmt_ Action Message$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Adjmt_ Action Message]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Type` | Enum |  | Kind of record (0 blank, 10 Cost Adjustment Not Running, 20 Cost Adjustment Running Long, 30 Suboptimal Avg. Cost Settings, 40 Inventory Periods Unused, 50 Many Non-Adjusted Entry Points, 60 Many Non-Adjusted Orders, 70 Item Excluded from Cost Adjustment, 100 Data Discrepancy) |
| `Message` | Text | 250 | Text of the message |
| `Next Check Date/Time` | DateTime |  | Time of the next check |
| `Importance` | Integer |  | Importance |
| `Table Id` | Integer |  | Number of the table referred to |
| `System ID` | Guid |  | SystemId of the related record |
| `Active` | Boolean |  | In use at the moment |
| `Custom Dimensions` | Text | 2048 | Additional information (JSON) |

## Inventory Report Header

Header of the inventory to G/L reconciliation report

> Table number 5845. SQL name: `[COMPANY NAME$Inventory Report Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Inventory Report Header]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Item Filter` | Code | 20 | Filter on items; FlowFilter, not in SQL |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Posting Date Filter` | Date |  | Filter on posting date; FlowFilter, not in SQL |
| `Calculated` | Boolean |  | Calculated |
| `Line Option` | Option |  | Line option (0 Balance Sheet, 1 Income Statement) |
| `Column Option` | Option |  | Column option (0 Balance Sheet, 1 Income Statement) |
| `Show Warning` | Boolean |  | Show warnings |

## Inventory Report Entry

Lines of the inventory to G/L reconciliation report

> Table number 5846. SQL name: `[COMPANY NAME$Inventory Report Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Inventory Report Entry]` in NAV (if that version has it).

**Primary key:** `Type, Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `No.` | Code | 20 | Number that identifies the record |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Posting Date Filter` | Date |  | Filter on posting date; FlowFilter, not in SQL |
| `Inventory` | Decimal |  | Quantity on hand |
| `Inventory (Interim)` | Decimal |  | Amount on the interim inventory account |
| `WIP Inventory` | Decimal |  | Work in process inventory |
| `Direct Cost Applied Actual` | Decimal |  | Direct cost applied (actual) |
| `Overhead Applied Actual` | Decimal |  | Overhead applied (actual) |
| `Purchase Variance` | Decimal |  | Purchase price variance |
| `Inventory Adjmt.` | Decimal |  | Inventory adjustment |
| `Invt. Accrual (Interim)` | Decimal |  | Amount on the interim account for inventory accruals |
| `COGS` | Decimal |  | Cost of goods sold |
| `COGS (Interim)` | Decimal |  | Amount on the interim account for cost of goods sold |
| `Material Variance` | Decimal |  | Material variance |
| `Capacity Variance` | Decimal |  | Capacity variance |
| `Subcontracted Variance` | Decimal |  | Subcontracted variance |
| `Capacity Overhead Variance` | Decimal |  | Capacity overhead variance |
| `Mfg. Overhead Variance` | Decimal |  | Manufacturing overhead variance |
| `Total` | Decimal |  | Total |
| `G/L Total` | Decimal |  | Total in G/L |
| `Difference` | Decimal |  | Difference |
| `Type` | Option |  | Kind of record (0 blank, 1 G/L Account, 2 Item) |
| `Direct Cost Applied WIP` | Decimal |  | Direct cost applied to WIP |
| `Overhead Applied WIP` | Decimal |  | Overhead applied to WIP |
| `Inventory To WIP` | Decimal |  | Amount moved from inventory to WIP |
| `WIP To Interim` | Decimal |  | Amount moved from WIP to the interim account |
| `Direct Cost Applied` | Decimal |  | Direct cost applied |
| `Overhead Applied` | Decimal |  | Overhead applied |
| `Description` | Text | 100 | Text that describes the record |
| `Warning` | Text | 50 | Warning |
| `Cost is Posted to G/L Warning` | Boolean |  | Warning: cost has not been posted to G/L |
| `Expected Cost Posting Warning` | Boolean |  | Warning: the setting for posting expected cost has changed |
| `Compression Warning` | Boolean |  | Warning: entries have been compressed |
| `Posting Group Warning` | Boolean |  | Warning: the posting group has changed |
| `Direct Postings Warning` | Boolean |  | Warning: there is direct posting to the account |
| `Posting Date Warning` | Boolean |  | Warning: posting dates are different |
| `Closing Period Overlap Warning` | Boolean |  | Warning: conflict with a closed period |
| `Similar Accounts Warning` | Boolean |  | Warning: the same account is used for several purposes |
| `Deleted G/L Accounts Warning` | Boolean |  | Warning: a G/L account has been deleted |
| `Mat. Non-Inventory Variance` | Decimal |  | Non-inventory material variance |

## Item Analysis View Filter

Dimension filters of item analysis views

> Table number 7153. SQL name: `[COMPANY NAME$Item Analysis View Filter$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Analysis View Filter]` in NAV (if that version has it).

**Primary key:** `Analysis Area, Analysis View Code, Dimension Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Analysis Area` | Enum |  | Analysis area (0 Sales, 1 Purchase, 2 Inventory) |
| `Analysis View Code` | Code | 10 | Code of the analysis view |
| `Dimension Code` | Code | 20 | Dimension it refers to, such as department |
| `Dimension Value Filter` | Code | 250 | Dimension value filter (a stored field) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Analysis View Code` | [`Item Analysis View`](#item-analysis-view) | Matches Code; Analysis Area = Analysis Area; Code = Analysis View Code |
| `Dimension Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |
| `Dimension Value Filter` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Dimension Code = Dimension Code |

## Item Analysis View Budg. Entry

Budget entries summarized for item analysis

> Table number 7156. SQL name: `[COMPANY NAME$Item Analysis View Budg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Item Analysis View Budg_ Entry]` in NAV (if that version has it).

**Primary key:** `Analysis Area, Analysis View Code, Budget Name, Item No., Source Type, Source No., Dimension 1 Value Code, Dimension 2 Value Code, Dimension 3 Value Code, Location Code, Posting Date, Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Analysis Area` | Enum |  | Analysis area (0 Sales, 1 Purchase, 2 Inventory) |
| `Analysis View Code` | Code | 10 | Code of the analysis view |
| `Budget Name` | Code | 10 | Budget it belongs to |
| `Item No.` | Code | 20 | Number of the item card |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Customer, 2 Vendor, 3 Item) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Dimension 1 Value Code` | Code | 20 | Value code of dimension 1 |
| `Dimension 2 Value Code` | Code | 20 | Value code of dimension 2 |
| `Dimension 3 Value Code` | Code | 20 | Value code of dimension 3 |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Quantity` | Decimal |  | Number of units |
| `Sales Amount` | Decimal |  | Sales amount |
| `Cost Amount` | Decimal |  | Total cost of the quantity |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Analysis View Code` | [`Item Analysis View`](#item-analysis-view) | Matches Code; Analysis Area = Analysis Area; Code = Analysis View Code |
| `Budget Name` | [`Item Budget Name`](#item-budget-name) | Matches Name; Analysis Area = Analysis Area |
| `Item No.` | [`Item`](#item) | Matches No. |
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Source No.` | [`Item`](#item) | Matches No.; when Source Type = Item |
| `Location Code` | [`Location`](#location) | Matches Code |

## Analysis Report Name

Sales, purchase and inventory analysis reports

> Table number 7111. SQL name: `[COMPANY NAME$Analysis Report Name$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Analysis Report Name]` in NAV (if that version has it).

**Primary key:** `Analysis Area, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Analysis Area` | Enum |  | Analysis area (0 Sales, 1 Purchase, 2 Inventory) |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Analysis Line Template Name` | Code | 10 | Name of the analysis line template |
| `Analysis Column Template Name` | Code | 10 | Name of the analysis column template |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Analysis Line Template Name` | [`Analysis Line Template`](#analysis-line-template) | Matches Name; Analysis Area = Analysis Area |
| `Analysis Column Template Name` | [`Analysis Column Template`](#analysis-column-template) | Matches Name; Analysis Area = Analysis Area |

## Analysis Line Template

Row templates of analysis reports

> Table number 7112. SQL name: `[COMPANY NAME$Analysis Line Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Analysis Line Template]` in NAV (if that version has it).

**Primary key:** `Analysis Area, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Analysis Area` | Enum |  | Analysis area (0 Sales, 1 Purchase, 2 Inventory) |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Default Column Template Name` | Code | 10 | Name of the default column template |
| `Item Analysis View Code` | Code | 10 | Item analysis view code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Default Column Template Name` | [`Analysis Column Template`](#analysis-column-template) | Matches Name; Analysis Area = Analysis Area |
| `Item Analysis View Code` | [`Item Analysis View`](#item-analysis-view) | Matches Code; Analysis Area = Analysis Area |

## Analysis Line

Row definitions of analysis reports

> Table number 7114. SQL name: `[COMPANY NAME$Analysis Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Analysis Line]` in NAV (if that version has it).

**Primary key:** `Analysis Area, Analysis Line Template Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Analysis Area` | Enum |  | Analysis area (0 Sales, 1 Purchase, 2 Inventory) |
| `Analysis Line Template Name` | Code | 10 | Name of the analysis line template |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Row Ref. No.` | Code | 20 | Reference number of the line |
| `Description` | Text | 100 | Text that describes the record |
| `Type` | Enum |  | Kind of record (0 Item, 1 Item Group, 2 Customer, 3 Customer Group, 4 Vendor, 5 Salesperson/Purchaser, 6 Formula) |
| `Range` | Text | 250 | Range covered |
| `New Page` | Boolean |  | Start on a new page in the report |
| `Show` | Option |  | Condition for showing the line (0 Yes, 1 No, 2 If Any Column Not Zero) |
| `Bold` | Boolean |  | Bold |
| `Italic` | Boolean |  | Italic |
| `Underline` | Boolean |  | Underlined |
| `Show Opposite Sign` | Boolean |  | Show with the opposite sign |
| `Source Type Filter` | Enum |  | Filter on source type (0 blank, 1 Customer, 2 Vendor, 3 Item); FlowFilter, not in SQL |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Item Budget Filter` | Code | 10 | Filter on item budgets; FlowFilter, not in SQL |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Dimension 1 Filter` | Code | 20 | Filter on dimension 1; FlowFilter, not in SQL |
| `Dimension 2 Filter` | Code | 20 | Filter on dimension 2; FlowFilter, not in SQL |
| `Dimension 3 Filter` | Code | 20 | Filter on dimension 3; FlowFilter, not in SQL |
| `Dimension 1 Totaling` | Text | 80 | Totaling range for dimension 1 |
| `Dimension 2 Totaling` | Text | 80 | Totaling range for dimension 2 |
| `Dimension 3 Totaling` | Text | 80 | Totaling range for dimension 3 |
| `Source No. Filter` | Code | 20 | Filter on source number; FlowFilter, not in SQL |
| `Group Dimension Code` | Code | 20 | Grouping dimension code |
| `Indentation` | Integer |  | Indentation level |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Analysis Line Template Name` | [`Analysis Line Template`](#analysis-line-template) | Matches Name; Analysis Area = Analysis Area |
| `Range` | [`Item`](#item) | Matches No.; when Type = Item |
| `Range` | [`Customer`](02-musteri.md#customer) | Matches No.; when Type = Customer |
| `Range` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Type = Vendor |
| `Range` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Dimension Code = Group Dimension Code; when Type = Item Group |
| `Group Dimension Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |

## Analysis Column Template

Column templates of analysis reports

> Table number 7116. SQL name: `[COMPANY NAME$Analysis Column Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Analysis Column Template]` in NAV (if that version has it).

**Primary key:** `Analysis Area, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Analysis Area` | Enum |  | Analysis area (0 Sales, 1 Purchase, 2 Inventory) |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |

## Analysis Column

Column definitions of analysis reports

> Table number 7118. SQL name: `[COMPANY NAME$Analysis Column$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Analysis Column]` in NAV (if that version has it).

**Primary key:** `Analysis Area, Analysis Column Template, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Analysis Area` | Enum |  | Analysis area (0 Sales, 1 Purchase, 2 Inventory) |
| `Analysis Column Template` | Code | 10 | Analysis column template |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Column No.` | Code | 10 | Position of the column |
| `Column Header` | Text | 50 | Column heading |
| `Column Type` | Enum |  | Column type (0 Formula, 1 Net Change, 2 Balance at Date, 3 Beginning Balance, 4 Year to Date, 5 Rest of Fiscal Year, 6 Entire Fiscal Year) |
| `Ledger Entry Type` | Option |  | Source of the entry (0 Item Entries, 1 Item Budget Entries) |
| `Formula` | Code | 80 | Formula |
| `Comparison Date Formula` | DateFormula |  | Comparison date formula |
| `Show Opposite Sign` | Boolean |  | Show with the opposite sign |
| `Show` | Option |  | Condition for showing the line (0 Always, 1 Never, 2 When Positive, 3 When Negative) |
| `Rounding Factor` | Enum |  | Rounding factor |
| `Comparison Period Formula` | Code | 20 | Comparison period formula |
| `Analysis Type Code` | Code | 10 | Analysis type code |
| `Item Ledger Entry Type Filter` | Text | 250 | Filter on item ledger entry type |
| `Value Entry Type Filter` | Text | 250 | Filter on value entry type |
| `Value Type` | Enum |  | Value type (0 blank, 1 Quantity, 2 Sales Amount, 3 Cost Amount, 4 Non-Invntble Amount, 5 Unit Price, 6 Standard Cost, 7 Indirect Cost, 8 Unit Cost) |
| `Invoiced` | Boolean |  | Only invoiced entries |
| `Comparison Period Formula LCID` | Integer |  | Language the period formula is written in (LCID) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Analysis Column Template` | [`Analysis Column Template`](#analysis-column-template) | Matches Name; Analysis Area = Analysis Area |
| `Analysis Type Code` | [`Analysis Type`](#analysis-type) | Matches Code |

## Analysis Type

Measures used in analysis columns

> Table number 7113. SQL name: `[COMPANY NAME$Analysis Type$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Analysis Type]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Value Type` | Enum |  | Value type (0 blank, 1 Quantity, 2 Sales Amount, 3 Cost Amount, 4 Non-Invntble Amount, 5 Unit Price, 6 Standard Cost, 7 Indirect Cost, 8 Unit Cost) |
| `Item Ledger Entry Type Filter` | Text | 250 | Filter on item ledger entry type |
| `Value Entry Type Filter` | Text | 250 | Filter on value entry type |

## ABC Analysis Setup

Class shares for ABC analysis (single row)

> Table number 7160. SQL name: `[COMPANY NAME$ABC Analysis Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$ABC Analysis Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Category A` | Decimal |  | Share of class A (%) |
| `Category B` | Decimal |  | Share of class B (%) |
| `Category C` | Decimal |  | Share of class C (%) |

## Matched Order Line

Link between an invoice line and its matched order lines

> Table number 5817. SQL name: `[COMPANY NAME$Matched Order Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Matched Order Line]` in NAV (if that version has it).

**Primary key:** `Document Line SystemId, Matched Order Line SystemId, Matched Rcpt./Shpt. Line SysId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Line SystemId` | Guid |  | SystemId of the invoice line |
| `Matched Order Line SystemId` | Guid |  | SystemId of the matched order line |
| `Matched Rcpt./Shpt. Line SysId` | Guid |  | SystemId of the matched receipt/shipment line |
| `Qty. to Invoice` | Decimal |  | Quantity to invoice |
| `Qty. to Invoice (Base)` | Decimal |  | Quantity to invoice (in base unit) |
| `Receipt on Invoice` | Boolean |  | Receive when the invoice is posted |

## Posted Matched Order Line

Link between a posted invoice line and order lines

> Table number 5819. SQL name: `[COMPANY NAME$Posted Matched Order Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Matched Order Line]` in NAV (if that version has it).

**Primary key:** `Document Line SystemId, Matched Order Line SystemId, Matched Rcpt./Shpt. Line SysId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Line SystemId` | Guid |  | SystemId of the invoice line |
| `Matched Order Line SystemId` | Guid |  | SystemId of the matched order line |
| `Matched Rcpt./Shpt. Line SysId` | Guid |  | SystemId of the matched receipt/shipment line |
| `Qty. Invoiced` | Decimal |  | Quantity that has been invoiced |
| `Qty. Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `Receipt on Invoice` | Boolean |  | Receive when the invoice is posted |
