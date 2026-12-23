# Banking and Payments

[← Home](../README.md) · [Türkçe](../../moduller/04-banka-odeme.md) · 34 tables

| Table | Description |
|---|---|
| [`Bank Account`](#bank-account) | Bank account card (cash accounts are usually kept here too) |
| [`Bank Account Ledger Entry`](#bank-account-ledger-entry) | Bank account ledger entries |
| [`Bank Account Posting Group`](#bank-account-posting-group) | Bank account posting groups |
| [`Check Ledger Entry`](#check-ledger-entry) | Entries of issued checks |
| [`Bank Acc. Reconciliation`](#bank-acc-reconciliation) | Headers of open bank reconciliations |
| [`Bank Acc. Reconciliation Line`](#bank-acc-reconciliation-line) | Lines of open bank reconciliations (statement lines) |
| [`Bank Account Statement`](#bank-account-statement) | Posted bank account statement headers |
| [`Bank Account Statement Line`](#bank-account-statement-line) | Posted bank account statement lines |
| [`Applied Payment Entry`](#applied-payment-entry) | Entries that a statement line is applied to |
| [`Posted Payment Recon. Hdr`](#posted-payment-recon-hdr) | Posted payment reconciliation headers |
| [`Posted Payment Recon. Line`](#posted-payment-recon-line) | Posted payment reconciliation lines |
| [`Bank Pmt. Appl. Rule`](#bank-pmt-appl-rule) | Rules for automatic payment application |
| [`Text-to-Account Mapping`](#text-to-account-mapping) | Mappings from statement text to accounts |
| [`Bank Export/Import Setup`](#bank-exportimport-setup) | Definitions for importing and exporting bank files |
| [`Bank Clearing Standard`](#bank-clearing-standard) | Bank clearing standards |
| [`SWIFT Code`](#swift-code) | SWIFT codes |
| [`Payment Method`](#payment-method) | Payment methods (cash, bank transfer, check) |
| [`Payment Method Translation`](#payment-method-translation) | Translations of payment method descriptions |
| [`Payment Registration Setup`](#payment-registration-setup) | User settings of the payment registration page |
| [`Credit Transfer Register`](#credit-transfer-register) | Register of credit transfer files |
| [`Credit Transfer Entry`](#credit-transfer-entry) | Payments in credit transfer files |
| [`Direct Debit Collection`](#direct-debit-collection) | Direct debit file headers |
| [`Direct Debit Collection Entry`](#direct-debit-collection-entry) | Direct debit file lines |
| [`SEPA Direct Debit Mandate`](#sepa-direct-debit-mandate) | SEPA direct debit mandates of customers |
| [`Online Bank Acc. Link`](#online-bank-acc-link) | Link between a bank account and an online bank account |
| [`Payment Service Setup`](#payment-service-setup) | Services that add a payment link to documents |
| [`Positive Pay Entry`](#positive-pay-entry) | Positive Pay files sent to the bank |
| [`Positive Pay Entry Detail`](#positive-pay-entry-detail) | Checks in a Positive Pay file |
| [`Bank Pmt. Appl. Settings`](#bank-pmt-appl-settings) | Settings for automatic payment application (single row) |
| [`Payment Matching Details`](#payment-matching-details) | Explanations of the suggested payment application |
| [`Pmt. Rec. Applied-to Entry`](#pmt-rec-applied-to-entry) | Entries applied in a payment reconciliation |
| [`Payment Rec. Related Entry`](#payment-rec-related-entry) | Related entries of a payment reconciliation to undo |
| [`Credit Trans Re-export History`](#credit-trans-re-export-history) | History of re-exported credit transfer files |
| [`Payment Jnl. Export Error Text`](#payment-jnl-export-error-text) | Errors that occur when payment files are created |

## Bank Account

Bank account card (cash accounts are usually kept here too)

> Table number 270. SQL name: `[COMPANY NAME$Bank Account$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bank Account]` in NAV (if that version has it).

> The balance is a FlowField: sum `Amount` in `Bank Account Ledger Entry`. There is no separate table for cash accounts.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number of the bank account |
| `Name` | Text | 100 | Name shown for the record |
| `Search Name` | Code | 100 | Alternative name used when searching |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Contact` | Text | 100 | Name of the contact person |
| `Phone No.` | Text | 30 | Phone |
| `Telex No.` | Text | 20 | Telex number (old field) |
| `Bank Account No.` | Text | 30 | Number of the bank account |
| `Transit No.` | Text | 20 | Transit number |
| `Territory Code` | Code | 10 | Sales territory it belongs to |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Chain Name` | Code | 10 | Chain name |
| `Min. Balance` | Decimal |  | Minimum balance |
| `Bank Acc. Posting Group` | Code | 20 | Bank account posting group |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Statistics Group` | Integer |  | Group used in statistics |
| `Our Contact Code` | Code | 20 | Code of our responsible person |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Comment Line |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Last Statement No.` | Code | 20 | Number of the last statement |
| `Last Payment Statement No.` | Code | 20 | Last payment statement number |
| `Pmt. Rec. No. Series` | Code | 20 | Number series for payment reconciliations |
| `Last Date Modified` | Date |  | Date last changed |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Balance` | Decimal |  | Balance; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Balance (LCY)` | Decimal |  | Balance, in local currency; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Net Change` | Decimal |  | Net change in the period; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Net Change (LCY)` | Decimal |  | Net change in the period, in local currency; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Total on Checks` | Decimal |  | Total of the checks; FlowField, not in SQL, calculated from Check Ledger Entry |
| `Use as Default for Currency` | Boolean |  | Default for this currency |
| `Fax No.` | Text | 30 | Fax |
| `Telex Answer Back` | Text | 20 | Telex answer back code |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `Last Check No.` | Code | 20 | Last check number |
| `Balance Last Statement` | Decimal |  | Balance on the last statement |
| `Balance at Date` | Decimal |  | Balance at date; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Balance at Date (LCY)` | Decimal |  | Balance at date, in local currency; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Debit Amount (LCY)` | Decimal |  | Debit amount, in local currency; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Credit Amount (LCY)` | Decimal |  | Credit amount, in local currency; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Bank Branch No.` | Text | 20 | Bank branch code |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Check Report ID` | Integer |  | Number of the check report |
| `Check Report Name` | Text | 250 | Name of the check report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `IBAN` | Code | 50 | IBAN |
| `SWIFT Code` | Code | 20 | International bank code (BIC) |
| `Bank Statement Import Format` | Code | 20 | Format for importing bank statements |
| `Credit Transfer Msg. Nos.` | Code | 20 | Number series for credit transfer messages |
| `Direct Debit Msg. Nos.` | Code | 20 | Number series for direct debit messages |
| `SEPA Direct Debit Exp. Format` | Code | 20 | SEPA direct debit file format |
| `Bank Stmt. Service Record ID` | RecordId |  | Registration for the bank statement service |
| `Transaction Import Timespan` | Integer |  | Range of days to import |
| `Automatic Stmt. Import Enabled` | Boolean |  | Import statements automatically |
| `IntercompanyEnable` | Boolean |  | Open for intercompany use |
| `Image` | Media |  | Image (media) |
| `Creditor No.` | Code | 35 | Number that identifies the vendor in payments |
| `Payment Export Format` | Code | 20 | Payment file format |
| `Bank Clearing Code` | Text | 50 | Bank clearing code |
| `Bank Clearing Standard` | Text | 50 | Bank clearing standard |
| `Match Tolerance Type` | Option |  | Match tolerance type (0 Percentage, 1 Amount) |
| `Match Tolerance Value` | Decimal |  | Match tolerance value |
| `Disable Automatic Pmt Matching` | Boolean |  | Turn off automatic payment application |
| `Disable Bank Rec. Optimization` | Boolean |  | Turn off the bank reconciliation improvement |
| `Positive Pay Export Code` | Code | 20 | Positive Pay file code |
| `Check Transmitted` | Boolean |  | Check has been transmitted |
| `Mobile Phone No.` | Text | 30 | Mobile phone |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Territory Code` | [`Territory`](20-genel.md#territory) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Bank Acc. Posting Group` | [`Bank Account Posting Group`](#bank-account-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Our Contact Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Pmt. Rec. No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `SWIFT Code` | [`SWIFT Code`](#swift-code) | Matches Code |
| `Bank Statement Import Format` | [`Bank Export/Import Setup`](#bank-exportimport-setup) | Matches Code |
| `Credit Transfer Msg. Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Direct Debit Msg. Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `SEPA Direct Debit Exp. Format` | [`Bank Export/Import Setup`](#bank-exportimport-setup) | Matches Code |
| `Payment Export Format` | [`Bank Export/Import Setup`](#bank-exportimport-setup) | Matches Code |
| `Bank Clearing Standard` | [`Bank Clearing Standard`](#bank-clearing-standard) | Matches Code |
| `Positive Pay Export Code` | [`Bank Export/Import Setup`](#bank-exportimport-setup) | Matches Code |

## Bank Account Ledger Entry

Bank account ledger entries

> Table number 271. SQL name: `[COMPANY NAME$Bank Account Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bank Account Ledger Entry]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Remaining Amount` | Decimal |  | Amount that is still open |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Bank Acc. Posting Group` | Code | 20 | Bank account posting group |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Our Contact Code` | Code | 20 | Code of our responsible person |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Open` | Boolean |  | Whether it is open |
| `Positive` | Boolean |  | Whether the amount is positive |
| `Closed by Entry No.` | Integer |  | Number of the entry that closed it |
| `Closed at Date` | Date |  | Closing date |
| `Journal Templ. Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Statement Status` | Option |  | Reconciliation status of the statement (0 Open, 1 Bank Acc. Entry Applied, 2 Check Entry Applied, 3 Closed) |
| `Statement No.` | Code | 20 | Bank statement it belongs to |
| `Statement Line No.` | Integer |  | Line on the bank statement |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Debit Amount (LCY)` | Decimal |  | Debit amount, in local currency |
| `Credit Amount (LCY)` | Decimal |  | Credit amount, in local currency |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Reversed` | Boolean |  | The entry has been reversed |
| `Reversed by Entry No.` | Integer |  | Number of the entry that reverses this one |
| `Reversed Entry No.` | Integer |  | Number of the entry that was reversed |
| `Statement Date` | Date |  | Date of the bank statement; FlowField, not in SQL, calculated from Bank Acc. Reconciliation |
| `Check Ledger Entries` | Integer |  | Number of linked check entries; FlowField, not in SQL, calculated from Check Ledger Entry |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8; FlowField, not in SQL, calculated from Dimension Set Entry |
| `EA Corp Card Trans Entry No.` | Integer |  | Entry number of the card transaction; added by Expense Agent |
| `EA Corp Card Settle Entry No.` | Integer |  | Entry number of the card settlement; added by Expense Agent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Bank Acc. Posting Group` | [`Bank Account Posting Group`](#bank-account-posting-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Our Contact Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Closed by Entry No.` | [`Bank Account Ledger Entry`](#bank-account-ledger-entry) | Matches Entry No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Bal. Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Bal. Account Type = Employee |
| `Statement No.` | [`Bank Acc. Reconciliation Line`](#bank-acc-reconciliation-line) | Matches Statement No.; Bank Account No. = Bank Account No. |
| `Statement Line No.` | [`Bank Acc. Reconciliation Line`](#bank-acc-reconciliation-line) | Matches Statement Line No.; Bank Account No. = Bank Account No.; Statement No. = Statement No. |
| `Reversed by Entry No.` | [`Bank Account Ledger Entry`](#bank-account-ledger-entry) | Matches Entry No. |
| `Reversed Entry No.` | [`Bank Account Ledger Entry`](#bank-account-ledger-entry) | Matches Entry No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `EA Corp Card Trans Entry No.` | [`EA Corp Card Trans`](28-masraf.md#ea-corp-card-trans) | Matches Entry No. |
| `EA Corp Card Settle Entry No.` | [`EA Corp Card Settlement`](28-masraf.md#ea-corp-card-settlement) | Matches Settlement Entry No. |

## Bank Account Posting Group

Bank account posting groups

> Table number 277. SQL name: `[COMPANY NAME$Bank Account Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bank Account Posting Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Check Ledger Entry

Entries of issued checks

> Table number 272. SQL name: `[COMPANY NAME$Check Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Check Ledger Entry]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Bank Account Ledger Entry No.` | Integer |  | Number of the bank account ledger entry |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Check Date` | Date |  | Check date |
| `Check No.` | Code | 20 | Number printed on the check |
| `Check Type` | Option |  | Check type (0 Total Check, 1 Partial Check) |
| `Bank Payment Type` | Enum |  | Bank payment type (0 blank, 1 Computer Check, 2 Manual Check, 3 Electronic Payment, 4 Electronic Payment-IAT) |
| `Entry Status` | Option |  | Status of the check (0 blank, 1 Printed, 2 Voided, 3 Posted, 4 Financially Voided, 5 Test Print, 6 Exported, 7 Transmitted) |
| `Original Entry Status` | Option |  | Previous status of the check (0 blank, 1 Printed, 2 Voided, 3 Posted, 4 Financially Voided) |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Open` | Boolean |  | Whether it is open |
| `Statement Status` | Option |  | Reconciliation status of the statement (0 Open, 1 Bank Acc. Entry Applied, 2 Check Entry Applied, 3 Closed) |
| `Statement No.` | Code | 20 | Bank statement it belongs to |
| `Statement Line No.` | Integer |  | Line on the bank statement |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Data Exch. Entry No.` | Integer |  | Data exchange entry number |
| `Data Exch. Voided Entry No.` | Integer |  | Data exchange entry that was voided |
| `Positive Pay Exported` | Boolean |  | Exported to the Positive Pay file |
| `Print Gen Jnl Line SystemId` | Guid |  | SystemId of the journal line that was printed |
| `Withholding Tax Amount` | Decimal |  | Withholding tax amount; added by Withholding Tax |
| `WHT Interest Amount` | Decimal |  | Interest amount (payment with withholding tax); added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |
| `Bank Account Ledger Entry No.` | [`Bank Account Ledger Entry`](#bank-account-ledger-entry) | Matches Entry No. |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Statement No.` | [`Bank Acc. Reconciliation Line`](#bank-acc-reconciliation-line) | Matches Statement No.; Bank Account No. = Bank Account No. |
| `Statement Line No.` | [`Bank Acc. Reconciliation Line`](#bank-acc-reconciliation-line) | Matches Statement Line No.; Bank Account No. = Bank Account No.; Statement No. = Statement No. |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Data Exch. Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Matches Entry No. |
| `Data Exch. Voided Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Matches Entry No. |

## Bank Acc. Reconciliation

Headers of open bank reconciliations

> Table number 273. SQL name: `[COMPANY NAME$Bank Acc_ Reconciliation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bank Acc_ Reconciliation]` in NAV (if that version has it).

**Primary key:** `Statement Type, Bank Account No., Statement No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Statement No.` | Code | 20 | Bank statement it belongs to |
| `Statement Ending Balance` | Decimal |  | Ending balance of the statement |
| `Statement Date` | Date |  | Date of the bank statement |
| `Balance Last Statement` | Decimal |  | Balance on the last statement |
| `Bank Statement` | Blob |  | Bank statement file |
| `Total Balance on Bank Account` | Decimal |  | Total balance on the bank account; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Total Applied Amount` | Decimal |  | Total applied amount; FlowField, not in SQL, calculated from Bank Acc. Reconciliation Line |
| `Total Transaction Amount` | Decimal |  | Total transaction amount; FlowField, not in SQL, calculated from Bank Acc. Reconciliation Line |
| `Total Unposted Applied Amount` | Decimal |  | Amount applied but not posted; FlowField, not in SQL, calculated from Bank Acc. Reconciliation Line |
| `Total Difference` | Decimal |  | Total difference; FlowField, not in SQL, calculated from Bank Acc. Reconciliation Line |
| `Total Paid Amount` | Decimal |  | Total amount paid out; FlowField, not in SQL, calculated from Bank Acc. Reconciliation Line |
| `Total Received Amount` | Decimal |  | Total amount received; FlowField, not in SQL, calculated from Bank Acc. Reconciliation Line |
| `Statement Type` | Enum |  | Statement type (0 Bank Reconciliation, 1 Payment Application) |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Post Payments Only` | Boolean |  | Post payments only |
| `Import Posted Transactions` | Option |  | Import posted transactions as well (0 blank, 1 Yes, 2 No) |
| `Total Outstd Bank Transactions` | Decimal |  | Total of outstanding bank transactions; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Total Outstd Payments` | Decimal |  | Total of outstanding payments; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Bank Account Balance (LCY)` | Decimal |  | Bank account balance, in local currency; FlowField, not in SQL, calculated from Bank Account Ledger Entry |
| `Total Positive Adjustments` | Decimal |  | Total of positive differences; FlowField, not in SQL, calculated from Bank Acc. Reconciliation Line |
| `Total Negative Adjustments` | Decimal |  | Total of negative differences; FlowField, not in SQL, calculated from Bank Acc. Reconciliation Line |
| `Copy VAT Setup to Jnl. Line` | Boolean |  | Copy the VAT setup to the journal line |
| `Bank Account Name` | Text | 100 | Bank account name; FlowField, not in SQL, calculated from Bank Account |
| `Allow Duplicated Transactions` | Boolean |  | Allow duplicate transactions |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Bank Acc. Reconciliation Line

Lines of open bank reconciliations (statement lines)

> Table number 274. SQL name: `[COMPANY NAME$Bank Acc_ Reconciliation Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bank Acc_ Reconciliation Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Primary key:** `Statement Type, Bank Account No., Statement No., Statement Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Statement No.` | Code | 20 | Bank statement it belongs to |
| `Statement Line No.` | Integer |  | Line on the bank statement |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Transaction Date` | Date |  | Transaction date |
| `Description` | Text | 100 | Text that describes the record |
| `Statement Amount` | Decimal |  | Statement amount |
| `Difference` | Decimal |  | Difference |
| `Applied Amount` | Decimal |  | Amount settled against other entries |
| `Applied Entries` | Integer |  | Number of applied entries |
| `Value Date` | Date |  | Value date |
| `Ready for Application` | Boolean |  | Ready to match |
| `Check No.` | Code | 20 | Number printed on the check |
| `Related-Party Name` | Text | 250 | Name of the related party |
| `Additional Transaction Info` | Text | 100 | Additional transaction information |
| `Data Exch. Entry No.` | Integer |  | Data exchange entry number |
| `Data Exch. Line No.` | Integer |  | Data exchange line number |
| `Statement Type` | Enum |  | Statement type (0 Bank Reconciliation, 1 Payment Application) |
| `Account Type` | Enum |  | Account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Transaction Text` | Text | 140 | Transaction text |
| `Related-Party Bank Acc. No.` | Text | 100 | Bank account of the related party |
| `Related-Party Address` | Text | 100 | Address of the related party |
| `Related-Party City` | Text | 50 | City of the related party |
| `Payment Reference No.` | Code | 50 | Payment reference number |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Match Confidence` | Enum |  | Match confidence (0 None, 1 Low, 2 Medium, 3 High, 4 High - Text-to-Account Mapping, 5 Manual, 6 Accepted); FlowField, not in SQL, calculated from Applied Payment Entry |
| `Match Quality` | Integer |  | Match score; FlowField, not in SQL, calculated from Applied Payment Entry |
| `Sorting Order` | Integer |  | Sorting value |
| `Parent Line No.` | Integer |  | Number of the parent line |
| `Transaction ID` | Text | 50 | Bank transaction number |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `EA Corp Card Trans Entry No.` | Integer |  | Entry number of the card transaction; added by Expense Agent |
| `EA Posted Exp. Report No.` | Code | 20 | Posted expense report number; added by Expense Agent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |
| `Statement No.` | [`Bank Acc. Reconciliation`](#bank-acc-reconciliation) | Matches Statement No.; Bank Account No. = Bank Account No. |
| `Data Exch. Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Matches Entry No. |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Account Type = G/L Account |
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Account No.` | [`Bank Account`](#bank-account) | Matches No.; when Account Type = Bank Account |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Account Type = Fixed Asset |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Account Type = IC Partner |
| `Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Account Type = Employee |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `EA Corp Card Trans Entry No.` | [`EA Corp Card Trans`](28-masraf.md#ea-corp-card-trans) | Matches Entry No. |
| `EA Posted Exp. Report No.` | [`Posted Expense Report Header`](28-masraf.md#posted-expense-report-header) | Matches No. |

## Bank Account Statement

Posted bank account statement headers

> Table number 275. SQL name: `[COMPANY NAME$Bank Account Statement$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bank Account Statement]` in NAV (if that version has it).

**Primary key:** `Bank Account No., Statement No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Statement No.` | Code | 20 | Bank statement it belongs to |
| `Statement Ending Balance` | Decimal |  | Ending balance of the statement |
| `Statement Date` | Date |  | Date of the bank statement |
| `Balance Last Statement` | Decimal |  | Balance on the last statement |
| `Bank Account Name` | Text | 100 | Bank account name; FlowField, not in SQL, calculated from Bank Account |
| `G/L Balance at Posting Date` | Decimal |  | G/L balance on the posting date |
| `Outstd. Payments at Posting` | Decimal |  | Outstanding payments at the time of posting |
| `Outstd. Transact. at Posting` | Decimal |  | Outstanding transactions at the time of posting |
| `Total Pos. Diff. at Posting` | Decimal |  | Positive differences at the time of posting |
| `Total Neg. Diff. at Posting` | Decimal |  | Negative differences at the time of posting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |

## Bank Account Statement Line

Posted bank account statement lines

> Table number 276. SQL name: `[COMPANY NAME$Bank Account Statement Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bank Account Statement Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Primary key:** `Bank Account No., Statement No., Statement Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Statement No.` | Code | 20 | Bank statement it belongs to |
| `Statement Line No.` | Integer |  | Line on the bank statement |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Transaction Date` | Date |  | Transaction date |
| `Description` | Text | 100 | Text that describes the record |
| `Statement Amount` | Decimal |  | Statement amount |
| `Difference` | Decimal |  | Difference |
| `Applied Amount` | Decimal |  | Amount settled against other entries |
| `Type` | Enum |  | Kind of record (0 Bank Account Ledger Entry, 1 Check Ledger Entry, 2 Difference) |
| `Applied Entries` | Integer |  | Number of applied entries |
| `Value Date` | Date |  | Value date |
| `Check No.` | Code | 20 | Number printed on the check |
| `Transaction ID` | Text | 50 | Bank transaction number |
| `EA Corp Card Trans Entry No.` | Integer |  | Entry number of the card transaction; added by Expense Agent |
| `EA Posted Exp. Report No.` | Code | 20 | Posted expense report number; added by Expense Agent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |
| `Statement No.` | [`Bank Account Statement`](#bank-account-statement) | Matches Statement No.; Bank Account No. = Bank Account No. |
| `EA Corp Card Trans Entry No.` | [`EA Corp Card Trans`](28-masraf.md#ea-corp-card-trans) | Matches Entry No. |
| `EA Posted Exp. Report No.` | [`Posted Expense Report Header`](28-masraf.md#posted-expense-report-header) | Matches No. |

## Applied Payment Entry

Entries that a statement line is applied to

> Table number 1294. SQL name: `[COMPANY NAME$Applied Payment Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Applied Payment Entry]` in NAV (if that version has it).

**Primary key:** `Statement Type, Bank Account No., Statement No., Statement Line No., Account Type, Account No., Applies-to Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Statement No.` | Code | 20 | Bank statement it belongs to |
| `Statement Line No.` | Integer |  | Line on the bank statement |
| `Statement Type` | Enum |  | Statement type (0 Bank Reconciliation, 1 Payment Application) |
| `Account Type` | Enum |  | Account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Applies-to Entry No.` | Integer |  | Number of the entry to apply to |
| `Applied Amount` | Decimal |  | Amount settled against other entries |
| `Applied Pmt. Discount` | Decimal |  | Payment discount given |
| `Quality` | Integer |  | Match score |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Match Confidence` | Enum |  | Match confidence (0 None, 1 Low, 2 Medium, 3 High, 4 High - Text-to-Account Mapping, 5 Manual, 6 Accepted) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |
| `Statement No.` | [`Bank Acc. Reconciliation`](#bank-acc-reconciliation) | Matches Statement No.; Bank Account No. = Bank Account No.; Statement Type = Statement Type |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Account Type = G/L Account |
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Account No.` | [`Bank Account`](#bank-account) | Matches No.; when Account Type = Bank Account |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Account Type = Fixed Asset |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Account Type = IC Partner |
| `Applies-to Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Matches Entry No.; when Account Type = G/L Account |
| `Applies-to Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Matches Entry No.; when Account Type = Customer |
| `Applies-to Entry No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Matches Entry No.; when Account Type = Vendor |
| `Applies-to Entry No.` | [`Bank Account Ledger Entry`](#bank-account-ledger-entry) | Matches Entry No.; when Account Type = Bank Account |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Posted Payment Recon. Hdr

Posted payment reconciliation headers

> Table number 1295. SQL name: `[COMPANY NAME$Posted Payment Recon_ Hdr$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Payment Recon_ Hdr]` in NAV (if that version has it).

**Primary key:** `Bank Account No., Statement No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Statement No.` | Code | 20 | Bank statement it belongs to |
| `Statement Ending Balance` | Decimal |  | Ending balance of the statement |
| `Statement Date` | Date |  | Date of the bank statement |
| `Bank Statement` | Blob |  | Bank statement file |
| `Is Reconciled` | Boolean |  | Reconciliation is complete; FlowField, not in SQL, calculated from Posted Payment Recon. Line |
| `Is Reversed` | Boolean |  | The entry has been reversed |
| `G/L Register No.` | Integer |  | Number of the G/L register |
| `Entries found with G/L Reg.` | Boolean |  | Entry found in the general ledger |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |

## Posted Payment Recon. Line

Posted payment reconciliation lines

> Table number 1296. SQL name: `[COMPANY NAME$Posted Payment Recon_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Payment Recon_ Line]` in NAV (if that version has it).

**Primary key:** `Bank Account No., Statement No., Statement Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Statement No.` | Code | 20 | Bank statement it belongs to |
| `Statement Line No.` | Integer |  | Line on the bank statement |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Transaction Date` | Date |  | Transaction date |
| `Description` | Text | 100 | Text that describes the record |
| `Statement Amount` | Decimal |  | Statement amount |
| `Difference` | Decimal |  | Difference |
| `Applied Amount` | Decimal |  | Amount settled against other entries |
| `Type` | Option |  | Kind of record (0 Bank Account Ledger Entry, 1 Check Ledger Entry, 2 Difference) |
| `Applied Entries` | Integer |  | Number of applied entries |
| `Value Date` | Date |  | Value date |
| `Check No.` | Code | 20 | Number printed on the check |
| `Related-Party Name` | Text | 250 | Name of the related party |
| `Additional Transaction Info` | Text | 100 | Additional transaction information |
| `Data Exch. Entry No.` | Integer |  | Data exchange entry number |
| `Data Exch. Line No.` | Integer |  | Data exchange line number |
| `Account Type` | Enum |  | Account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Applied Document No.` | Text | 250 | Number of the applied document |
| `Applied Entry No.` | Text | 250 | Number of the applied entry |
| `Transaction ID` | Text | 250 | Bank transaction number |
| `Reconciled` | Boolean |  | Reconciled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |
| `Statement No.` | [`Posted Payment Recon. Hdr`](#posted-payment-recon-hdr) | Matches Statement No.; Bank Account No. = Bank Account No. |
| `Data Exch. Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Matches Entry No. |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Account Type = G/L Account |
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Account No.` | [`Bank Account`](#bank-account) | Matches No.; when Account Type = Bank Account |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Account Type = Fixed Asset |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Account Type = IC Partner |

## Bank Pmt. Appl. Rule

Rules for automatic payment application

> Table number 1252. SQL name: `[COMPANY NAME$Bank Pmt_ Appl_ Rule$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bank Pmt_ Appl_ Rule]` in NAV (if that version has it).

**Primary key:** `Match Confidence, Priority`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Match Confidence` | Option |  | Match confidence (0 None, 1 Low, 2 Medium, 3 High) |
| `Priority` | Integer |  | Order of importance |
| `Related Party Matched` | Option |  | Related party match (0 Not Considered, 1 Fully, 2 Partially, 3 No) |
| `Doc. No./Ext. Doc. No. Matched` | Option |  | Match on document number (0 Not Considered, 1 Yes, 2 No, 3 Yes - Multiple) |
| `Amount Incl. Tolerance Matched` | Option |  | Amount match within the tolerance (0 Not Considered, 1 One Match, 2 Multiple Matches, 3 No Matches) |
| `Direct Debit Collect. Matched` | Option |  | Direct debit match (0 Not Considered, 1 Yes, 2 No) |
| `Score` | Integer |  | Points or score |
| `Review Required` | Boolean |  | Review is required |
| `Apply Immediatelly` | Boolean |  | Apply immediately |

## Text-to-Account Mapping

Mappings from statement text to accounts

> Table number 1251. SQL name: `[COMPANY NAME$Text-to-Account Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Text-to-Account Mapping]` in NAV (if that version has it).

**Primary key:** `Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Mapping Text` | Text | 250 | Text to find |
| `Debit Acc. No.` | Code | 20 | Debit account number |
| `Credit Acc. No.` | Code | 20 | Credit account number |
| `Bal. Source Type` | Option |  | Source type of the balancing side (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account) |
| `Bal. Source No.` | Code | 20 | Source number of the balancing side |
| `Vendor No.` | Code | 20 | Number of the vendor card |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Debit Acc. No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Credit Acc. No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Bal. Source No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Source Type = G/L Account |
| `Bal. Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Source Type = Customer |
| `Bal. Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Source Type = Vendor |
| `Bal. Source No.` | [`Bank Account`](#bank-account) | Matches No.; when Bal. Source Type = Bank Account |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |

## Bank Export/Import Setup

Definitions for importing and exporting bank files

> Table number 1200. SQL name: `[COMPANY NAME$Bank Export_Import Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bank Export_Import Setup]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Direction` | Option |  | Direction (0 Export, 1 Import, 2 Export-Positive Pay) |
| `Processing Codeunit ID` | Integer |  | Number of the codeunit that does the processing |
| `Processing Codeunit Name` | Text | 249 | Name of the codeunit that does the processing; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Processing XMLport ID` | Integer |  | Number of the XMLport that does the processing |
| `Processing XMLport Name` | Text | 249 | Name of the XMLport that does the processing; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Data Exch. Def. Code` | Code | 20 | Data exchange definition code |
| `Data Exch. Def. Name` | Text | 100 | Name of the data exchange definition; FlowField, not in SQL, calculated from Data Exch. Def |
| `Preserve Non-Latin Characters` | Boolean |  | Preserve non-Latin characters |
| `Check Export Codeunit` | Integer |  | Number of the file handling codeunit |
| `Check Export Codeunit Name` | Text | 249 | Name of the file handling codeunit; FlowField, not in SQL, calculated from AllObjWithCaption |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Exch. Def. Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Matches Code; when Direction = Import |

## Bank Clearing Standard

Bank clearing standards

> Table number 1280. SQL name: `[COMPANY NAME$Bank Clearing Standard$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bank Clearing Standard]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Text | 50 | Short code that identifies the record |
| `Description` | Text | 80 | Text that describes the record |

## SWIFT Code

SWIFT codes

> Table number 1210. SQL name: `[COMPANY NAME$SWIFT Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$SWIFT Code]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 100 | Name shown for the record |

## Payment Method

Payment methods (cash, bank transfer, check)

> Table number 289. SQL name: `[COMPANY NAME$Payment Method$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Payment Method]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Direct Debit` | Boolean |  | Direct debit |
| `Direct Debit Pmt. Terms Code` | Code | 10 | Payment terms code for direct debits |
| `Pmt. Export Line Definition` | Code | 20 | Line definition of the payment file |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |
| `Payment Means Code` | Code | 3 | Payment means code for e-invoices |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Direct Debit Pmt. Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |

## Payment Method Translation

Translations of payment method descriptions

> Table number 466. SQL name: `[COMPANY NAME$Payment Method Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Payment Method Translation]` in NAV (if that version has it).

**Primary key:** `Payment Method Code, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Payment Method Code` | [`Payment Method`](#payment-method) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Payment Registration Setup

User settings of the payment registration page

> Table number 980. SQL name: `[COMPANY NAME$Payment Registration Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Payment Registration Setup]` in NAV (if that version has it).

**Primary key:** `User ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Bal. Account Type` | Option |  | Balancing account type (0 blank, 1 G/L Account, 2 Bank Account) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Use this Account as Def.` | Boolean |  | Make this the default account |
| `Auto Fill Date Received` | Boolean |  | Fill in the received date automatically |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](#bank-account) | Matches No.; when Bal. Account Type = Bank Account |

## Credit Transfer Register

Register of credit transfer files

> Table number 1205. SQL name: `[COMPANY NAME$Credit Transfer Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Credit Transfer Register]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `Identifier` | Code | 20 | Identifier |
| `Created Date-Time` | DateTime |  | Date and time created |
| `Created by User` | Code | 50 | User who created it |
| `Status` | Option |  | Stage the record is in (0 Canceled, 1 File Created, 2 File Re-exported) |
| `No. of Transfers` | Integer |  | Number of transfers; FlowField, not in SQL, calculated from Credit Transfer Entry |
| `From Bank Account No.` | Code | 20 | Number of the sender's bank account |
| `From Bank Account Name` | Text | 100 | Name of the sender's bank account; FlowField, not in SQL, calculated from Bank Account |
| `Exported File` | Blob |  | File that was generated |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Created by User` | [`User`](30-platform.md#user) | Matches User Name |
| `From Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |

## Credit Transfer Entry

Payments in credit transfer files

> Table number 1206. SQL name: `[COMPANY NAME$Credit Transfer Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Credit Transfer Entry]` in NAV (if that version has it).

**Primary key:** `Credit Transfer Register No., Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Credit Transfer Register No.` | Integer |  | Credit transfer register number |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Account Type` | Enum |  | Account type (0 Customer, 1 Vendor, 2 Employee) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Applies-to Entry No.` | Integer |  | Number of the entry to apply to |
| `Transfer Date` | Date |  | Transfer date of the payment |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Transfer Amount` | Decimal |  | Transfer amount |
| `Transaction ID` | Text | 35 | Bank transaction number |
| `Canceled` | Boolean |  | The document has been canceled; FlowField, not in SQL, calculated from Credit Transfer Register |
| `Recipient Bank Acc. No.` | Code | 50 | Code of the recipient's bank account |
| `Message to Recipient` | Text | 140 | Message to the recipient |
| `Recipient IBAN` | Code | 50 | IBAN of the recipient |
| `Recipient Bank Account No.` | Code | 30 | Bank account number of the recipient |
| `Recipient Name` | Text | 100 | Name of the recipient |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Credit Transfer Register No.` | [`Credit Transfer Register`](#credit-transfer-register) | Matches No. |
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Applies-to Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Matches Entry No.; when Account Type = Customer |
| `Applies-to Entry No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Matches Entry No.; when Account Type = Vendor |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Direct Debit Collection

Direct debit file headers

> Table number 1207. SQL name: `[COMPANY NAME$Direct Debit Collection$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Direct Debit Collection]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `Identifier` | Code | 20 | Identifier |
| `Created Date-Time` | DateTime |  | Date and time created |
| `Created by User` | Code | 50 | User who created it |
| `Status` | Option |  | Stage the record is in (0 New, 1 Canceled, 2 File Created, 3 Posted, 4 Closed) |
| `No. of Transfers` | Integer |  | Number of transfers; FlowField, not in SQL, calculated from Direct Debit Collection Entry |
| `To Bank Account No.` | Code | 20 | Number of the creditor's bank account |
| `To Bank Account Name` | Text | 100 | Name of the creditor's bank account; FlowField, not in SQL, calculated from Bank Account |
| `Message ID` | Code | 35 | Message number |
| `Partner Type` | Enum |  | Partner type (0 blank, 1 Company, 2 Person) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Created by User` | [`User`](30-platform.md#user) | Matches User Name |
| `To Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |

## Direct Debit Collection Entry

Direct debit file lines

> Table number 1208. SQL name: `[COMPANY NAME$Direct Debit Collection Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Direct Debit Collection Entry]` in NAV (if that version has it).

**Primary key:** `Direct Debit Collection No., Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Direct Debit Collection No.` | Integer |  | Direct debit number |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Applies-to Entry No.` | Integer |  | Number of the entry to apply to |
| `Transfer Date` | Date |  | Transfer date of the payment |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Transfer Amount` | Decimal |  | Transfer amount |
| `Transaction ID` | Text | 35 | Bank transaction number |
| `Sequence Type` | Option |  | Sequence type (0 One Off, 1 First, 2 Recurring, 3 Last) |
| `Status` | Option |  | Stage the record is in (0 New, 1 File Created, 2 Rejected, 3 Posted) |
| `Mandate ID` | Code | 35 | Instruction or mandate number |
| `Mandate Type of Payment` | Option |  | Payment type of the mandate (0 One Off, 1 Recurrent); FlowField, not in SQL, calculated from SEPA Direct Debit Mandate |
| `Customer Name` | Text | 100 | Customer name; FlowField, not in SQL, calculated from Customer |
| `Applies-to Entry Document No.` | Code | 20 | Document number of the entry to apply; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Applies-to Entry Description` | Text | 100 | Description of the entry to apply; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Applies-to Entry Posting Date` | Date |  | Posting date of the entry to apply; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Applies-to Entry Currency Code` | Code | 10 | Currency of the entry to apply; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Applies-to Entry Amount` | Decimal |  | Amount of the entry to apply; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Applies-to Entry Rem. Amount` | Decimal |  | Remaining amount of the entry to apply; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Applies-to Entry Open` | Boolean |  | Whether the entry to apply is open; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Direct Debit Collection Status` | Option |  | Direct debit status (0 New, 1 Canceled, 2 File Created, 3 Posted, 4 Closed); FlowField, not in SQL, calculated from Direct Debit Collection |
| `Payment Reference` | Code | 50 | Reference text or number for the payment; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Message to Recipient` | Text | 140 | Message to the recipient |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Direct Debit Collection No.` | [`Direct Debit Collection`](#direct-debit-collection) | Matches No. |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Applies-to Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Matches Entry No.; Customer No. = Customer No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Mandate ID` | [`SEPA Direct Debit Mandate`](#sepa-direct-debit-mandate) | Matches ID; Customer No. = Customer No. |

## SEPA Direct Debit Mandate

SEPA direct debit mandates of customers

> Table number 1230. SQL name: `[COMPANY NAME$SEPA Direct Debit Mandate$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$SEPA Direct Debit Mandate]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Code | 35 | Identification number |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Customer Bank Account Code` | Code | 20 | Code of the customer's bank account |
| `Valid From` | Date |  | Valid from |
| `Valid To` | Date |  | Valid to |
| `Date of Signature` | Date |  | Date of signature |
| `Type of Payment` | Option |  | Payment type (0 One Off, 1 Recurrent) |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Expected Number of Debits` | Integer |  | Expected number of collections |
| `Debit Counter` | Integer |  | Number of collections made |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Closed` | Boolean |  | No longer open for processing |
| `Ignore Exp. Number of Debits` | Boolean |  | Ignore the expected number of collections |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Customer Bank Account Code` | [`Customer Bank Account`](02-musteri.md#customer-bank-account) | Matches Code; Customer No. = Customer No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Online Bank Acc. Link

Link between a bank account and an online bank account

> Table number 777. SQL name: `[COMPANY NAME$Online Bank Acc_ Link$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Online Bank Acc_ Link]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Online Bank Account ID` | Text | 250 | Online bank account ID |
| `Online Bank ID` | Text | 250 | Online bank ID |
| `Automatic Logon Possible` | Boolean |  | Automatic sign-in is possible |
| `Name` | Text | 50 | Name shown for the record |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Contact` | Text | 50 | Name of the contact person |
| `Bank Account No.` | Text | 30 | Number of the bank account |
| `Temp Linked Bank Account No.` | Code | 20 | Bank account linked temporarily |
| `ProviderId` | Text | 50 | Provider ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Bank Account`](#bank-account) | Matches No. |

## Payment Service Setup

Services that add a payment link to documents

> Table number 1060. SQL name: `[COMPANY NAME$Payment Service Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Payment Service Setup]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Text | 250 | Number that identifies the record |
| `Name` | Text | 250 | Name shown for the record |
| `Description` | Text | 250 | Text that describes the record |
| `Enabled` | Boolean |  | In use at the moment |
| `Always Include on Documents` | Boolean |  | Always include on documents |
| `Setup Record ID` | RecordId |  | RecordID of the setup record |
| `Setup Page ID` | Integer |  | Number of the setup page |
| `Terms of Service` | Text | 250 | Link to the terms of service |
| `Available` | Boolean |  | Available |
| `Management Codeunit ID` | Integer |  | Number of the codeunit that manages the service |

## Positive Pay Entry

Positive Pay files sent to the bank

> Table number 1231. SQL name: `[COMPANY NAME$Positive Pay Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Positive Pay Entry]` in NAV (if that version has it).

**Primary key:** `Bank Account No., Upload Date-Time`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Upload Date-Time` | DateTime |  | Time the file was uploaded |
| `Last Upload Date` | Date |  | Date last sent |
| `Last Upload Time` | Time |  | Time last sent |
| `Number of Uploads` | Integer |  | Number of times sent |
| `Number of Checks` | Integer |  | Number of checks |
| `Number of Voids` | Integer |  | Number of voided checks |
| `Check Amount` | Decimal |  | Amount of the checks |
| `Void Amount` | Decimal |  | Amount of voided checks |
| `Confirmation Number` | Text | 20 | Confirmation number from the bank |
| `Exported File` | Blob |  | File that was generated |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |

## Positive Pay Entry Detail

Checks in a Positive Pay file

> Table number 1232. SQL name: `[COMPANY NAME$Positive Pay Entry Detail$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Positive Pay Entry Detail]` in NAV (if that version has it).

**Primary key:** `Bank Account No., Upload Date-Time, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Upload Date-Time` | DateTime |  | Time the file was uploaded |
| `No.` | Integer |  | Number that identifies the record |
| `Check No.` | Code | 20 | Number printed on the check |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Document Type` | Option |  | Type of document the record belongs to (0 CHECK, 1 VOID) |
| `Document Date` | Date |  | Date on the document itself |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Payee` | Text | 100 | Payee of the check |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Update Date` | Date |  | Update date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |
| `Upload Date-Time` | [`Positive Pay Entry`](#positive-pay-entry) | Matches Upload Date-Time; Bank Account No. = Bank Account No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Bank Pmt. Appl. Settings

Settings for automatic payment application (single row)

> Table number 1253. SQL name: `[COMPANY NAME$Bank Pmt_ Appl_ Settings$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Bank Pmt_ Appl_ Settings]` in NAV (if that version has it).

**Primary key:** `PrimaryKey`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PrimaryKey` | Code | 20 | Primary key |
| `Vendor Ledger Entries Matching` | Boolean |  | Match with vendor ledger entries |
| `Cust. Ledger Entries Matching` | Boolean |  | Match with customer ledger entries |
| `Bank Ledger Entries Matching` | Boolean |  | Match with bank account ledger entries |
| `RelatedParty Name Matching` | Enum |  | How the related party name is matched (0 String Nearness, 1 Exact match with Permutations, 2 Disabled) |
| `Bank Ledg Closing Doc No Match` | Boolean |  | Match the bank entry by document number |
| `Apply Man. Disable Suggestions` | Boolean |  | Turn off suggestions in manual application |
| `Enable Apply Immediatelly` | Boolean |  | Apply immediately option is on |
| `Empl. Ledger Entries Matching` | Boolean |  | Match with employee ledger entries |
| `Vend Ledg Hidden In Apply Man` | Boolean |  | Hide vendor entries in manual application |
| `Cust Ledg Hidden In Apply Man` | Boolean |  | Hide customer entries in manual application |
| `Bank Ledg Hidden In Apply Man` | Boolean |  | Hide bank entries in manual application |
| `Empl Ledg Hidden In Apply Man` | Boolean |  | Hide employee entries in manual application |
| `Candidate Lookback (Days)` | Integer |  | Number of days to look back when matching |

## Payment Matching Details

Explanations of the suggested payment application

> Table number 1299. SQL name: `[COMPANY NAME$Payment Matching Details$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Payment Matching Details]` in NAV (if that version has it).

**Primary key:** `Statement Type, Bank Account No., Statement No., Statement Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Statement No.` | Code | 20 | Bank statement it belongs to |
| `Statement Line No.` | Integer |  | Line on the bank statement |
| `Statement Type` | Enum |  | Statement type (0 Bank Reconciliation, 1 Payment Application) |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Message` | Text | 250 | Text of the message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | Matches No. |
| `Statement No.` | [`Bank Acc. Reconciliation`](#bank-acc-reconciliation) | Matches Statement No.; Bank Account No. = Bank Account No. |

## Pmt. Rec. Applied-to Entry

Entries applied in a payment reconciliation

> Table number 185. SQL name: `[COMPANY NAME$Pmt_ Rec_ Applied-to Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Pmt_ Rec_ Applied-to Entry]` in NAV (if that version has it).

**Primary key:** `Entry No., Entry Type, Bank Account No., Statement No., Statement Line No., Applied by Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Entry Type` | Enum |  | Entry type (0 blank, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee) |
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Statement No.` | Code | 20 | Bank statement it belongs to |
| `Statement Line No.` | Integer |  | Line on the bank statement |
| `Applied by Entry No.` | Integer |  | Number of the closing entry |
| `Amount` | Decimal |  | Amount, usually in the document currency |

## Payment Rec. Related Entry

Related entries of a payment reconciliation to undo

> Table number 184. SQL name: `[COMPANY NAME$Payment Rec_ Related Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Payment Rec_ Related Entry]` in NAV (if that version has it).

**Primary key:** `Entry No., Entry Type, Bank Account No., Statement No., Statement Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Entry Type` | Enum |  | Entry type (0 blank, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee) |
| `Bank Account No.` | Code | 20 | Number of the bank account |
| `Statement No.` | Code | 20 | Bank statement it belongs to |
| `Statement Line No.` | Integer |  | Line on the bank statement |
| `Unapplied` | Boolean |  | Unapplied |
| `Reversed` | Boolean |  | The entry has been reversed |
| `ToUnapply` | Boolean |  | To be unapplied |
| `ToReverse` | Boolean |  | To be reversed |

## Credit Trans Re-export History

History of re-exported credit transfer files

> Table number 1209. SQL name: `[COMPANY NAME$Credit Trans Re-export History$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Credit Trans Re-export History]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `Credit Transfer Register No.` | Integer |  | Credit transfer register number |
| `Re-export Date` | DateTime |  | Date re-exported |
| `Re-exported By` | Code | 50 | User who re-exported it |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Credit Transfer Register No.` | [`Credit Transfer Register`](#credit-transfer-register) | Matches No. |

## Payment Jnl. Export Error Text

Errors that occur when payment files are created

> Table number 1228. SQL name: `[COMPANY NAME$Payment Jnl_ Export Error Text$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Payment Jnl_ Export Error Text]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Journal Batch Name, Document No., Journal Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Journal Line No.` | Integer |  | Journal line number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Error Text` | Text | 250 | Text of the error that occurred |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Additional Information` | Text | 250 | Extra information about the record |
| `Support URL` | Text | 250 | Support link |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
