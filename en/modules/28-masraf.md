# Employee Expenses

[← Home](../README.md) · [Türkçe](../../moduller/28-masraf.md) · 52 tables

| Table | Description |
|---|---|
| [`Expense`](#expense) | Individual expenses of employees |
| [`Expense Itemization`](#expense-itemization) | Itemization of an expense (hotel, meals and so on) |
| [`Expense VAT Specification`](#expense-vat-specification) | VAT breakdown of an expense receipt |
| [`Expense Participant`](#expense-participant) | Participants of an expense (entertainment) |
| [`Expense Per Diem`](#expense-per-diem) | Daily per diem lines of an expense |
| [`Expense Vendor`](#expense-vendor) | Merchants found on expenses |
| [`Expense Policy Evaluation`](#expense-policy-evaluation) | Results of checking expenses against company policies |
| [`Expense Rule Violation`](#expense-rule-violation) | Rule violations of an expense |
| [`Expense Report Header`](#expense-report-header) | Open expense report headers |
| [`Expense Report Line`](#expense-report-line) | Open expense report lines |
| [`Expense Report Line Item`](#expense-report-line-item) | Itemization of an expense report line |
| [`Expense Report Line VAT Spec.`](#expense-report-line-vat-spec) | VAT breakdown of an expense report line |
| [`Expense Report Line Particip.`](#expense-report-line-particip) | Participants of an expense report line |
| [`Expense Report Line Per Diem`](#expense-report-line-per-diem) | Per diem days of an expense report line |
| [`Expense Report Comment Line`](#expense-report-comment-line) | Comments on expense reports |
| [`Expense Report Rule Violation`](#expense-report-rule-violation) | Rule violations of an expense report |
| [`Exp. Report Change Log Entry`](#exp-report-change-log-entry) | Changes made to expense reports |
| [`Posted Expense Report Header`](#posted-expense-report-header) | Posted expense report headers |
| [`Posted Expense Report Line`](#posted-expense-report-line) | Posted expense report lines |
| [`Posted Exp. Rep. Line Item`](#posted-exp-rep-line-item) | Itemization of a posted expense line |
| [`Posted Exp. Rep. Line VAT Spec`](#posted-exp-rep-line-vat-spec) | VAT breakdown of a posted expense line |
| [`Posted Exp. Rep. Line Particip`](#posted-exp-rep-line-particip) | Participants of a posted expense line |
| [`Posted Exp. Rep. Line Per Diem`](#posted-exp-rep-line-per-diem) | Per diem days of a posted expense line |
| [`Posted Exp. Policy Evaluation`](#posted-exp-policy-evaluation) | Policy evaluation results of posted expenses |
| [`Expense Ledger Entry`](#expense-ledger-entry) | Expense ledger entries |
| [`Expense User`](#expense-user) | Users who can enter expenses |
| [`Traveler`](#traveler) | Travelers |
| [`Expense Team`](#expense-team) | Expense teams |
| [`Expense Category`](#expense-category) | Expense categories |
| [`Expense Subcategory`](#expense-subcategory) | Expense subcategories |
| [`Expense Group`](#expense-group) | Expense groups |
| [`Expense Location`](#expense-location) | Expense locations (for per diems) |
| [`Expense Posting Group`](#expense-posting-group) | Expense posting groups |
| [`Expense Payment Method`](#expense-payment-method) | Payment methods for expenses |
| [`Expense Vehicle Type`](#expense-vehicle-type) | Vehicle types for mileage expenses |
| [`Mileage Rate Setup`](#mileage-rate-setup) | Mileage rates by vehicle type |
| [`Expense Policy`](#expense-policy) | Expense policies written as text |
| [`Expense Rule Header`](#expense-rule-header) | Expense rules (limits, required information) |
| [`Expense Rule Condition`](#expense-rule-condition) | Conditions of an expense rule |
| [`Expense Approval Setup`](#expense-approval-setup) | Approvers of expenses |
| [`Expense Alternate Approver`](#expense-alternate-approver) | Alternate approvers |
| [`Expense Agent Setup`](#expense-agent-setup) | Expense management setup (single row) |
| [`EA Corp Card`](#ea-corp-card) | Corporate credit cards |
| [`EA Corp Card Provider`](#ea-corp-card-provider) | Card providers (banks) |
| [`EA Corp Card Statement`](#ea-corp-card-statement) | Imported card statements |
| [`EA Corp Card Trans`](#ea-corp-card-trans) | Card transactions |
| [`EA Corp Card Trans Detail`](#ea-corp-card-trans-detail) | Breakdown of card transactions |
| [`EA Corp Card Settlement`](#ea-corp-card-settlement) | Settlement of card balances |
| [`EA Corp Card Settlement Line`](#ea-corp-card-settlement-line) | Statements covered by a card settlement |
| [`EA Corp Card Exception`](#ea-corp-card-exception) | Problems with card transactions |
| [`EA Corp Card MCC Map`](#ea-corp-card-mcc-map) | Mapping of merchant category codes to expense categories |
| [`EA Corp Card Merchant Rule`](#ea-corp-card-merchant-rule) | Expense category rules by merchant name |

## Expense

Individual expenses of employees

> Table number 6900. SQL name: `[COMPANY NAME$Expense$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Expense User No.` | Code | 20 | Number of the user who incurred the expense |
| `Expense Report No.` | Code | 20 | Expense report it is included in |
| `Expense Category` | Code | 20 | Category of the expense, such as travel |
| `Expense Ext. Doc. No.` | Code | 30 | Receipt or invoice number |
| `Expense Subcategory` | Code | 20 | Expense subcategory |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Released, 2 Pending Approval, 3 Submitted) |
| `Description` | Text | 100 | Text that describes the record |
| `Justification` | Text | 100 | Justification |
| `Expense Date` | Date |  | Date of the expense |
| `Expense Time` | Time |  | Time of the expense |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Merchant Name` | Text | 100 | Merchant name |
| `Receipt Attached` | Boolean |  | Receipt is attached |
| `Receipt Entry` | Integer |  | Entry number of the receipt |
| `Extraction Confidence` | Integer |  | Confidence of the data read from the receipt |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Refundable` | Boolean |  | Can be paid back |
| `Billable` | Boolean |  | Can be billed to the customer |
| `Billable to Customer` | Code | 20 | Customer to bill |
| `Expense Location` | Code | 30 | Place that decides the per diem rates |
| `Starting Date and Time` | DateTime |  | Start date and time |
| `Ending Date and Time` | DateTime |  | End date and time |
| `Non-Refundable Amount` | Decimal |  | Non-refundable amount |
| `Mileage` | Decimal |  | Distance traveled |
| `Starting Point` | Text | 2048 | Starting point |
| `Ending Point` | Text | 2048 | End point |
| `Round Trip` | Boolean |  | Round trip |
| `Reimbursable Amount` | Decimal |  | Amount to reimburse |
| `Reimbursable Amount (LCY)` | Decimal |  | Amount to reimburse, in local currency |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Credit Card Feed No.` | Integer |  | Number of the credit card entry |
| `Corporate Card Id` | Code | 50 | Corporate card ID |
| `Card Expense Awaiting Report` | Boolean |  | Card expense is waiting for a report; FlowField, not in SQL, calculated from Expense |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Applied Rule Id` | Guid |  | Rule applied |
| `Created By` | Code | 50 | User who created it; to be removed |
| `Reimbursement Type` | Enum |  | Reimbursement type (0 blank, 1 Company Paid, 2 Employee Paid, 3 Company Credit Card) |
| `Rule Violations` | Boolean |  | Number of rule violations; FlowField, not in SQL, calculated from Expense Rule Violation |
| `Expense Detail Required` | Enum |  | Detail is mandatory (0 None, 1 Itemize, 2 Participants, 3 Per Diem, 4 Mileage) |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Refundable Amount` | Decimal |  | Refundable amount |
| `Refundable Amount (LCY)` | Decimal |  | Refundable amount, in local currency |
| `Posted Expense Report No.` | Code | 20 | Posted expense report number |
| `Non-Refundable Amount (LCY)` | Decimal |  | Non-refundable amount, in local currency |
| `Created Date-Time` | DateTime |  | Date and time created |
| `Created By Exp. User Id` | Guid |  | Expense user who created it |
| `Modified By Exp. User Id` | Guid |  | Expense user who made the change |
| `Merchant Registration No.` | Text | 50 | Registration number of the merchant |
| `Merchant VAT Registration No.` | Text | 20 | VAT registration number of the merchant |
| `Expense Vendor No.` | Code | 20 | Expense vendor number |
| `Vehicle Type` | Code | 20 | Vehicle type |
| `Source` | Enum |  | Where the data comes from (0 Manual, 1 Corporate Card) |
| `No Receipt Type` | Enum |  | Type of the expense without a receipt (0 blank, 1 Lost Receipt, 2 Receipt not needed) |
| `No Receipt Reason` | Text | 250 | Reason there is no receipt |
| `No Receipt Declaration ID` | Guid |  | Number of the no-receipt declaration |
| `Compliance Status` | Enum |  | Compliance status (0 Not Evaluated, 1 Compliant, 2 Non-Compliant) |
| `No Receipt Generated At` | DateTime |  | Time the statement that there is no receipt was created |
| `No Receipt Generated By` | Code | 50 | User who created the statement that there is no receipt |
| `Start Time Zone` | Text | 180 | Time zone of the start time |
| `End Time Zone` | Text | 180 | Time zone of the end time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense User No.` | [`Expense User`](#expense-user) | Matches No. |
| `Expense Report No.` | [`Expense Report Header`](#expense-report-header) | Matches No. |
| `Expense Category` | [`Expense Category`](#expense-category) | Matches Code |
| `Expense Subcategory` | [`Expense Subcategory`](#expense-subcategory) | Matches Code; Expense Category Code = Expense Category |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Payment Method Code` | [`Expense Payment Method`](#expense-payment-method) | Matches Code |
| `Billable to Customer` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Expense Location` | [`Expense Location`](#expense-location) | Matches No. |
| `Corporate Card Id` | [`EA Corp Card`](#ea-corp-card) | Matches Card Id |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Created By` | [`User`](30-platform.md#user) | Matches User Name |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Posted Expense Report No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | Matches No. |
| `Expense Vendor No.` | [`Expense Vendor`](#expense-vendor) | Matches No. |
| `Vehicle Type` | [`Expense Vehicle Type`](#expense-vehicle-type) | Matches Code |

## Expense Itemization

Itemization of an expense (hotel, meals and so on)

> Table number 6902. SQL name: `[COMPANY NAME$Expense Itemization$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Expense Subcategory Code` | Code | 20 | Subcategory of the expense |
| `Description` | Text | 100 | Text that describes the record |
| `Start Date` | Date |  | First day it is valid or takes place |
| `Quantity` | Decimal |  | Number of units |
| `Daily Rate` | Decimal |  | Daily rate |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Refundable` | Boolean |  | Can be paid back |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense No.` | [`Expense`](#expense) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Matches Code |

## Expense VAT Specification

VAT breakdown of an expense receipt

> Table number 6918. SQL name: `[COMPANY NAME$Expense VAT Specification$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `VAT %` | Decimal |  | VAT rate (%) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `VAT Amount (LCY)` | Decimal |  | VAT amount, in local currency |
| `VAT Base Amount (LCY)` | Decimal |  | VAT base amount, in local currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Expense Category` | Code | 20 | Category of the expense, such as travel |
| `Expense Subcategory` | Code | 20 | Expense subcategory |
| `Source` | Enum |  | Where the data comes from (0 Agent, 1 Manual, 2 Override) |
| `Confidence` | Decimal |  | Confidence of the data read |
| `Reasoning` | Blob |  | Justification |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense No.` | [`Expense`](#expense) | Matches No. |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Expense Category` | [`Expense Category`](#expense-category) | Matches Code |
| `Expense Subcategory` | [`Expense Subcategory`](#expense-subcategory) | Matches Code; Expense Category Code = Expense Category |

## Expense Participant

Participants of an expense (entertainment)

> Table number 6904. SQL name: `[COMPANY NAME$Expense Participant$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Expense Subcategory Code` | Code | 20 | Subcategory of the expense |
| `Participant Type` | Enum |  | Participant type (0 Employee, 1 External) |
| `Participant Employee No.` | Code | 20 | Employee number of the participant |
| `Participant Name` | Text | 100 | Name of the participant |
| `Participant Organization` | Text | 100 | Organization of the participant |
| `Participant Country/Region` | Code | 10 | Country of the participant |
| `Participant Title` | Text | 30 | Job title of the participant |
| `Participant Email` | Text | 80 | Email of the participant |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense No.` | [`Expense`](#expense) | Matches No. |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Matches Code |
| `Participant Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Participant Type = Employee |
| `Participant Country/Region` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## Expense Per Diem

Daily per diem lines of an expense

> Table number 6905. SQL name: `[COMPANY NAME$Expense Per Diem$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Expense Subcategory Code` | Code | 20 | Subcategory of the expense |
| `Expense Location` | Code | 30 | Place that decides the per diem rates |
| `Description` | Text | 100 | Text that describes the record |
| `Date` | Date |  | Date of the record |
| `Breakfast` | Boolean |  | Breakfast was provided |
| `Lunch` | Boolean |  | Lunch was provided |
| `Dinner` | Boolean |  | Dinner was provided |
| `Per Diem Amount` | Decimal |  | Per diem amount |
| `Original Per Diem Amount` | Decimal |  | Original per diem amount |
| `Breakfast Reduction Percent` | Decimal |  | Reduction for breakfast (%) |
| `Lunch Reduction Percent` | Decimal |  | Reduction for lunch (%) |
| `Dinner Reduction Percent` | Decimal |  | Reduction for dinner (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense No.` | [`Expense`](#expense) | Matches No. |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Matches Code |
| `Expense Location` | [`Expense Location`](#expense-location) | Matches No. |

## Expense Vendor

Merchants found on expenses

> Table number 6937. SQL name: `[COMPANY NAME$Expense Vendor$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Status` | Enum |  | Stage the record is in (0 Unmatched, 1 Matched, 2 Pending Approval, 3 Approved, 4 Rejected) |
| `Approval Date` | Date |  | Date approved |
| `Approved By` | Code | 50 | User who approved it |
| `Rejection Reason` | Text | 250 | Reason for the rejection |
| `Registration Number` | Text | 50 | Official registration number of the company |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Vendor No.` | Code | 20 | Number of the vendor card |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |

## Expense Policy Evaluation

Results of checking expenses against company policies

> Table number 7096. SQL name: `[COMPANY NAME$Expense Policy Evaluation$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Subject Type, Subject System Id, Policy System Id, Subject Version, Policy Version`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Subject System Id` | Guid |  | SystemId of the evaluated record |
| `Policy System Id` | Guid |  | SystemId of the policy |
| `Subject Version` | Integer |  | Version of the evaluated record |
| `Policy Version` | Integer |  | Version of the policy |
| `Subject Type` | Enum |  | Type of the evaluated record |
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Reason` | Text | 2048 | Explanation of why it happened |
| `Policy Text` | Text | 2048 | Text of the policy |
| `Evaluated At` | DateTime |  | Time of the evaluation |
| `Compliant` | Boolean |  | Compliant with the policy |
| `Is Current` | Boolean |  | Current result; FlowField, not in SQL, calculated from Expense Policy |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Policy System Id` | [`Expense Policy`](#expense-policy) | Matches SystemId |

## Expense Rule Violation

Rule violations of an expense

> Table number 6903. SQL name: `[COMPANY NAME$Expense Rule Violation$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 500 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense No.` | [`Expense`](#expense) | Matches No. |

## Expense Report Header

Open expense report headers

> Table number 6906. SQL name: `[COMPANY NAME$Expense Report Header$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Expense User No.` | Code | 20 | Number of the user who incurred the expense |
| `Expense User Name` | Text | 100 | Name of the expense user |
| `Expense Report Date` | Date |  | Expense report date |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Description` | Text | 100 | Text that describes the record |
| `Amount (LCY)` | Decimal |  | Amount, in local currency; FlowField, not in SQL, calculated from Expense Report Line |
| `Non-Refundable Amount (LCY)` | Decimal |  | Non-refundable amount, in local currency; FlowField, not in SQL, calculated from Expense Report Line |
| `Reimbursable Amount` | Decimal |  | Amount to reimburse; FlowField, not in SQL, calculated from Expense Report Line |
| `Reimbursable Amount (LCY)` | Decimal |  | Amount to reimburse, in local currency; FlowField, not in SQL, calculated from Expense Report Line |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Employee Posting Group` | Code | 20 | Group that decides the employee payables account |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Comment` | Boolean |  | Has comments |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Pending Approval, 2 Released, 3 Approved, 4 Rejected, 5 Processed for Payment, 6 Completed, 7 Interim Approved) |
| `Anti-Corruption Attestation` | Boolean |  | Anti-corruption attestation |
| `Anti-Corruption Description` | Text | 100 | Anti-corruption description |
| `Corrected` | Boolean |  | Corrected or adjusted |
| `Responsibility Center` | Code | 20 | Branch or unit responsible for the record |
| `Reimbursement Currency Code` | Code | 10 | Reimbursement currency code |
| `Corrected Document No.` | Code | 20 | Number of the corrected document |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `VAT Amount (LCY)` | Decimal |  | VAT amount, in local currency; FlowField, not in SQL, calculated from Expense Report Line |
| `Amount without VAT (LCY)` | Decimal |  | Amount excluding VAT, in local currency; FlowField, not in SQL, calculated from Expense Report Line |
| `Refundable Amount (LCY)` | Decimal |  | Refundable amount, in local currency; FlowField, not in SQL, calculated from Expense Report Line |
| `Refundable Amount` | Decimal |  | Refundable amount; FlowField, not in SQL, calculated from Expense Report Line |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Submission DateTime` | DateTime |  | Time it was sent for approval |
| `Approved/Rejected DateTime` | DateTime |  | Time it was approved or rejected |
| `Approved/Rejected By` | Code | 50 | Who approved or rejected it |
| `Approved/Rejected Exp.User No.` | Code | 50 | Number of the user who approved or rejected it |
| `Approved/Rejected Exp.UserName` | Text | 100 | Name of the user who approved or rejected it; FlowField, not in SQL, calculated from Expense User |
| `Approver Expense User No.` | Code | 20 | Number of the expense user who has to approve it |
| `Approver Expense User ID` | Code | 50 | Expense user who has to approve it |
| `Created By` | Code | 50 | User who created it |
| `Approver Comment` | Blob |  | Comment from the approver |
| `Submitter Comment` | Blob |  | Comment from the submitter |
| `Reimbursement Currency Factor` | Decimal |  | Reimbursement currency factor |
| `Pending Approval By` | Code | 20 | Person whose approval is awaited; FlowFilter, not in SQL; to be removed |
| `Submitter Expense User No.` | Code | 20 | Number of the submitting expense user |
| `Submitter Expense User ID` | Code | 50 | Expense user who submitted it |
| `Created By Exp. User Id` | Guid |  | Expense user who created it |
| `Modified By Exp. User Id` | Guid |  | Expense user who made the change |
| `Posting No.` | Code | 20 | Number of the posted document to be created |
| `Last Posting No.` | Code | 20 | Number of the last posted document |
| `Has VAT Specification` | Boolean |  | Has a VAT breakdown; FlowField, not in SQL, calculated from Expense Report Line VAT Spec. |
| `Approved Reclaim VAT (LCY)` | Decimal |  | VAT approved for reclaim, in local currency; FlowField, not in SQL, calculated from Expense Report Line VAT Spec. |
| `Final Approver No.` | Code | 20 | Number of the final approver |
| `Final Approver Name` | Text | 100 | Name of the final approver; FlowField, not in SQL, calculated from Expense User |
| `Interim Approver No.` | Code | 20 | Number of the interim approver |
| `Interim Approver Name` | Text | 100 | Name of the interim approver; FlowField, not in SQL, calculated from Expense User |
| `Alternate Approver No.` | Code | 20 | Number of the alternate approver |
| `Alternate Approver Name` | Text | 100 | Name of the alternate approver; FlowField, not in SQL, calculated from Expense User |
| `Primary Final Approver No.` | Code | 20 | Number of the original final approver |
| `Primary Interim Approver No.` | Code | 20 | Number of the original interim approver |
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Close` | Boolean |  | Close the spend request |
| `Travel Request SystemId` | Guid |  | SystemId of the travel request; FlowField, not in SQL, calculated from Spend Request |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense User No.` | [`Expense User`](#expense-user) | Matches No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Employee Posting Group` | [`Employee Posting Group`](14-insan-kaynaklari.md#employee-posting-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Reimbursement Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Approved/Rejected By` | [`User`](30-platform.md#user) | Matches User Name |
| `Approved/Rejected Exp.User No.` | [`Expense User`](#expense-user) | Matches No. |
| `Approver Expense User No.` | [`Expense User`](#expense-user) | Matches No. |
| `Approver Expense User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Created By` | [`User`](30-platform.md#user) | Matches User Name |
| `Submitter Expense User No.` | [`Expense User`](#expense-user) | Matches No. |
| `Submitter Expense User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Last Posting No.` | [`Expense Report Header`](#expense-report-header) | Matches No. |
| `Final Approver No.` | [`Expense User`](#expense-user) | Matches No. |
| `Interim Approver No.` | [`Expense User`](#expense-user) | Matches No. |
| `Alternate Approver No.` | [`Expense User`](#expense-user) | Matches No. |
| `Primary Final Approver No.` | [`Expense User`](#expense-user) | Matches No. |
| `Primary Interim Approver No.` | [`Expense User`](#expense-user) | Matches No. |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | Matches No. |

## Expense Report Line

Open expense report lines

> Table number 6907. SQL name: `[COMPANY NAME$Expense Report Line$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense User No.` | Code | 20 | Number of the user who incurred the expense |
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Expense Category` | Code | 20 | Category of the expense, such as travel |
| `Description` | Text | 100 | Text that describes the record |
| `Justification` | Text | 100 | Justification |
| `Additional Information` | Text | 100 | Extra information about the record |
| `Expense Date` | Date |  | Date of the expense |
| `Expense Currency Code` | Code | 10 | Currency code of the expense |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `VAT Liable` | Boolean |  | Subject to VAT |
| `Amount without VAT` | Decimal |  | Amount excluding VAT |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Merchant Name` | Text | 100 | Merchant name |
| `Reimbursement Type` | Enum |  | Reimbursement type (0 blank, 1 Company Paid, 2 Employee Paid, 3 Company Credit Card) |
| `Receipt Attached` | Boolean |  | Receipt is attached |
| `Receipt Entry` | Integer |  | Entry number of the receipt |
| `Account Type` | Enum |  | Account type (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Bank Account) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Refundable` | Boolean |  | Can be paid back |
| `Purchase Invoice` | Boolean |  | On purchase invoices |
| `Posted Purch. Invoice No.` | Code | 20 | Number of the posted purchase invoice |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Posted Date` | Date |  | Date posted |
| `Billable` | Boolean |  | Can be billed to the customer |
| `Billable to Customer` | Code | 20 | Customer to bill |
| `Expense Location` | Code | 20 | Place that decides the per diem rates |
| `Starting Date and Time` | DateTime |  | Start date and time |
| `Ending Date and Time` | DateTime |  | End date and time |
| `Non-Refundable Amount` | Decimal |  | Non-refundable amount |
| `Starting Point` | Text | 2048 | Starting point |
| `Ending Point` | Text | 2048 | End point |
| `Non-Refundable Amount (LCY)` | Decimal |  | Non-refundable amount, in local currency |
| `Reimbursable Amount` | Decimal |  | Amount to reimburse |
| `Reimbursable Amount (LCY)` | Decimal |  | Amount to reimburse, in local currency |
| `VAT Amount (LCY)` | Decimal |  | VAT amount, in local currency |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Expense Currency Factor` | Decimal |  | Exchange rate factor of the expense |
| `Expense Subcategory Code` | Code | 20 | Subcategory of the expense |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Expense Time` | Time |  | Time of the expense |
| `Itemized Amount` | Decimal |  | Itemized amount; FlowField, not in SQL, calculated from Expense Report Line Item |
| `Mileage` | Decimal |  | Distance traveled |
| `Round Trip` | Boolean |  | Round trip |
| `Vehicle Type` | Code | 20 | Vehicle type |
| `Credit Card Feed No.` | Integer |  | Number of the credit card entry |
| `Corporate Card Id` | Code | 50 | Corporate card ID |
| `Applied Rule Id` | Guid |  | Rule applied |
| `Amount without VAT (LCY)` | Decimal |  | Amount excluding VAT, in local currency |
| `Expense Detail Required` | Enum |  | Detail is mandatory (0 None, 1 Itemize, 2 Participants, 3 Per Diem, 4 Mileage) |
| `Rule Violations` | Boolean |  | Number of rule violations; FlowField, not in SQL, calculated from Expense Report Rule Violation |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `VAT %` | Decimal |  | VAT rate (%) |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `Calculated VAT Amount` | Decimal |  | Calculated VAT amount |
| `Expense Vendor No.` | Code | 20 | Expense vendor number |
| `Refundable Amount` | Decimal |  | Refundable amount |
| `Refundable Amount (LCY)` | Decimal |  | Refundable amount, in local currency |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Expense Ext. Doc. No.` | Code | 30 | Receipt or invoice number |
| `Merchant Registration No.` | Text | 50 | Registration number of the merchant |
| `Merchant VAT Registration No.` | Text | 20 | VAT registration number of the merchant |
| `Created By Exp. User Id` | Guid |  | Expense user who created it |
| `Modified By Exp. User Id` | Guid |  | Expense user who made the change |
| `User Confirmed` | Boolean |  | Confirmed by the user |
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Close` | Boolean |  | Close the spend request |
| `Policies Evaluated At` | DateTime |  | Time the policies were evaluated |
| `Policy Eval Version` | Integer |  | Version of the policy evaluation |
| `Evaluated Policy Version` | Integer |  | Version of the evaluated policy |
| `Has Policy Violation` | Boolean |  | Violates a policy; FlowField, not in SQL, calculated from Expense Policy Evaluation |
| `No Receipt Type` | Enum |  | Type of the expense without a receipt (0 blank, 1 Lost Receipt, 2 Receipt not needed) |
| `No Receipt Reason` | Text | 250 | Reason there is no receipt |
| `No Receipt Declaration ID` | Guid |  | Number of the no-receipt declaration |
| `Compliance Status` | Enum |  | Compliance status (0 Not Evaluated, 1 Compliant, 2 Non-Compliant) |
| `No Receipt Generated At` | DateTime |  | Time the statement that there is no receipt was created |
| `No Receipt Generated By` | Code | 50 | User who created the statement that there is no receipt |
| `Start Time Zone` | Text | 180 | Time zone of the start time |
| `End Time Zone` | Text | 180 | Time zone of the end time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense User No.` | [`Expense User`](#expense-user) | Matches No. |
| `Expense No.` | [`Expense`](#expense) | Matches No. |
| `Document No.` | [`Expense Report Header`](#expense-report-header) | Matches No. |
| `Expense Category` | [`Expense Category`](#expense-category) | Matches Code |
| `Expense Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Account No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Account Type = blank |
| `Account No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Account Type = Resource |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Account Type = Fixed Asset |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Account Type = Bank Account |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Account Type = G/L Account |
| `Account No.` | [`Item`](08-stok.md#item) | Matches No.; when Account Type = Item |
| `Account No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Account Type = Charge (Item) |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Payment Method Code` | [`Expense Payment Method`](#expense-payment-method) | Matches Code |
| `Posted Purch. Invoice No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | Matches No. |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Billable to Customer` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Expense Location` | [`Expense Location`](#expense-location) | Matches No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Vehicle Type` | [`Expense Vehicle Type`](#expense-vehicle-type) | Matches Code |
| `Corporate Card Id` | [`EA Corp Card`](#ea-corp-card) | Matches Card Id |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Expense Vendor No.` | [`Expense Vendor`](#expense-vendor) | Matches No. |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | Matches No. |

## Expense Report Line Item

Itemization of an expense report line

> Table number 6911. SQL name: `[COMPANY NAME$Expense Report Line Item$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense Report No., Expense Report Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense Report No.` | Code | 20 | Expense report it is included in |
| `Expense Report Line No.` | Integer |  | Line number of the expense report |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Expense Subcategory Code` | Code | 20 | Subcategory of the expense |
| `Description` | Text | 100 | Text that describes the record |
| `Start Date` | Date |  | First day it is valid or takes place |
| `Quantity` | Decimal |  | Number of units |
| `Daily Rate` | Decimal |  | Daily rate |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Refundable` | Boolean |  | Can be paid back |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Report No.` | [`Expense Report Header`](#expense-report-header) | Matches No. |
| `Expense Report Line No.` | [`Expense Report Line`](#expense-report-line) | Matches Line No.; Document No. = Expense Report No. |
| `Expense No.` | [`Expense`](#expense) | Matches No. |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Expense Report Line VAT Spec.

VAT breakdown of an expense report line

> Table number 6922. SQL name: `[COMPANY NAME$Expense Report Line VAT Spec_$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Document No., Document Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `VAT %` | Decimal |  | VAT rate (%) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `VAT Amount (LCY)` | Decimal |  | VAT amount, in local currency |
| `VAT Base Amount (LCY)` | Decimal |  | VAT base amount, in local currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Expense Category` | Code | 20 | Category of the expense, such as travel |
| `Expense Subcategory` | Code | 20 | Expense subcategory |
| `Reclaimable` | Boolean |  | VAT can be reclaimed |
| `Reclaim %` | Decimal |  | VAT reclaim percentage |
| `Reclaim Reason` | Text | 250 | Reason for the VAT reclaim |
| `Reclaim Approved` | Boolean |  | VAT reclaim is approved; to be removed |
| `Reclaim Approved By` | Code | 50 | User who approved the VAT reclaim |
| `Reclaim Approved At` | DateTime |  | Time the VAT reclaim was approved |
| `Reclaim Justification` | Blob |  | Justification for the VAT reclaim |
| `Reclaim VAT Amount` | Decimal |  | VAT amount to reclaim |
| `Reclaim VAT Amount (LCY)` | Decimal |  | VAT amount to reclaim, in local currency |
| `Source` | Enum |  | Where the data comes from (0 Agent, 1 Manual, 2 Override) |
| `Source Spec Line No.` | Integer |  | Line number in the source breakdown |
| `Confidence` | Decimal |  | Confidence of the data read |
| `Reclaim Status` | Enum |  | Status of the VAT reclaim (0 Pending, 1 Approved, 2 Rejected) |
| `VAT Base Amount (RCY)` | Decimal |  | VAT base amount, in reimbursement currency |
| `VAT Amount (RCY)` | Decimal |  | VAT amount, in reimbursement currency |
| `Amount (RCY)` | Decimal |  | Amount, in reimbursement currency |
| `Reclaim VAT Amount (RCY)` | Decimal |  | VAT amount to reclaim, in reimbursement currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Expense Report Header`](#expense-report-header) | Matches No. |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Expense Category` | [`Expense Category`](#expense-category) | Matches Code |
| `Expense Subcategory` | [`Expense Subcategory`](#expense-subcategory) | Matches Code; Expense Category Code = Expense Category |

## Expense Report Line Particip.

Participants of an expense report line

> Table number 6908. SQL name: `[COMPANY NAME$Expense Report Line Particip_$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense Report No., Expense Report Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense Report No.` | Code | 20 | Expense report it is included in |
| `Expense Report Line No.` | Integer |  | Line number of the expense report |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Expense Subcategory Code` | Code | 20 | Subcategory of the expense |
| `Participant Type` | Enum |  | Participant type (0 Employee, 1 External) |
| `Participant Employee No.` | Code | 20 | Employee number of the participant |
| `Participant Name` | Text | 100 | Name of the participant |
| `Participant Organization` | Text | 100 | Organization of the participant |
| `Participant Country/Region` | Code | 10 | Country of the participant |
| `Participant Title` | Text | 30 | Job title of the participant |
| `Participant Email` | Text | 80 | Email of the participant |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Report No.` | [`Expense Report Header`](#expense-report-header) | Matches No. |
| `Expense Report Line No.` | [`Expense Report Line`](#expense-report-line) | Matches Line No.; Document No. = Expense Report No. |
| `Expense No.` | [`Expense`](#expense) | Matches No. |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Matches Code |
| `Participant Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Participant Type = Employee |
| `Participant Country/Region` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## Expense Report Line Per Diem

Per diem days of an expense report line

> Table number 6909. SQL name: `[COMPANY NAME$Expense Report Line Per Diem$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense Report No., Expense Report Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense Report No.` | Code | 20 | Expense report it is included in |
| `Expense Report Line No.` | Integer |  | Line number of the expense report |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Expense Subcategory Code` | Code | 20 | Subcategory of the expense |
| `Expense Location` | Code | 30 | Place that decides the per diem rates |
| `Description` | Text | 100 | Text that describes the record |
| `Date` | Date |  | Date of the record |
| `Breakfast` | Boolean |  | Breakfast was provided |
| `Lunch` | Boolean |  | Lunch was provided |
| `Dinner` | Boolean |  | Dinner was provided |
| `Per Diem Amount` | Decimal |  | Per diem amount |
| `Original Per Diem Amount` | Decimal |  | Original per diem amount |
| `Breakfast Reduction Percent` | Decimal |  | Reduction for breakfast (%) |
| `Lunch Reduction Percent` | Decimal |  | Reduction for lunch (%) |
| `Dinner Reduction Percent` | Decimal |  | Reduction for dinner (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Report No.` | [`Expense Report Header`](#expense-report-header) | Matches No. |
| `Expense Report Line No.` | [`Expense Report Line`](#expense-report-line) | Matches Line No.; Document No. = Expense Report No. |
| `Expense No.` | [`Expense`](#expense) | Matches No. |

## Expense Report Comment Line

Comments on expense reports

> Table number 6901. SQL name: `[COMPANY NAME$Expense Report Comment Line$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Document Type, No., Document Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Expense Report, 1 Posted Expense Report) |
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Comment` | Text | 80 | Free text comment |
| `Document Line No.` | Integer |  | Line in the document it belongs to |

## Expense Report Rule Violation

Rule violations of an expense report

> Table number 6910. SQL name: `[COMPANY NAME$Expense Report Rule Violation$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense Report No., Report Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense Report No.` | Code | 20 | Expense report it is included in |
| `Report Line No.` | Integer |  | Report line number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 500 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Report No.` | [`Expense Report Header`](#expense-report-header) | Matches No. |

## Exp. Report Change Log Entry

Changes made to expense reports

> Table number 6944. SQL name: `[COMPANY NAME$Exp_ Report Change Log Entry$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | BigInteger |  | Running number that identifies the entry |
| `Source Table ID` | Integer |  | Number of the source table |
| `Source Record System ID` | Guid |  | SystemId of the source record |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Table ID` | Integer |  | Number of the table referred to |
| `Field No.` | Integer |  | Number of the field in its table |
| `Field Caption` | Text | 80 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Old Value` | Text | 2048 | Value before the change |
| `New Value` | Text | 2048 | Value after the change |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Source Record System ID` | [`Expense Report Header`](#expense-report-header) | Matches SystemId; when Source Table ID = Database :: Expense Report Header |
| `Source Record System ID` | [`Posted Expense Report Header`](#posted-expense-report-header) | Matches SystemId; when Source Table ID = Database :: Posted Expense Report Header |

## Posted Expense Report Header

Posted expense report headers

> Table number 6915. SQL name: `[COMPANY NAME$Posted Expense Report Header$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Expense User No.` | Code | 20 | Number of the user who incurred the expense |
| `Expense User Name` | Text | 100 | Name of the expense user |
| `Expense Report Date` | Date |  | Expense report date |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Description` | Text | 100 | Text that describes the record |
| `Amount (LCY)` | Decimal |  | Amount, in local currency; FlowField, not in SQL, calculated from Posted Expense Report Line |
| `Non-Refundable Amount (LCY)` | Decimal |  | Non-refundable amount, in local currency; FlowField, not in SQL, calculated from Posted Expense Report Line |
| `Reimbursable Amount` | Decimal |  | Amount to reimburse; FlowField, not in SQL, calculated from Posted Expense Report Line |
| `Reimbursable Amount (LCY)` | Decimal |  | Amount to reimburse, in local currency; FlowField, not in SQL, calculated from Posted Expense Report Line |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Employee Posting Group` | Code | 20 | Group that decides the employee payables account |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Comment` | Boolean |  | Has comments |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Pending Approval, 2 Released, 3 Approved, 4 Rejected, 5 Processed for Payment, 6 Completed, 7 Interim Approved) |
| `Anti-Corruption Attestation` | Boolean |  | Anti-corruption attestation |
| `Anti-Corruption Description` | Text | 100 | Anti-corruption description |
| `Corrected` | Boolean |  | Corrected or adjusted |
| `Responsibility Center` | Code | 20 | Branch or unit responsible for the record |
| `Reimbursement Currency Code` | Code | 10 | Reimbursement currency code |
| `Corrected Document No.` | Code | 20 | Number of the corrected document |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `VAT Amount (LCY)` | Decimal |  | VAT amount, in local currency; FlowField, not in SQL, calculated from Posted Expense Report Line |
| `Amount without VAT (LCY)` | Decimal |  | Amount excluding VAT, in local currency; FlowField, not in SQL, calculated from Posted Expense Report Line |
| `Refundable Amount (LCY)` | Decimal |  | Refundable amount, in local currency; FlowField, not in SQL, calculated from Posted Expense Report Line |
| `Refundable Amount` | Decimal |  | Refundable amount; FlowField, not in SQL, calculated from Posted Expense Report Line |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Submission DateTime` | DateTime |  | Time it was sent for approval |
| `Approved/Rejected DateTime` | DateTime |  | Time it was approved or rejected |
| `Approved/Rejected By` | Code | 50 | Who approved or rejected it |
| `Approver Expense User No.` | Code | 20 | Number of the expense user who has to approve it |
| `Approver Expense User ID` | Code | 50 | Expense user who has to approve it |
| `Created By` | Code | 50 | User who created it |
| `Reimbursement Currency Factor` | Decimal |  | Reimbursement currency factor |
| `Created By Exp. User Id` | Guid |  | Expense user who created it |
| `Modified By Exp. User Id` | Guid |  | Expense user who made the change |
| `Canceled` | Boolean |  | The document has been canceled |
| `Approved Reclaim VAT (LCY)` | Decimal |  | VAT approved for reclaim, in local currency; FlowField, not in SQL, calculated from Posted Exp. Rep. Line VAT Spec |
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Close` | Boolean |  | Close the spend request |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense User No.` | [`Expense User`](#expense-user) | Matches No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Employee Posting Group` | [`Employee Posting Group`](14-insan-kaynaklari.md#employee-posting-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Reimbursement Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Approved/Rejected By` | [`User`](30-platform.md#user) | Matches User Name |
| `Approver Expense User No.` | [`Expense User`](#expense-user) | Matches No. |
| `Approver Expense User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Created By` | [`User`](30-platform.md#user) | Matches User Name |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | Matches No. |

## Posted Expense Report Line

Posted expense report lines

> Table number 6916. SQL name: `[COMPANY NAME$Posted Expense Report Line$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense User No.` | Code | 20 | Number of the user who incurred the expense |
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Expense Category` | Code | 20 | Category of the expense, such as travel |
| `Description` | Text | 100 | Text that describes the record |
| `Justification` | Text | 100 | Justification |
| `Additional Information` | Text | 100 | Extra information about the record |
| `Expense Date` | Date |  | Date of the expense |
| `Expense Currency Code` | Code | 10 | Currency code of the expense |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `VAT Liable` | Boolean |  | Subject to VAT |
| `Amount without VAT` | Decimal |  | Amount excluding VAT |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Merchant Name` | Text | 100 | Merchant name |
| `Reimbursement Type` | Enum |  | Reimbursement type (0 blank, 1 Company Paid, 2 Employee Paid, 3 Company Credit Card) |
| `Receipt Attached` | Boolean |  | Receipt is attached |
| `Receipt Entry` | Integer |  | Entry number of the receipt |
| `Account Type` | Enum |  | Account type (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Bank Account) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Refundable` | Boolean |  | Can be paid back |
| `Purchase Invoice` | Boolean |  | On purchase invoices |
| `Posted Purch. Invoice No.` | Code | 20 | Number of the posted purchase invoice |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Posted Date` | Date |  | Date posted |
| `Billable` | Boolean |  | Can be billed to the customer |
| `Billable to Customer` | Code | 20 | Customer to bill |
| `Expense Location` | Code | 20 | Place that decides the per diem rates |
| `Starting Date and Time` | DateTime |  | Start date and time |
| `Ending Date and Time` | DateTime |  | End date and time |
| `Non-Refundable Amount` | Decimal |  | Non-refundable amount |
| `Starting Point` | Text | 2048 | Starting point |
| `Ending Point` | Text | 2048 | End point |
| `Non-Refundable Amount (LCY)` | Decimal |  | Non-refundable amount, in local currency |
| `Reimbursable Amount` | Decimal |  | Amount to reimburse |
| `Reimbursable Amount (LCY)` | Decimal |  | Amount to reimburse, in local currency |
| `VAT Amount (LCY)` | Decimal |  | VAT amount, in local currency |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Expense Currency Factor` | Decimal |  | Exchange rate factor of the expense |
| `Expense Subcategory Code` | Code | 20 | Subcategory of the expense |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Expense Time` | Time |  | Time of the expense |
| `Itemized Amount` | Decimal |  | Itemized amount; FlowField, not in SQL, calculated from Posted Exp. Rep. Line Item |
| `Mileage` | Decimal |  | Distance traveled |
| `Round Trip` | Boolean |  | Round trip |
| `Vehicle Type` | Code | 20 | Vehicle type |
| `Credit Card Feed No.` | Integer |  | Number of the credit card entry |
| `Corporate Card Id` | Code | 50 | Corporate card ID |
| `Card Payable Account No.` | Code | 20 | Account for card payables |
| `Card Liability Amount` | Decimal |  | Card liability amount |
| `Card Liability Amount (LCY)` | Decimal |  | Card liability amount, in local currency |
| `Card Liability Currency Code` | Code | 10 | Card liability currency |
| `Card Liability Currency Factor` | Decimal |  | Card liability currency factor |
| `Applied Rule Id` | Guid |  | Rule applied |
| `Amount without VAT (LCY)` | Decimal |  | Amount excluding VAT, in local currency |
| `Expense Detail Required` | Enum |  | Detail is mandatory (0 None, 1 Itemize, 2 Participants, 3 Per Diem, 4 Mileage) |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `VAT %` | Decimal |  | VAT rate (%) |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `Calculated VAT Amount` | Decimal |  | Calculated VAT amount |
| `Refundable Amount` | Decimal |  | Refundable amount |
| `Refundable Amount (LCY)` | Decimal |  | Refundable amount, in local currency |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Expense Ext. Doc. No.` | Code | 30 | Receipt or invoice number |
| `Merchant Registration No.` | Text | 50 | Registration number of the merchant |
| `Merchant VAT Registration No.` | Text | 20 | VAT registration number of the merchant |
| `Created By Exp. User Id` | Guid |  | Expense user who created it |
| `Modified By Exp. User Id` | Guid |  | Expense user who made the change |
| `Canceled` | Boolean |  | The document has been canceled; to be removed |
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Close` | Boolean |  | Close the spend request |
| `Policies Evaluated At` | DateTime |  | Time the policies were evaluated |
| `Policy Status At Posting` | Enum |  | Policy status at the time of posting (0 Not Evaluated, 1 Flagged, 2 Cleared, 3 Needs Recheck, 4 No Policies) |
| `No Receipt Type` | Enum |  | Type of the expense without a receipt (0 blank, 1 Lost Receipt, 2 Receipt not needed) |
| `No Receipt Reason` | Text | 250 | Reason there is no receipt |
| `No Receipt Declaration ID` | Guid |  | Number of the no-receipt declaration |
| `No Receipt Decl. Current` | Boolean |  | No-receipt declaration is current |
| `Compliance Status` | Enum |  | Compliance status (0 Not Evaluated, 1 Compliant, 2 Non-Compliant) |
| `Compliance Reason` | Text | 250 | Explanation of the compliance status |
| `No Receipt Generated At` | DateTime |  | Time the statement that there is no receipt was created |
| `No Receipt Generated By` | Code | 50 | User who created the statement that there is no receipt |
| `Start Time Zone` | Text | 180 | Time zone of the start time |
| `End Time Zone` | Text | 180 | Time zone of the end time |
| `Is Canceled` | Boolean |  | The document has been canceled |
| `Job Ledger Entry No.` | Integer |  | Project ledger entry number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense User No.` | [`Expense User`](#expense-user) | Matches No. |
| `Expense No.` | [`Expense`](#expense) | Matches No. |
| `Document No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | Matches No. |
| `Expense Category` | [`Expense Category`](#expense-category) | Matches Code |
| `Expense Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Account No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Account Type = blank |
| `Account No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Account Type = Resource |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Account Type = Fixed Asset |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Account Type = Bank Account |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Account Type = G/L Account |
| `Account No.` | [`Item`](08-stok.md#item) | Matches No.; when Account Type = Item |
| `Account No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Account Type = Charge (Item) |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Payment Method Code` | [`Expense Payment Method`](#expense-payment-method) | Matches Code |
| `Posted Purch. Invoice No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | Matches No. |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Billable to Customer` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Expense Location` | [`Expense Location`](#expense-location) | Matches No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Vehicle Type` | [`Expense Vehicle Type`](#expense-vehicle-type) | Matches Code |
| `Corporate Card Id` | [`EA Corp Card`](#ea-corp-card) | Matches Card Id |
| `Card Payable Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Card Liability Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | Matches No. |
| `Job Ledger Entry No.` | [`Job Ledger Entry`](12-proje-kaynak.md#job-ledger-entry) | Matches Entry No. |

## Posted Exp. Rep. Line Item

Itemization of a posted expense line

> Table number 6919. SQL name: `[COMPANY NAME$Posted Exp_ Rep_ Line Item$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense Report No., Expense Report Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense Report No.` | Code | 20 | Expense report it is included in |
| `Expense Report Line No.` | Integer |  | Line number of the expense report |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Expense Subcategory Code` | Code | 20 | Subcategory of the expense |
| `Description` | Text | 100 | Text that describes the record |
| `Start Date` | Date |  | First day it is valid or takes place |
| `Quantity` | Decimal |  | Number of units |
| `Daily Rate` | Decimal |  | Daily rate |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Refundable` | Boolean |  | Can be paid back |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Report No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | Matches No. |
| `Expense Report Line No.` | [`Posted Expense Report Line`](#posted-expense-report-line) | Matches Line No.; Document No. = Expense Report No. |
| `Expense No.` | [`Expense`](#expense) | Matches No. |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Posted Exp. Rep. Line VAT Spec

VAT breakdown of a posted expense line

> Table number 6934. SQL name: `[COMPANY NAME$Posted Exp_ Rep_ Line VAT Spec$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense Report No., Expense Report Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense Report No.` | Code | 20 | Expense report it is included in |
| `Expense Report Line No.` | Integer |  | Line number of the expense report |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `VAT %` | Decimal |  | VAT rate (%) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `VAT Amount (LCY)` | Decimal |  | VAT amount, in local currency |
| `VAT Base Amount (LCY)` | Decimal |  | VAT base amount, in local currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Expense Category` | Code | 20 | Category of the expense, such as travel |
| `Expense Subcategory` | Code | 20 | Expense subcategory |
| `Reclaimable` | Boolean |  | VAT can be reclaimed |
| `Reclaim %` | Decimal |  | VAT reclaim percentage |
| `Reclaim Reason` | Text | 250 | Reason for the VAT reclaim |
| `Reclaim Approved` | Boolean |  | VAT reclaim is approved; to be removed |
| `Reclaim Approved By` | Code | 50 | User who approved the VAT reclaim |
| `Reclaim Approved At` | DateTime |  | Time the VAT reclaim was approved |
| `Reclaim Justification` | Blob |  | Justification for the VAT reclaim |
| `Reclaim VAT Amount` | Decimal |  | VAT amount to reclaim |
| `Reclaim VAT Amount (LCY)` | Decimal |  | VAT amount to reclaim, in local currency |
| `Source` | Enum |  | Where the data comes from (0 Agent, 1 Manual, 2 Override) |
| `Source Spec Line No.` | Integer |  | Line number in the source breakdown |
| `Confidence` | Decimal |  | Confidence of the data read |
| `Reclaim Status` | Enum |  | Status of the VAT reclaim (0 Pending, 1 Approved, 2 Rejected) |
| `VAT Base Amount (RCY)` | Decimal |  | VAT base amount, in reimbursement currency |
| `VAT Amount (RCY)` | Decimal |  | VAT amount, in reimbursement currency |
| `Amount (RCY)` | Decimal |  | Amount, in reimbursement currency |
| `Reclaim VAT Amount (RCY)` | Decimal |  | VAT amount to reclaim, in reimbursement currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Report No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | Matches No. |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Expense Category` | [`Expense Category`](#expense-category) | Matches Code |
| `Expense Subcategory` | [`Expense Subcategory`](#expense-subcategory) | Matches Code; Expense Category Code = Expense Category |

## Posted Exp. Rep. Line Particip

Participants of a posted expense line

> Table number 6917. SQL name: `[COMPANY NAME$Posted Exp_ Rep_ Line Particip$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense Report No., Expense Report Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense Report No.` | Code | 20 | Expense report it is included in |
| `Expense Report Line No.` | Integer |  | Line number of the expense report |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Expense Subcategory Code` | Code | 20 | Subcategory of the expense |
| `Participant Type` | Enum |  | Participant type (0 Employee, 1 External) |
| `Participant Employee No.` | Code | 20 | Employee number of the participant |
| `Participant Name` | Text | 100 | Name of the participant |
| `Participant Organization` | Text | 100 | Organization of the participant |
| `Participant Country/Region` | Code | 10 | Country of the participant |
| `Participant Title` | Text | 30 | Job title of the participant |
| `Participant Email` | Text | 80 | Email of the participant |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Report No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | Matches No. |
| `Expense Report Line No.` | [`Posted Expense Report Line`](#posted-expense-report-line) | Matches Line No.; Document No. = Expense Report No. |
| `Expense No.` | [`Expense`](#expense) | Matches No. |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Matches Code |
| `Participant Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Participant Type = Employee |

## Posted Exp. Rep. Line Per Diem

Per diem days of a posted expense line

> Table number 6920. SQL name: `[COMPANY NAME$Posted Exp_ Rep_ Line Per Diem$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense Report No., Expense Report Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense Report No.` | Code | 20 | Expense report it is included in |
| `Expense Report Line No.` | Integer |  | Line number of the expense report |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Expense Subcategory Code` | Code | 20 | Subcategory of the expense |
| `Expense Location` | Code | 30 | Place that decides the per diem rates |
| `Description` | Text | 100 | Text that describes the record |
| `Date` | Date |  | Date of the record |
| `Breakfast` | Boolean |  | Breakfast was provided |
| `Lunch` | Boolean |  | Lunch was provided |
| `Dinner` | Boolean |  | Dinner was provided |
| `Per Diem Amount` | Decimal |  | Per diem amount |
| `Original Per Diem Amount` | Decimal |  | Original per diem amount |
| `Breakfast Reduction Percent` | Decimal |  | Reduction for breakfast (%) |
| `Lunch Reduction Percent` | Decimal |  | Reduction for lunch (%) |
| `Dinner Reduction Percent` | Decimal |  | Reduction for dinner (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Report No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | Matches No. |
| `Expense Report Line No.` | [`Posted Expense Report Line`](#posted-expense-report-line) | Matches Line No.; Document No. = Expense Report No. |
| `Expense No.` | [`Expense`](#expense) | Matches No. |

## Posted Exp. Policy Evaluation

Policy evaluation results of posted expenses

> Table number 7105. SQL name: `[COMPANY NAME$Posted Exp_ Policy Evaluation$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Subject Type, Subject System Id, Policy System Id, Subject Version, Policy Version`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Subject System Id` | Guid |  | SystemId of the evaluated record |
| `Policy System Id` | Guid |  | SystemId of the policy |
| `Subject Version` | Integer |  | Version of the evaluated record |
| `Policy Version` | Integer |  | Version of the policy |
| `Subject Type` | Enum |  | Type of the evaluated record |
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Reason` | Text | 2048 | Explanation of why it happened |
| `Policy Text` | Text | 2048 | Text of the policy |
| `Evaluated At` | DateTime |  | Time of the evaluation |
| `Compliant` | Boolean |  | Compliant with the policy |
| `Is Current` | Boolean |  | Current result; FlowField, not in SQL, calculated from Expense Policy |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Policy System Id` | [`Expense Policy`](#expense-policy) | Matches SystemId |

## Expense Ledger Entry

Expense ledger entries

> Table number 6912. SQL name: `[COMPANY NAME$Expense Ledger Entry$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Expense User No.` | Code | 20 | Number of the user who incurred the expense |
| `Employee No.` | Code | 20 | Number of the employee card |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Original Amt. (LCY)` | Decimal |  | Original amount, in local currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Expense Category` | Code | 20 | Category of the expense, such as travel |
| `Expense Subcategory Code` | Code | 20 | Subcategory of the expense |
| `Employee Posting Group` | Code | 20 | Group that decides the employee payables account |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Non-Refundable Amount` | Decimal |  | Non-refundable amount |
| `Non-Refundable Amount (LCY)` | Decimal |  | Non-refundable amount, in local currency |
| `Reimbursable Amount` | Decimal |  | Amount to reimburse |
| `Reimbursable Amount (LCY)` | Decimal |  | Amount to reimburse, in local currency |
| `Refundable Amount` | Decimal |  | Refundable amount |
| `Refundable Amount (LCY)` | Decimal |  | Refundable amount, in local currency |
| `Journal Templ. Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Original Amount` | Decimal |  | Amount when the entry was created |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Reversed` | Boolean |  | The entry has been reversed |
| `Reversed by Entry No.` | Integer |  | Number of the entry that reverses this one |
| `Reversed Entry No.` | Integer |  | Number of the entry that was reversed |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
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
| `Expense User No.` | [`Expense User`](#expense-user) | Matches No. |
| `Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Expense Category` | [`Expense Category`](#expense-category) | Matches Code |
| `Employee Posting Group` | [`Employee Posting Group`](14-insan-kaynaklari.md#employee-posting-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Reversed by Entry No.` | [`Expense Ledger Entry`](#expense-ledger-entry) | Matches Entry No. |
| `Reversed Entry No.` | [`Expense Ledger Entry`](#expense-ledger-entry) | Matches Entry No. |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Payment Method Code` | [`Expense Payment Method`](#expense-payment-method) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Expense User

Users who can enter expenses

> Table number 6923. SQL name: `[COMPANY NAME$Expense User$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Employee No.` | Code | 20 | Number of the employee card |
| `Name` | Text | 100 | Name shown for the record |
| `E-mail` | Text | 80 | Email address |
| `Job Title` | Text | 30 | Position of the person in the company |
| `Expense Team Code` | Code | 20 | Expense team code |
| `Team Manager` | Boolean |  | Team manager |
| `Entra Id` | Guid |  | Microsoft Entra ID |
| `Can Approve` | Boolean |  | Can approve |
| `Is a System User` | Boolean |  | Whether the person is a system user; FlowField, not in SQL, calculated from User |
| `Resource No.` | Code | 20 | Number of the source or resource; FlowField, not in SQL, calculated from Employee |
| `User Id For Approvals` | Code | 50 | User ID used for approvals |
| `Employee Status` | Enum |  | Status of the employee (0 Active, 1 Inactive, 2 Terminated); FlowField, not in SQL, calculated from Employee |
| `Approver No.` | Code | 20 | Number of the approver; FlowField, not in SQL, calculated from Expense Approval Setup |
| `Approver Name` | Text | 100 | Name of the approver; FlowField, not in SQL, calculated from Expense User |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Welcome Email Sent` | Boolean |  | Welcome email has been sent; to be removed |
| `Welcome Email Sent At` | DateTime |  | Time the welcome email was sent |
| `Welcome Email Status` | Option |  | Status of the welcome email |
| `Welcome Correlation Id` | Guid |  | Tracking ID of the welcome email |
| `Approval Limit (LCY)` | Integer |  | Approval limit, in local currency |
| `Unlimited Approval` | Boolean |  | Unlimited approval |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |
| `Expense Team Code` | [`Expense Team`](#expense-team) | Matches Code |
| `User Id For Approvals` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Traveler

Travelers

> Table number 6938. SQL name: `[COMPANY NAME$Traveler$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Spend Request No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Expense User No.` | Code | 20 | Number of the user who incurred the expense |
| `Expense User Name` | Text | 100 | Name of the expense user |
| `Employee No.` | Code | 20 | Number of the employee card; FlowField, not in SQL, calculated from Expense User |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | Matches No. |
| `Expense User No.` | [`Expense User`](#expense-user) | Matches No. |

## Expense Team

Expense teams

> Table number 6931. SQL name: `[COMPANY NAME$Expense Team$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Number Of Team Members` | Integer |  | Number of team members; FlowField, not in SQL, calculated from Expense User |

## Expense Category

Expense categories

> Table number 6921. SQL name: `[COMPANY NAME$Expense Category$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 250 | Text that describes the record |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Attachment Enforcement` | Enum |  | Whether a receipt must be attached (0 blank, 1 Warning, 2 Error, 3 Not needed under limit) |
| `Default Payment Method` | Code | 10 | Default payment method |
| `Prepayment-Cash Advance` | Boolean |  | Prepayment or cash advance |
| `Inactive` | Boolean |  | Not in use at the moment |
| `Expense Group` | Code | 20 | Expense group |
| `Refundable` | Boolean |  | Can be paid back |
| `Reimbursement Type` | Enum |  | Reimbursement type (0 blank, 1 Company Paid, 2 Employee Paid, 3 Company Credit Card) |
| `Expense Detail Required` | Enum |  | Detail is mandatory (0 None, 1 Itemize, 2 Participants, 3 Per Diem, 4 Mileage) |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Default VAT %` | Decimal |  | Default VAT rate (%) |
| `Default VAT Reclaim %` | Decimal |  | Default VAT reclaim percentage |
| `Amount Limit for No Receipt` | Decimal |  | Upper limit for expenses without a receipt |
| `Posting Description` | Text | 100 | Description copied to the posted entries |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Posting Group` | [`Expense Posting Group`](#expense-posting-group) | Matches Code |
| `Default Payment Method` | [`Expense Payment Method`](#expense-payment-method) | Matches Code |
| `Expense Group` | [`Expense Group`](#expense-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |

## Expense Subcategory

Expense subcategories

> Table number 6929. SQL name: `[COMPANY NAME$Expense Subcategory$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense Category Code, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 250 | Text that describes the record |
| `Inactive` | Boolean |  | Not in use at the moment |
| `Refundable` | Boolean |  | Can be paid back |
| `Expense Description Mandatory` | Boolean |  | Expense description is mandatory |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Default VAT %` | Decimal |  | Default VAT rate (%) |
| `Default VAT Reclaim %` | Decimal |  | Default VAT reclaim percentage |
| `Posting Description` | Text | 100 | Description copied to the posted entries |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Category Code` | [`Expense Category`](#expense-category) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |

## Expense Group

Expense groups

> Table number 6924. SQL name: `[COMPANY NAME$Expense Group$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 50 | Text that describes the record |

## Expense Location

Expense locations (for per diems)

> Table number 6925. SQL name: `[COMPANY NAME$Expense Location$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `City` | Text | 30 | City in the address |
| `County` | Text | 30 | County or state |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |

## Expense Posting Group

Expense posting groups

> Table number 6928. SQL name: `[COMPANY NAME$Expense Posting Group$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Refundable Debit Account` | Code | 20 | Debit account for refundable expenses |
| `Non-Refundable Debit Account` | Code | 20 | Debit account for non-refundable expenses |
| `Prepayment Credit Account` | Code | 20 | Credit account for prepayments |
| `Debit Rounding Account` | Code | 20 | Debit account for rounding |
| `Credit Rounding Account` | Code | 20 | Credit account for rounding |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Refundable Debit Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Non-Refundable Debit Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Prepayment Credit Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Debit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Credit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Expense Payment Method

Payment methods for expenses

> Table number 6913. SQL name: `[COMPANY NAME$Expense Payment Method$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Reimbursement Type` | Enum |  | Reimbursement type (0 blank, 1 Company Paid, 2 Employee Paid, 3 Company Credit Card) |

## Expense Vehicle Type

Vehicle types for mileage expenses

> Table number 7108. SQL name: `[COMPANY NAME$Expense Vehicle Type$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Mileage Rate Setup

Mileage rates by vehicle type

> Table number 6939. SQL name: `[COMPANY NAME$Mileage Rate Setup$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Rate` | Decimal |  | Rate per unit of distance |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Vehicle Type` | Code | 20 | Vehicle type |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Vehicle Type` | [`Expense Vehicle Type`](#expense-vehicle-type) | Matches Code |

## Expense Policy

Expense policies written as text

> Table number 7092. SQL name: `[COMPANY NAME$Expense Policy$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Subject Type, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Subject Type` | Enum |  | Type of the evaluated record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Description` | Text | 50 | Text that describes the record |
| `Policy Text` | Text | 2048 | Text of the policy |
| `Enabled` | Boolean |  | In use at the moment |
| `Version` | Integer |  | Version |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Category Code` | [`Expense Category`](#expense-category) | Matches Code |

## Expense Rule Header

Expense rules (limits, required information)

> Table number 6927. SQL name: `[COMPANY NAME$Expense Rule Header$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense Category Code, Expense Location, Effective Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Expense Location` | Code | 20 | Place that decides the per diem rates |
| `Effective Date` | Date |  | Date it takes effect |
| `Justification Required` | Enum |  | Justification is required (0 None, 1 Always, 2 Against Conditions) |
| `Required Specific Merchant` | Boolean |  | A specific merchant is required |
| `Specific Merchant Name` | Text | 100 | Name of the required merchant |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Category Code` | [`Expense Category`](#expense-category) | Matches Code |
| `Expense Location` | [`Expense Location`](#expense-location) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## Expense Rule Condition

Conditions of an expense rule

> Table number 6926. SQL name: `[COMPANY NAME$Expense Rule Condition$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense Category Code, Expense Location, Effective Date, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel |
| `Expense Location` | Code | 20 | Place that decides the per diem rates |
| `Effective Date` | Date |  | Date it takes effect |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Condition Type` | Enum |  | Level the condition applies to (0 None, 1 Fix Amount, 2 Max Amount, 3 Min Amount, 4 At Least Justification Needed, 5 Daily Rate) |
| `Value` | Decimal |  | Stored value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Category Code` | [`Expense Category`](#expense-category) | Matches Code |
| `Expense Location` | [`Expense Location`](#expense-location) | Matches No. |

## Expense Approval Setup

Approvers of expenses

> Table number 6932. SQL name: `[COMPANY NAME$Expense Approval Setup$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Expense User No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Expense User No.` | Code | 20 | Number of the user who incurred the expense |
| `Entra Id` | Guid |  | Microsoft Entra ID |
| `Approver No.` | Code | 20 | Number of the approver |
| `Expense User Name` | Text | 100 | Name of the expense user; FlowField, not in SQL, calculated from Expense User |
| `Approver Name` | Text | 100 | Name of the approver; FlowField, not in SQL, calculated from Expense User |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense User No.` | [`Expense User`](#expense-user) | Matches No. |
| `Approver No.` | [`Expense User`](#expense-user) | Matches No. |

## Expense Alternate Approver

Alternate approvers

> Table number 6940. SQL name: `[COMPANY NAME$Expense Alternate Approver$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Primary Approver No., Alternate Approver No., Effective Start Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Approver No.` | Code | 20 | Number of the primary approver |
| `Alternate Approver No.` | Code | 20 | Number of the alternate approver |
| `Effective Start Date` | Date |  | Valid from |
| `Effective End Date` | Date |  | Valid to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Primary Approver No.` | [`Expense User`](#expense-user) | Matches No. |
| `Alternate Approver No.` | [`Expense User`](#expense-user) | Matches No. |

## Expense Agent Setup

Expense management setup (single row)

> Table number 6930. SQL name: `[COMPANY NAME$Expense Agent Setup$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

> Lists the 66 most prominent of the 85 fields in the table.

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Expense Reports Nos.` | Code | 20 | Number series for expense reports |
| `Posted Expense Reports Nos.` | Code | 20 | Number series for posted expense reports |
| `Expense Nos.` | Code | 20 | Number series for expenses |
| `Use Rules` | Boolean |  | Use expense rules |
| `Enable Agent` | Boolean |  | AI agent is on |
| `Exchange Rate for Expenses` | Enum |  | Exchange rate to use for expenses (0 Expense Date, 1 Posting Date) |
| `Do Not Allow Exp. Older Than` | DateFormula |  | Oldest expense accepted |
| `If Exp. Is Older Than Allowed` | Enum |  | What to do with old expenses (0 blank, 1 Warning, 2 Justification, 3 Error) |
| `Allow Prepayment-Cash Advance` | Boolean |  | Allow prepayments and cash advances |
| `Allow Grp. of Trans. in Report` | Boolean |  | Allow transactions to be grouped in the report |
| `Exp. Report Rounding Precision` | Decimal |  | Rounding precision for expense reports; to be removed |
| `Expense Report Rounding Type` | Enum |  | Rounding type for expense reports (0 Nearest, 1 Up, 2 Down); to be removed |
| `Check Category/SubCat. Usage` | Boolean |  | Check category usage before deleting |
| `Create Exp. Rep. Automatically` | Boolean |  | Create expense reports automatically |
| `When to Create Expense Reports` | Enum |  | Time the report was created (0 blank, 1 Daily, 2 Weekly, 3 Monthly, 4 Custom) |
| `Custom Report Creation Formula` | DateFormula |  | Custom formula for creating reports |
| `Communication Channel` | Enum |  | Communication channel (0 Mail, 1 Teams) |
| `System Communication Channel` | Text | 100 | Channel for system messages |
| `Approval Reminder After` | DateFormula |  | Remind the approver after |
| `Standard Rate of Mileage` | Decimal |  | Standard mileage rate |
| `Full Per-Diem Calculation` | Enum |  | How a full per diem is calculated (0 None, 1 Full Calendar Day, 2 24-hour Rolling Period, 3 Overnight Stay) |
| `Per Diem Rounding Precision` | Decimal |  | Rounding precision for per diems; to be removed |
| `Minimum Hours for Per Diem` | Decimal |  | Minimum hours for a per diem |
| `Partial Day Rules` | Enum |  | Rule for partial days (0 Flat Percentage of Full Rate, 1 Based on Eligible Hours) |
| `Reduction for Breakfast %` | Decimal |  | Reduction for breakfast (%) |
| `Reduction for Lunch %` | Decimal |  | Reduction for lunch (%) |
| `Reduction for Dinner %` | Decimal |  | Reduction for dinner (%) |
| `Enable Anti-Corp. Statement` | Boolean |  | Anti-corruption attestation is required |
| `Evaluate Policies` | Boolean |  | Evaluate policies |
| `Submitter-run Evaluation` | Boolean |  | The submitter can also run policy evaluation |
| `Expense User Nos.` | Code | 20 | Number series for expense users |
| `Expense Vendor Nos.` | Code | 20 | Number series for expense vendors |
| `Min Hours for Partial Per Diem` | Decimal |  | Minimum hours for a partial-day per diem |
| `Percentage For Partial Day` | Decimal |  | Partial-day per diem rate (%) |
| `Receipt No. Mandatory` | Boolean |  | Document number is mandatory |
| `Merchant Name Mandatory` | Boolean |  | Merchant name is mandatory |
| `Default Mileage UOM` | Code | 10 | Default unit of measure for distance |
| `Only Shortest Route` | Boolean |  | Accept only the shortest path |
| `Partial Day Rounding Precision` | Decimal |  | Rounding precision for partial days |
| `User Security ID` | Guid |  | Security ID (GUID) of the user |
| `Email Account ID` | Guid |  | Email account ID |
| `Email Connector` | Enum |  | Email connector |
| `Email Address` | Text | 250 | Email address |
| `Email Folder` | Text | 2048 | Email folder |
| `Email Folder Id` | Text | 2048 | Email folder ID |
| `Enable Approval Workflow` | Boolean |  | Approval workflow is on |
| `Expense Report Grouping` | Enum |  | How expenses are grouped into reports |
| `Enable Approval Notif.` | Boolean |  | Approval notification is on |
| `Enable Email with Receipts` | Boolean |  | Allow receipts to be sent in by email |
| `Noreply Email Address` | Text | 250 | Address notifications are sent from |
| `Default Approver No.` | Code | 20 | Number of the default approver |
| `Default Approver Name` | Text | 100 | Name of the default approver; FlowField, not in SQL, calculated from Expense User |
| `Create Emp. for Expense Users` | Boolean |  | Create an employee card for the expense user |
| `Default VAT Bus. Posting Group` | Code | 20 | Default VAT business posting group |
| `Allow VAT Reclaim` | Boolean |  | Allow VAT reclaim |
| `Allow No Receipt` | Boolean |  | Allow expenses without a receipt |
| `Enable Project Fields` | Boolean |  | Project fields are on |
| `Project Visibility` | Enum |  | Projects the user can see (0 Assigned projects, 1 All projects) |
| `Corp Card Create Mode` | Enum |  | How expenses are created from card transactions (0 Auto Draft, 1 Manual Link) |
| `Corp Card Date Match Window` | Integer |  | Date range for matching card transactions (days) |
| `Corp Card Amount Tolerance` | Decimal |  | Amount tolerance for matching card transactions |
| `Corp Card Auto Create Draft` | Boolean |  | Create draft expenses from card transactions |
| `Corp Card Default Provider` | Code | 20 | Default card provider |
| `Require Corporate Card` | Boolean |  | A corporate card is mandatory |
| `Allow Interim Approvers` | Boolean |  | Allow an interim approver |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Reports Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Expense Reports Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Expense Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Expense User Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Expense Vendor Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Default Mileage UOM` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Default Approver No.` | [`Expense User`](#expense-user) | Matches No. |
| `Default VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Corp Card Default Provider` | [`EA Corp Card Provider`](#ea-corp-card-provider) | Matches Code |

## EA Corp Card

Corporate credit cards

> Table number 7421. SQL name: `[COMPANY NAME$EA Corp Card$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Card Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Card Id` | Code | 50 | Card ID |
| `Provider Code` | Code | 20 | Card provider code |
| `External Card Ref` | Code | 50 | Card reference at the provider |
| `Masked Card No.` | Text | 30 | Masked card number |
| `Expense User No.` | Code | 20 | Number of the user who incurred the expense |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Valid From` | Date |  | Valid from |
| `Valid To` | Date |  | Valid to |
| `Provider Short Name` | Text | 4 | Short name of the provider; FlowField, not in SQL, calculated from EA Corp Card Provider |
| `Expense User Full Name` | Text | 100 | Full name of the cardholder; FlowField, not in SQL, calculated from Expense User |
| `Description` | Text | 100 | Text that describes the record |
| `No. Series` | Code | 20 | Number series the number was taken from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Provider Code` | [`EA Corp Card Provider`](#ea-corp-card-provider) | Matches Code |
| `Expense User No.` | [`Expense User`](#expense-user) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## EA Corp Card Provider

Card providers (banks)

> Table number 7426. SQL name: `[COMPANY NAME$EA Corp Card Provider$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Enabled` | Boolean |  | In use at the moment |
| `Feed Type` | Enum |  | How data is received (0 Data Exchange, 2 CSV, 4 XML) |
| `Data Exch Def Code` | Code | 20 | Data exchange definition code |
| `Data Exch Map Code` | Code | 20 | Data exchange mapping code |
| `Import Frequency (Min)` | Integer |  | Import frequency (minutes) |
| `Last Import DT` | DateTime |  | Time of the last import |
| `Last Statement Entry No.` | Integer |  | Entry number of the last statement |
| `Corp Card Bank Account No.` | Code | 20 | Bank account of the corporate card |
| `Payment Bank Account No.` | Code | 20 | Bank account the payment is made from |
| `Short Name` | Text | 4 | Short name |
| `No. of Identification Digits` | Enum |  | Number of digits that identify the card |
| `Corp Card ID No. Series` | Code | 20 | Number series for corporate cards |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Exch Def Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Matches Code |
| `Corp Card Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No. |
| `Payment Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No. |
| `Corp Card ID No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## EA Corp Card Statement

Imported card statements

> Table number 7422. SQL name: `[COMPANY NAME$EA Corp Card Statement$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Statement Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Statement Entry No.` | Integer |  | Statement entry number |
| `Provider Code` | Code | 20 | Card provider code |
| `Started DT` | DateTime |  | Time started |
| `Ended DT` | DateTime |  | End date and time |
| `Source Ref` | Text | 100 | Source reference |
| `Status` | Enum |  | Stage the record is in (0 Importing, 1 Imported, 2 Failed, 3 Validated, 4 Closed, 5 Reconciliation Required) |
| `Imported` | Integer |  | Number of records imported |
| `Rejected` | Integer |  | Number of rejected records |
| `Duplicates` | Integer |  | Number of duplicates |
| `Exceptions` | Integer |  | Number of transactions with problems |
| `Data Exch Entry No.` | Integer |  | Data exchange entry number |
| `Imported Transactions` | Integer |  | Number of transactions imported; FlowField, not in SQL, calculated from EA Corp Card Trans |
| `Source File Name` | Text | 250 | Name of the source file |
| `Source Payload Hash` | Text | 64 | Hash of the source file |
| `Statement No.` | Code | 50 | Bank statement it belongs to |
| `Statement Date` | Date |  | Date of the bank statement |
| `Period Start Date` | Date |  | Period start |
| `Period End Date` | Date |  | Period end |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Statement Total` | Decimal |  | Statement total |
| `Transaction Total` | Decimal |  | Total of the transactions; FlowField, not in SQL, calculated from EA Corp Card Trans |
| `Matched Transactions` | Integer |  | Number of matched transactions; FlowField, not in SQL, calculated from EA Corp Card Trans |
| `Settlement Entry No.` | Integer |  | Number of the settlement entry; FlowField, not in SQL, calculated from EA Corp Card Settlement Line |
| `Reconciled Transactions` | Integer |  | Number of reconciled transactions |
| `Reconciled Amount` | Decimal |  | Reconciled amount |
| `Closed At` | DateTime |  | Time closed |
| `Closed By User ID` | Code | 50 | User who closed it |
| `Prev. Reconciled Transactions` | Integer |  | Number of transactions reconciled previously |
| `Prev. Reconciled Amount` | Decimal |  | Amount reconciled previously |
| `Previous Closed At` | DateTime |  | Previous closing time |
| `Previous Closed By User ID` | Code | 50 | User who closed it previously |
| `Reconciliation Invalidated At` | DateTime |  | Time the reconciliation became invalid |
| `Reconciliation Invalidated By` | Code | 50 | User who invalidated the reconciliation |
| `Recon. Invalidation Reason` | Text | 250 | Reason the reconciliation became invalid |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Provider Code` | [`EA Corp Card Provider`](#ea-corp-card-provider) | Matches Code |
| `Data Exch Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Matches Entry No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## EA Corp Card Trans

Card transactions

> Table number 7428. SQL name: `[COMPANY NAME$EA Corp Card Trans$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Statement Entry No.` | Integer |  | Statement entry number |
| `Provider Code` | Code | 20 | Card provider code |
| `Card Id` | Code | 50 | Card ID |
| `Provider Trans Id` | Code | 100 | Transaction number of the provider |
| `Trans Date` | Date |  | Transaction date |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Merchant Raw` | Text | 100 | Merchant name on the statement |
| `Merchant Norm` | Text | 100 | Normalized merchant name |
| `MCC` | Code | 4 | Merchant category code (MCC) |
| `Country` | Code | 10 | Country |
| `Status` | Enum |  | Stage the record is in (0 Imported, 1 Matched, 2 Draft Created, 3 Submitted, 4 Posted, 5 Rejected, 6 Exception) |
| `Match Type` | Enum |  | Match type (0 None, 1 Employee, 2 Expense, 3 Receipt, 4 Full) |
| `Match Score` | Decimal |  | Match score |
| `Expense No.` | Code | 20 | Expense it belongs to |
| `Reject Reason` | Text | 250 | Reason for the rejection |
| `Source Payload Hash` | Text | 100 | Hash of the source file |
| `Posted Expense Report No.` | Code | 20 | Posted expense report number |
| `Provider Statement No.` | Code | 50 | Statement number of the provider; FlowField, not in SQL, calculated from EA Corp Card Statement |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Card Last 4` | Code | 4 | Last 4 digits of the card |
| `Expense Match No.` | Code | 20 | Number of the matched expense |
| `Liability Bank Entry No.` | Integer |  | Bank entry of the liability posting |
| `Liability Transaction No.` | Integer |  | Transaction number of the liability posting |
| `Liability Reversal Trans. No.` | Integer |  | Transaction number of the liability reversal |
| `Card Identification Digits` | Code | 6 | Digits that identify the card |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Statement Entry No.` | [`EA Corp Card Statement`](#ea-corp-card-statement) | Matches Statement Entry No. |
| `Provider Code` | [`EA Corp Card Provider`](#ea-corp-card-provider) | Matches Code |
| `Card Id` | [`EA Corp Card`](#ea-corp-card) | Matches Card Id |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `MCC` | [`EA Corp Card MCC Map`](#ea-corp-card-mcc-map) | Matches MCC |
| `Country` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Expense No.` | [`Expense`](#expense) | Matches No. |
| `Posted Expense Report No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | Matches No. |
| `Expense Match No.` | [`Expense`](#expense) | Matches No. |
| `Liability Bank Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Matches Entry No. |

## EA Corp Card Trans Detail

Breakdown of card transactions

> Table number 7429. SQL name: `[COMPANY NAME$EA Corp Card Trans Detail$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Trans Entry No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Trans Entry No.` | Integer |  | Entry number of the card transaction |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Tax Amount` | Decimal |  | Tax amount |
| `Tax Code` | Code | 20 | Tax code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Trans Entry No.` | [`EA Corp Card Trans`](#ea-corp-card-trans) | Matches Entry No. |

## EA Corp Card Settlement

Settlement of card balances

> Table number 7430. SQL name: `[COMPANY NAME$EA Corp Card Settlement$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Settlement Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Settlement Entry No.` | Integer |  | Number of the settlement entry |
| `Provider Code` | Code | 20 | Card provider code |
| `Settlement No.` | Code | 50 | Payment number |
| `Settlement Date` | Date |  | Payment date |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Settlement Amount` | Decimal |  | Payment amount |
| `Corp Card Bank Account No.` | Code | 20 | Bank account of the corporate card |
| `Payment Bank Account No.` | Code | 20 | Bank account the payment is made from |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Ready to Post, 2 Posted, 3 Reversed) |
| `Statement Total` | Decimal |  | Statement total; FlowField, not in SQL, calculated from EA Corp Card Settlement Line |
| `Statement Count` | Integer |  | Number of statements; FlowField, not in SQL, calculated from EA Corp Card Settlement Line |
| `Posted Document No.` | Code | 20 | Posted document number |
| `Posted Date` | Date |  | Date posted |
| `Corp Card Bank Acc. Entry No.` | Integer |  | Bank entry on the card account |
| `Payment Bank Acc. Entry No.` | Integer |  | Bank entry on the payment account |
| `G/L Register No.` | Integer |  | Number of the G/L register |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Reversal Reason` | Text | 250 | Reason for the reversal |
| `Reversal Transaction No.` | Integer |  | Transaction number of the reversal |
| `Reversal G/L Register No.` | Integer |  | G/L register number of the reversal |
| `Corp Card Reversal Entry No.` | Integer |  | Reversal entry number on the card account |
| `Payment Reversal Entry No.` | Integer |  | Reversal entry number on the payment account |
| `Reversed At` | DateTime |  | Time of the reversal |
| `Reversed By User ID` | Code | 50 | User who posted the reversal |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Provider Code` | [`EA Corp Card Provider`](#ea-corp-card-provider) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Corp Card Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No. |
| `Payment Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No. |
| `Corp Card Bank Acc. Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Matches Entry No. |
| `Payment Bank Acc. Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Matches Entry No. |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | Matches No. |
| `Reversal G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | Matches No. |
| `Corp Card Reversal Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Matches Entry No. |
| `Payment Reversal Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Matches Entry No. |

## EA Corp Card Settlement Line

Statements covered by a card settlement

> Table number 7431. SQL name: `[COMPANY NAME$EA Corp Card Settlement Line$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Settlement Entry No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Settlement Entry No.` | Integer |  | Number of the settlement entry |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Statement Entry No.` | Integer |  | Statement entry number |
| `Statement No.` | Code | 50 | Bank statement it belongs to |
| `Statement Date` | Date |  | Date of the bank statement |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Statement Amount` | Decimal |  | Statement amount |
| `Inactive` | Boolean |  | Not in use at the moment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Settlement Entry No.` | [`EA Corp Card Settlement`](#ea-corp-card-settlement) | Matches Settlement Entry No. |
| `Statement Entry No.` | [`EA Corp Card Statement`](#ea-corp-card-statement) | Matches Statement Entry No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## EA Corp Card Exception

Problems with card transactions

> Table number 7423. SQL name: `[COMPANY NAME$EA Corp Card Exception$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Statement Entry No.` | Integer |  | Statement entry number |
| `Trans Entry No.` | Integer |  | Entry number of the card transaction |
| `Exception Type` | Enum |  | Type of the problem (0 Card Not Found, 1 Employee Not Found, 2 Duplicate Detected, 3 Mapping Missing, 4 Validation, 5 Integration, 6 Post-Import Processing) |
| `Message` | Text | 250 | Text of the message |
| `Resolved` | Boolean |  | Resolved |
| `Resolved By` | Code | 50 | User who resolved it |
| `Resolved DT` | DateTime |  | Time resolved |
| `Created DT` | DateTime |  | Date and time created |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Statement Entry No.` | [`EA Corp Card Statement`](#ea-corp-card-statement) | Matches Statement Entry No. |
| `Trans Entry No.` | [`EA Corp Card Trans`](#ea-corp-card-trans) | Matches Entry No. |

## EA Corp Card MCC Map

Mapping of merchant category codes to expense categories

> Table number 7424. SQL name: `[COMPANY NAME$EA Corp Card MCC Map$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `MCC`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `MCC` | Code | 4 | Merchant category code (MCC) |
| `Expense Category` | Code | 20 | Category of the expense, such as travel |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Description` | Text | 100 | Text that describes the record |
| `Active` | Boolean |  | In use at the moment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Category` | [`Expense Category`](#expense-category) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |

## EA Corp Card Merchant Rule

Expense category rules by merchant name

> Table number 7425. SQL name: `[COMPANY NAME$EA Corp Card Merchant Rule$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent app).

**Primary key:** `Rule Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Rule Id` | Integer |  | Rule number |
| `Pattern` | Text | 100 | Text to look for in the merchant name |
| `Normalized Name` | Text | 100 | Normalized name of the merchant |
| `Expense Category` | Code | 20 | Category of the expense, such as travel |
| `Priority` | Integer |  | Order of importance |
| `Active` | Boolean |  | In use at the moment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Expense Category` | [`Expense Category`](#expense-category) | Matches Code |
