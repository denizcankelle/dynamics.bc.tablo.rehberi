# Projects and Resources

[← Home](../README.md) · [Türkçe](../../moduller/12-proje-kaynak.md) · 53 tables

| Table | Description |
|---|---|
| [`Job`](#job) | Project card (shown as Project, formerly Job) |
| [`Job Task`](#job-task) | Project tasks |
| [`Job Task Dimension`](#job-task-dimension) | Dimensions of project tasks |
| [`Job Planning Line`](#job-planning-line) | Project planning lines (budget and billable) |
| [`Job Planning Line Invoice`](#job-planning-line-invoice) | Invoices of project planning lines |
| [`Job Ledger Entry`](#job-ledger-entry) | Project ledger entries (usage and sales) |
| [`Job Journal Line`](#job-journal-line) | Unposted project journal lines |
| [`Job Journal Batch`](#job-journal-batch) | Project journal batches |
| [`Job Journal Template`](#job-journal-template) | Project journal templates |
| [`Job Register`](#job-register) | Project registers |
| [`Job Posting Group`](#job-posting-group) | Project posting groups |
| [`Job Usage Link`](#job-usage-link) | Link between a planning line and a project ledger entry |
| [`Job WIP Method`](#job-wip-method) | WIP calculation methods |
| [`Job WIP Entry`](#job-wip-entry) | Calculated WIP entries |
| [`Job WIP G/L Entry`](#job-wip-gl-entry) | WIP entries posted to G/L |
| [`Job WIP Total`](#job-wip-total) | WIP totals |
| [`Job Archive`](#job-archive) | Archived versions of projects |
| [`Job Task Archive`](#job-task-archive) | Archived project tasks |
| [`Job Planning Line Archive`](#job-planning-line-archive) | Archived project planning lines |
| [`Jobs Setup`](#jobs-setup) | Projects setup (single row) |
| [`Resource`](#resource) | Resource card (person or machine) |
| [`Resource Group`](#resource-group) | Resource groups |
| [`Res. Ledger Entry`](#res-ledger-entry) | Resource ledger entries |
| [`Res. Journal Line`](#res-journal-line) | Unposted resource journal lines |
| [`Res. Capacity Entry`](#res-capacity-entry) | Capacity entries of resources |
| [`Resource Register`](#resource-register) | Resource registers |
| [`Resource Unit of Measure`](#resource-unit-of-measure) | Units of measure for resources |
| [`Resources Setup`](#resources-setup) | Resource setup (single row) |
| [`Work Type`](#work-type) | Work types (regular, overtime and so on) |
| [`Time Sheet Header`](#time-sheet-header) | Time sheet headers |
| [`Time Sheet Line`](#time-sheet-line) | Time sheet lines |
| [`Time Sheet Detail`](#time-sheet-detail) | Daily hours on time sheets |
| [`Time Sheet Posting Entry`](#time-sheet-posting-entry) | Hours posted from time sheets |
| [`Time Sheet Header Archive`](#time-sheet-header-archive) | Archived time sheet headers |
| [`Time Sheet Line Archive`](#time-sheet-line-archive) | Archived time sheet lines |
| [`Job Assigned Resource`](#job-assigned-resource) | Resources assigned to a project |
| [`Job Assigned Resource Archive`](#job-assigned-resource-archive) | Resources assigned to an archived project |
| [`Job WIP Warning`](#job-wip-warning) | Warnings from the WIP calculation |
| [`Job Entry No.`](#job-entry-no) | Last project ledger entry number |
| [`Job Journal Quantity`](#job-journal-quantity) | Quantities by unit of measure in the project journal reconciliation |
| [`Job Planning Line - Calendar`](#job-planning-line---calendar) | Calendar invitations sent for a planning line |
| [`Job Resource Price`](#job-resource-price) | Project-specific resource prices in the old pricing structure |
| [`Job Item Price`](#job-item-price) | Project-specific item prices in the old pricing structure |
| [`Job G/L Account Price`](#job-gl-account-price) | Project-specific G/L account prices in the old pricing structure |
| [`Res. Journal Batch`](#res-journal-batch) | Resource journal batches |
| [`Res. Journal Template`](#res-journal-template) | Resource journal templates |
| [`Resource Cost`](#resource-cost) | Resource costs in the old pricing structure |
| [`Resource Price`](#resource-price) | Resource prices in the old pricing structure |
| [`Resource Price Change`](#resource-price-change) | Lines for changing resource prices in bulk |
| [`Time Sheet Comment Line`](#time-sheet-comment-line) | Comments on time sheets |
| [`Time Sheet Detail Archive`](#time-sheet-detail-archive) | Daily hours of archived time sheets |
| [`Time Sheet Cmt. Line Archive`](#time-sheet-cmt-line-archive) | Comments on archived time sheets |
| [`User Time Register`](#user-time-register) | Daily time users spend in the program |

## Job

Project card (shown as Project, formerly Job)

> Table number 167. SQL name: `[COMPANY NAME$Job$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job]` in NAV (if that version has it).

> Shown as Project on the screen; table and field names have stayed Job.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Project number |
| `Search Description` | Code | 100 | Alternative description used when searching |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Creation Date` | Date |  | Date created |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Status` | Enum |  | Project status (0 Planning, 1 Quote, 2 Open, 3 Completed) |
| `Person Responsible` | Code | 20 | Employee in charge |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Job Posting Group` | Code | 20 | Project posting group |
| `Blocked` | Enum |  | Not allowed to be used in new transactions (0 blank, 1 Posting, 2 All) |
| `Last Date Modified` | Date |  | Date last changed |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Comment Line |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Scheduled Res. Qty.` | Decimal |  | Scheduled quantity of the resource; FlowField, not in SQL, calculated from Job Planning Line |
| `Resource Filter` | Code | 20 | Filter on resources; FlowFilter, not in SQL |
| `Posting Date Filter` | Date |  | Filter on posting date; FlowFilter, not in SQL |
| `Resource Gr. Filter` | Code | 20 | Filter on resource groups; FlowFilter, not in SQL |
| `Scheduled Res. Gr. Qty.` | Decimal |  | Scheduled quantity of the resource group; FlowField, not in SQL, calculated from Job Planning Line |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Task Billing Method` | Enum |  | How the task is billed (0 One customer, 1 Multiple customers) |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `Image` | Media |  | Image (media) |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `WIP Method` | Code | 20 | How work in process is calculated |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
| `Planning Date Filter` | Date |  | Filter on planning date; FlowFilter, not in SQL |
| `Total WIP Cost Amount` | Decimal |  | Total WIP cost; FlowField, not in SQL, calculated from Job WIP Entry |
| `Total WIP Cost G/L Amount` | Decimal |  | Total WIP cost in G/L; FlowField, not in SQL, calculated from Job WIP G/L Entry |
| `WIP Entries Exist` | Boolean |  | Has WIP entries; FlowField, not in SQL, calculated from Job WIP Entry |
| `WIP Posting Date` | Date |  | Date work in process was posted |
| `WIP G/L Posting Date` | Date |  | Date the WIP was posted to G/L; FlowField, not in SQL, calculated from Job WIP G/L Entry |
| `Invoice Currency Code` | Code | 10 | Invoice currency code |
| `Exch. Calculation (Cost)` | Option |  | How exchange rates are applied to costs (0 Fixed FCY, 1 Fixed LCY) |
| `Exch. Calculation (Price)` | Option |  | How exchange rates are applied to prices (0 Fixed FCY, 1 Fixed LCY) |
| `Allow Schedule/Contract Lines` | Boolean |  | Allow combined budget and billable lines |
| `Complete` | Boolean |  | Completed |
| `Recog. Sales Amount` | Decimal |  | Recognized sales amount; FlowField, not in SQL, calculated from Job WIP Entry |
| `Recog. Sales G/L Amount` | Decimal |  | Sales recognized in G/L; FlowField, not in SQL, calculated from Job WIP G/L Entry |
| `Recog. Costs Amount` | Decimal |  | Recognized cost amount; FlowField, not in SQL, calculated from Job WIP Entry |
| `Recog. Costs G/L Amount` | Decimal |  | Costs recognized in G/L; FlowField, not in SQL, calculated from Job WIP G/L Entry |
| `Total WIP Sales Amount` | Decimal |  | Total WIP sales; FlowField, not in SQL, calculated from Job WIP Entry |
| `Total WIP Sales G/L Amount` | Decimal |  | Total WIP sales in G/L; FlowField, not in SQL, calculated from Job WIP G/L Entry |
| `WIP Completion Calculated` | Boolean |  | WIP completion has been calculated; FlowField, not in SQL, calculated from Job WIP Entry |
| `Next Invoice Date` | Date |  | Next invoice date; FlowField, not in SQL, calculated from Job Planning Line |
| `Apply Usage Link` | Boolean |  | Apply the usage link |
| `WIP Warnings` | Boolean |  | Has a WIP warning; FlowField, not in SQL, calculated from Job WIP Warning |
| `WIP Posting Method` | Option |  | WIP posting method (0 Per Project, 1 Per Project Ledger Entry) |
| `Applied Costs G/L Amount` | Decimal |  | Costs applied to G/L; FlowField, not in SQL, calculated from Job WIP G/L Entry |
| `Applied Sales G/L Amount` | Decimal |  | Sales applied to G/L; FlowField, not in SQL, calculated from Job WIP G/L Entry |
| `Calc. Recog. Sales Amount` | Decimal |  | Calculated amount of recognized sales; FlowField, not in SQL, calculated from Job Task |
| `Calc. Recog. Costs Amount` | Decimal |  | Calculated amount of recognized costs; FlowField, not in SQL, calculated from Job Task |
| `Calc. Recog. Sales G/L Amount` | Decimal |  | Calculated amount of sales recognized in G/L; FlowField, not in SQL, calculated from Job Task |
| `Calc. Recog. Costs G/L Amount` | Decimal |  | Calculated amount of costs recognized in G/L; FlowField, not in SQL, calculated from Job Task |
| `WIP Completion Posted` | Boolean |  | WIP completion has been posted; FlowField, not in SQL, calculated from Job WIP G/L Entry |
| `Over Budget` | Boolean |  | Budget is exceeded |
| `Project Manager` | Code | 50 | Project manager |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name |
| `Sell-to Customer Name 2` | Text | 50 | Sell-to customer: second line of the customer name |
| `Sell-to Address` | Text | 100 | Sell-to customer: street address |
| `Sell-to Address 2` | Text | 50 | Sell-to customer: second address line |
| `Sell-to City` | Text | 30 | Sell-to customer: city |
| `Sell-to Contact` | Text | 100 | Sell-to customer: contact |
| `Sell-to Post Code` | Code | 20 | Sell-to customer: postal code |
| `Sell-to County` | Text | 30 | Sell-to customer: county or state |
| `Sell-to Country/Region Code` | Code | 10 | Sell-to customer: country/region code |
| `Sell-to Phone No.` | Text | 30 | Sell-to customer: phone |
| `Sell-to E-Mail` | Text | 80 | Sell-to customer: email address |
| `Sell-to Contact No.` | Code | 20 | Number of the contact that placed the order |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `No. of Archived Versions` | Integer |  | Number of archived versions; FlowField, not in SQL, calculated from Job Archive |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Your Reference` | Text | 35 | The other party's reference |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Cost Calculation Method` | Enum |  | Cost calculation method (0 blank, 1 Lowest Price) |
| `Completely Picked` | Boolean |  | Everything on the line has been picked; FlowField, not in SQL, calculated from Job Planning Line |
| `Resource (Total CO2e)` | Decimal |  | Total CO2 equivalent of the resource lines; FlowField, not in SQL, calculated from Sustainability Value Entry; added by Sustainability |
| `Item (Total CO2e)` | Decimal |  | Total CO2 equivalent of the item lines; FlowField, not in SQL, calculated from Sustainability Value Entry; added by Sustainability |
| `G/L Account (Total CO2e)` | Decimal |  | Total CO2 equivalent of the G/L account lines; FlowField, not in SQL, calculated from Sustainability Value Entry; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; FlowField, not in SQL, calculated from Sustainability Value Entry; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Person Responsible` | [`Resource`](#resource) | Matches No. |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Bill-to Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Bill-to Country/Region Code = '' |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Bill-to Country/Region Code = '' |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `WIP Method` | [`Job WIP Method`](#job-wip-method) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Invoice Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Project Manager` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Sell-to Country/Region Code = '' |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Sell-to Country/Region Code = '' |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Ship-to Country/Region Code = '' |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Ship-to Country/Region Code = '' |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |

## Job Task

Project tasks

> Table number 1001. SQL name: `[COMPANY NAME$Job Task$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Task]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Primary key:** `Job No., Job Task No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Description` | Text | 100 | Text that describes the record |
| `Job Task Type` | Enum |  | Project task type (0 Posting, 1 Heading, 2 Total, 3 Begin-Total, 4 End-Total) |
| `WIP-Total` | Option |  | WIP total (0 blank, 1 Total, 2 Excluded) |
| `Job Posting Group` | Code | 20 | Project posting group |
| `WIP Method` | Code | 20 | How work in process is calculated |
| `Schedule (Total Cost)` | Decimal |  | Total budgeted cost; FlowField, not in SQL, calculated from Job Planning Line |
| `Schedule (Total Price)` | Decimal |  | Total budgeted price; FlowField, not in SQL, calculated from Job Planning Line |
| `Usage (Total Cost)` | Decimal |  | Total actual cost; FlowField, not in SQL, calculated from Job Ledger Entry |
| `Usage (Total Price)` | Decimal |  | Total actual price; FlowField, not in SQL, calculated from Job Ledger Entry |
| `Contract (Total Cost)` | Decimal |  | Total billable cost; FlowField, not in SQL, calculated from Job Planning Line |
| `Contract (Total Price)` | Decimal |  | Total billable price; FlowField, not in SQL, calculated from Job Planning Line |
| `Contract (Invoiced Price)` | Decimal |  | Invoiced price; FlowField, not in SQL, calculated from Job Ledger Entry |
| `Contract (Invoiced Cost)` | Decimal |  | Invoiced cost; FlowField, not in SQL, calculated from Job Ledger Entry |
| `Posting Date Filter` | Date |  | Filter on posting date; FlowFilter, not in SQL |
| `Planning Date Filter` | Date |  | Filter on planning date; FlowFilter, not in SQL |
| `Totaling` | Text | 250 | Range of accounts to total |
| `New Page` | Boolean |  | Start on a new page in the report |
| `No. of Blank Lines` | Integer |  | Number of blank lines before it in the report |
| `Indentation` | Integer |  | Indentation level |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Recognized Sales Amount` | Decimal |  | Recognized sales amount |
| `Recognized Costs Amount` | Decimal |  | Recognized cost amount |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Recognized Sales G/L Amount` | Decimal |  | Sales recognized in G/L |
| `Recognized Costs G/L Amount` | Decimal |  | Costs recognized in G/L |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Outstanding Orders` | Decimal |  | Amount on open orders; FlowField, not in SQL, calculated from Purchase Line |
| `Amt. Rcd. Not Invoiced` | Decimal |  | Amount received but not invoiced; FlowField, not in SQL, calculated from Purchase Line |
| `Remaining (Total Cost)` | Decimal |  | Remaining total cost; FlowField, not in SQL, calculated from Job Planning Line |
| `Remaining (Total Price)` | Decimal |  | Remaining total price; FlowField, not in SQL, calculated from Job Planning Line |
| `Start Date` | Date |  | First day it is valid or takes place; FlowField, not in SQL, calculated from Job Planning Line |
| `End Date` | Date |  | Last day it is valid or takes place; FlowField, not in SQL, calculated from Job Planning Line |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name |
| `Sell-to Customer Name 2` | Text | 50 | Sell-to customer: second line of the customer name |
| `Sell-to Address` | Text | 100 | Sell-to customer: street address |
| `Sell-to Address 2` | Text | 50 | Sell-to customer: second address line |
| `Sell-to City` | Text | 30 | Sell-to customer: city |
| `Sell-to Contact` | Text | 100 | Sell-to customer: contact |
| `Sell-to Post Code` | Code | 20 | Sell-to customer: postal code |
| `Sell-to County` | Text | 30 | Sell-to customer: county or state |
| `Sell-to Country/Region Code` | Code | 10 | Sell-to customer: country/region code |
| `Sell-to Contact No.` | Code | 20 | Number of the contact that placed the order |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Your Reference` | Text | 35 | The other party's reference |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Invoice Currency Code` | Code | 10 | Invoice currency code |
| `Resource (Total CO2e)` | Decimal |  | Total CO2 equivalent of the resource lines; FlowField, not in SQL, calculated from Sustainability Value Entry; added by Sustainability |
| `Item (Total CO2e)` | Decimal |  | Total CO2 equivalent of the item lines; FlowField, not in SQL, calculated from Sustainability Value Entry; added by Sustainability |
| `G/L Account (Total CO2e)` | Decimal |  | Total CO2 equivalent of the G/L account lines; FlowField, not in SQL, calculated from Sustainability Value Entry; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; FlowField, not in SQL, calculated from Sustainability Value Entry; added by Sustainability |
| `Coupled to FS` | Boolean |  | Coupled to a Field Service record; FlowField, not in SQL, calculated from CRM Integration Record; added by Field Service Integration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job`](#job) | Matches No. |
| `Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Matches Code |
| `WIP Method` | [`Job WIP Method`](#job-wip-method) | Matches Code |
| `Totaling` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Bill-to Country/Region Code = '' |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Bill-to Country/Region Code = '' |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Sell-to Country/Region Code = '' |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Sell-to Country/Region Code = '' |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Ship-to Country/Region Code = '' |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Ship-to Country/Region Code = '' |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Invoice Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Job Task Dimension

Dimensions of project tasks

> Table number 1002. SQL name: `[COMPANY NAME$Job Task Dimension$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Task Dimension]` in NAV (if that version has it).

**Primary key:** `Job No., Job Task No., Dimension Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Dimension Code` | Code | 20 | Dimension it refers to, such as department |
| `Dimension Value Code` | Code | 20 | Value chosen for the dimension |
| `Multiple Selection Action` | Option |  | Bulk selection action (0 blank, 1 Change, 2 Delete) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job Task`](#job-task) | Matches Job No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Dimension Code` | [`Dimension`](01-finans.md#dimension) | Matches Code |
| `Dimension Value Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Dimension Code = Dimension Code |

## Job Planning Line

Project planning lines (budget and billable)

> Table number 1003. SQL name: `[COMPANY NAME$Job Planning Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Planning Line]` in NAV (if that version has it).

**Primary key:** `Job No., Job Task No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Job No.` | Code | 20 | Project number |
| `Planning Date` | Date |  | Planning date |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Type` | Enum |  | Kind of record (0 Resource, 1 Item, 2 G/L Account, 3 Text) |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost (LCY)` | Decimal |  | Direct unit cost (purchase price), in local currency |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Total Cost (LCY)` | Decimal |  | Total cost, in local currency |
| `Unit Price (LCY)` | Decimal |  | Unit sales price, in local currency |
| `Total Price (LCY)` | Decimal |  | Total price, in local currency |
| `Resource Group No.` | Code | 20 | Group the resource belongs to |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Last Date Modified` | Date |  | Date last changed |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Document Date` | Date |  | Date on the document itself |
| `Planning Due Date` | Date |  | Planned due date |
| `Qty. to Assemble` | Decimal |  | Quantity to assemble |
| `Qty. to Assemble (Base)` | Decimal |  | Quantity to assemble (in base unit) |
| `Assemble to Order` | Boolean |  | Assembled to order |
| `BOM Item No.` | Code | 20 | Item number of the parent BOM it belongs to |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Job Task No.` | Code | 20 | Project task number |
| `Line Amount (LCY)` | Decimal |  | Line amount, in local currency |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Total Cost` | Decimal |  | Cost of the whole quantity |
| `Unit Price` | Decimal |  | Unit sales price |
| `Total Price` | Decimal |  | Price of the whole quantity |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Line Discount Amount (LCY)` | Decimal |  | Line discount amount, in local currency |
| `Cost Factor` | Decimal |  | Factor the cost is multiplied by |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Type` | Enum |  | Line type (0 Budget, 1 Billable, 2 Both Budget and Billable) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Date` | Date |  | Date of the exchange rate |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Schedule Line` | Boolean |  | Budget line |
| `Contract Line` | Boolean |  | Billable line |
| `Job Contract Entry No.` | Integer |  | Project contract entry number |
| `Invoiced Amount (LCY)` | Decimal |  | Invoiced amount, in local currency; FlowField, not in SQL, calculated from Job Planning Line Invoice |
| `Invoiced Cost Amount (LCY)` | Decimal |  | Invoiced cost amount, in local currency; FlowField, not in SQL, calculated from Job Planning Line Invoice |
| `VAT Unit Price` | Decimal |  | Unit price including VAT |
| `VAT Line Discount Amount` | Decimal |  | Line discount amount including VAT |
| `VAT Line Amount` | Decimal |  | Line amount including VAT |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Description 2` | Text | 50 | Second description line |
| `Job Ledger Entry No.` | Integer |  | Project ledger entry number |
| `Status` | Enum |  | Stage the record is in (0 Planning, 1 Quote, 2 Order, 3 Completed) |
| `Ledger Entry Type` | Enum |  | Source of the entry (0 blank, 1 Resource, 2 Item, 3 G/L Account) |
| `Ledger Entry No.` | Integer |  | Number of the entry |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Usage Link` | Boolean |  | Linked to usage |
| `Remaining Qty.` | Decimal |  | Quantity that is still open |
| `Remaining Qty. (Base)` | Decimal |  | Remaining quantity (in base unit) |
| `Remaining Total Cost` | Decimal |  | Remaining total cost |
| `Remaining Total Cost (LCY)` | Decimal |  | Remaining total cost, in local currency |
| `Remaining Line Amount` | Decimal |  | Remaining line amount |
| `Remaining Line Amount (LCY)` | Decimal |  | Remaining line amount, in local currency |
| `Qty. Posted` | Decimal |  | Quantity posted |
| `Qty. to Transfer to Journal` | Decimal |  | Quantity to transfer to the journal |
| `Posted Total Cost` | Decimal |  | Total cost posted |
| `Posted Total Cost (LCY)` | Decimal |  | Total cost posted, in local currency |
| `Posted Line Amount` | Decimal |  | Line amount posted |
| `Posted Line Amount (LCY)` | Decimal |  | Line amount posted, in local currency |
| `Qty. Transferred to Invoice` | Decimal |  | Quantity transferred to the invoice; FlowField, not in SQL, calculated from Job Planning Line Invoice |
| `Qty. to Transfer to Invoice` | Decimal |  | Quantity to transfer to the invoice |
| `Qty. Invoiced` | Decimal |  | Quantity that has been invoiced; FlowField, not in SQL, calculated from Job Planning Line Invoice |
| `Qty. to Invoice` | Decimal |  | Quantity to invoice |
| `Reserved Quantity` | Decimal |  | Reserved quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `Planned` | Boolean |  | Created by planning |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |
| `Planned Delivery Date` | Date |  | Date the goods are planned to reach the customer |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Cost Calculation Method` | Enum |  | Cost calculation method (0 blank, 1 Lowest Price) |
| `Pick Qty.` | Decimal |  | Pick quantity; FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Qty. Picked` | Decimal |  | Quantity picked |
| `Qty. Picked (Base)` | Decimal |  | Quantity picked (in base unit) |
| `Completely Picked` | Boolean |  | Everything on the line has been picked |
| `Pick Qty. (Base)` | Decimal |  | Pick quantity (in base unit); FlowField, not in SQL, calculated from Warehouse Activity Line |
| `Qty. on Journal` | Decimal |  | Quantity on the journal; FlowField, not in SQL, calculated from Job Journal Line |
| `Service Order No.` | Code | 20 | Service order it belongs to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job`](#job) | Matches No. |
| `No.` | [`Resource`](#resource) | Matches No.; when Type = Resource |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = Text |
| `Resource Group No.` | [`Resource Group`](#resource-group) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Resource Unit of Measure`](#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Work Type Code` | [`Work Type`](#work-type) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `BOM Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Attached to Line No.` | [`Job Planning Line`](#job-planning-line) | Matches Line No.; Job No. = Job No.; Job Task No. = Job Task No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Job Ledger Entry No.` | [`Job Ledger Entry`](#job-ledger-entry) | Matches Entry No. |
| `Ledger Entry No.` | [`Res. Ledger Entry`](#res-ledger-entry) | Matches Entry No.; when Ledger Entry Type = Resource |
| `Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Matches Entry No.; when Ledger Entry Type = Item |
| `Ledger Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No.; when Ledger Entry Type = G/L Account |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |

## Job Planning Line Invoice

Invoices of project planning lines

> Table number 1022. SQL name: `[COMPANY NAME$Job Planning Line Invoice$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Planning Line Invoice]` in NAV (if that version has it).

**Primary key:** `Job No., Job Task No., Job Planning Line No., Document Type, Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Invoice, 2 Credit Memo, 3 Posted Invoice, 4 Posted Credit Memo) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Quantity Transferred` | Decimal |  | Quantity transferred |
| `Transferred Date` | Date |  | Transfer date |
| `Invoiced Date` | Date |  | Invoice date |
| `Invoiced Amount (LCY)` | Decimal |  | Invoiced amount, in local currency |
| `Invoiced Cost Amount (LCY)` | Decimal |  | Invoiced cost amount, in local currency |
| `Job Ledger Entry No.` | Integer |  | Project ledger entry number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job`](#job) | Matches No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Job Planning Line No.` | [`Job Planning Line`](#job-planning-line) | Matches Line No.; Job No. = Job No.; Job Task No. = Job Task No. |
| `Job Ledger Entry No.` | [`Job Ledger Entry`](#job-ledger-entry) | Matches Entry No. |

## Job Ledger Entry

Project ledger entries (usage and sales)

> Table number 169. SQL name: `[COMPANY NAME$Job Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Ledger Entry]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Job No.` | Code | 20 | Project number |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Type` | Enum |  | Kind of record (0 Resource, 1 Item, 2 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost (LCY)` | Decimal |  | Direct unit cost (purchase price), in local currency |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Total Cost (LCY)` | Decimal |  | Total cost, in local currency |
| `Unit Price (LCY)` | Decimal |  | Unit sales price, in local currency |
| `Total Price (LCY)` | Decimal |  | Total price, in local currency |
| `Resource Group No.` | Code | 20 | Group the resource belongs to |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Job Register No.` | Integer |  | Project register number |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Job Posting Group` | Code | 20 | Project posting group |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Shpt. Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Amt. to Post to G/L` | Decimal |  | Amount to post to G/L |
| `Amt. Posted to G/L` | Decimal |  | Amount posted to G/L |
| `Entry Type` | Enum |  | Entry type (0 Usage, 1 Sale) |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Entry/Exit Point` | Code | 10 | Port or airport the goods pass through |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Additional-Currency Total Cost` | Decimal |  | Total cost, in additional reporting currency |
| `Add.-Currency Total Price` | Decimal |  | Total price, in additional reporting currency |
| `Add.-Currency Line Amount` | Decimal |  | Line amount, in additional reporting currency |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Job Task No.` | Code | 20 | Project task number |
| `Line Amount (LCY)` | Decimal |  | Line amount, in local currency |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Total Cost` | Decimal |  | Cost of the whole quantity |
| `Unit Price` | Decimal |  | Unit sales price |
| `Total Price` | Decimal |  | Price of the whole quantity |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Line Discount Amount (LCY)` | Decimal |  | Line discount amount, in local currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Description 2` | Text | 50 | Second description line |
| `Ledger Entry Type` | Enum |  | Source of the entry (0 blank, 1 Resource, 2 Item, 3 G/L Account) |
| `Ledger Entry No.` | Integer |  | Number of the entry |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Type` | Enum |  | Line type (0 blank, 1 Budget, 2 Billable, 3 Both Budget and Billable) |
| `Original Unit Cost (LCY)` | Decimal |  | Original unit cost, in local currency |
| `Original Total Cost (LCY)` | Decimal |  | Original total cost, in local currency |
| `Original Unit Cost` | Decimal |  | Original unit cost |
| `Original Total Cost` | Decimal |  | Original total cost |
| `Original Total Cost (ACY)` | Decimal |  | Original total cost, in additional reporting currency |
| `Adjusted` | Boolean |  | Corrected or adjusted |
| `DateTime Adjusted` | DateTime |  | Time of the adjustment |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Service Order No.` | Code | 20 | Service order it belongs to |
| `Posted Service Shipment No.` | Code | 20 | Posted service shipment number |
| `Expense Report No.` | Code | 20 | Expense report it is included in; added by Expense Agent |
| `Expense Report Line No.` | Integer |  | Line number of the expense report; added by Expense Agent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job`](#job) | Matches No. |
| `No.` | [`Resource`](#resource) | Matches No.; when Type = Resource |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `Resource Group No.` | [`Resource Group`](#resource-group) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Resource Unit of Measure`](#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource |
| `Job Register No.` | [`Job Register`](#job-register) | Matches No. |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Job Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Work Type Code` | [`Work Type`](#work-type) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Shpt. Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Ledger Entry No.` | [`Res. Ledger Entry`](#res-ledger-entry) | Matches Entry No.; when Ledger Entry Type = Resource |
| `Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Matches Entry No.; when Ledger Entry Type = Item |
| `Ledger Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No.; when Ledger Entry Type = G/L Account |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Expense Report No.` | [`Posted Expense Report Header`](28-masraf.md#posted-expense-report-header) | Matches No. |
| `Expense Report Line No.` | [`Posted Expense Report Line`](28-masraf.md#posted-expense-report-line) | Matches Line No.; Document No. = Expense Report No. |

## Job Journal Line

Unposted project journal lines

> Table number 210. SQL name: `[COMPANY NAME$Job Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Journal Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Primary key:** `Journal Template Name, Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Job No.` | Code | 20 | Project number |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Type` | Enum |  | Kind of record (0 Resource, 1 Item, 2 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost (LCY)` | Decimal |  | Direct unit cost (purchase price), in local currency |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Total Cost (LCY)` | Decimal |  | Total cost, in local currency |
| `Unit Price (LCY)` | Decimal |  | Unit sales price, in local currency |
| `Total Price (LCY)` | Decimal |  | Total price, in local currency |
| `Resource Group No.` | Code | 20 | Group the resource belongs to |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Chargeable` | Boolean |  | Chargeable |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Applies-to Entry` | Integer |  | Number of the inbound entry it is applied to |
| `Shpt. Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Entry Type` | Enum |  | Entry type (0 Usage, 1 Sale) |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Recurring Method` | Option |  | Recurring method (0 blank, 1 Fixed, 2 Variable) |
| `Expiration Date` | Date |  | End date or expiration date |
| `Recurring Frequency` | DateFormula |  | How often it is repeated, as a date formula |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Entry/Exit Point` | Code | 10 | Port or airport the goods pass through |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Source Currency Code` | Code | 10 | Currency of the original transaction |
| `Source Currency Total Cost` | Decimal |  | Total cost in the source currency |
| `Source Currency Total Price` | Decimal |  | Total price in the source currency |
| `Source Currency Line Amount` | Decimal |  | Line amount in the source currency |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Assemble to Order` | Boolean |  | Assembled to order |
| `Time Sheet No.` | Code | 20 | Time sheet it was registered on |
| `Time Sheet Line No.` | Integer |  | Line on the time sheet |
| `Time Sheet Date` | Date |  | Day on the time sheet |
| `Job Task No.` | Code | 20 | Project task number |
| `Total Cost` | Decimal |  | Cost of the whole quantity |
| `Unit Price` | Decimal |  | Unit sales price |
| `Line Type` | Enum |  | Line type (0 blank, 1 Budget, 2 Billable, 3 Both Budget and Billable) |
| `Applies-from Entry` | Integer |  | Number of the entry it is applied from |
| `Job Posting Only` | Boolean |  | Post to the project only |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Line Amount (LCY)` | Decimal |  | Line amount, in local currency |
| `Line Discount Amount (LCY)` | Decimal |  | Line discount amount, in local currency |
| `Total Price` | Decimal |  | Price of the whole quantity |
| `Cost Factor` | Decimal |  | Factor the cost is multiplied by |
| `Description 2` | Text | 50 | Second description line |
| `Ledger Entry Type` | Enum |  | Source of the entry (0 blank, 1 Resource, 2 Item, 3 G/L Account) |
| `Ledger Entry No.` | Integer |  | Number of the entry |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Remaining Qty.` | Decimal |  | Quantity that is still open |
| `Remaining Qty. (Base)` | Decimal |  | Remaining quantity (in base unit) |
| `Qty. to Transfer to Invoice` | Decimal |  | Quantity to transfer to the invoice |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Cost Calculation Method` | Enum |  | Cost calculation method (0 blank, 1 Lowest Price) |
| `Service Order No.` | Code | 20 | Service order it belongs to |
| `Posted Service Shipment No.` | Code | 20 | Posted service shipment number |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Expense Report No.` | Code | 20 | Expense report it is included in; added by Expense Agent |
| `Expense Report Line No.` | Integer |  | Line number of the expense report; added by Expense Agent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Job Journal Template`](#job-journal-template) | Matches Name |
| `Job No.` | [`Job`](#job) | Matches No. |
| `No.` | [`Resource`](#resource) | Matches No.; when Type = Resource |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `Resource Group No.` | [`Resource Group`](#resource-group) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Resource Unit of Measure`](#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Work Type Code` | [`Work Type`](#work-type) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Shpt. Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Journal Batch Name` | [`Job Journal Batch`](#job-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Source Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Time Sheet No.` | [`Time Sheet Header`](#time-sheet-header) | Matches No. |
| `Time Sheet Line No.` | [`Time Sheet Line`](#time-sheet-line) | Matches Line No.; Time Sheet No. = Time Sheet No. |
| `Time Sheet Date` | [`Time Sheet Detail`](#time-sheet-detail) | Matches Date; Time Sheet No. = Time Sheet No.; Time Sheet Line No. = Time Sheet Line No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Ledger Entry No.` | [`Res. Ledger Entry`](#res-ledger-entry) | Matches Entry No.; when Ledger Entry Type = Resource |
| `Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Matches Entry No.; when Ledger Entry Type = Item |
| `Ledger Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No.; when Ledger Entry Type = G/L Account |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Expense Report No.` | [`Posted Expense Report Header`](28-masraf.md#posted-expense-report-header) | Matches No. |
| `Expense Report Line No.` | [`Posted Expense Report Line`](28-masraf.md#posted-expense-report-line) | Matches Line No.; Document No. = Expense Report No. |

## Job Journal Batch

Project journal batches

> Table number 237. SQL name: `[COMPANY NAME$Job Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Journal Batch]` in NAV (if that version has it).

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
| `Recurring` | Boolean |  | Recurring or duplicate; FlowField, not in SQL, calculated from Job Journal Template |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Job Journal Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Job Journal Template`](#job-journal-template) | Matches Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Job Journal Template

Project journal templates

> Table number 209. SQL name: `[COMPANY NAME$Job Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Journal Template]` in NAV (if that version has it).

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

## Job Register

Project registers

> Table number 241. SQL name: `[COMPANY NAME$Job Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Register]` in NAV (if that version has it).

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
| `From Entry No.` | [`Job Ledger Entry`](#job-ledger-entry) | Matches Entry No. |
| `To Entry No.` | [`Job Ledger Entry`](#job-ledger-entry) | Matches Entry No. |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Job Posting Group

Project posting groups

> Table number 208. SQL name: `[COMPANY NAME$Job Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Posting Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `WIP Costs Account` | Code | 20 | Account for WIP costs |
| `WIP Accrued Costs Account` | Code | 20 | Account for accrued WIP costs |
| `Job Costs Applied Account` | Code | 20 | Account for applied project costs |
| `Job Costs Adjustment Account` | Code | 20 | Account for project cost adjustments |
| `G/L Expense Acc. (Contract)` | Code | 20 | Expense account for contracts |
| `Job Sales Adjustment Account` | Code | 20 | Account for project sales adjustments |
| `WIP Accrued Sales Account` | Code | 20 | Account for accrued WIP sales |
| `WIP Invoiced Sales Account` | Code | 20 | Account for invoiced WIP sales |
| `Job Sales Applied Account` | Code | 20 | Account for applied project sales |
| `Recognized Costs Account` | Code | 20 | Account for recognized costs |
| `Recognized Sales Account` | Code | 20 | Account for recognized sales |
| `Item Costs Applied Account` | Code | 20 | Account for applied item costs |
| `Resource Costs Applied Account` | Code | 20 | Account for applied resource costs |
| `G/L Costs Applied Account` | Code | 20 | Account for applied G/L account costs |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `WIP Costs Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `WIP Accrued Costs Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Job Costs Applied Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Job Costs Adjustment Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `G/L Expense Acc. (Contract)` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Job Sales Adjustment Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `WIP Accrued Sales Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `WIP Invoiced Sales Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Job Sales Applied Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Recognized Costs Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Recognized Sales Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Item Costs Applied Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Resource Costs Applied Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `G/L Costs Applied Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Job Usage Link

Link between a planning line and a project ledger entry

> Table number 1020. SQL name: `[COMPANY NAME$Job Usage Link$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Usage Link]` in NAV (if that version has it).

**Primary key:** `Job No., Job Task No., Line No., Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `External Id` | Guid |  | External identifier |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job`](#job) | Matches No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Line No.` | [`Job Planning Line`](#job-planning-line) | Matches Line No.; Job No. = Job No.; Job Task No. = Job Task No. |

## Job WIP Method

WIP calculation methods

> Table number 1006. SQL name: `[COMPANY NAME$Job WIP Method$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job WIP Method]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `WIP Cost` | Boolean |  | Calculate WIP cost? |
| `WIP Sales` | Boolean |  | WIP sales amount |
| `Recognized Costs` | Enum |  | Method for recognizing costs (0 At Completion, 1 Cost of Sales, 2 Cost Value, 3 Contract (Invoiced Cost), 4 Usage (Total Cost)) |
| `Recognized Sales` | Enum |  | Method for recognizing sales (0 At Completion, 1 Contract (Invoiced Price), 2 Usage (Total Cost), 3 Usage (Total Price), 4 Percentage of Completion, 5 Sales Value) |
| `Valid` | Boolean |  | Valid |
| `System Defined` | Boolean |  | System-created method |
| `System-Defined Index` | Integer |  | Index of the system-created method |

## Job WIP Entry

Calculated WIP entries

> Table number 1004. SQL name: `[COMPANY NAME$Job WIP Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job WIP Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Job No.` | Code | 20 | Project number |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `WIP Posting Date` | Date |  | Date work in process was posted |
| `WIP Entry Amount` | Decimal |  | WIP amount |
| `Job Posting Group` | Code | 20 | Project posting group |
| `Type` | Enum |  | Kind of record (0 Applied Costs, 1 Applied Sales, 2 Recognized Costs, 3 Recognized Sales, 4 Accrued Costs, 5 Accrued Sales) |
| `G/L Bal. Account No.` | Code | 20 | Balancing G/L account number |
| `WIP Method Used` | Code | 20 | WIP method used |
| `Job Complete` | Boolean |  | Project is complete |
| `Job WIP Total Entry No.` | Integer |  | Entry number of the WIP total |
| `Reverse` | Boolean |  | Reversal |
| `WIP Posting Method Used` | Option |  | Posting method used (0 Per Project, 1 Per Project Ledger Entry) |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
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
| `Job No.` | [`Job`](#job) | Matches No. |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Matches Code |
| `G/L Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `WIP Method Used` | [`Job WIP Method`](#job-wip-method) | Matches Code |
| `Job WIP Total Entry No.` | [`Job WIP Total`](#job-wip-total) | Matches Entry No. |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Job WIP G/L Entry

WIP entries posted to G/L

> Table number 1005. SQL name: `[COMPANY NAME$Job WIP G_L Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job WIP G_L Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Job No.` | Code | 20 | Project number |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Posting Date` | Date |  | Date the entry is posted on |
| `WIP Entry Amount` | Decimal |  | WIP amount |
| `Job Posting Group` | Code | 20 | Project posting group |
| `Type` | Enum |  | Kind of record (0 Applied Costs, 1 Applied Sales, 2 Recognized Costs, 3 Recognized Sales, 4 Accrued Costs, 5 Accrued Sales) |
| `G/L Bal. Account No.` | Code | 20 | Balancing G/L account number |
| `WIP Method Used` | Code | 20 | WIP method used |
| `WIP Posting Method Used` | Option |  | Posting method used (0 Per Project, 1 Per Project Ledger Entry) |
| `WIP Posting Date` | Date |  | Date work in process was posted |
| `Description` | Text | 100 | Text that describes the record |
| `G/L Entry No.` | Integer |  | Entry in the general ledger |
| `Reversed` | Boolean |  | The entry has been reversed |
| `Reverse` | Boolean |  | Reversal |
| `WIP Transaction No.` | Integer |  | WIP transaction number |
| `Reverse Date` | Date |  | Reversal date |
| `Job Complete` | Boolean |  | Project is complete |
| `Job WIP Total Entry No.` | Integer |  | Entry number of the WIP total |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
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
| `Job No.` | [`Job`](#job) | Matches No. |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Matches Code |
| `G/L Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `WIP Method Used` | [`Job WIP Method`](#job-wip-method) | Matches Code |
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No. |
| `Job WIP Total Entry No.` | [`Job WIP Total`](#job-wip-total) | Matches Entry No. |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Job WIP Total

WIP totals

> Table number 1021. SQL name: `[COMPANY NAME$Job WIP Total$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job WIP Total]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `WIP Method` | Code | 20 | How work in process is calculated |
| `WIP Posting Date` | Date |  | Date work in process was posted |
| `WIP Posting Date Filter` | Text | 250 | Filter on WIP posting date |
| `WIP Planning Date Filter` | Text | 250 | Filter on WIP planning date |
| `WIP Warnings` | Boolean |  | Has a WIP warning; FlowField, not in SQL, calculated from Job WIP Warning |
| `Posted to G/L` | Boolean |  | Posted to G/L |
| `Schedule (Total Cost)` | Decimal |  | Total budgeted cost |
| `Schedule (Total Price)` | Decimal |  | Total budgeted price |
| `Usage (Total Cost)` | Decimal |  | Total actual cost |
| `Usage (Total Price)` | Decimal |  | Total actual price |
| `Contract (Total Cost)` | Decimal |  | Total billable cost |
| `Contract (Total Price)` | Decimal |  | Total billable price |
| `Contract (Invoiced Price)` | Decimal |  | Invoiced price |
| `Contract (Invoiced Cost)` | Decimal |  | Invoiced cost |
| `Calc. Recog. Sales Amount` | Decimal |  | Calculated amount of recognized sales |
| `Calc. Recog. Costs Amount` | Decimal |  | Calculated amount of recognized costs |
| `Cost Completion %` | Decimal |  | Cost completion percentage |
| `Invoiced %` | Decimal |  | Invoiced percentage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job`](#job) | Matches No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `WIP Method` | [`Job WIP Method`](#job-wip-method) | Matches Code |

## Job Archive

Archived versions of projects

> Table number 5135. SQL name: `[COMPANY NAME$Job Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Archive]` in NAV (if that version has it).

**Primary key:** `No., Version No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Search Description` | Code | 100 | Alternative description used when searching |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Creation Date` | Date |  | Date created |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Status` | Enum |  | Stage the record is in (0 Planning, 1 Quote, 2 Open, 3 Completed) |
| `Person Responsible` | Code | 20 | Employee in charge |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Job Posting Group` | Code | 20 | Project posting group |
| `Blocked` | Enum |  | Not allowed to be used in new transactions (0 blank, 1 Posting, 2 All) |
| `Last Date Modified` | Date |  | Date last changed |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Comment Line Archive |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Scheduled Res. Qty.` | Decimal |  | Scheduled quantity of the resource; FlowField, not in SQL, calculated from Job Planning Line Archive |
| `Resource Filter` | Code | 20 | Filter on resources; FlowFilter, not in SQL |
| `Posting Date Filter` | Date |  | Filter on posting date; FlowFilter, not in SQL |
| `Resource Gr. Filter` | Code | 20 | Filter on resource groups; FlowFilter, not in SQL |
| `Scheduled Res. Gr. Qty.` | Decimal |  | Scheduled quantity of the resource group; FlowField, not in SQL, calculated from Job Planning Line Archive |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Task Billing Method` | Enum |  | How the task is billed (0 One customer, 1 Multiple customers) |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `Image` | Media |  | Image (media) |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `WIP Method` | Code | 20 | How work in process is calculated |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
| `Planning Date Filter` | Date |  | Filter on planning date; FlowFilter, not in SQL |
| `WIP Posting Date` | Date |  | Date work in process was posted |
| `Invoice Currency Code` | Code | 10 | Invoice currency code |
| `Exch. Calculation (Cost)` | Option |  | How exchange rates are applied to costs (0 Fixed FCY, 1 Fixed LCY) |
| `Exch. Calculation (Price)` | Option |  | How exchange rates are applied to prices (0 Fixed FCY, 1 Fixed LCY) |
| `Allow Schedule/Contract Lines` | Boolean |  | Allow combined budget and billable lines |
| `Complete` | Boolean |  | Completed |
| `Next Invoice Date` | Date |  | Next invoice date; FlowField, not in SQL, calculated from Job Planning Line Archive |
| `Apply Usage Link` | Boolean |  | Apply the usage link |
| `WIP Posting Method` | Option |  | WIP posting method (0 Per Project, 1 Per Project Ledger Entry) |
| `Calc. Recog. Sales Amount` | Decimal |  | Calculated amount of recognized sales; FlowField, not in SQL, calculated from Job Task Archive |
| `Calc. Recog. Costs Amount` | Decimal |  | Calculated amount of recognized costs; FlowField, not in SQL, calculated from Job Task Archive |
| `Calc. Recog. Sales G/L Amount` | Decimal |  | Calculated amount of sales recognized in G/L; FlowField, not in SQL, calculated from Job Task Archive |
| `Calc. Recog. Costs G/L Amount` | Decimal |  | Calculated amount of costs recognized in G/L; FlowField, not in SQL, calculated from Job Task Archive |
| `Over Budget` | Boolean |  | Budget is exceeded |
| `Project Manager` | Code | 50 | Project manager |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name |
| `Sell-to Customer Name 2` | Text | 50 | Sell-to customer: second line of the customer name |
| `Sell-to Address` | Text | 100 | Sell-to customer: street address |
| `Sell-to Address 2` | Text | 50 | Sell-to customer: second address line |
| `Sell-to City` | Text | 30 | Sell-to customer: city |
| `Sell-to Contact` | Text | 100 | Sell-to customer: contact |
| `Sell-to Post Code` | Code | 20 | Sell-to customer: postal code |
| `Sell-to County` | Text | 30 | Sell-to customer: county or state |
| `Sell-to Country/Region Code` | Code | 10 | Sell-to customer: country/region code |
| `Sell-to Phone No.` | Text | 30 | Sell-to customer: phone |
| `Sell-to E-Mail` | Text | 80 | Sell-to customer: email address |
| `Sell-to Contact No.` | Code | 20 | Number of the contact that placed the order |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `No. of Archived Versions` | Integer |  | Number of archived versions; FlowField, not in SQL, calculated from Job Archive |
| `Source Doc. Exists` | Boolean |  | Source document still exists; FlowField, not in SQL, calculated from Job |
| `Last Archived Date` | DateTime |  | Date last archived; FlowField, not in SQL, calculated from Job Archive |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Your Reference` | Text | 35 | The other party's reference |
| `Interaction Exist` | Boolean |  | Has logged interactions |
| `Time Archived` | Time |  | Time archived |
| `Date Archived` | Date |  | Date archived |
| `Archived By` | Code | 50 | User who archived it |
| `Version No.` | Integer |  | Number of the archived version |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Cost Calculation Method` | Enum |  | Cost calculation method (0 blank, 1 Lowest Price) |
| `Completely Picked` | Boolean |  | Everything on the line has been picked; FlowField, not in SQL, calculated from Job Planning Line Archive |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Person Responsible` | [`Resource`](#resource) | Matches No. |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Bill-to Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Bill-to Country/Region Code = '' |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Bill-to Country/Region Code = '' |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `WIP Method` | [`Job WIP Method`](#job-wip-method) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Invoice Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Project Manager` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Sell-to Country/Region Code = '' |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Sell-to Country/Region Code = '' |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Ship-to Country/Region Code = '' |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Ship-to Country/Region Code = '' |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Archived By` | [`User`](30-platform.md#user) | Matches User Name |

## Job Task Archive

Archived project tasks

> Table number 5136. SQL name: `[COMPANY NAME$Job Task Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Task Archive]` in NAV (if that version has it).

**Primary key:** `Job No., Job Task No., Version No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Description` | Text | 100 | Text that describes the record |
| `Job Task Type` | Enum |  | Project task type (0 Posting, 1 Heading, 2 Total, 3 Begin-Total, 4 End-Total) |
| `WIP-Total` | Option |  | WIP total (0 blank, 1 Total, 2 Excluded) |
| `Job Posting Group` | Code | 20 | Project posting group |
| `WIP Method` | Code | 20 | How work in process is calculated |
| `Schedule (Total Cost)` | Decimal |  | Total budgeted cost; FlowField, not in SQL, calculated from Job Planning Line Archive |
| `Schedule (Total Price)` | Decimal |  | Total budgeted price; FlowField, not in SQL, calculated from Job Planning Line Archive |
| `Usage (Total Cost)` | Decimal |  | Total actual cost |
| `Usage (Total Price)` | Decimal |  | Total actual price |
| `Contract (Total Cost)` | Decimal |  | Total billable cost; FlowField, not in SQL, calculated from Job Planning Line Archive |
| `Contract (Total Price)` | Decimal |  | Total billable price; FlowField, not in SQL, calculated from Job Planning Line Archive |
| `Contract (Invoiced Price)` | Decimal |  | Invoiced price |
| `Contract (Invoiced Cost)` | Decimal |  | Invoiced cost |
| `Posting Date Filter` | Date |  | Filter on posting date; FlowFilter, not in SQL |
| `Planning Date Filter` | Date |  | Filter on planning date; FlowFilter, not in SQL |
| `Totaling` | Text | 250 | Range of accounts to total |
| `New Page` | Boolean |  | Start on a new page in the report |
| `No. of Blank Lines` | Integer |  | Number of blank lines before it in the report |
| `Indentation` | Integer |  | Indentation level |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Recognized Sales Amount` | Decimal |  | Recognized sales amount |
| `Recognized Costs Amount` | Decimal |  | Recognized cost amount |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Recognized Sales G/L Amount` | Decimal |  | Sales recognized in G/L |
| `Recognized Costs G/L Amount` | Decimal |  | Costs recognized in G/L |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Outstanding Orders` | Decimal |  | Amount on open orders |
| `Amt. Rcd. Not Invoiced` | Decimal |  | Amount received but not invoiced |
| `Remaining (Total Cost)` | Decimal |  | Remaining total cost; FlowField, not in SQL, calculated from Job Planning Line Archive |
| `Remaining (Total Price)` | Decimal |  | Remaining total price; FlowField, not in SQL, calculated from Job Planning Line Archive |
| `Start Date` | Date |  | First day it is valid or takes place; FlowField, not in SQL, calculated from Job Planning Line Archive |
| `End Date` | Date |  | Last day it is valid or takes place; FlowField, not in SQL, calculated from Job Planning Line Archive |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Sell-to Customer Name` | Text | 100 | Sell-to customer: customer name |
| `Sell-to Customer Name 2` | Text | 50 | Sell-to customer: second line of the customer name |
| `Sell-to Address` | Text | 100 | Sell-to customer: street address |
| `Sell-to Address 2` | Text | 50 | Sell-to customer: second address line |
| `Sell-to City` | Text | 30 | Sell-to customer: city |
| `Sell-to Contact` | Text | 100 | Sell-to customer: contact |
| `Sell-to Post Code` | Code | 20 | Sell-to customer: postal code |
| `Sell-to County` | Text | 30 | Sell-to customer: county or state |
| `Sell-to Country/Region Code` | Code | 10 | Sell-to customer: country/region code |
| `Sell-to Contact No.` | Code | 20 | Number of the contact that placed the order |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Your Reference` | Text | 35 | The other party's reference |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Invoice Currency Code` | Code | 10 | Invoice currency code |
| `Version No.` | Integer |  | Number of the archived version |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job Archive`](#job-archive) | Matches the key |
| `Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Matches Code |
| `WIP Method` | [`Job WIP Method`](#job-wip-method) | Matches Code |
| `Totaling` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Bill-to Country/Region Code = '' |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Bill-to Country/Region Code = '' |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Matches Name |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Sell-to Country/Region Code = '' |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Sell-to Country/Region Code = '' |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Ship-to Country/Region Code = '' |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Ship-to Country/Region Code = '' |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Invoice Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Job Planning Line Archive

Archived project planning lines

> Table number 5137. SQL name: `[COMPANY NAME$Job Planning Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Planning Line Archive]` in NAV (if that version has it).

**Primary key:** `Job No., Job Task No., Version No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Job No.` | Code | 20 | Project number |
| `Planning Date` | Date |  | Planning date |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Type` | Enum |  | Kind of record (0 Resource, 1 Item, 2 G/L Account, 3 Text) |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost (LCY)` | Decimal |  | Direct unit cost (purchase price), in local currency |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Total Cost (LCY)` | Decimal |  | Total cost, in local currency |
| `Unit Price (LCY)` | Decimal |  | Unit sales price, in local currency |
| `Total Price (LCY)` | Decimal |  | Total price, in local currency |
| `Resource Group No.` | Code | 20 | Group the resource belongs to |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Last Date Modified` | Date |  | Date last changed |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Document Date` | Date |  | Date on the document itself |
| `Planning Due Date` | Date |  | Planned due date |
| `Qty. to Assemble` | Decimal |  | Quantity to assemble |
| `Qty. to Assemble (Base)` | Decimal |  | Quantity to assemble (in base unit) |
| `Assemble to Order` | Boolean |  | Assembled to order |
| `BOM Item No.` | Code | 20 | Item number of the parent BOM it belongs to |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Job Task No.` | Code | 20 | Project task number |
| `Line Amount (LCY)` | Decimal |  | Line amount, in local currency |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Total Cost` | Decimal |  | Cost of the whole quantity |
| `Unit Price` | Decimal |  | Unit sales price |
| `Total Price` | Decimal |  | Price of the whole quantity |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Line Discount Amount (LCY)` | Decimal |  | Line discount amount, in local currency |
| `Cost Factor` | Decimal |  | Factor the cost is multiplied by |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Lot No.` | Code | 50 | Lot (batch) the goods belong to |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Type` | Enum |  | Line type (0 Budget, 1 Billable, 2 Both Budget and Billable) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Date` | Date |  | Date of the exchange rate |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Schedule Line` | Boolean |  | Budget line |
| `Contract Line` | Boolean |  | Billable line |
| `Job Contract Entry No.` | Integer |  | Project contract entry number |
| `Invoiced Amount (LCY)` | Decimal |  | Invoiced amount, in local currency |
| `Invoiced Cost Amount (LCY)` | Decimal |  | Invoiced cost amount, in local currency |
| `VAT Unit Price` | Decimal |  | Unit price including VAT |
| `VAT Line Discount Amount` | Decimal |  | Line discount amount including VAT |
| `VAT Line Amount` | Decimal |  | Line amount including VAT |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Description 2` | Text | 50 | Second description line |
| `Job Ledger Entry No.` | Integer |  | Project ledger entry number |
| `Status` | Enum |  | Stage the record is in (0 Planning, 1 Quote, 2 Order, 3 Completed) |
| `Ledger Entry Type` | Enum |  | Source of the entry (0 blank, 1 Resource, 2 Item, 3 G/L Account) |
| `Ledger Entry No.` | Integer |  | Number of the entry |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Usage Link` | Boolean |  | Linked to usage |
| `Remaining Qty.` | Decimal |  | Quantity that is still open |
| `Remaining Qty. (Base)` | Decimal |  | Remaining quantity (in base unit) |
| `Remaining Total Cost` | Decimal |  | Remaining total cost |
| `Remaining Total Cost (LCY)` | Decimal |  | Remaining total cost, in local currency |
| `Remaining Line Amount` | Decimal |  | Remaining line amount |
| `Remaining Line Amount (LCY)` | Decimal |  | Remaining line amount, in local currency |
| `Qty. Posted` | Decimal |  | Quantity posted |
| `Qty. to Transfer to Journal` | Decimal |  | Quantity to transfer to the journal |
| `Posted Total Cost` | Decimal |  | Total cost posted |
| `Posted Total Cost (LCY)` | Decimal |  | Total cost posted, in local currency |
| `Posted Line Amount` | Decimal |  | Line amount posted |
| `Posted Line Amount (LCY)` | Decimal |  | Line amount posted, in local currency |
| `Qty. Transferred to Invoice` | Decimal |  | Quantity transferred to the invoice |
| `Qty. to Transfer to Invoice` | Decimal |  | Quantity to transfer to the invoice |
| `Qty. Invoiced` | Decimal |  | Quantity that has been invoiced |
| `Qty. to Invoice` | Decimal |  | Quantity to invoice |
| `Reserved Quantity` | Decimal |  | Reserved quantity |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit) |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `Planned` | Boolean |  | Created by planning |
| `Version No.` | Integer |  | Number of the archived version |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |
| `Planned Delivery Date` | Date |  | Date the goods are planned to reach the customer |
| `Package No.` | Code | 50 | Package used in item tracking |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Cost Calculation Method` | Enum |  | Cost calculation method (0 blank, 1 Lowest Price) |
| `Pick Qty.` | Decimal |  | Pick quantity |
| `Qty. Picked` | Decimal |  | Quantity picked |
| `Qty. Picked (Base)` | Decimal |  | Quantity picked (in base unit) |
| `Completely Picked` | Boolean |  | Everything on the line has been picked |
| `Pick Qty. (Base)` | Decimal |  | Pick quantity (in base unit) |
| `Qty. on Journal` | Decimal |  | Quantity on the journal |
| `Service Order No.` | Code | 20 | Service order it belongs to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job Archive`](#job-archive) | Matches the key |
| `No.` | [`Resource`](#resource) | Matches No.; when Type = Resource |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = Text |
| `Resource Group No.` | [`Resource Group`](#resource-group) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Resource Unit of Measure`](#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Work Type Code` | [`Work Type`](#work-type) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `BOM Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Job Task No.` | [`Job Task Archive`](#job-task-archive) | Matches Job Task No.; Job No. = Job No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Job Ledger Entry No.` | [`Job Ledger Entry`](#job-ledger-entry) | Matches Entry No. |
| `Ledger Entry No.` | [`Res. Ledger Entry`](#res-ledger-entry) | Matches Entry No.; when Ledger Entry Type = Resource |
| `Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Matches Entry No.; when Ledger Entry Type = Item |
| `Ledger Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No.; when Ledger Entry Type = G/L Account |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |

## Jobs Setup

Projects setup (single row)

> Table number 315. SQL name: `[COMPANY NAME$Jobs Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Jobs Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Job Nos.` | Code | 20 | Number series for projects |
| `Apply Usage Link by Default` | Boolean |  | Apply the usage link by default |
| `Default WIP Method` | Code | 20 | Default WIP method |
| `Default Job Posting Group` | Code | 20 | Default project posting group |
| `Default WIP Posting Method` | Option |  | Default WIP posting method (0 Per Project, 1 Per Project Ledger Entry) |
| `Allow Sched/Contract Lines Def` | Boolean |  | Default for allowing combined budget and billable lines |
| `Document No. Is Job No.` | Boolean |  | Document number is the project number |
| `Default Task Billing Method` | Enum |  | Default task billing method (0 One customer, 1 Multiple customers) |
| `Logo Position on Documents` | Option |  | Position of the logo on documents (0 No Logo, 1 Left, 2 Center, 3 Right) |
| `Job WIP Nos.` | Code | 20 | Number series for WIP |
| `Archive Jobs` | Enum |  | Archive projects (0 Never, 1 Question, 2 Always) |
| `Automatic Update Job Item Cost` | Boolean |  | Update project item costs automatically |
| `Price List Nos.` | Code | 20 | Number series for price lists |
| `Default Sales Price List Code` | Code | 20 | Default sales price list |
| `Default Purch Price List Code` | Code | 20 | Default purchase price list |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Default WIP Method` | [`Job WIP Method`](#job-wip-method) | Matches Code |
| `Default Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Matches Code |
| `Job WIP Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Price List Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Default Sales Price List Code` | [`Price List Header`](07-fiyat.md#price-list-header) | Matches Code |
| `Default Purch Price List Code` | [`Price List Header`](07-fiyat.md#price-list-header) | Matches Code |

## Resource

Resource card (person or machine)

> Table number 156. SQL name: `[COMPANY NAME$Resource$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Resource]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number of the source or resource |
| `Type` | Enum |  | Kind of record (0 Person, 1 Machine) |
| `Name` | Text | 100 | Name shown for the record |
| `Search Name` | Code | 100 | Alternative name used when searching |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Social Security No.` | Text | 30 | Social security number |
| `Job Title` | Text | 30 | Position of the person in the company |
| `Education` | Text | 30 | Education |
| `Contract Class` | Text | 30 | Contract class |
| `Employment Date` | Date |  | Date employed |
| `Resource Group No.` | Code | 20 | Group the resource belongs to |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Base Unit of Measure` | Code | 10 | Unit the inventory is kept in |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Indirect Cost %` | Decimal |  | Percentage added to the purchase cost for overhead |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Profit %` | Decimal |  | Profit percentage |
| `Price/Profit Calculation` | Option |  | Relation used to calculate price and profit (0 Profit=Price-Cost, 1 Price=Cost+Profit, 2 No Relationship) |
| `Unit Price` | Decimal |  | Unit sales price |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Last Date Modified` | Date |  | Date last changed |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Comment Line |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Unit of Measure Filter` | Code | 10 | Filter on unit of measure; FlowFilter, not in SQL |
| `Capacity` | Decimal |  | How much work it can do at the same time; FlowField, not in SQL, calculated from Res. Capacity Entry |
| `Qty. on Order (Job)` | Decimal |  | Quantity on orders for projects; FlowField, not in SQL, calculated from Job Planning Line |
| `Qty. Quoted (Job)` | Decimal |  | Quantity quoted for projects; FlowField, not in SQL, calculated from Job Planning Line |
| `Usage (Qty.)` | Decimal |  | Quantity used; FlowField, not in SQL, calculated from Res. Ledger Entry |
| `Usage (Cost)` | Decimal |  | Usage cost; FlowField, not in SQL, calculated from Res. Ledger Entry |
| `Usage (Price)` | Decimal |  | Usage price; FlowField, not in SQL, calculated from Res. Ledger Entry |
| `Sales (Qty.)` | Decimal |  | Sales quantity; FlowField, not in SQL, calculated from Res. Ledger Entry |
| `Sales (Cost)` | Decimal |  | Cost of the sale; FlowField, not in SQL, calculated from Res. Ledger Entry |
| `Sales (Price)` | Decimal |  | Sales price; FlowField, not in SQL, calculated from Res. Ledger Entry |
| `Chargeable Filter` | Boolean |  | Filter on chargeable; FlowFilter, not in SQL |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `Automatic Ext. Texts` | Boolean |  | Whether extended texts are added automatically |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `IC Partner Purch. G/L Acc. No.` | Code | 20 | Purchase account of the intercompany partner |
| `Unit Group Exists` | Boolean |  | Has a unit group; FlowField, not in SQL, calculated from Unit Group |
| `Image` | Media |  | Image (media) |
| `Privacy Blocked` | Boolean |  | Blocked for privacy reasons |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Qty. on Assembly Order` | Decimal |  | Quantity on assembly orders; FlowField, not in SQL, calculated from Assembly Line |
| `Use Time Sheet` | Boolean |  | Use time sheets |
| `Time Sheet Owner User ID` | Code | 50 | Time sheet owner |
| `Time Sheet Approver User ID` | Code | 50 | Time sheet approver |
| `Default Deferral Template Code` | Code | 10 | Default deferral template code |
| `Qty. on Service Order` | Decimal |  | Quantity on service orders; FlowField, not in SQL, calculated from Service Order Allocation |
| `Service Zone Filter` | Code | 10 | Filter on service zones |
| `In Customer Zone` | Boolean |  | Located in the customer's service zone; FlowField, not in SQL, calculated from Resource Service Zone |
| `Default Sust. Account` | Code | 20 | Default sustainability account; added by Sustainability |
| `Default CO2 Emission` | Decimal |  | Default CO2 emission; added by Sustainability |
| `Default CH4 Emission` | Decimal |  | Default CH4 emission; added by Sustainability |
| `Default N2O Emission` | Decimal |  | Default N2O emission; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `CO2e Last Date Modified` | Date |  | Date the CO2 equivalent was last changed; added by Sustainability |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Exclude From Service Decl.` | Boolean |  | Leave out of the service declaration; added by Service Declaration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Resource Group No.` | [`Resource Group`](#resource-group) | Matches No. |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Base Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `IC Partner Purch. G/L Acc. No.` | [`IC G/L Account`](19-sirketler-arasi.md#ic-gl-account) | Matches No. |
| `Time Sheet Owner User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Time Sheet Approver User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Default Deferral Template Code` | [`Deferral Template`](01-finans.md#deferral-template) | Matches Deferral Code |
| `Service Zone Filter` | [`Service Zone`](15-servis.md#service-zone) | Matches Code |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |

## Resource Group

Resource groups

> Table number 152. SQL name: `[COMPANY NAME$Resource Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Resource Group]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Capacity` | Decimal |  | How much work it can do at the same time; FlowField, not in SQL, calculated from Res. Capacity Entry |
| `Qty. on Order (Job)` | Decimal |  | Quantity on orders for projects; FlowField, not in SQL, calculated from Job Planning Line |
| `Qty. Quoted (Job)` | Decimal |  | Quantity quoted for projects; FlowField, not in SQL, calculated from Job Planning Line |
| `Unit of Measure Filter` | Code | 10 | Filter on unit of measure; FlowFilter, not in SQL |
| `Usage (Qty.)` | Decimal |  | Quantity used; FlowField, not in SQL, calculated from Res. Ledger Entry |
| `Usage (Cost)` | Decimal |  | Usage cost; FlowField, not in SQL, calculated from Res. Ledger Entry |
| `Usage (Price)` | Decimal |  | Usage price; FlowField, not in SQL, calculated from Res. Ledger Entry |
| `Sales (Qty.)` | Decimal |  | Sales quantity; FlowField, not in SQL, calculated from Res. Ledger Entry |
| `Sales (Cost)` | Decimal |  | Cost of the sale; FlowField, not in SQL, calculated from Res. Ledger Entry |
| `Sales (Price)` | Decimal |  | Sales price; FlowField, not in SQL, calculated from Res. Ledger Entry |
| `Chargeable Filter` | Boolean |  | Filter on chargeable; FlowFilter, not in SQL |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `No. of Resources Assigned` | Integer |  | Number of resources in the group; FlowField, not in SQL, calculated from Resource |
| `Qty. on Service Order` | Decimal |  | Quantity on service orders; FlowField, not in SQL, calculated from Service Order Allocation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |

## Res. Ledger Entry

Resource ledger entries

> Table number 203. SQL name: `[COMPANY NAME$Res_ Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Res_ Ledger Entry]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Entry Type` | Enum |  | Entry type (0 Usage, 1 Sale, 2 Purchase) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Resource Group No.` | Code | 20 | Group the resource belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Job No.` | Code | 20 | Project number |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Total Cost` | Decimal |  | Cost of the whole quantity |
| `Unit Price` | Decimal |  | Unit sales price |
| `Total Price` | Decimal |  | Price of the whole quantity |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Chargeable` | Boolean |  | Chargeable |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Customer, 2 Vendor) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Resource Register No.` | Integer |  | Resource register number |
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
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Resource No.` | [`Resource`](#resource) | Matches No. |
| `Resource Group No.` | [`Resource Group`](#resource-group) | Matches No. |
| `Work Type Code` | [`Work Type`](#work-type) | Matches Code |
| `Job No.` | [`Job`](#job) | Matches No. |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Resource Register No.` | [`Resource Register`](#resource-register) | Matches No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |

## Res. Journal Line

Unposted resource journal lines

> Table number 207. SQL name: `[COMPANY NAME$Res_ Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Res_ Journal Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Primary key:** `Journal Template Name, Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Entry Type` | Enum |  | Entry type (0 Usage, 1 Sale, 2 Purchase) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Resource Group No.` | Code | 20 | Group the resource belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Job No.` | Code | 20 | Project number |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Total Cost` | Decimal |  | Cost of the whole quantity |
| `Unit Price` | Decimal |  | Unit sales price |
| `Total Price` | Decimal |  | Price of the whole quantity |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Recurring Method` | Option |  | Recurring method (0 blank, 1 Fixed, 2 Variable) |
| `Expiration Date` | Date |  | End date or expiration date |
| `Recurring Frequency` | DateFormula |  | How often it is repeated, as a date formula |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Customer, 2 Vendor) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Order Type` | Enum |  | Order type (0 blank, 1 Production, 2 Transfer, 3 Service, 4 Assembly) |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Time Sheet No.` | Code | 20 | Time sheet it was registered on |
| `Time Sheet Line No.` | Integer |  | Line on the time sheet |
| `Time Sheet Date` | Date |  | Day on the time sheet |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Res. Journal Template`](#res-journal-template) | Matches Name |
| `Resource No.` | [`Resource`](#resource) | Matches No. |
| `Resource Group No.` | [`Resource Group`](#resource-group) | Matches No. |
| `Work Type Code` | [`Work Type`](#work-type) | Matches Code |
| `Job No.` | [`Job`](#job) | Matches No. |
| `Unit of Measure Code` | [`Resource Unit of Measure`](#resource-unit-of-measure) | Matches Code; Resource No. = Resource No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Journal Batch Name` | [`Res. Journal Batch`](#res-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Time Sheet No.` | [`Time Sheet Header`](#time-sheet-header) | Matches No. |
| `Time Sheet Line No.` | [`Time Sheet Line`](#time-sheet-line) | Matches Line No.; Time Sheet No. = Time Sheet No. |
| `Time Sheet Date` | [`Time Sheet Detail`](#time-sheet-detail) | Matches Date; Time Sheet No. = Time Sheet No.; Time Sheet Line No. = Time Sheet Line No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |

## Res. Capacity Entry

Capacity entries of resources

> Table number 160. SQL name: `[COMPANY NAME$Res_ Capacity Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Res_ Capacity Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Resource Group No.` | Code | 20 | Group the resource belongs to |
| `Date` | Date |  | Date of the record |
| `Capacity` | Decimal |  | How much work it can do at the same time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Resource No.` | [`Resource`](#resource) | Matches No. |
| `Resource Group No.` | [`Resource Group`](#resource-group) | Matches No. |

## Resource Register

Resource registers

> Table number 240. SQL name: `[COMPANY NAME$Resource Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Resource Register]` in NAV (if that version has it).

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
| `From Entry No.` | [`Res. Ledger Entry`](#res-ledger-entry) | Matches Entry No. |
| `To Entry No.` | [`Res. Ledger Entry`](#res-ledger-entry) | Matches Entry No. |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Resource Unit of Measure

Units of measure for resources

> Table number 205. SQL name: `[COMPANY NAME$Resource Unit of Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Resource Unit of Measure]` in NAV (if that version has it).

**Primary key:** `Resource No., Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Code` | Code | 10 | Short code that identifies the record |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Related to Base Unit of Meas.` | Boolean |  | Related to the base unit of measure |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Resource No.` | [`Resource`](#resource) | Matches No. |
| `Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## Resources Setup

Resource setup (single row)

> Table number 314. SQL name: `[COMPANY NAME$Resources Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Resources Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Resource Nos.` | Code | 20 | Number series for resources |
| `Time Sheet Nos.` | Code | 20 | Number series for time sheets |
| `Time Sheet First Weekday` | Option |  | First day of the time sheet week (0 Monday, 1 Tuesday, 2 Wednesday, 3 Thursday, 4 Friday, 5 Saturday, 6 Sunday) |
| `Time Sheet by Job Approval` | Option |  | Who approves time sheets for projects (0 Never, 1 Machine Only, 2 Always) |
| `Time Sheet Submission Policy` | Option |  | Rule for submitting empty time sheets (0 Empty Lines Not Submitted, 1 Stop and Show Empty Line Error) |
| `Incl. Time Sheet Date in Jnl.` | Boolean |  | Add the time sheet date to the journal description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Resource Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Time Sheet Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Work Type

Work types (regular, overtime and so on)

> Table number 200. SQL name: `[COMPANY NAME$Work Type$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Work Type]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## Time Sheet Header

Time sheet headers

> Table number 950. SQL name: `[COMPANY NAME$Time Sheet Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Time Sheet Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Resource Name` | Text | 100 | Resource name; FlowField, not in SQL, calculated from Resource |
| `Owner User ID` | Code | 50 | User who owns it |
| `Approver User ID` | Code | 50 | User who has to approve it |
| `Description` | Text | 100 | Text that describes the record |
| `Unit of Measure` | Code | 10 | Unit the quantity is in; FlowField, not in SQL, calculated from Resource |
| `Open Exists` | Boolean |  | Has open lines; FlowField, not in SQL, calculated from Time Sheet Line |
| `Submitted Exists` | Boolean |  | Has submitted lines; FlowField, not in SQL, calculated from Time Sheet Line |
| `Rejected Exists` | Boolean |  | Has rejected lines; FlowField, not in SQL, calculated from Time Sheet Line |
| `Approved Exists` | Boolean |  | Has approved lines; FlowField, not in SQL, calculated from Time Sheet Line |
| `Posted Exists` | Boolean |  | Has posted lines; FlowField, not in SQL, calculated from Time Sheet Posting Entry |
| `Lines Exist` | Boolean |  | Has lines; FlowField, not in SQL, calculated from Time Sheet Line |
| `Quantity` | Decimal |  | Number of units; FlowField, not in SQL, calculated from Time Sheet Detail |
| `Posted Quantity` | Decimal |  | Quantity posted; FlowField, not in SQL, calculated from Time Sheet Posting Entry |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Time Sheet Comment Line |
| `Status Filter` | Enum |  | Filter on status (0 Open, 1 Submitted, 2 Rejected, 3 Approved); FlowFilter, not in SQL |
| `Job No. Filter` | Code | 20 | Filter on project number; FlowFilter, not in SQL |
| `Job Task No. Filter` | Code | 20 | Filter on project task number; FlowFilter, not in SQL |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Posted Filter` | Boolean |  | Filter on posted records; FlowFilter, not in SQL |
| `Type Filter` | Enum |  | Filter on type (0 blank, 1 Resource, 2 Project, 3 Service, 4 Absence, 5 Assembly Order); FlowFilter, not in SQL |
| `Quantity Open` | Decimal |  | Open quantity; FlowField, not in SQL, calculated from Time Sheet Detail |
| `Quantity Submitted` | Decimal |  | Quantity sent; FlowField, not in SQL, calculated from Time Sheet Detail |
| `Quantity Approved` | Decimal |  | Approved quantity; FlowField, not in SQL, calculated from Time Sheet Detail |
| `Quantity Rejected` | Decimal |  | Rejected quantity; FlowField, not in SQL, calculated from Time Sheet Detail |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Resource No.` | [`Resource`](#resource) | Matches No. |
| `Owner User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Approver User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |

## Time Sheet Line

Time sheet lines

> Table number 951. SQL name: `[COMPANY NAME$Time Sheet Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Time Sheet Line]` in NAV (if that version has it).

**Primary key:** `Time Sheet No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Time Sheet No.` | Code | 20 | Time sheet it was registered on |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Time Sheet Starting Date` | Date |  | Time sheet starting date |
| `Type` | Enum |  | Kind of record (0 blank, 1 Resource, 2 Project, 3 Service, 4 Absence, 5 Assembly Order) |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Cause of Absence Code` | Code | 10 | Reason for the absence |
| `Description` | Text | 100 | Text that describes the record |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Approver ID` | Code | 50 | User who has to approve it |
| `Service Order No.` | Code | 20 | Service order it belongs to |
| `Service Order Line No.` | Integer |  | Line number of the service order |
| `Total Quantity` | Decimal |  | Total quantity; FlowField, not in SQL, calculated from Time Sheet Detail |
| `Chargeable` | Boolean |  | Chargeable |
| `Assembly Order No.` | Code | 20 | Assembly order it belongs to |
| `Assembly Order Line No.` | Integer |  | Line number of the assembly order |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Submitted, 2 Rejected, 3 Approved) |
| `Approved By` | Code | 50 | User who approved it |
| `Approval Date` | Date |  | Date approved |
| `Posted` | Boolean |  | The record has been posted |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Time Sheet Comment Line |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job Id` | Guid |  | SystemId of the project |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Time Sheet No.` | [`Time Sheet Header`](#time-sheet-header) | Matches No. |
| `Job No.` | [`Job`](#job) | Matches No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Cause of Absence Code` | [`Cause of Absence`](14-insan-kaynaklari.md#cause-of-absence) | Matches Code |
| `Work Type Code` | [`Work Type`](#work-type) | Matches Code |
| `Approver ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Service Order No.` | [`Service Header`](15-servis.md#service-header) | Matches No.; when Posted = false |
| `Assembly Order No.` | [`Assembly Header`](10-uretim.md#assembly-header) | Matches No.; when Posted = false |
| `Approved By` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Job Id` | [`Job`](#job) | Matches SystemId |

## Time Sheet Detail

Daily hours on time sheets

> Table number 952. SQL name: `[COMPANY NAME$Time Sheet Detail$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Time Sheet Detail]` in NAV (if that version has it).

**Primary key:** `Time Sheet No., Time Sheet Line No., Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Time Sheet No.` | Code | 20 | Time sheet it was registered on |
| `Time Sheet Line No.` | Integer |  | Line on the time sheet |
| `Date` | Date |  | Date of the record |
| `Type` | Enum |  | Kind of record (0 blank, 1 Resource, 2 Project, 3 Service, 4 Absence, 5 Assembly Order) |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Cause of Absence Code` | Code | 10 | Reason for the absence |
| `Quantity` | Decimal |  | Number of units |
| `Posted Quantity` | Decimal |  | Quantity posted |
| `Assembly Order No.` | Code | 20 | Assembly order it belongs to |
| `Assembly Order Line No.` | Integer |  | Line number of the assembly order |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Submitted, 2 Rejected, 3 Approved) |
| `Posted` | Boolean |  | The record has been posted |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Last Modified DateTime` | DateTime |  | Date and time last changed |
| `Job Id` | Guid |  | SystemId of the project |
| `Service Order No.` | Code | 20 | Service order it belongs to |
| `Service Order Line No.` | Integer |  | Line number of the service order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Time Sheet No.` | [`Time Sheet Header`](#time-sheet-header) | Matches No. |
| `Resource No.` | [`Resource`](#resource) | Matches No. |
| `Job No.` | [`Job`](#job) | Matches No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Cause of Absence Code` | [`Cause of Absence`](14-insan-kaynaklari.md#cause-of-absence) | Matches Code |
| `Assembly Order No.` | [`Assembly Header`](10-uretim.md#assembly-header) | Matches No.; when Posted = false |
| `Job Id` | [`Job`](#job) | Matches SystemId |
| `Service Order No.` | [`Service Header`](15-servis.md#service-header) | Matches No.; when Posted = false |

## Time Sheet Posting Entry

Hours posted from time sheets

> Table number 958. SQL name: `[COMPANY NAME$Time Sheet Posting Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Time Sheet Posting Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Time Sheet No.` | Code | 20 | Time sheet it was registered on |
| `Time Sheet Line No.` | Integer |  | Line on the time sheet |
| `Time Sheet Date` | Date |  | Day on the time sheet |
| `Quantity` | Decimal |  | Number of units |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Time Sheet No.` | [`Time Sheet Header`](#time-sheet-header) | Matches No. |

## Time Sheet Header Archive

Archived time sheet headers

> Table number 954. SQL name: `[COMPANY NAME$Time Sheet Header Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Time Sheet Header Archive]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Owner User ID` | Code | 50 | User who owns it |
| `Approver User ID` | Code | 50 | User who has to approve it |
| `Description` | Text | 100 | Text that describes the record |
| `Unit of Measure` | Code | 10 | Unit the quantity is in; FlowField, not in SQL, calculated from Resource |
| `Quantity` | Decimal |  | Number of units; FlowField, not in SQL, calculated from Time Sheet Detail Archive |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Time Sheet Comment Line |
| `Status Filter` | Enum |  | Filter on status (0 Open, 1 Submitted, 2 Rejected, 3 Approved); FlowFilter, not in SQL |
| `Job No. Filter` | Code | 20 | Filter on project number; FlowFilter, not in SQL |
| `Job Task No. Filter` | Code | 20 | Filter on project task number; FlowFilter, not in SQL |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Posted Filter` | Boolean |  | Filter on posted records; FlowFilter, not in SQL |
| `Type Filter` | Enum |  | Filter on type (0 blank, 1 Resource, 2 Project, 3 Service, 4 Absence, 5 Assembly Order); FlowFilter, not in SQL |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Resource No.` | [`Resource`](#resource) | Matches No. |
| `Owner User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Approver User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |

## Time Sheet Line Archive

Archived time sheet lines

> Table number 955. SQL name: `[COMPANY NAME$Time Sheet Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Time Sheet Line Archive]` in NAV (if that version has it).

**Primary key:** `Time Sheet No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Time Sheet No.` | Code | 20 | Time sheet it was registered on |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Time Sheet Starting Date` | Date |  | Time sheet starting date |
| `Type` | Enum |  | Kind of record (0 blank, 1 Resource, 2 Project, 3 Service, 4 Absence, 5 Assembly Order) |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Cause of Absence Code` | Code | 10 | Reason for the absence |
| `Description` | Text | 100 | Text that describes the record |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Approver ID` | Code | 50 | User who has to approve it |
| `Service Order No.` | Code | 20 | Service order it belongs to |
| `Total Quantity` | Decimal |  | Total quantity; FlowField, not in SQL, calculated from Time Sheet Detail Archive |
| `Chargeable` | Boolean |  | Chargeable |
| `Assembly Order No.` | Code | 20 | Assembly order it belongs to |
| `Assembly Order Line No.` | Integer |  | Line number of the assembly order |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Submitted, 2 Rejected, 3 Approved) |
| `Approved By` | Code | 50 | User who approved it |
| `Approval Date` | Date |  | Date approved |
| `Posted` | Boolean |  | The record has been posted |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Time Sheet Comment Line |
| `Service Order Line No.` | Integer |  | Line number of the service order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Time Sheet No.` | [`Time Sheet Header Archive`](#time-sheet-header-archive) | Matches No. |
| `Job No.` | [`Job`](#job) | Matches No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Cause of Absence Code` | [`Cause of Absence`](14-insan-kaynaklari.md#cause-of-absence) | Matches Code |
| `Work Type Code` | [`Work Type`](#work-type) | Matches Code |
| `Approver ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `Service Order No.` | [`Service Header`](15-servis.md#service-header) | Matches No.; when Posted = false |
| `Assembly Order No.` | [`Assembly Header`](10-uretim.md#assembly-header) | Matches No.; when Posted = false |
| `Approved By` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |

## Job Assigned Resource

Resources assigned to a project

> Table number 1008. SQL name: `[COMPANY NAME$Job Assigned Resource$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Assigned Resource]` in NAV (if that version has it).

**Primary key:** `Job No., Job Task No., Resource No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Resource Name` | Text | 100 | Resource name; FlowField, not in SQL, calculated from Resource |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job`](#job) | Matches No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Resource No.` | [`Resource`](#resource) | Matches No. |

## Job Assigned Resource Archive

Resources assigned to an archived project

> Table number 5140. SQL name: `[COMPANY NAME$Job Assigned Resource Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Assigned Resource Archive]` in NAV (if that version has it).

**Primary key:** `Job No., Job Task No., Resource No., Version No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Resource Name` | Text | 100 | Resource name; FlowField, not in SQL, calculated from Resource |
| `Version No.` | Integer |  | Number of the archived version |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job Archive`](#job-archive) | Matches the key |
| `Resource No.` | [`Resource`](#resource) | Matches No. |

## Job WIP Warning

Warnings from the WIP calculation

> Table number 1007. SQL name: `[COMPANY NAME$Job WIP Warning$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job WIP Warning]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job WIP Total Entry No.` | Integer |  | Entry number of the WIP total |
| `Warning Message` | Text | 250 | Warning text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job`](#job) | Matches No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No. |
| `Job WIP Total Entry No.` | [`Job WIP Total`](#job-wip-total) | Matches Entry No. |

## Job Entry No.

Last project ledger entry number

> Table number 1015. SQL name: `[COMPANY NAME$Job Entry No_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Entry No_]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Entry No.` | Integer |  | Running number that identifies the entry |

## Job Journal Quantity

Quantities by unit of measure in the project journal reconciliation

> Table number 278. SQL name: `[COMPANY NAME$Job Journal Quantity$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Journal Quantity]` in NAV (if that version has it).

**Primary key:** `Is Total, Unit of Measure Code, Line Type, Work Type Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Is Total` | Boolean |  | Whether it is a total line |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Line Type` | Option |  | Line type (0 blank, 1 Total) |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Quantity` | Decimal |  | Number of units |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Work Type Code` | [`Work Type`](#work-type) | Matches Code |

## Job Planning Line - Calendar

Calendar invitations sent for a planning line

> Table number 1034. SQL name: `[COMPANY NAME$Job Planning Line - Calendar$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Planning Line - Calendar]` in NAV (if that version has it).

**Primary key:** `Job No., Job Task No., Planning Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Planning Line No.` | Integer |  | Planning line number |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Planning Date` | Date |  | Planning date |
| `Quantity` | Decimal |  | Number of units |
| `Description` | Text | 100 | Text that describes the record |
| `UID` | Guid |  | Calendar invitation ID |
| `Sequence` | Integer |  | Position in the order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job Planning Line`](#job-planning-line) | Matches Job No. |
| `Job Task No.` | [`Job Planning Line`](#job-planning-line) | Matches Job Task No. |
| `Planning Line No.` | [`Job Planning Line`](#job-planning-line) | Matches Line No. |
| `Resource No.` | [`Resource`](#resource) | Matches No. |

## Job Resource Price

Project-specific resource prices in the old pricing structure

> Table number 1012. SQL name: `[COMPANY NAME$Job Resource Price$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Resource Price]` in NAV (if that version has it).

**Primary key:** `Job No., Job Task No., Type, Code, Work Type Code, Currency Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Type` | Option |  | Kind of record (0 Resource, 1 Group(Resource), 2 All) |
| `Code` | Code | 20 | Short code that identifies the record |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Unit Price` | Decimal |  | Unit sales price |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Unit Cost Factor` | Decimal |  | Unit cost factor |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Description` | Text | 100 | Text that describes the record |
| `Apply Job Price` | Boolean |  | Apply the project price |
| `Apply Job Discount` | Boolean |  | Apply the project discount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job`](#job) | Matches No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Code` | [`Resource`](#resource) | Matches No.; when Type = Resource |
| `Code` | [`Resource Group`](#resource-group) | Matches No.; when Type = Group(Resource) |
| `Work Type Code` | [`Work Type`](#work-type) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Job Item Price

Project-specific item prices in the old pricing structure

> Table number 1013. SQL name: `[COMPANY NAME$Job Item Price$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Item Price]` in NAV (if that version has it).

**Primary key:** `Job No., Job Task No., Item No., Variant Code, Unit of Measure Code, Currency Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Item No.` | Code | 20 | Number of the item card |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Unit Price` | Decimal |  | Unit sales price |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Unit Cost Factor` | Decimal |  | Unit cost factor |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Description` | Text | 100 | Text that describes the record; FlowField, not in SQL, calculated from Item |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Apply Job Price` | Boolean |  | Apply the project price |
| `Apply Job Discount` | Boolean |  | Apply the project discount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job`](#job) | Matches No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |

## Job G/L Account Price

Project-specific G/L account prices in the old pricing structure

> Table number 1014. SQL name: `[COMPANY NAME$Job G_L Account Price$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job G_L Account Price]` in NAV (if that version has it).

**Primary key:** `Job No., Job Task No., G/L Account No., Currency Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Unit Price` | Decimal |  | Unit sales price |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Unit Cost Factor` | Decimal |  | Unit cost factor |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Description` | Text | 100 | Text that describes the record; FlowField, not in SQL, calculated from G/L Account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job No.` | [`Job`](#job) | Matches No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Res. Journal Batch

Resource journal batches

> Table number 236. SQL name: `[COMPANY NAME$Res_ Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Res_ Journal Batch]` in NAV (if that version has it).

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
| `Recurring` | Boolean |  | Recurring or duplicate; FlowField, not in SQL, calculated from Res. Journal Template |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Res. Journal Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Res. Journal Template`](#res-journal-template) | Matches Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Res. Journal Template

Resource journal templates

> Table number 206. SQL name: `[COMPANY NAME$Res_ Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Res_ Journal Template]` in NAV (if that version has it).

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

## Resource Cost

Resource costs in the old pricing structure

> Table number 202. SQL name: `[COMPANY NAME$Resource Cost$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Resource Cost]` in NAV (if that version has it).

**Primary key:** `Type, Code, Work Type Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Option |  | Kind of record (0 Resource, 1 Group(Resource), 2 All) |
| `Code` | Code | 20 | Short code that identifies the record |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Cost Type` | Option |  | Cost type (0 Fixed, 1 % Extra, 2 LCY Extra) |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Unit Cost` | Decimal |  | Cost of one unit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`Resource`](#resource) | Matches No.; when Type = Resource |
| `Code` | [`Resource Group`](#resource-group) | Matches No.; when Type = Group(Resource) |
| `Work Type Code` | [`Work Type`](#work-type) | Matches Code |

## Resource Price

Resource prices in the old pricing structure

> Table number 201. SQL name: `[COMPANY NAME$Resource Price$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Resource Price]` in NAV (if that version has it).

**Primary key:** `Type, Code, Work Type Code, Currency Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Option |  | Kind of record (0 Resource, 1 Group(Resource), 2 All) |
| `Code` | Code | 20 | Short code that identifies the record |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Unit Price` | Decimal |  | Unit sales price |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`Resource`](#resource) | Matches No.; when Type = Resource |
| `Code` | [`Resource Group`](#resource-group) | Matches No.; when Type = Group(Resource) |
| `Work Type Code` | [`Work Type`](#work-type) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Resource Price Change

Lines for changing resource prices in bulk

> Table number 335. SQL name: `[COMPANY NAME$Resource Price Change$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Resource Price Change]` in NAV (if that version has it).

**Primary key:** `Type, Code, Work Type Code, Currency Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Option |  | Kind of record (0 Resource, 1 Group(Resource), 2 All) |
| `Code` | Code | 20 | Short code that identifies the record |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Current Unit Price` | Decimal |  | Current unit price |
| `New Unit Price` | Decimal |  | New unit price |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`Resource`](#resource) | Matches No.; when Type = Resource |
| `Code` | [`Resource Group`](#resource-group) | Matches No.; when Type = Group(Resource) |
| `Work Type Code` | [`Work Type`](#work-type) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Time Sheet Comment Line

Comments on time sheets

> Table number 953. SQL name: `[COMPANY NAME$Time Sheet Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Time Sheet Comment Line]` in NAV (if that version has it).

**Primary key:** `No., Time Sheet Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Time Sheet Line No.` | Integer |  | Line on the time sheet |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

## Time Sheet Detail Archive

Daily hours of archived time sheets

> Table number 956. SQL name: `[COMPANY NAME$Time Sheet Detail Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Time Sheet Detail Archive]` in NAV (if that version has it).

**Primary key:** `Time Sheet No., Time Sheet Line No., Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Time Sheet No.` | Code | 20 | Time sheet it was registered on |
| `Time Sheet Line No.` | Integer |  | Line on the time sheet |
| `Date` | Date |  | Date of the record |
| `Type` | Enum |  | Kind of record (0 blank, 1 Resource, 2 Project, 3 Service, 4 Absence, 5 Assembly Order) |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Cause of Absence Code` | Code | 10 | Reason for the absence |
| `Quantity` | Decimal |  | Number of units |
| `Posted Quantity` | Decimal |  | Quantity posted |
| `Assembly Order No.` | Code | 20 | Assembly order it belongs to |
| `Assembly Order Line No.` | Integer |  | Line number of the assembly order |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Submitted, 2 Rejected, 3 Approved) |
| `Posted` | Boolean |  | The record has been posted |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Service Order No.` | Code | 20 | Service order it belongs to |
| `Service Order Line No.` | Integer |  | Line number of the service order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Time Sheet No.` | [`Time Sheet Header Archive`](#time-sheet-header-archive) | Matches No. |
| `Resource No.` | [`Resource`](#resource) | Matches No. |
| `Job No.` | [`Job`](#job) | Matches No. |
| `Job Task No.` | [`Job Task`](#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Cause of Absence Code` | [`Cause of Absence`](14-insan-kaynaklari.md#cause-of-absence) | Matches Code |
| `Assembly Order No.` | [`Assembly Header`](10-uretim.md#assembly-header) | Matches No.; when Posted = false |
| `Service Order No.` | [`Service Header`](15-servis.md#service-header) | Matches No.; when Posted = false |

## Time Sheet Cmt. Line Archive

Comments on archived time sheets

> Table number 957. SQL name: `[COMPANY NAME$Time Sheet Cmt_ Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Time Sheet Cmt_ Line Archive]` in NAV (if that version has it).

**Primary key:** `No., Time Sheet Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Time Sheet Line No.` | Integer |  | Line on the time sheet |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

## User Time Register

Daily time users spend in the program

> Table number 51. SQL name: `[COMPANY NAME$User Time Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$User Time Register]` in NAV (if that version has it).

**Primary key:** `User ID, Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Date` | Date |  | Date of the record |
| `Minutes` | Decimal |  | Minutes worked |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
