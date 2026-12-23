# Quality Management

[← Home](../README.md) · [Türkçe](../../moduller/26-kalite.md) · 13 tables

| Table | Description |
|---|---|
| [`Qlty. Inspection Gen. Rule`](#qlty-inspection-gen-rule) | When an inspection is created and with which template |
| [`Qlty. I. Result Condit. Conf.`](#qlty-i-result-condit-conf) | Acceptance conditions by test and result |
| [`Qlty. Inspection Result`](#qlty-inspection-result) | Inspection results (accept, reject) and the actions they allow |
| [`Qlty. Inspect. Source Config.`](#qlty-inspect-source-config) | Source tables an inspection takes its data from |
| [`Qlty. Inspect. Src. Fld. Conf.`](#qlty-inspect-src-fld-conf) | Fields copied from the source table to the inspection |
| [`Qlty. Inspection Template Hdr.`](#qlty-inspection-template-hdr) | Inspection template (quality plan) headers |
| [`Qlty. Inspection Template Line`](#qlty-inspection-template-line) | Tests of an inspection template |
| [`Qlty. Test`](#qlty-test) | Quality tests (characteristics to measure) |
| [`Qlty. Test Lookup Value`](#qlty-test-lookup-value) | Values that can be selected in a test |
| [`Qlty. Inspection Header`](#qlty-inspection-header) | Quality inspections |
| [`Qlty. Inspection Line`](#qlty-inspection-line) | Values measured in an inspection |
| [`Qlty. Management Setup`](#qlty-management-setup) | Quality management setup (single row) |
| [`Qlty. Workflow Config. Value`](#qlty-workflow-config-value) | Settings of quality workflow steps |

## Qlty. Inspection Gen. Rule

When an inspection is created and with which template

> Table number 20404. SQL name: `[COMPANY NAME$Qlty_ Inspection Gen_ Rule$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Sort Order` | Integer |  | Order in which rules are tried |
| `Intent` | Enum |  | Intent of the rule (0 Unknown, 1 Purchase, 2 Sales Return, 3 Warehouse Receipt, 4 Warehouse Movement, 5 Transfer, 6 Production, 7 Assembly) |
| `Schedule Group` | Code | 20 | Schedule group |
| `Template Code` | Code | 20 | Template it is based on |
| `Source Table No.` | Integer |  | Number of the source table |
| `Condition Filter` | Text | 2048 | Condition filter |
| `Description` | Text | 100 | Text that describes the record |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Table ID Filter` | Integer |  | Filter on table number; FlowFilter, not in SQL |
| `Item Filter` | Text | 2048 | Filter on items |
| `Item Attribute Filter` | Text | 2048 | Filter on item attributes |
| `Activation Trigger` | Enum |  | When the rule runs (0 Manual or Automatic, 1 Manual only, 2 Automatic only, 3 Disabled) |
| `Warehouse Receipt Trigger` | Enum |  | Trigger for warehouse receipts (0 Never, 1 When Warehouse Receipt is created, 2 When Warehouse Receipt is posted) |
| `Purchase Order Trigger` | Enum |  | Trigger for purchase receipts (0 Never, 1 When Purchase Order is received, 2 When Purchase Order is released) |
| `Sales Return Trigger` | Enum |  | Trigger for sales returns (0 Never, 1 When Sales Return Order is received) |
| `Transfer Order Trigger` | Enum |  | Trigger for transfer receipts (0 Never, 1 When Transfer Order is received) |
| `Production Order Trigger` | Enum |  | Trigger for production (0 Never, 1 When Production Output is posted, 2 When Production Order is released, 3 When a Released Production Order is refreshed) |
| `Assembly Trigger` | Enum |  | Trigger for assembly (0 Never, 1 When Assembly Output is posted) |
| `Warehouse Movement Trigger` | Enum |  | Trigger for warehouse movements (0 Never, 1 When Warehouse Movement is registered) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Template Code` | [`Qlty. Inspection Template Hdr.`](#qlty-inspection-template-hdr) | Matches Code |

## Qlty. I. Result Condit. Conf.

Acceptance conditions by test and result

> Table number 20412. SQL name: `[COMPANY NAME$Qlty_ I_ Result Condit_ Conf_$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management app).

**Primary key:** `Condition Type, Target Code, Target Re-inspection No., Target Line No., Test Code, Result Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Condition Type` | Enum |  | Level the condition applies to (0 Test, 1 Template, 2 Inspection) |
| `Target Code` | Code | 20 | Number of the test, template or inspection |
| `Target Re-inspection No.` | Integer |  | Sequence of the re-inspection |
| `Target Line No.` | Integer |  | Line number that keeps the lines in order |
| `Test Code` | Code | 20 | Test code |
| `Result Code` | Code | 20 | Result code |
| `Result Description` | Text | 100 | Description of the result; FlowField, not in SQL, calculated from Qlty. Inspection Result |
| `Condition` | Text | 500 | Condition |
| `Condition Description` | Text | 500 | Description of the condition |
| `Priority` | Integer |  | Order of importance |
| `Result Visibility` | Enum |  | Visibility of the result (0 Configuration only, 1 Promoted) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Target Code` | [`Qlty. Inspection Template Hdr.`](#qlty-inspection-template-hdr) | Matches Code; when Condition Type = Template |
| `Target Code` | [`Qlty. Inspection Header`](#qlty-inspection-header) | Matches No.; when Condition Type = Inspection |
| `Target Code` | [`Qlty. Test`](#qlty-test) | Matches Code; when Condition Type = Test |
| `Target Line No.` | [`Qlty. Inspection Template Line`](#qlty-inspection-template-line) | Matches Line No.; Template Code = Target Code; when Condition Type = Template |
| `Target Line No.` | [`Qlty. Inspection Line`](#qlty-inspection-line) | Matches Line No.; Inspection No. = Target Code; Re-inspection No. = Target Re-inspection No.; when Condition Type = Inspection |
| `Test Code` | [`Qlty. Test`](#qlty-test) | Matches Code |
| `Result Code` | [`Qlty. Inspection Result`](#qlty-inspection-result) | Matches Code |

## Qlty. Inspection Result

Inspection results (accept, reject) and the actions they allow

> Table number 20411. SQL name: `[COMPANY NAME$Qlty_ Inspection Result$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Evaluation Sequence` | Integer |  | Evaluation sequence |
| `Copy Behavior` | Enum |  | How it is copied to new tests (0 Automatically copy the result, 1 Do not automatically copy) |
| `Result Visibility` | Enum |  | Visibility of the result (0 Configuration only, 1 Promoted) |
| `Default Number Condition` | Text | 500 | Default condition for numeric tests |
| `Default Text Condition` | Text | 500 | Default condition for text tests |
| `Default Boolean Condition` | Text | 500 | Default condition for yes/no tests |
| `Result Category` | Enum |  | Category of the result (0 Uncategorized, 1 Acceptable, 2 Not acceptable) |
| `Finish Allowed` | Enum |  | Whether the inspection can be finished (0 Allow Finish, 1 Do Not Allow Finish) |
| `Item Tracking Allow Sales` | Enum |  | Sale allowed with this result (0 Allow, 1 Block, 2 Allow finished only) |
| `Item Tracking Allow Asm. Cons.` | Enum |  | Assembly consumption allowed with this result (0 Allow, 1 Block, 2 Allow finished only) |
| `Item Tracking Allow Consump.` | Enum |  | Production consumption allowed with this result (0 Allow, 1 Block, 2 Allow finished only) |
| `Item Tracking Allow Output` | Enum |  | Production output allowed with this result (0 Allow, 1 Block, 2 Allow finished only) |
| `Item Tracking Allow Purchase` | Enum |  | Purchase allowed with this result (0 Allow, 1 Block, 2 Allow finished only) |
| `Item Tracking Allow Transfer` | Enum |  | Transfer allowed with this result (0 Allow, 1 Block, 2 Allow finished only) |
| `Item Tracking Allow Asm. Out.` | Enum |  | Assembly output allowed with this result (0 Allow, 1 Block, 2 Allow finished only) |
| `Item Tracking Allow Invt. Mov.` | Enum |  | Inventory movement allowed with this result (0 Allow, 1 Block, 2 Allow finished only) |
| `Item Tracking Allow Invt. Pick` | Enum |  | Inventory pick allowed with this result (0 Allow, 1 Block, 2 Allow finished only) |
| `Item Tracking Allow Invt. PA` | Enum |  | Inventory put-away allowed with this result (0 Allow, 1 Block, 2 Allow finished only) |
| `Item Tracking Allow Movement` | Enum |  | Warehouse movement allowed with this result (0 Allow, 1 Block, 2 Allow finished only) |
| `Item Tracking Allow Pick` | Enum |  | Warehouse pick allowed with this result (0 Allow, 1 Block, 2 Allow finished only) |
| `Item Tracking Allow Put-Away` | Enum |  | Warehouse put-away allowed with this result (0 Allow, 1 Block, 2 Allow finished only) |
| `Override Style` | Text | 100 | Color on the screen |

## Qlty. Inspect. Source Config.

Source tables an inspection takes its data from

> Table number 20407. SQL name: `[COMPANY NAME$Qlty_ Inspect_ Source Config_$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `From Table No.` | Integer |  | Number of the source table |
| `From Table Caption` | Text | 249 | Name of the source table; FlowField, not in SQL, calculated from AllObjWithCaption |
| `From Table Filter` | Text | 250 | Filter on the source table |
| `To Table No.` | Integer |  | Number of the target table |
| `To Table Caption` | Text | 249 | Name of the target table; FlowField, not in SQL, calculated from AllObjWithCaption |
| `To Type` | Enum |  | Target type |
| `Description` | Text | 100 | Text that describes the record |
| `Sort Order` | Integer |  | Order in which rules are tried |
| `Enabled` | Boolean |  | In use at the moment |

## Qlty. Inspect. Src. Fld. Conf.

Fields copied from the source table to the inspection

> Table number 20409. SQL name: `[COMPANY NAME$Qlty_ Inspect_ Src_ Fld_ Conf_$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management app).

**Primary key:** `Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `From Table No.` | Integer |  | Number of the source table |
| `To Table No.` | Integer |  | Number of the target table |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `From Field No.` | Integer |  | Number of the source field |
| `From Field Name` | Text | 250 | Name of the source field; FlowField, not in SQL, calculated from Field |
| `To Field No.` | Integer |  | Number of the target field |
| `To Field Name` | Text | 250 | Name of the target field; FlowField, not in SQL, calculated from Field |
| `To Type` | Enum |  | Target type |
| `Display As` | Text | 80 | Caption on the screen |
| `Priority Test` | Enum |  | Priority check (0 Normal, 1 Priority) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`Qlty. Inspect. Source Config.`](#qlty-inspect-source-config) | Matches Code |

## Qlty. Inspection Template Hdr.

Inspection template (quality plan) headers

> Table number 20402. SQL name: `[COMPANY NAME$Qlty_ Inspection Template Hdr_$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Copied From Template Code` | Code | 20 | Code of the template it was copied from |
| `Sample Source` | Enum |  | How the sample is determined (0 blank, 1 Fixed Quantity, 2 Percent of Quantity) |
| `Sample Fixed Amount` | Integer |  | Fixed number of samples |
| `Sample Percentage` | Decimal |  | Sample percentage |

## Qlty. Inspection Template Line

Tests of an inspection template

> Table number 20403. SQL name: `[COMPANY NAME$Qlty_ Inspection Template Line$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management app).

**Primary key:** `Template Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Template Code` | Code | 20 | Template it is based on |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Test Code` | Code | 20 | Test code |
| `Description` | Text | 100 | Text that describes the record |
| `Test Value Type` | Enum |  | Type of the test value (0 Decimal, 1 Integer, 2 Boolean, 3 Text, 4 Option, 5 Table Lookup, 6 Date and Time, 7 Date, 8 Label, 10 Text Expression); FlowField, not in SQL, calculated from Qlty. Test |
| `Allowable Values` | Text | 500 | Allowed values; FlowField, not in SQL, calculated from Qlty. Test |
| `Copied From Template Code` | Code | 20 | Code of the template it was copied from |
| `Default Value` | Text | 250 | Default value; FlowField, not in SQL, calculated from Qlty. Test |
| `Expression Formula` | Text | 500 | Calculation formula |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Template Code` | [`Qlty. Inspection Template Hdr.`](#qlty-inspection-template-hdr) | Matches Code |
| `Test Code` | [`Qlty. Test`](#qlty-test) | Matches Code |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## Qlty. Test

Quality tests (characteristics to measure)

> Table number 20401. SQL name: `[COMPANY NAME$Qlty_ Test$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Test Value Type` | Enum |  | Type of the test value (0 Decimal, 1 Integer, 2 Boolean, 3 Text, 4 Option, 5 Table Lookup, 6 Date and Time, 7 Date, 8 Label, 10 Text Expression) |
| `Allowable Values` | Text | 500 | Allowed values |
| `Lookup Table No.` | Integer |  | Number of the lookup table |
| `Lookup Table Caption` | Text | 250 | Caption of the lookup table; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Lookup Field No.` | Integer |  | Number of the lookup field |
| `Lookup Field Caption` | Text | 250 | Caption of the lookup field; FlowField, not in SQL, calculated from Field |
| `Lookup Table Filter` | Text | 400 | Filter on the table the values are chosen from |
| `Default Value` | Text | 250 | Default value |
| `Case Sensitive` | Enum |  | Case sensitivity (0 Sensitive, 1 Insensitive) |
| `Expression Formula` | Text | 500 | Calculation formula |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## Qlty. Test Lookup Value

Values that can be selected in a test

> Table number 20408. SQL name: `[COMPANY NAME$Qlty_ Test Lookup Value$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management app).

**Primary key:** `Lookup Group Code, Value`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Lookup Group Code` | Code | 20 | Lookup group code |
| `Value` | Code | 100 | Stored value |
| `Description` | Text | 250 | Text that describes the record |
| `Custom 1` | Text | 250 | Custom information 1 |
| `Custom 2` | Text | 250 | Custom information 2 |
| `Custom 3` | Text | 250 | Custom information 3 |
| `Custom 4` | Text | 250 | Custom information 4 |

## Qlty. Inspection Header

Quality inspections

> Table number 20405. SQL name: `[COMPANY NAME$Qlty_ Inspection Header$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management app).

**Primary key:** `No., Re-inspection No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Re-inspection No.` | Integer |  | Sequence of the re-inspection (0: first inspection) |
| `Most Recent Re-inspection` | Boolean |  | Most recent re-inspection |
| `Template Code` | Code | 20 | Template it is based on |
| `Description` | Text | 250 | Text that describes the record |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Finished) |
| `Source Quantity (Base)` | Decimal |  | Quantity on the source document (in base unit) |
| `Pass Quantity` | Decimal |  | Quantity that passed |
| `Fail Quantity` | Decimal |  | Quantity that failed |
| `Sample Size` | Integer |  | Sample size |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Planned Start Date` | DateTime |  | Planned starting date |
| `Finished Date` | DateTime |  | Date it was finished |
| `Finished By User ID` | Code | 50 | User who finished it |
| `Result Code` | Code | 20 | Result code |
| `Result Description` | Text | 100 | Description of the result; FlowField, not in SQL, calculated from Qlty. Inspection Result |
| `Evaluation Sequence` | Integer |  | Evaluation sequence |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Most Recent Picture` | Media |  | Most recent image |
| `Existing Inspections This Rec.` | Integer |  | Number of inspections for this record; FlowField, not in SQL, calculated from Qlty. Inspection Header |
| `Existing Inspections This Item` | Integer |  | Number of inspections for this item; FlowField, not in SQL, calculated from Qlty. Inspection Header |
| `Source Table No.` | Integer |  | Number of the source table |
| `Source Table Name` | Text | 249 | Name of the source table; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Source Type` | Integer |  | Type of record it comes from |
| `Source Sub Type` | Integer |  | Source subtype |
| `Source Document No.` | Code | 20 | Number of the source document |
| `Source Document Line No.` | Integer |  | Line number in the source document |
| `Source Task No.` | Code | 20 | Operation number in the source |
| `Source Item No.` | Code | 20 | Item number in the source |
| `Source Variant Code` | Code | 10 | Variant code in the source |
| `Source Serial No.` | Code | 50 | Serial number in the source |
| `Source Lot No.` | Code | 50 | Lot number in the source |
| `Source Package No.` | Code | 50 | Package number in the source |
| `Trigger Record Table No.` | Integer |  | Number of the table that triggered the inspection |
| `Trigger RecordId` | RecordId |  | RecordID of the record that triggered the inspection |
| `Source Record Table No.` | Integer |  | Table number of the source record |
| `Source RecordId` | RecordId |  | RecordID of the source record |
| `Source RecordId 2` | RecordId |  | RecordID of the second source record |
| `Source RecordId 3` | RecordId |  | RecordID of the third source record |
| `Source RecordId 4` | RecordId |  | RecordID of the fourth source record |
| `Source Custom 1` | Text | 60 | Custom value 1 from the source |
| `Source Custom 2` | Text | 60 | Custom value 2 from the source |
| `Source Custom 3` | Text | 60 | Custom value 3 from the source |
| `Source Custom 4` | Text | 60 | Custom value 4 from the source |
| `Source Custom 5` | Text | 60 | Custom value 5 from the source |
| `Source Custom 6` | Text | 60 | Custom value 6 from the source |
| `Source Custom 7` | Integer |  | Custom value 7 from the source |
| `Source Custom 8` | Integer |  | Custom value 8 from the source |
| `Source Custom 9` | Decimal |  | Custom value 9 from the source |
| `Source Custom 10` | Decimal |  | Custom value 10 from the source |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Template Code` | [`Qlty. Inspection Template Hdr.`](#qlty-inspection-template-hdr) | Matches Code |
| `Assigned User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Result Code` | [`Qlty. Inspection Result`](#qlty-inspection-result) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Source Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Source Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Source Item No. |

## Qlty. Inspection Line

Values measured in an inspection

> Table number 20406. SQL name: `[COMPANY NAME$Qlty_ Inspection Line$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management app).

**Primary key:** `Inspection No., Re-inspection No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Inspection No.` | Code | 20 | Inspection number |
| `Re-inspection No.` | Integer |  | Sequence of the re-inspection (0: first inspection) |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Template Code` | Code | 20 | Template it is based on |
| `Template Line No.` | Integer |  | Template line number |
| `Test Code` | Code | 20 | Test code |
| `Description` | Text | 100 | Text that describes the record |
| `Test Value Type` | Enum |  | Type of the test value (0 Decimal, 1 Integer, 2 Boolean, 3 Text, 4 Option, 5 Table Lookup, 6 Date and Time, 7 Date, 8 Label, 10 Text Expression); FlowField, not in SQL, calculated from Qlty. Test |
| `Allowable Values` | Text | 500 | Allowed values |
| `Test Value` | Text | 250 | Measured value |
| `Test Value Blob` | Blob |  | Long measured value |
| `Derived Numeric Value` | Decimal |  | Numeric equivalent |
| `Result Code` | Code | 20 | Result code |
| `Result Description` | Text | 100 | Description of the result; FlowField, not in SQL, calculated from Qlty. Inspection Result |
| `Evaluation Sequence` | Integer |  | Evaluation sequence |
| `Failure State` | Enum |  | Failure state (0 blank, 1 Failed from Acceptable Quality Level, 2 Failed from Acceptance Criteria) |
| `Non-Conformance Inspection No.` | Code | 20 | Number of the non-conformance inspection |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Template Code` | [`Qlty. Inspection Header`](#qlty-inspection-header) | Matches Template Code |
| `Template Line No.` | [`Qlty. Inspection Template Line`](#qlty-inspection-template-line) | Matches Line No.; Template Code = Template Code |
| `Test Code` | [`Qlty. Test`](#qlty-test) | Matches Code |
| `Result Code` | [`Qlty. Inspection Result`](#qlty-inspection-result) | Matches Code |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## Qlty. Management Setup

Quality management setup (single row)

> Table number 20400. SQL name: `[COMPANY NAME$Qlty_ Management Setup$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Quality Inspection Nos.` | Code | 20 | Number series for quality inspections |
| `Inspection Creation Option` | Enum |  | What to do if an inspection already exists (0 Always create a new inspection, 1 Create a re-inspection if a matching inspection is finished, 2 Always create a re-inspection, 3 Use existing open inspection if available, 4 Use any existing inspection if available) |
| `Inspection Search Criteria` | Enum |  | Criteria for finding an existing inspection (0 By Standard Source Fields, 1 By Source Record, 2 By Item Tracking, 3 By Document and Item only) |
| `Certificate Contact No.` | Code | 20 | Contact shown on the certificate |
| `Production Order Trigger` | Enum |  | Trigger for production (0 Never, 1 When Production Output is posted, 2 When Production Order is released, 3 When a Released Production Order is refreshed) |
| `Production Update Control` | Enum |  | Updating the inspection when production changes (0 Update when source changes, 1 Do not update) |
| `Item Tracking Before Finishing` | Enum |  | Item tracking requirement before finishing (0 Allow without Item Tracking, 1 Allow only posted Item Tracking, 2 Allow reserved or posted Item Tracking, 3 Allow any non-empty value) |
| `Scheduler Template Code` | Code | 20 | Scheduled job template |
| `Additional Picture Handling` | Enum |  | Where else the image is attached (0 None, 1 Save as attachment, 2 Save as attachment and upload to OneDrive) |
| `Inspection Selection Criteria` | Enum |  | Inspection criterion that determines the result (0 Any inspection that matches, 1 Only the most recently modified inspection, 2 Only the newest inspection/re-inspection, 3 Any finished inspection that matches, 4 Only the most recently modified finished inspection, 5 Only the newest finished inspection/re-inspection) |
| `Warehouse Trigger` | Enum |  | Triggered by warehouse posting (0 Never, 1 When Warehouse Movement is registered) |
| `Item Reclass. Batch Name` | Code | 10 | Batch of the item reclassification journal |
| `Whse. Reclass. Batch Name` | Code | 10 | Batch of the warehouse reclassification journal |
| `Max Rows Field Lookups` | Integer |  | Maximum number of rows in a search |
| `Prod. Trigger Output Condition` | Enum |  | Condition for triggering on output (0 Any Output Entry (time or quantity), 1 Any Quantity Output, 2 Only with Quantity, 3 Only with Scrap) |
| `Movement Worksheet Name` | Code | 10 | Name of the movement worksheet |
| `Item Journal Batch Name` | Code | 10 | Name of the item journal batch |
| `Whse. Item Journal Batch Name` | Code | 10 | Name of the warehouse journal batch |
| `Warehouse Receipt Trigger` | Enum |  | Trigger for warehouse receipts (0 Never, 1 When Warehouse Receipt is created, 2 When Warehouse Receipt is posted) |
| `Purchase Order Trigger` | Enum |  | Trigger for purchase receipts (0 Never, 1 When Purchase Order is received, 2 When Purchase Order is released) |
| `Sales Return Trigger` | Enum |  | Trigger for sales returns (0 Never, 1 When Sales Return Order is received) |
| `Transfer Order Trigger` | Enum |  | Trigger for transfer receipts (0 Never, 1 When Transfer Order is received) |
| `Assembly Trigger` | Enum |  | Trigger for assembly (0 Never, 1 When Assembly Output is posted) |
| `Checklist Items Registered` | Boolean |  | Setup steps have been recorded |
| `Guided Experience Registered` | Boolean |  | Assisted setup has been recorded |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Quality Inspection Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Certificate Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Scheduler Template Code` | [`Qlty. Inspection Template Hdr.`](#qlty-inspection-template-hdr) | Matches Code |

## Qlty. Workflow Config. Value

Settings of quality workflow steps

> Table number 20435. SQL name: `[COMPANY NAME$Qlty_ Workflow Config_ Value$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management app).

**Primary key:** `Template Key, Table ID, Record ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Template Key` | Text | 20 | Template key |
| `Table ID` | Integer |  | Number of the table referred to |
| `Record ID` | RecordId |  | RecordID of the record |
| `Value` | Text | 100 | Stored value |
