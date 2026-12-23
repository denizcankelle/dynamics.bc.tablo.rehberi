# Cost Accounting and Cash Flow

[← Home](../README.md) · [Türkçe](../../moduller/18-maliyet-nakit.md) · 23 tables

| Table | Description |
|---|---|
| [`Cost Type`](#cost-type) | Chart of cost types |
| [`Cost Center`](#cost-center) | Cost centers |
| [`Cost Object`](#cost-object) | Cost objects |
| [`Cost Entry`](#cost-entry) | Cost entries |
| [`Cost Register`](#cost-register) | Cost registers |
| [`Cost Journal Line`](#cost-journal-line) | Unposted cost journal lines |
| [`Cost Journal Batch`](#cost-journal-batch) | Cost journal batches |
| [`Cost Journal Template`](#cost-journal-template) | Cost journal templates |
| [`Cost Allocation Source`](#cost-allocation-source) | Sources of a cost allocation |
| [`Cost Allocation Target`](#cost-allocation-target) | Targets of a cost allocation |
| [`Cost Budget Name`](#cost-budget-name) | Cost budget headers |
| [`Cost Budget Entry`](#cost-budget-entry) | Cost budget entries |
| [`Cost Accounting Setup`](#cost-accounting-setup) | Cost accounting setup (single row) |
| [`Cash Flow Account`](#cash-flow-account) | Cash flow accounts |
| [`Cash Flow Forecast`](#cash-flow-forecast) | Cash flow forecast headers |
| [`Cash Flow Forecast Entry`](#cash-flow-forecast-entry) | Cash flow forecast entries |
| [`Cash Flow Worksheet Line`](#cash-flow-worksheet-line) | Cash flow worksheet lines |
| [`Cash Flow Manual Revenue`](#cash-flow-manual-revenue) | Cash receipts entered manually |
| [`Cash Flow Manual Expense`](#cash-flow-manual-expense) | Cash expenses entered manually |
| [`Cash Flow Setup`](#cash-flow-setup) | Cash flow setup (single row) |
| [`Cost Budget Register`](#cost-budget-register) | Cost budget registers |
| [`Cash Flow Account Comment`](#cash-flow-account-comment) | Comments on cash flow accounts |
| [`Cash Flow Report Selection`](#cash-flow-report-selection) | Reports to use for cash flow |

## Cost Type

Chart of cost types

> Table number 1103. SQL name: `[COMPANY NAME$Cost Type$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Type]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Search Name` | Code | 100 | Alternative name used when searching |
| `Type` | Enum |  | Kind of record (0 Cost Type, 1 Heading, 2 Total, 3 Begin-Total, 4 End-Total) |
| `Cost Center Code` | Code | 20 | Cost center in cost accounting |
| `Cost Object Code` | Code | 20 | Cost object in cost accounting |
| `Combine Entries` | Option |  | Combine entries (0 None, 1 Day, 2 Month) |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `New Page` | Boolean |  | Start on a new page in the report |
| `Blank Line` | Boolean |  | Blank line |
| `Indentation` | Integer |  | Indentation level |
| `Comment` | Text | 50 | Free text comment |
| `Cost Classification` | Option |  | Cost classification (0 blank, 1 Fixed, 2 Variable, 3 Step Variable) |
| `Fixed Share` | Text | 30 | Fixed share |
| `Modified Date` | Date |  | Date of the change |
| `Modified By` | Code | 50 | User who made the change |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Cost Center Filter` | Code | 20 | Filter on cost centers; FlowFilter, not in SQL |
| `Cost Object Filter` | Code | 20 | Filter on cost objects; FlowFilter, not in SQL |
| `Balance at Date` | Decimal |  | Balance at date; FlowField, not in SQL, calculated from Cost Entry |
| `Net Change` | Decimal |  | Net change in the period; FlowField, not in SQL, calculated from Cost Entry |
| `Budget Amount` | Decimal |  | Budget amount; FlowField, not in SQL, calculated from Cost Budget Entry |
| `Totaling` | Text | 250 | Range of accounts to total |
| `Budget Filter` | Code | 10 | Budget filter; FlowFilter, not in SQL |
| `Balance` | Decimal |  | Balance; FlowField, not in SQL, calculated from Cost Entry |
| `Budget at Date` | Decimal |  | Budget at date |
| `G/L Account Range` | Text | 50 | Range of G/L accounts |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit; FlowField, not in SQL, calculated from Cost Entry |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit; FlowField, not in SQL, calculated from Cost Entry |
| `Balance to Allocate` | Decimal |  | Balance to allocate; FlowField, not in SQL, calculated from Cost Entry |
| `Budget Debit Amount` | Decimal |  | Budget debit amount; FlowField, not in SQL, calculated from Cost Budget Entry |
| `Budget Credit Amount` | Decimal |  | Budget credit amount; FlowField, not in SQL, calculated from Cost Budget Entry |
| `Add. Currency Net Change` | Decimal |  | Net change in the period, in additional reporting currency; FlowField, not in SQL, calculated from Cost Entry |
| `Add. Currency Balance at Date` | Decimal |  | Balance at date, in additional reporting currency; FlowField, not in SQL, calculated from Cost Entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Cost Center Code` | [`Cost Center`](#cost-center) | Matches Code |
| `Cost Object Code` | [`Cost Object`](#cost-object) | Matches Code |
| `Modified By` | [`User`](30-platform.md#user) | Matches User Name |
| `Totaling` | [`Cost Type`](#cost-type) | Matches No. |
| `G/L Account Range` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Cost Center

Cost centers

> Table number 1112. SQL name: `[COMPANY NAME$Cost Center$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Center]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Cost Subtype` | Enum |  | Cost subtype (0 blank, 1 Service Cost Center, 2 Aux. Cost Center, 3 Main Cost Center) |
| `Cost Type Filter` | Code | 20 | Filter on cost types; FlowFilter, not in SQL |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Net Change` | Decimal |  | Net change in the period; FlowField, not in SQL, calculated from Cost Entry |
| `Balance at Date` | Decimal |  | Balance at date; FlowField, not in SQL, calculated from Cost Entry |
| `Balance to Allocate` | Decimal |  | Balance to allocate; FlowField, not in SQL, calculated from Cost Entry |
| `Responsible Person` | Code | 50 | Employee in charge |
| `Sorting Order` | Code | 10 | Sorting value |
| `Comment` | Text | 50 | Free text comment |
| `Line Type` | Option |  | Line type (0 Cost Center, 1 Heading, 2 Total, 3 Begin-Total, 4 End-Total) |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `New Page` | Boolean |  | Start on a new page in the report |
| `Blank Line` | Boolean |  | Blank line |
| `Indentation` | Integer |  | Indentation level |
| `Totaling` | Text | 250 | Range of accounts to total |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Responsible Person` | [`User`](30-platform.md#user) | Matches User Name |

## Cost Object

Cost objects

> Table number 1113. SQL name: `[COMPANY NAME$Cost Object$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Object]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Cost Type Filter` | Code | 20 | Filter on cost types; FlowFilter, not in SQL |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Net Change` | Decimal |  | Net change in the period; FlowField, not in SQL, calculated from Cost Entry |
| `Balance at Date` | Decimal |  | Balance at date; FlowField, not in SQL, calculated from Cost Entry |
| `Sorting Order` | Code | 10 | Sorting value |
| `Comment` | Text | 50 | Free text comment |
| `Line Type` | Option |  | Line type (0 Cost Object, 1 Heading, 2 Total, 3 Begin-Total, 4 End-Total) |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `New Page` | Boolean |  | Start on a new page in the report |
| `Blank Line` | Boolean |  | Blank line |
| `Indentation` | Integer |  | Indentation level |
| `Totaling` | Text | 250 | Range of accounts to total |

## Cost Entry

Cost entries

> Table number 1104. SQL name: `[COMPANY NAME$Cost Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Cost Type No.` | Code | 20 | Account in the chart of cost types |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Cost Center Code` | Code | 20 | Cost center in cost accounting |
| `Cost Object Code` | Code | 20 | Cost object in cost accounting |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `G/L Account` | Code | 20 | G/L account |
| `G/L Entry No.` | Integer |  | Entry in the general ledger |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Allocated` | Boolean |  | Allocated |
| `Allocated with Journal No.` | Integer |  | Journal number of the allocation |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Batch Name` | Code | 10 | Batch name |
| `Allocation Description` | Text | 80 | Description of the allocation |
| `Allocation ID` | Code | 10 | ID of the allocation source |
| `Additional-Currency Amount` | Decimal |  | Amount, in additional reporting currency |
| `Add.-Currency Debit Amount` | Decimal |  | Debit amount, in additional reporting currency |
| `Add.-Currency Credit Amount` | Decimal |  | Credit amount, in additional reporting currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Cost Type No.` | [`Cost Type`](#cost-type) | Matches No. |
| `Cost Center Code` | [`Cost Center`](#cost-center) | Matches Code |
| `Cost Object Code` | [`Cost Object`](#cost-object) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `G/L Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No. |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Matches the key |
| `Allocation ID` | [`Cost Allocation Source`](#cost-allocation-source) | Matches ID |

## Cost Register

Cost registers

> Table number 1105. SQL name: `[COMPANY NAME$Cost Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Register]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `Source` | Enum |  | Where the data comes from (0 Transfer from G/L, 1 Cost Journal, 2 Allocation, 3 Transfer from Budget) |
| `Text` | Text | 30 | Content of the text line |
| `From G/L Entry No.` | Integer |  | First G/L entry number |
| `To G/L Entry No.` | Integer |  | Last G/L entry number |
| `From Cost Entry No.` | Integer |  | First cost entry number |
| `To Cost Entry No.` | Integer |  | Last cost entry number |
| `No. of Entries` | Integer |  | Number of records |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Processed Date` | Date |  | Date processed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Closed` | Boolean |  | No longer open for processing |
| `Level` | Integer |  | Position in the hierarchy |
| `Posting Time` | Time |  | Posting time |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `From G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No. |
| `To G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No. |
| `From Cost Entry No.` | [`Cost Entry`](#cost-entry) | Matches Entry No. |
| `To Cost Entry No.` | [`Cost Entry`](#cost-entry) | Matches Entry No. |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Journal Batch Name` | [`Cost Journal Template`](#cost-journal-template) | Matches Name |

## Cost Journal Line

Unposted cost journal lines

> Table number 1101. SQL name: `[COMPANY NAME$Cost Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Journal Line]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Cost Type No.` | Code | 20 | Account in the chart of cost types |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Bal. Cost Type No.` | Code | 20 | Balancing cost type number |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Balance` | Decimal |  | Balance |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Cost Center Code` | Code | 20 | Cost center in cost accounting |
| `Cost Object Code` | Code | 20 | Cost object in cost accounting |
| `Bal. Cost Center Code` | Code | 20 | Balancing cost center code |
| `Bal. Cost Object Code` | Code | 20 | Balancing cost object code |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `G/L Entry No.` | Integer |  | Entry in the general ledger |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Cost Entry No.` | Integer |  | Cost entry number |
| `Allocated` | Boolean |  | Allocated |
| `Allocation Description` | Text | 80 | Description of the allocation |
| `Allocation ID` | Code | 10 | ID of the allocation source |
| `Additional-Currency Amount` | Decimal |  | Amount, in additional reporting currency |
| `Add.-Currency Debit Amount` | Decimal |  | Debit amount, in additional reporting currency |
| `Add.-Currency Credit Amount` | Decimal |  | Credit amount, in additional reporting currency |
| `Budget Name` | Code | 10 | Budget it belongs to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Cost Journal Template`](#cost-journal-template) | Matches Name |
| `Cost Type No.` | [`Cost Type`](#cost-type) | Matches No. |
| `Journal Batch Name` | [`Cost Journal Batch`](#cost-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Bal. Cost Type No.` | [`Cost Type`](#cost-type) | Matches No. |
| `Cost Center Code` | [`Cost Center`](#cost-center) | Matches Code |
| `Cost Object Code` | [`Cost Object`](#cost-object) | Matches Code |
| `Bal. Cost Center Code` | [`Cost Center`](#cost-center) | Matches Code |
| `Bal. Cost Object Code` | [`Cost Object`](#cost-object) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No. |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |

## Cost Journal Batch

Cost journal batches

> Table number 1102. SQL name: `[COMPANY NAME$Cost Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Journal Batch]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Bal. Cost Type No.` | Code | 20 | Balancing cost type number |
| `Bal. Cost Center Code` | Code | 20 | Balancing cost center code |
| `Bal. Cost Object Code` | Code | 20 | Balancing cost object code |
| `Delete after Posting` | Boolean |  | Delete after posting |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Cost Journal Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Cost Journal Template`](#cost-journal-template) | Matches Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Bal. Cost Type No.` | [`Cost Type`](#cost-type) | Matches No. |
| `Bal. Cost Center Code` | [`Cost Center`](#cost-center) | Matches Code |
| `Bal. Cost Object Code` | [`Cost Object`](#cost-object) | Matches Code |

## Cost Journal Template

Cost journal templates

> Table number 1100. SQL name: `[COMPANY NAME$Cost Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Journal Template]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Posting Report ID` | Integer |  | Number of the posting report |
| `Posting Report Caption` | Text | 250 | Name of the posting report; FlowField, not in SQL, calculated from AllObjWithCaption |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |

## Cost Allocation Source

Sources of a cost allocation

> Table number 1106. SQL name: `[COMPANY NAME$Cost Allocation Source$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Allocation Source]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Code | 10 | Identification number |
| `Level` | Integer |  | Position in the hierarchy |
| `Valid From` | Date |  | Valid from |
| `Valid To` | Date |  | Valid to |
| `Cost Type Range` | Code | 30 | Range of cost types |
| `Cost Center Code` | Code | 20 | Cost center in cost accounting |
| `Cost Object Code` | Code | 20 | Cost object in cost accounting |
| `Variant` | Code | 10 | Variant |
| `Credit to Cost Type` | Code | 20 | Cost type to credit |
| `Comment` | Text | 50 | Free text comment |
| `Total Share` | Decimal |  | Total share; FlowField, not in SQL, calculated from Cost Allocation Target |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Last Date Modified` | Date |  | Date last changed |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Allocation Source Type` | Option |  | Validity of the allocation source (0 Both, 1 Actual, 2 Budget) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Cost Type Range` | [`Cost Type`](#cost-type) | Matches No. |
| `Cost Center Code` | [`Cost Center`](#cost-center) | Matches Code |
| `Cost Object Code` | [`Cost Object`](#cost-object) | Matches Code |
| `Credit to Cost Type` | [`Cost Type`](#cost-type) | Matches No. |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Cost Allocation Target

Targets of a cost allocation

> Table number 1107. SQL name: `[COMPANY NAME$Cost Allocation Target$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Allocation Target]` in NAV (if that version has it).

**Primary key:** `ID, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Code | 10 | Identification number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Target Cost Type` | Code | 20 | Target cost type |
| `Target Cost Center` | Code | 20 | Target cost center |
| `Target Cost Object` | Code | 20 | Target cost object |
| `Static Base` | Decimal |  | Static basis |
| `Static Weighting` | Decimal |  | Static weight |
| `Share` | Decimal |  | Share |
| `Percent` | Decimal |  | Percentage |
| `Comment` | Text | 50 | Free text comment |
| `Base` | Enum |  | Allocation basis (0 Static, 1 G/L Entries, 2 G/L Budget Entries, 3 Cost Type Entries, 4 Cost Budget Entries, 9 No of Employees, 11 Items Sold (Qty.), 12 Items Purchased (Qty.), 13 Items Sold (Amount), 14 Items Purchased (Amount)) |
| `No. Filter` | Text | 250 | Filter on number |
| `Cost Center Filter` | Text | 250 | Filter on cost centers |
| `Cost Object Filter` | Text | 250 | Filter on cost objects |
| `Date Filter Code` | Enum |  | Date filter code (0 blank, 1 Week, 2 Last Week, 3 Month, 4 Last Month, 5 Month of Last Year, 6 Year, 7 Last Year, 8 Period, 9 Last Period, 10 Period of Last Year, 11 Fiscal Year, 12 Last Fiscal Year) |
| `Group Filter` | Text | 250 | Filter on groups |
| `Allocation Target Type` | Enum |  | Type of the allocation target (0 All Costs, 1 Percent per Share, 2 Amount per Share) |
| `Percent per Share` | Decimal |  | Percentage per share |
| `Amount per Share` | Decimal |  | Amount per share |
| `Share Updated on` | Date |  | Date the share was updated |
| `Last Date Modified` | Date |  | Date last changed |
| `User ID` | Code | 50 | User the record belongs to or who created it |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `ID` | [`Cost Allocation Source`](#cost-allocation-source) | Matches ID |
| `Target Cost Type` | [`Cost Type`](#cost-type) | Matches No. |
| `Target Cost Center` | [`Cost Center`](#cost-center) | Matches Code |
| `Target Cost Object` | [`Cost Object`](#cost-object) | Matches Code |
| `Cost Center Filter` | [`Cost Center`](#cost-center) | Matches Code |
| `Cost Object Filter` | [`Cost Object`](#cost-object) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Cost Budget Name

Cost budget headers

> Table number 1110. SQL name: `[COMPANY NAME$Cost Budget Name$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Budget Name]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |

## Cost Budget Entry

Cost budget entries

> Table number 1109. SQL name: `[COMPANY NAME$Cost Budget Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Budget Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Budget Name` | Code | 10 | Budget it belongs to |
| `Cost Type No.` | Code | 20 | Account in the chart of cost types |
| `Date` | Date |  | Date of the record |
| `Cost Center Code` | Code | 20 | Cost center in cost accounting |
| `Cost Object Code` | Code | 20 | Cost object in cost accounting |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Description` | Text | 100 | Text that describes the record |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Allocated` | Boolean |  | Allocated |
| `Allocated with Journal No.` | Integer |  | Journal number of the allocation |
| `Last Modified By User` | Code | 50 | User who last changed it |
| `Last Date Modified` | Date |  | Date last changed |
| `Allocation Description` | Text | 80 | Description of the allocation |
| `Allocation ID` | Code | 10 | ID of the allocation source |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Budget Name` | [`Cost Budget Name`](#cost-budget-name) | Matches Name |
| `Cost Type No.` | [`Cost Type`](#cost-type) | Matches No. |
| `Cost Center Code` | [`Cost Center`](#cost-center) | Matches Code |
| `Cost Object Code` | [`Cost Object`](#cost-object) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Last Modified By User` | [`User`](30-platform.md#user) | Matches User Name |
| `Allocation ID` | [`Cost Allocation Source`](#cost-allocation-source) | Matches ID |

## Cost Accounting Setup

Cost accounting setup (single row)

> Table number 1108. SQL name: `[COMPANY NAME$Cost Accounting Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Accounting Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Starting Date for G/L Transfer` | Date |  | Start of the transfer from G/L |
| `Align G/L Account` | Option |  | Reconcile with the G/L account (0 No Alignment, 1 Automatic, 2 Prompt) |
| `Align Cost Center Dimension` | Option |  | Align with the cost center dimension (0 No Alignment, 1 Automatic, 2 Prompt) |
| `Align Cost Object Dimension` | Option |  | Align with the cost object dimension (0 No Alignment, 1 Automatic, 2 Prompt) |
| `Last Allocation ID` | Code | 10 | Number of the last allocation |
| `Last Allocation Doc. No.` | Code | 20 | Document number of the last allocation |
| `Auto Transfer from G/L` | Boolean |  | Transfer from G/L automatically |
| `Check G/L Postings` | Boolean |  | Check G/L entries |
| `Cost Center Dimension` | Code | 20 | Cost center dimension |
| `Cost Object Dimension` | Code | 20 | Cost object dimension |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Cost Center Dimension` | [`Dimension`](01-finans.md#dimension) | Matches Code |
| `Cost Object Dimension` | [`Dimension`](01-finans.md#dimension) | Matches Code |

## Cash Flow Account

Cash flow accounts

> Table number 841. SQL name: `[COMPANY NAME$Cash Flow Account$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cash Flow Account]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Search Name` | Code | 50 | Alternative name used when searching |
| `Account Type` | Enum |  | Account type (0 Entry, 1 Heading, 2 Total, 3 Begin-Total, 4 End-Total) |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Cash Flow Account Comment |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `New Page` | Boolean |  | Start on a new page in the report |
| `No. of Blank Lines` | Integer |  | Number of blank lines before it in the report |
| `Indentation` | Integer |  | Indentation level |
| `Last Date Modified` | Date |  | Date last changed |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Cash Flow Forecast Filter` | Code | 20 | Filter on cash flow forecasts; FlowFilter, not in SQL |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Cash Flow Forecast Entry |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Totaling` | Text | 250 | Range of accounts to total |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Receivables, 2 Payables, 3 Liquid Funds, 4 Cash Flow Manual Expense, 5 Cash Flow Manual Revenue, 6 Sales Orders, 7 Purchase Orders, 8 Fixed Assets Budget, 9 Fixed Assets Disposal, 10 Service Orders, 11 G/L Budget, 14 Project, 15 Tax, 16 Azure AI) |
| `G/L Integration` | Option |  | Integration with G/L (0 blank, 1 Balance, 2 Budget, 3 Both) |
| `G/L Account Filter` | Code | 250 | Filter on G/L accounts |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Totaling` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |
| `G/L Account Filter` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Cash Flow Forecast

Cash flow forecast headers

> Table number 840. SQL name: `[COMPANY NAME$Cash Flow Forecast$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cash Flow Forecast]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Search Name` | Code | 100 | Alternative name used when searching |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Consider Discount` | Boolean |  | Consider the payment discount |
| `Creation Date` | Date |  | Date created |
| `Created By` | Code | 50 | User who created it |
| `Manual Payments To` | Date |  | End of the manually entered payments |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Cash Flow Account Comment |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Manual Payments From` | Date |  | Start of the manually entered payments |
| `G/L Budget From` | Date |  | Budget start |
| `G/L Budget To` | Date |  | Budget end |
| `Consider CF Payment Terms` | Boolean |  | Consider cash flow payment terms |
| `Consider Pmt. Disc. Tol. Date` | Boolean |  | Consider the payment discount tolerance date |
| `Consider Pmt. Tol. Amount` | Boolean |  | Consider the payment tolerance |
| `Account No. Filter` | Code | 20 | Filter on account number; FlowFilter, not in SQL |
| `Source Type Filter` | Enum |  | Filter on source type (0 blank, 1 Receivables, 2 Payables, 3 Liquid Funds, 4 Cash Flow Manual Expense, 5 Cash Flow Manual Revenue, 6 Sales Orders, 7 Purchase Orders, 8 Fixed Assets Budget, 9 Fixed Assets Disposal, 10 Service Orders, 11 G/L Budget, 14 Project, 15 Tax, 16 Azure AI); FlowFilter, not in SQL |
| `Cash Flow Date Filter` | Date |  | Filter on cash flow date; FlowFilter, not in SQL |
| `Amount (LCY)` | Decimal |  | Amount, in local currency; FlowField, not in SQL, calculated from Cash Flow Forecast Entry |
| `Positive Filter` | Boolean |  | Filter on positive entries; FlowFilter, not in SQL |
| `Overdue CF Dates to Work Date` | Boolean |  | Move overdue items to the work date |
| `Default G/L Budget Name` | Code | 10 | Default budget name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Default G/L Budget Name` | [`G/L Budget Name`](01-finans.md#gl-budget-name) | Matches Name |

## Cash Flow Forecast Entry

Cash flow forecast entries

> Table number 847. SQL name: `[COMPANY NAME$Cash Flow Forecast Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cash Flow Forecast Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Cash Flow Forecast No.` | Code | 20 | Cash flow forecast number |
| `Cash Flow Date` | Date |  | Cash flow date |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Cash Flow Account No.` | Code | 20 | Cash flow account number |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Receivables, 2 Payables, 3 Liquid Funds, 4 Cash Flow Manual Expense, 5 Cash Flow Manual Revenue, 6 Sales Orders, 7 Purchase Orders, 8 Fixed Assets Budget, 9 Fixed Assets Disposal, 10 Service Orders, 11 G/L Budget, 14 Project, 15 Tax, 16 Azure AI) |
| `Description` | Text | 250 | Text that describes the record |
| `Overdue` | Boolean |  | Overdue |
| `Document Date` | Date |  | Date on the document itself |
| `Payment Discount` | Decimal |  | Payment discount |
| `Associated Entry No.` | Integer |  | Number of the linked entry |
| `Associated Document No.` | Code | 20 | Number of the linked document |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Recurring Method` | Option |  | Recurring method (0 blank, 1 Fixed, 2 Variable) |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Positive` | Boolean |  | Whether the amount is positive |
| `Source No.` | Code | 20 | Number of the source or resource |
| `G/L Budget Name` | Code | 10 | Name of the G/L budget |
| `Source Line No.` | Integer |  | Line number in the source |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8; FlowField, not in SQL, calculated from Dimension Set Entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Cash Flow Forecast No.` | [`Cash Flow Forecast`](#cash-flow-forecast) | Matches No. |
| `Cash Flow Account No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Source No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Source Type = Liquid Funds |
| `Source No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Matches Document No.; when Source Type = Receivables |
| `Source No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Matches Document No.; when Source Type = Payables |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Source Type = Fixed Assets Budget |
| `Source No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Source Type = Sales Orders |
| `Source No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No.; when Source Type = Purchase Orders |
| `Source No.` | [`Cash Flow Manual Expense`](#cash-flow-manual-expense) | Matches Code; when Source Type = Cash Flow Manual Expense |
| `Source No.` | [`Cash Flow Manual Revenue`](#cash-flow-manual-revenue) | Matches Code; when Source Type = Cash Flow Manual Revenue |
| `Source No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; when Source Type = Job |
| `Source No.` | [`Service Header`](15-servis.md#service-header) | Matches No.; when Source Type = Service Orders |
| `G/L Budget Name` | [`G/L Budget Name`](01-finans.md#gl-budget-name) | Matches Name |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Cash Flow Worksheet Line

Cash flow worksheet lines

> Table number 846. SQL name: `[COMPANY NAME$Cash Flow Worksheet Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cash Flow Worksheet Line]` in NAV (if that version has it).

**Primary key:** `Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Cash Flow Forecast No.` | Code | 20 | Cash flow forecast number |
| `Cash Flow Date` | Date |  | Cash flow date |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Cash Flow Account No.` | Code | 20 | Cash flow account number |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Receivables, 2 Payables, 3 Liquid Funds, 4 Cash Flow Manual Expense, 5 Cash Flow Manual Revenue, 6 Sales Orders, 7 Purchase Orders, 8 Fixed Assets Budget, 9 Fixed Assets Disposal, 10 Service Orders, 11 G/L Budget, 14 Project, 15 Tax, 16 Azure AI) |
| `Description` | Text | 250 | Text that describes the record |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document Date` | Date |  | Date on the document itself |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Pmt. Disc. Tolerance Date` | Date |  | Payment discount tolerance date |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Payment Discount` | Decimal |  | Payment discount |
| `Associated Entry No.` | Integer |  | Number of the linked entry |
| `Overdue` | Boolean |  | Overdue |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Source No.` | Code | 20 | Number of the source or resource |
| `G/L Budget Name` | Code | 10 | Name of the G/L budget |
| `Source Line No.` | Integer |  | Line number in the source |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Cash Flow Forecast No.` | [`Cash Flow Forecast`](#cash-flow-forecast) | Matches No. |
| `Cash Flow Account No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Source No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Source Type = Liquid Funds |
| `Source No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Matches Document No.; when Source Type = Receivables |
| `Source No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Matches Document No.; when Source Type = Payables |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Source Type = Fixed Assets Budget |
| `Source No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; when Source Type = Sales Orders |
| `Source No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No.; when Source Type = Purchase Orders |
| `Source No.` | [`Cash Flow Manual Expense`](#cash-flow-manual-expense) | Matches Code; when Source Type = Cash Flow Manual Expense |
| `Source No.` | [`Cash Flow Manual Revenue`](#cash-flow-manual-revenue) | Matches Code; when Source Type = Cash Flow Manual Revenue |
| `Source No.` | [`Job`](12-proje-kaynak.md#job) | Matches No.; when Source Type = Job |
| `Source No.` | [`Service Header`](15-servis.md#service-header) | Matches No.; when Source Type = Service Orders |
| `G/L Budget Name` | [`G/L Budget Name`](01-finans.md#gl-budget-name) | Matches Name |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Cash Flow Manual Revenue

Cash receipts entered manually

> Table number 849. SQL name: `[COMPANY NAME$Cash Flow Manual Revenue$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cash Flow Manual Revenue]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Cash Flow Account No.` | Code | 20 | Cash flow account number |
| `Description` | Text | 100 | Text that describes the record |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Recurring Frequency` | DateFormula |  | How often it is repeated, as a date formula |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Cash Flow Account No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |

## Cash Flow Manual Expense

Cash expenses entered manually

> Table number 850. SQL name: `[COMPANY NAME$Cash Flow Manual Expense$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cash Flow Manual Expense]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Cash Flow Account No.` | Code | 20 | Cash flow account number |
| `Description` | Text | 100 | Text that describes the record |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Recurring Frequency` | DateFormula |  | How often it is repeated, as a date formula |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Cash Flow Account No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |

## Cash Flow Setup

Cash flow setup (single row)

> Table number 843. SQL name: `[COMPANY NAME$Cash Flow Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cash Flow Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Cash Flow Forecast No. Series` | Code | 20 | Number series for cash flow forecasts |
| `Receivables CF Account No.` | Code | 20 | Cash flow account for receivables |
| `Payables CF Account No.` | Code | 20 | Cash flow account for payables |
| `Sales Order CF Account No.` | Code | 20 | Cash flow account for sales orders |
| `Purch. Order CF Account No.` | Code | 20 | Cash flow account for purchase orders |
| `FA Budget CF Account No.` | Code | 20 | Cash flow account for the fixed asset budget |
| `FA Disposal CF Account No.` | Code | 20 | Cash flow account for disposals |
| `CF No. on Chart in Role Center` | Code | 20 | Forecast shown on the role center |
| `Job CF Account No.` | Code | 20 | Cash flow account for projects |
| `Automatic Update Frequency` | Option |  | How often it is updated automatically (0 Never, 1 Daily, 2 Weekly) |
| `Tax CF Account No.` | Code | 20 | Cash flow account for taxes |
| `Taxable Period` | Option |  | Tax period (0 Monthly, 1 Quarterly, 2 Accounting Period, 3 Yearly) |
| `Tax Payment Window` | DateFormula |  | Tax payment period |
| `Tax Bal. Account Type` | Option |  | Tax balancing account type (0 blank, 1 Vendor, 2 G/L Account) |
| `Tax Bal. Account No.` | Code | 20 | Tax balancing account number |
| `API Key` | Text | 250 | Where the API key is stored |
| `API URL` | Text | 250 | Address of the forecasting service |
| `Variance %` | Integer |  | Accepted variance (%) |
| `Historical Periods` | Integer |  | Number of historical periods |
| `Horizon` | Integer |  | Number of periods to forecast |
| `Period Type` | Option |  | Period type (0 Day, 1 Week, 2 Month, 3 Quarter, 4 Year) |
| `TimeOut` | Integer |  | Timeout (seconds) |
| `Service Pass API Key ID` | Guid |  | Storage ID of the API key |
| `Time Series Model` | Option |  | Time series model (0 ARIMA, 1 ETS, 2 STL, 3 ETS+ARIMA, 4 ETS+STL, 5 ALL, 6 TBATS) |
| `Azure AI Enabled` | Boolean |  | Azure AI forecasting is on |
| `Show AzureAI Notification` | Boolean |  | Show the Azure AI notification |
| `Service CF Account No.` | Code | 20 | Cash flow account for service orders |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Cash Flow Forecast No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Receivables CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |
| `Payables CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |
| `Sales Order CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |
| `Purch. Order CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |
| `FA Budget CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |
| `FA Disposal CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |
| `Job CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |
| `Tax CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |
| `Tax Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Tax Bal. Account Type = G/L Account |
| `Tax Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Tax Bal. Account Type = Vendor |
| `Service CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No. |

## Cost Budget Register

Cost budget registers

> Table number 1111. SQL name: `[COMPANY NAME$Cost Budget Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cost Budget Register]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `Source` | Option |  | Where the data comes from (0 Transfer from G/L Budget, 1 Cost Journal, 2 Allocation, 3 Manual) |
| `Description` | Text | 100 | Text that describes the record |
| `From Budget Entry No.` | Integer |  | First G/L budget entry |
| `To Budget Entry No.` | Integer |  | Last G/L budget entry |
| `From Cost Budget Entry No.` | Integer |  | First cost budget entry |
| `To Cost Budget Entry No.` | Integer |  | Last cost budget entry |
| `No. of Entries` | Integer |  | Number of records |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Processed Date` | Date |  | Date processed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Closed` | Boolean |  | No longer open for processing |
| `Level` | Integer |  | Position in the hierarchy |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Cost Budget Name` | Code | 10 | Cost budget name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `From Budget Entry No.` | [`G/L Budget Entry`](01-finans.md#gl-budget-entry) | Matches Entry No. |
| `To Budget Entry No.` | [`G/L Budget Entry`](01-finans.md#gl-budget-entry) | Matches Entry No. |
| `From Cost Budget Entry No.` | [`Cost Budget Entry`](#cost-budget-entry) | Matches Entry No. |
| `To Cost Budget Entry No.` | [`Cost Budget Entry`](#cost-budget-entry) | Matches Entry No. |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Journal Batch Name` | [`Cost Journal Template`](#cost-journal-template) | Matches Name |
| `Cost Budget Name` | [`Cost Budget Name`](#cost-budget-name) | Matches Name |

## Cash Flow Account Comment

Comments on cash flow accounts

> Table number 842. SQL name: `[COMPANY NAME$Cash Flow Account Comment$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cash Flow Account Comment]` in NAV (if that version has it).

**Primary key:** `Table Name, No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Name` | Enum |  | Name of the table referred to (0 Cash Flow Forecast, 1 Cash Flow Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Cash Flow Forecast`](#cash-flow-forecast) | Matches No.; when Table Name = Cash Flow Forecast |
| `No.` | [`Cash Flow Account`](#cash-flow-account) | Matches No.; when Table Name = Cash Flow Account |

## Cash Flow Report Selection

Reports to use for cash flow

> Table number 856. SQL name: `[COMPANY NAME$Cash Flow Report Selection$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cash Flow Report Selection]` in NAV (if that version has it).

**Primary key:** `Sequence`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Sequence` | Code | 10 | Position in the order |
| `Report ID` | Integer |  | Report number |
| `Report Caption` | Text | 250 | Name of the report object; FlowField, not in SQL, calculated from AllObjWithCaption |
