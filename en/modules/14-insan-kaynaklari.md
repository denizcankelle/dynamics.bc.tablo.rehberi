# Human Resources

[← Home](../README.md) · [Türkçe](../../moduller/14-insan-kaynaklari.md) · 27 tables

| Table | Description |
|---|---|
| [`Employee`](#employee) | Employee card |
| [`Employee Ledger Entry`](#employee-ledger-entry) | Employee ledger entries (expense and advance balances) |
| [`Detailed Employee Ledger Entry`](#detailed-employee-ledger-entry) | Details of employee ledger entries |
| [`Employee Posting Group`](#employee-posting-group) | Employee posting groups |
| [`Alternative Address`](#alternative-address) | Alternative addresses of employees |
| [`Employee Absence`](#employee-absence) | Employee absences (vacation, sick leave) |
| [`Cause of Absence`](#cause-of-absence) | Causes of absence |
| [`Employee Qualification`](#employee-qualification) | Qualifications of employees |
| [`Qualification`](#qualification) | Definitions of qualifications |
| [`Employee Relative`](#employee-relative) | Relatives of employees |
| [`Relative`](#relative) | Definitions of relationships |
| [`Misc. Article`](#misc-article) | Types of articles given to employees (phone, car, key) |
| [`Misc. Article Information`](#misc-article-information) | Articles given to an employee |
| [`Confidential`](#confidential) | Types of confidential information |
| [`Confidential Information`](#confidential-information) | Confidential information about employees |
| [`Employment Contract`](#employment-contract) | Types of employment contracts |
| [`Cause of Inactivity`](#cause-of-inactivity) | Causes of inactivity |
| [`Grounds for Termination`](#grounds-for-termination) | Grounds for termination |
| [`Employee Statistics Group`](#employee-statistics-group) | Employee statistics groups |
| [`Union`](#union) | Unions |
| [`Human Resource Unit of Measure`](#human-resource-unit-of-measure) | Units of measure for absence |
| [`Human Resource Comment Line`](#human-resource-comment-line) | Human resources comments |
| [`Human Resources Setup`](#human-resources-setup) | Human resources setup (single row) |
| [`Employee Templ.`](#employee-templ) | Templates for creating new employees |
| [`Alt. Employee Posting Group`](#alt-employee-posting-group) | Groups that can be used in place of an employee group |
| [`Nationality`](#nationality) | Definitions of nationalities |
| [`HR Confidential Comment Line`](#hr-confidential-comment-line) | Comments on confidential information |

## Employee

Employee card

> Table number 5200. SQL name: `[COMPANY NAME$Employee$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Employee]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number of the employee card |
| `First Name` | Text | 30 | Name shown for the record |
| `Middle Name` | Text | 30 | Middle name |
| `Last Name` | Text | 30 | Family name |
| `Initials` | Text | 30 | Initials |
| `Job Title` | Text | 30 | Position of the person in the company |
| `Search Name` | Code | 250 | Alternative name used when searching |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `Phone No.` | Text | 30 | Phone |
| `Mobile Phone No.` | Text | 30 | Mobile phone |
| `E-Mail` | Text | 80 | Email address |
| `Alt. Address Code` | Code | 10 | Code of the alternative address |
| `Alt. Address Start Date` | Date |  | Start of the alternative address period |
| `Alt. Address End Date` | Date |  | End of the alternative address period |
| `Birth Date` | Date |  | Date of birth |
| `Social Security No.` | Text | 30 | Social security number |
| `Union Code` | Code | 10 | Union code |
| `Union Membership No.` | Text | 30 | Union membership number |
| `Gender` | Enum |  | Gender (0 blank, 1 Female, 2 Male, 3 Non-binary/gender diverse, 4 Self-Described, 5 I don't wish to answer) |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Manager No.` | Code | 20 | Employee number of the manager |
| `Emplymt. Contract Code` | Code | 10 | Employment contract code |
| `Statistics Group Code` | Code | 10 | Statistics group code |
| `Employment Date` | Date |  | Date employed |
| `Status` | Enum |  | Stage the record is in (0 Active, 1 Inactive, 2 Terminated) |
| `Inactive Date` | Date |  | Date it became inactive |
| `Cause of Inactivity Code` | Code | 10 | Cause of inactivity code |
| `Termination Date` | Date |  | Termination date |
| `Grounds for Term. Code` | Code | 10 | Grounds for termination code |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Human Resource Comment Line |
| `Last Date Modified` | Date |  | Date last changed |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Cause of Absence Filter` | Code | 10 | Filter on cause of absence; FlowFilter, not in SQL |
| `Total Absence (Base)` | Decimal |  | Total absence (in base unit); FlowField, not in SQL, calculated from Employee Absence |
| `Extension` | Text | 30 | Phone extension |
| `Employee No. Filter` | Code | 20 | Filter on employee number; FlowFilter, not in SQL |
| `Pager` | Text | 30 | Pager |
| `Fax No.` | Text | 30 | Fax |
| `Company E-Mail` | Text | 80 | Company email |
| `Title` | Text | 30 | Title |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |
| `Employee Posting Group` | Code | 20 | Group that decides the employee payables account |
| `Bank Branch No.` | Text | 20 | Bank branch code |
| `Bank Account No.` | Text | 30 | Number of the bank account |
| `IBAN` | Code | 50 | IBAN |
| `Balance` | Decimal |  | Balance; FlowField, not in SQL, calculated from Detailed Employee Ledger Entry |
| `SWIFT Code` | Code | 20 | International bank code (BIC) |
| `Balance (LCY)` | Decimal |  | Balance, in local currency; FlowField, not in SQL, calculated from Detailed Employee Ledger Entry |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Application Method` | Enum |  | Application method (0 Manual, 1 Apply to Oldest) |
| `Currency Filter` | Code | 10 | Filter on currencies; FlowFilter, not in SQL |
| `Engagement Type` | Enum |  | Type of employment contract (0 Full time, 1 Part Time, 2 Temporary) |
| `Collective Bargain. Agmt. Info` | Boolean |  | Collective agreement information |
| `Board Member` | Boolean |  | Member of the board |
| `Manager Role` | Boolean |  | Administration task |
| `Payroll` | Decimal |  | Payroll wage |
| `Payroll Currency Code` | Code | 10 | Payroll currency code |
| `Payroll (LCY)` | Decimal |  | Payroll wage, in local currency |
| `Payroll Currency Factor` | Decimal |  | Payroll exchange rate factor |
| `Nationality` | Code | 20 | Nationality |
| `Working Type` | Enum |  | Run mode (0 Week, 1 Month, 2 Year) |
| `Working Hours` | Decimal |  | Working hours |
| `Image` | Media |  | Image (media) |
| `Privacy Blocked` | Boolean |  | Blocked for privacy reasons |
| `Allow Multiple Posting Groups` | Boolean |  | Lets one card use more than one posting group |
| `Cost Center Code` | Code | 20 | Cost center in cost accounting |
| `Cost Object Code` | Code | 20 | Cost object in cost accounting |
| `Is Expense User` | Boolean |  | Whether the person is an expense user; FlowField, not in SQL, calculated from Expense User; added by Expense Agent |
| `Travel Request SystemId Filter` | Guid |  | Filter on the SystemId of the travel request; FlowFilter, not in SQL; added by Expense Agent |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |
| `Withholding Certificate No.` | Code | 20 | Number of the withholding tax certificate; added by Withholding Tax |
| `Withholding Tax Exempt` | Boolean |  | Exempt from withholding tax; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `Alt. Address Code` | [`Alternative Address`](#alternative-address) | Matches Code; Employee No. = No. |
| `Union Code` | [`Union`](#union) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Manager No.` | [`Employee`](#employee) | Matches No. |
| `Emplymt. Contract Code` | [`Employment Contract`](#employment-contract) | Matches Code |
| `Statistics Group Code` | [`Employee Statistics Group`](#employee-statistics-group) | Matches Code |
| `Cause of Inactivity Code` | [`Cause of Inactivity`](#cause-of-inactivity) | Matches Code |
| `Grounds for Term. Code` | [`Grounds for Termination`](#grounds-for-termination) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Resource No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No. |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Employee Posting Group` | [`Employee Posting Group`](#employee-posting-group) | Matches Code |
| `SWIFT Code` | [`SWIFT Code`](04-banka-odeme.md#swift-code) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Payroll Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Nationality` | [`Nationality`](#nationality) | Matches Code |
| `Cost Center Code` | [`Cost Center`](18-maliyet-nakit.md#cost-center) | Matches Code |
| `Cost Object Code` | [`Cost Object`](18-maliyet-nakit.md#cost-object) | Matches Code |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |

## Employee Ledger Entry

Employee ledger entries (expense and advance balances)

> Table number 5222. SQL name: `[COMPANY NAME$Employee Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Employee Ledger Entry]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Employee No.` | Code | 20 | Number of the employee card |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Detailed Employee Ledger Entry |
| `Remaining Amount` | Decimal |  | Amount that is still open; FlowField, not in SQL, calculated from Detailed Employee Ledger Entry |
| `Original Amt. (LCY)` | Decimal |  | Original amount, in local currency; FlowField, not in SQL, calculated from Detailed Employee Ledger Entry |
| `Remaining Amt. (LCY)` | Decimal |  | Remaining amount, in local currency; FlowField, not in SQL, calculated from Detailed Employee Ledger Entry |
| `Amount (LCY)` | Decimal |  | Amount, in local currency; FlowField, not in SQL, calculated from Detailed Employee Ledger Entry |
| `Employee Posting Group` | Code | 20 | Group that decides the employee payables account |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Open` | Boolean |  | Whether it is open |
| `Positive` | Boolean |  | Whether the amount is positive |
| `Closed by Entry No.` | Integer |  | Number of the entry that closed it |
| `Closed at Date` | Date |  | Closing date |
| `Closed by Amount` | Decimal |  | Amount applied |
| `Applies-to ID` | Code | 50 | Application mark (entries with the same value are applied together) |
| `Journal Templ. Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Closed by Amount (LCY)` | Decimal |  | Amount applied, in local currency |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit; FlowField, not in SQL, calculated from Detailed Employee Ledger Entry |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit; FlowField, not in SQL, calculated from Detailed Employee Ledger Entry |
| `Debit Amount (LCY)` | Decimal |  | Debit amount, in local currency; FlowField, not in SQL, calculated from Detailed Employee Ledger Entry |
| `Credit Amount (LCY)` | Decimal |  | Credit amount, in local currency; FlowField, not in SQL, calculated from Detailed Employee Ledger Entry |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Closed by Currency Code` | Code | 10 | Currency of the closing entry |
| `Closed by Currency Amount` | Decimal |  | Amount in the currency of the closing entry |
| `Adjusted Currency Factor` | Decimal |  | Adjusted exchange rate factor |
| `Original Currency Factor` | Decimal |  | Original currency factor |
| `Original Amount` | Decimal |  | Amount when the entry was created; FlowField, not in SQL, calculated from Detailed Employee Ledger Entry |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Amount to Apply` | Decimal |  | Amount to apply |
| `Applying Entry` | Boolean |  | Entry that closed it |
| `Reversed` | Boolean |  | The entry has been reversed |
| `Reversed by Entry No.` | Integer |  | Number of the entry that reverses this one |
| `Reversed Entry No.` | Integer |  | Number of the entry that was reversed |
| `G/L Register No.` | Integer |  | Number of the G/L register |
| `Creditor No.` | Code | 20 | Number that identifies the vendor in payments |
| `Payment Reference` | Code | 50 | Reference text or number for the payment |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Message to Recipient` | Text | 140 | Message to the recipient |
| `Exported to Payment File` | Boolean |  | Exported to a payment file |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Withholding Tax Amount` | Decimal |  | Withholding tax amount; added by Withholding Tax |
| `Withholding Tax Base Amount` | Decimal |  | Withholding tax base; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Employee Posting Group` | [`Employee Posting Group`](#employee-posting-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Closed by Entry No.` | [`Employee Ledger Entry`](#employee-ledger-entry) | Matches Entry No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Transaction No.` | [`G/L Transaction`](01-finans.md#gl-transaction) | Matches No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Closed by Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Reversed by Entry No.` | [`Employee Ledger Entry`](#employee-ledger-entry) | Matches Entry No. |
| `Reversed Entry No.` | [`Employee Ledger Entry`](#employee-ledger-entry) | Matches Entry No. |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | Matches No. |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Detailed Employee Ledger Entry

Details of employee ledger entries

> Table number 5223. SQL name: `[COMPANY NAME$Detailed Employee Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Detailed Employee Ledger Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Employee Ledger Entry No.` | Integer |  | Employee ledger entry number |
| `Entry Type` | Enum |  | Entry type |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Employee No.` | Code | 20 | Number of the employee card |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Debit Amount (LCY)` | Decimal |  | Debit amount, in local currency |
| `Credit Amount (LCY)` | Decimal |  | Credit amount, in local currency |
| `Initial Entry Global Dim. 1` | Code | 20 | Global dimension 1 of the initial entry |
| `Initial Entry Global Dim. 2` | Code | 20 | Global dimension 2 of the initial entry |
| `Initial Document Type` | Enum |  | Document type of the initial entry (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applied Empl. Ledger Entry No.` | Integer |  | Number of the applied employee entry |
| `Unapplied` | Boolean |  | Unapplied |
| `Unapplied by Entry No.` | Integer |  | Number of the entry that undid the application |
| `Application No.` | Integer |  | Application number |
| `Ledger Entry Amount` | Boolean |  | Included in the amount of the main entry |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Exch. Rate Adjmt. Reg. No.` | Integer |  | Number of the exchange rate adjustment register |
| `G/L Register No.` | Integer |  | Number of the G/L register |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Employee Ledger Entry No.` | [`Employee Ledger Entry`](#employee-ledger-entry) | Matches Entry No. |
| `Employee No.` | [`Employee`](#employee) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Transaction No.` | [`G/L Transaction`](01-finans.md#gl-transaction) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Initial Entry Global Dim. 1` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Initial Entry Global Dim. 2` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Unapplied by Entry No.` | [`Detailed Employee Ledger Entry`](#detailed-employee-ledger-entry) | Matches Entry No. |
| `Posting Group` | [`Employee Posting Group`](#employee-posting-group) | Matches Code |
| `Exch. Rate Adjmt. Reg. No.` | [`Exch. Rate Adjmt. Reg.`](01-finans.md#exch-rate-adjmt-reg) | Matches No. |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | Matches No. |

## Employee Posting Group

Employee posting groups

> Table number 5221. SQL name: `[COMPANY NAME$Employee Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Employee Posting Group]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Payables Account` | Code | 20 | Payables account |
| `Debit Curr. Appln. Rndg. Acc.` | Code | 20 | Debit account for application rounding of currency amounts |
| `Credit Curr. Appln. Rndg. Acc.` | Code | 20 | Credit account for application rounding of currency amounts |
| `Debit Rounding Account` | Code | 20 | Debit account for rounding |
| `Credit Rounding Account` | Code | 20 | Credit account for rounding |
| `Expense Report Payable Account` | Code | 20 | Account for expense report payables; added by Expense Agent |
| `Exp. Report Prepayment Account` | Code | 20 | Account for expense prepayments; added by Expense Agent |
| `Expense Payable Bank Paid Acc.` | Code | 20 | Account for expense liabilities paid by bank; added by Expense Agent |
| `Expense Payable Card Paid Acc.` | Code | 20 | Account for expense liabilities paid by card; added by Expense Agent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Payables Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Debit Curr. Appln. Rndg. Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Credit Curr. Appln. Rndg. Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Debit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Credit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Expense Report Payable Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Exp. Report Prepayment Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Expense Payable Bank Paid Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Expense Payable Card Paid Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Alternative Address

Alternative addresses of employees

> Table number 5201. SQL name: `[COMPANY NAME$Alternative Address$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Alternative Address]` in NAV (if that version has it).

**Primary key:** `Employee No., Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Employee No.` | Code | 20 | Number of the employee card |
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `Phone No.` | Text | 30 | Phone |
| `Fax No.` | Text | 30 | Fax |
| `E-Mail` | Text | 80 | Email address |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Human Resource Comment Line |
| `Country/Region Code` | Code | 10 | Country or region in the address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | Matches No. |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## Employee Absence

Employee absences (vacation, sick leave)

> Table number 5207. SQL name: `[COMPANY NAME$Employee Absence$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Employee Absence]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Employee No.` | Code | 20 | Number of the employee card |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `From Date` | Date |  | First day it is valid or takes place |
| `To Date` | Date |  | Last day it is valid or takes place |
| `Cause of Absence Code` | Code | 10 | Reason for the absence |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Human Resource Comment Line |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | Matches No. |
| `Cause of Absence Code` | [`Cause of Absence`](#cause-of-absence) | Matches Code |
| `Unit of Measure Code` | [`Human Resource Unit of Measure`](#human-resource-unit-of-measure) | Matches Code |

## Cause of Absence

Causes of absence

> Table number 5206. SQL name: `[COMPANY NAME$Cause of Absence$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cause of Absence]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Total Absence (Base)` | Decimal |  | Total absence (in base unit); FlowField, not in SQL, calculated from Employee Absence |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Employee No. Filter` | Code | 20 | Filter on employee number; FlowFilter, not in SQL |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Unit of Measure Code` | [`Human Resource Unit of Measure`](#human-resource-unit-of-measure) | Matches Code |

## Employee Qualification

Qualifications of employees

> Table number 5203. SQL name: `[COMPANY NAME$Employee Qualification$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Employee Qualification]` in NAV (if that version has it).

**Primary key:** `Employee No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Employee No.` | Code | 20 | Number of the employee card |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Qualification Code` | Code | 10 | Qualification code |
| `From Date` | Date |  | First day it is valid or takes place |
| `To Date` | Date |  | Last day it is valid or takes place |
| `Type` | Option |  | Kind of record (0 blank, 1 Internal, 2 External, 3 Previous Position) |
| `Description` | Text | 100 | Text that describes the record |
| `Institution/Company` | Text | 100 | Institution or company |
| `Cost` | Decimal |  | Cost |
| `Course Grade` | Text | 50 | Course grade |
| `Employee Status` | Enum |  | Status of the employee (0 Active, 1 Inactive, 2 Terminated) |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Human Resource Comment Line |
| `Expiration Date` | Date |  | End date or expiration date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | Matches No. |
| `Qualification Code` | [`Qualification`](#qualification) | Matches Code |

## Qualification

Definitions of qualifications

> Table number 5202. SQL name: `[COMPANY NAME$Qualification$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Qualification]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Qualified Employees` | Boolean |  | Some employees have this qualification; FlowField, not in SQL, calculated from Employee Qualification |

## Employee Relative

Relatives of employees

> Table number 5205. SQL name: `[COMPANY NAME$Employee Relative$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Employee Relative]` in NAV (if that version has it).

**Primary key:** `Employee No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Employee No.` | Code | 20 | Number of the employee card |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Relative Code` | Code | 10 | Relationship code |
| `First Name` | Text | 30 | Name shown for the record |
| `Middle Name` | Text | 30 | Middle name |
| `Last Name` | Text | 30 | Family name |
| `Birth Date` | Date |  | Date of birth |
| `Phone No.` | Text | 30 | Phone |
| `Relative's Employee No.` | Code | 20 | Employee number of the relative |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Human Resource Comment Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | Matches No. |
| `Relative Code` | [`Relative`](#relative) | Matches Code |
| `Relative's Employee No.` | [`Employee`](#employee) | Matches No. |

## Relative

Definitions of relationships

> Table number 5204. SQL name: `[COMPANY NAME$Relative$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Relative]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Misc. Article

Types of articles given to employees (phone, car, key)

> Table number 5213. SQL name: `[COMPANY NAME$Misc_ Article$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Misc_ Article]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Misc. Article Information

Articles given to an employee

> Table number 5214. SQL name: `[COMPANY NAME$Misc_ Article Information$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Misc_ Article Information]` in NAV (if that version has it).

**Primary key:** `Employee No., Misc. Article Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Employee No.` | Code | 20 | Number of the employee card |
| `Misc. Article Code` | Code | 10 | Miscellaneous article code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `From Date` | Date |  | First day it is valid or takes place |
| `To Date` | Date |  | Last day it is valid or takes place |
| `In Use` | Boolean |  | In use |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Human Resource Comment Line |
| `Serial No.` | Text | 50 | Serial number of the individual unit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | Matches No. |
| `Misc. Article Code` | [`Misc. Article`](#misc-article) | Matches Code |

## Confidential

Types of confidential information

> Table number 5215. SQL name: `[COMPANY NAME$Confidential$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Confidential]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Confidential Information

Confidential information about employees

> Table number 5216. SQL name: `[COMPANY NAME$Confidential Information$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Confidential Information]` in NAV (if that version has it).

**Primary key:** `Employee No., Confidential Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Employee No.` | Code | 20 | Number of the employee card |
| `Confidential Code` | Code | 10 | Confidential information code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from HR Confidential Comment Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | Matches No. |
| `Confidential Code` | [`Confidential`](#confidential) | Matches Code |

## Employment Contract

Types of employment contracts

> Table number 5211. SQL name: `[COMPANY NAME$Employment Contract$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Employment Contract]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `No. of Contracts` | Integer |  | Number of contracts; FlowField, not in SQL, calculated from Employee |

## Cause of Inactivity

Causes of inactivity

> Table number 5210. SQL name: `[COMPANY NAME$Cause of Inactivity$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cause of Inactivity]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Grounds for Termination

Grounds for termination

> Table number 5217. SQL name: `[COMPANY NAME$Grounds for Termination$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Grounds for Termination]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Employee Statistics Group

Employee statistics groups

> Table number 5212. SQL name: `[COMPANY NAME$Employee Statistics Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Employee Statistics Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Union

Unions

> Table number 5209. SQL name: `[COMPANY NAME$Union$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Union]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Address` | Text | 100 | Street address |
| `Post Code` | Code | 20 | Postal code |
| `City` | Text | 30 | City in the address |
| `Phone No.` | Text | 30 | Phone |
| `No. of Members Employed` | Integer |  | Number of members employed; FlowField, not in SQL, calculated from Employee |
| `Name 2` | Text | 50 | Second name line |
| `Address 2` | Text | 50 | Second address line |
| `County` | Text | 30 | County or state |
| `Fax No.` | Text | 30 | Fax |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `Country/Region Code` | Code | 10 | Country or region in the address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## Human Resource Unit of Measure

Units of measure for absence

> Table number 5220. SQL name: `[COMPANY NAME$Human Resource Unit of Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Human Resource Unit of Measure]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |

## Human Resource Comment Line

Human resources comments

> Table number 5208. SQL name: `[COMPANY NAME$Human Resource Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Human Resource Comment Line]` in NAV (if that version has it).

**Primary key:** `Table Name, No., Table Line No., Alternative Address Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Name` | Enum |  | Table the comment belongs to (0 Employee, 1 Alternative Address, 2 Employee Qualification, 3 Employee Relative, 4 Employee Absence, 5 Misc. Article Information, 6 Confidential Information) |
| `No.` | Code | 20 | Number that identifies the record |
| `Table Line No.` | Integer |  | Line number in the table |
| `Alternative Address Code` | Code | 10 | Code of the alternative address |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Employee`](#employee) | Matches No.; when Table Name = Employee |
| `No.` | [`Alternative Address`](#alternative-address) | Matches Employee No.; when Table Name = Alternative Address |
| `No.` | [`Employee Qualification`](#employee-qualification) | Matches Employee No.; when Table Name = Employee Qualification |
| `No.` | [`Misc. Article Information`](#misc-article-information) | Matches Employee No.; when Table Name = Misc. Article Information |
| `No.` | [`Confidential Information`](#confidential-information) | Matches Employee No.; when Table Name = Confidential Information |
| `No.` | [`Employee Absence`](#employee-absence) | Matches Employee No.; when Table Name = Employee Absence |
| `No.` | [`Employee Relative`](#employee-relative) | Matches Employee No.; when Table Name = Employee Relative |
| `Alternative Address Code` | [`Alternative Address`](#alternative-address) | Matches Code; Employee No. = No.; when Table Name = Alternative Address |

## Human Resources Setup

Human resources setup (single row)

> Table number 5218. SQL name: `[COMPANY NAME$Human Resources Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Human Resources Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Employee Nos.` | Code | 20 | Number series for employees |
| `Base Unit of Measure` | Code | 10 | Unit the inventory is kept in |
| `Automatically Create Resource` | Boolean |  | Create a resource card automatically |
| `Allow Multiple Posting Groups` | Boolean |  | Lets one card use more than one posting group |
| `Check Multiple Posting Groups` | Enum |  | Check multiple posting groups |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Employee Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Base Unit of Measure` | [`Human Resource Unit of Measure`](#human-resource-unit-of-measure) | Matches Code |

## Employee Templ.

Templates for creating new employees

> Table number 1384. SQL name: `[COMPANY NAME$Employee Templ_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Employee Templ_]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `City` | Text | 30 | City in the address |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `Gender` | Enum |  | Gender (0 blank, 1 Female, 2 Male, 3 Non-binary/gender diverse, 4 Self-Described, 5 I don't wish to answer) |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Manager No.` | Code | 20 | Employee number of the manager |
| `Emplymt. Contract Code` | Code | 10 | Employment contract code |
| `Statistics Group Code` | Code | 10 | Statistics group code |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Company E-Mail` | Text | 80 | Company email |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Employee Posting Group` | Code | 20 | Group that decides the employee payables account |
| `Application Method` | Enum |  | Application method (0 Manual, 1 Apply to Oldest) |
| `Allow Multiple Posting Groups` | Boolean |  | Lets one card use more than one posting group |
| `Cost Center Code` | Code | 20 | Cost center in cost accounting |
| `Cost Object Code` | Code | 20 | Cost object in cost accounting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Manager No.` | [`Employee`](#employee) | Matches No. |
| `Emplymt. Contract Code` | [`Employment Contract`](#employment-contract) | Matches Code |
| `Statistics Group Code` | [`Employee Statistics Group`](#employee-statistics-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Employee Posting Group` | [`Employee Posting Group`](#employee-posting-group) | Matches Code |
| `Cost Center Code` | [`Cost Center`](18-maliyet-nakit.md#cost-center) | Matches Code |
| `Cost Object Code` | [`Cost Object`](18-maliyet-nakit.md#cost-object) | Matches Code |

## Alt. Employee Posting Group

Groups that can be used in place of an employee group

> Table number 962. SQL name: `[COMPANY NAME$Alt_ Employee Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Alt_ Employee Posting Group]` in NAV (if that version has it).

**Primary key:** `Employee Posting Group, Alt. Employee Posting Group`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Employee Posting Group` | Code | 20 | Group that decides the employee payables account |
| `Alt. Employee Posting Group` | Code | 20 | Alternative employee posting group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Employee Posting Group` | [`Employee Posting Group`](#employee-posting-group) | Matches Code |
| `Alt. Employee Posting Group` | [`Employee Posting Group`](#employee-posting-group) | Matches Code |

## Nationality

Definitions of nationalities

> Table number 5226. SQL name: `[COMPANY NAME$Nationality$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Nationality]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## HR Confidential Comment Line

Comments on confidential information

> Table number 5219. SQL name: `[COMPANY NAME$HR Confidential Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$HR Confidential Comment Line]` in NAV (if that version has it).

**Primary key:** `Table Name, No., Code, Table Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Name` | Option |  | Name of the table referred to |
| `No.` | Code | 20 | Number that identifies the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Table Line No.` | Integer |  | Line number in the table |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Employee`](#employee) | Matches No. |
| `Code` | [`Confidential`](#confidential) | Matches Code |
