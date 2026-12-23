# Finance and General Ledger

[← Home](../README.md) · [Türkçe](../../moduller/01-finans.md) · 87 tables

| Table | Description |
|---|---|
| [`G/L Account`](#gl-account) | G/L account card (chart of accounts) |
| [`G/L Entry`](#gl-entry) | G/L entries (journal lines posted to the general ledger) |
| [`G/L Register`](#gl-register) | G/L registers: first and last entry numbers of each posting |
| [`Gen. Journal Line`](#gen-journal-line) | General journal lines that are not posted yet (vouchers, receipts, payments, transfers) |
| [`Gen. Journal Batch`](#gen-journal-batch) | General journal batches |
| [`Gen. Journal Template`](#gen-journal-template) | General journal templates |
| [`Gen. Jnl. Allocation`](#gen-jnl-allocation) | Account allocations of recurring journal lines |
| [`Posted Gen. Journal Batch`](#posted-gen-journal-batch) | Copy of posted general journal batches |
| [`Posted Gen. Journal Line`](#posted-gen-journal-line) | Copy of posted general journal lines |
| [`Standard General Journal`](#standard-general-journal) | Headers of reusable standard journals |
| [`Standard General Journal Line`](#standard-general-journal-line) | Lines of reusable standard journals |
| [`Reversal Entry`](#reversal-entry) | Lines prepared while entries are being reversed |
| [`General Ledger Setup`](#general-ledger-setup) | General ledger setup (single row) |
| [`General Posting Setup`](#general-posting-setup) | General posting setup: sales, purchase and cost accounts by business and product group |
| [`Gen. Business Posting Group`](#gen-business-posting-group) | General business posting groups (with whom: domestic, export and so on) |
| [`Gen. Product Posting Group`](#gen-product-posting-group) | General product posting groups (what: goods, services and so on) |
| [`G/L Account Category`](#gl-account-category) | G/L account categories and subcategories |
| [`G/L Account Source Currency`](#gl-account-source-currency) | Source currency settings and balances of G/L accounts |
| [`G/L Budget Name`](#gl-budget-name) | G/L budget headers |
| [`G/L Budget Entry`](#gl-budget-entry) | G/L budget entries |
| [`Accounting Period`](#accounting-period) | Accounting periods and fiscal year starts |
| [`Dimension`](#dimension) | Dimension definitions (department, project, region and so on) |
| [`Dimension Value`](#dimension-value) | Dimension values |
| [`Dimension Set Entry`](#dimension-set-entry) | Dimension sets: all dimensions and values linked to a record |
| [`Dimension Set Tree Node`](#dimension-set-tree-node) | Tree used to find dimension sets |
| [`Default Dimension`](#default-dimension) | Default dimensions linked to master records (accounts, customers, items and so on) |
| [`Default Dimension Priority`](#default-dimension-priority) | Priority of default dimensions by table |
| [`Dimension Combination`](#dimension-combination) | Dimensions that can be used together |
| [`Dimension Value Combination`](#dimension-value-combination) | Dimension values that cannot be used together |
| [`Dimension Translation`](#dimension-translation) | Translations of dimension names |
| [`Currency`](#currency) | Currencies and their exchange difference accounts |
| [`Currency Exchange Rate`](#currency-exchange-rate) | Currency exchange rates |
| [`Currency Amount`](#currency-amount) | Amounts by currency and date |
| [`Exch. Rate Adjmt. Reg.`](#exch-rate-adjmt-reg) | Summary of exchange rate adjustment runs |
| [`Exch. Rate Adjmt. Ledg. Entry`](#exch-rate-adjmt-ledg-entry) | Details of exchange rate adjustment entries |
| [`Deferral Template`](#deferral-template) | Templates for deferring revenue and expenses |
| [`Deferral Header`](#deferral-header) | Deferral schedule headers of unposted documents |
| [`Deferral Line`](#deferral-line) | Deferral schedule lines of unposted documents |
| [`Posted Deferral Header`](#posted-deferral-header) | Deferral schedule headers of posted documents |
| [`Posted Deferral Line`](#posted-deferral-line) | Deferral schedule lines of posted documents |
| [`Alloc. Account Distribution`](#alloc-account-distribution) | Share lines of an allocation account |
| [`Alloc. Acc. Manual Override`](#alloc-acc-manual-override) | Allocation shares changed manually on a document |
| [`Analysis View`](#analysis-view) | Views for analysis by dimensions |
| [`Analysis View Entry`](#analysis-view-entry) | G/L entries summarized for analysis by dimensions |
| [`Analysis View Budget Entry`](#analysis-view-budget-entry) | Budget entries summarized for analysis by dimensions |
| [`Analysis View Filter`](#analysis-view-filter) | Dimension filters of analysis views |
| [`Acc. Schedule Name`](#acc-schedule-name) | Row definition header of a financial report (formerly account schedule) |
| [`Acc. Schedule Line`](#acc-schedule-line) | Rows of a financial report row definition |
| [`Column Layout Name`](#column-layout-name) | Column definition header of a financial report |
| [`Column Layout`](#column-layout) | Columns of a financial report column definition |
| [`Financial Report`](#financial-report) | Financial report definitions (combine a row and a column definition) |
| [`G/L Transaction`](#gl-transaction) | Summary of G/L transactions (vouchers) and the number of entries created |
| [`Gen. Jnl. Dim. Filter`](#gen-jnl-dim-filter) | Filters for balances by dimension in recurring journals |
| [`Deferral Header Archive`](#deferral-header-archive) | Deferral schedule headers of archived documents |
| [`Deferral Line Archive`](#deferral-line-archive) | Deferral schedule lines of archived documents |
| [`Curr. Exch. Rate Update Setup`](#curr-exch-rate-update-setup) | Settings for getting exchange rates from a web service |
| [`Dimension Correction`](#dimension-correction) | Corrections of dimensions on posted G/L entries |
| [`Dim Correction Change`](#dim-correction-change) | Dimension values to change in a dimension correction |
| [`Dim Correct Selection Criteria`](#dim-correct-selection-criteria) | Criteria that select entries for a dimension correction |
| [`Dim Correction Entry Log`](#dim-correction-entry-log) | Entry ranges processed by a dimension correction |
| [`Invalidated Dim Correction`](#invalidated-dim-correction) | Dimension corrections invalidated by a later correction |
| [`Dim. Value per Account`](#dim-value-per-account) | Dimension values allowed for each account |
| [`Dimensions Template`](#dimensions-template) | Default dimensions linked to master record templates |
| [`Change Global Dim. Header`](#change-global-dim-header) | Settings of the job that changes global dimensions |
| [`Change Global Dim. Log Entry`](#change-global-dim-log-entry) | Progress of the global dimension change by table |
| [`Date Compr. Register`](#date-compr-register) | Date compression runs |
| [`Dimension Perspective Name`](#dimension-perspective-name) | Dimension perspectives for financial reports |
| [`Dimension Perspective Line`](#dimension-perspective-line) | Lines of a dimension perspective |
| [`Financial Report Category`](#financial-report-category) | Financial report categories |
| [`Financial Report Status`](#financial-report-status) | Financial report statuses |
| [`Financial Report Schedule`](#financial-report-schedule) | Scheduled sending of financial reports |
| [`Financial Report Recipient`](#financial-report-recipient) | Recipients of a scheduled financial report |
| [`Financial Report Export Log`](#financial-report-export-log) | Log of financial reports that were sent |
| [`Financial Report Audit Log`](#financial-report-audit-log) | Who ran which financial report and when |
| [`Fin. Report Excel Template`](#fin-report-excel-template) | Excel templates of financial reports |
| [`Financial Report Package`](#financial-report-package) | Financial report packages sent together |
| [`Fin. Report Package Report`](#fin-report-package-report) | Financial reports in a package |
| [`Fin. Report Package Schedule`](#fin-report-package-schedule) | Sending schedule of a financial report package |
| [`Fin. Report Package Recipient`](#fin-report-package-recipient) | Recipients of a financial report package |
| [`Acc. Sched. KPI Web Srv. Setup`](#acc-sched-kpi-web-srv-setup) | Settings for publishing financial KPIs as a web service |
| [`Acc. Sched. KPI Web Srv. Line`](#acc-sched-kpi-web-srv-line) | Row definitions published as a web service |
| [`Account Schedules Chart Setup`](#account-schedules-chart-setup) | User settings of financial report charts |
| [`Acc. Sched. Chart Setup Line`](#acc-sched-chart-setup-line) | Measures of a financial report chart |
| [`Spend Request`](#spend-request) | Spend requests (spending approved before posting) |
| [`Spend Request Detail`](#spend-request-detail) | Lines of a spend request |
| [`Spend Request To G/L Link`](#spend-request-to-gl-link) | Link between a spend request and G/L entries |
| [`Payroll Setup`](#payroll-setup) | Payroll import setup (single row) |

## G/L Account

G/L account card (chart of accounts)

> Table number 15. SQL name: `[COMPANY NAME$G_L Account$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$G_L Account]` in NAV (if that version has it).

> Balance and net change are FlowFields calculated from `G/L Entry`.

> Total accounts (`Account Type` 2 and 4) have no entries; the range they sum up is in the `Totaling` field.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`; Review General Ledger Entries `$87990153-0e35-4e5d-ba61-2e93077d1699`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | G/L account number (account code) |
| `Name` | Text | 100 | Name shown for the record |
| `Search Name` | Code | 100 | Alternative name used when searching |
| `Account Type` | Enum |  | Account type (0 Posting, 1 Heading, 2 Total, 3 Begin-Total, 4 End-Total) |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Account Category` | Enum |  | Category of the account in reports (0 blank, 1 Assets, 2 Liabilities, 3 Equity, 4 Income, 5 Cost of Goods Sold, 6 Expense) |
| `Income/Balance` | Enum |  | Income statement or balance sheet account (0 Income Statement, 1 Balance Sheet) |
| `Debit/Credit` | Option |  | Allowed direction: both, debit or credit (0 Both, 1 Debit, 2 Credit) |
| `No. 2` | Code | 20 | Second number |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Comment Line |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Direct Posting` | Boolean |  | Whether direct posting is allowed |
| `Reconciliation Account` | Boolean |  | Whether it is a reconciliation account |
| `New Page` | Boolean |  | Start on a new page in the report |
| `No. of Blank Lines` | Integer |  | Number of blank lines before it in the report |
| `Indentation` | Integer |  | Indentation level |
| `Source Currency Code` | Code | 10 | Currency of the original transaction |
| `Source Currency Posting` | Enum |  | Rule for posting in the source currency (0 blank, 1 Multiple Currencies, 2 Same Currency, 3 LCY Only) |
| `Source Currency Revaluation` | Boolean |  | Whether source currencies are revalued |
| `Unrealized Revaluation` | Boolean |  | Whether unrealized adjustments are made |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |
| `Last Date Modified` | Date |  | Date last changed |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Balance at Date` | Decimal |  | Balance at date; FlowField, not in SQL, calculated from G/L Entry |
| `Net Change` | Decimal |  | Net change in the period; FlowField, not in SQL, calculated from G/L Entry |
| `Budgeted Amount` | Decimal |  | Amount planned in the budget; FlowField, not in SQL, calculated from G/L Budget Entry |
| `Totaling` | Text | 250 | Range of accounts to total |
| `Budget Filter` | Code | 10 | Budget filter; FlowFilter, not in SQL |
| `Balance` | Decimal |  | Balance; FlowField, not in SQL, calculated from G/L Entry |
| `Budget at Date` | Decimal |  | Budget at date; FlowField, not in SQL, calculated from G/L Budget Entry |
| `Consol. Translation Method` | Option |  | Currency translation method in the consolidation (0 Average Rate (Manual), 1 Closing Rate, 2 Historical Rate, 3 Composite Rate, 4 Equity Rate) |
| `Consol. Debit Acc.` | Code | 20 | Debit account in the consolidation |
| `Consol. Credit Acc.` | Code | 20 | Credit account in the consolidation |
| `Business Unit Filter` | Code | 20 | Filter on business units; FlowFilter, not in SQL |
| `Gen. Posting Type` | Enum |  | General posting type (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Picture` | Blob |  | Image |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit; FlowField, not in SQL, calculated from G/L Entry |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit; FlowField, not in SQL, calculated from G/L Entry |
| `Automatic Ext. Texts` | Boolean |  | Whether extended texts are added automatically |
| `Budgeted Debit Amount` | Decimal |  | Budgeted debit amount; FlowField, not in SQL, calculated from G/L Budget Entry |
| `Budgeted Credit Amount` | Decimal |  | Budgeted credit amount; FlowField, not in SQL, calculated from G/L Budget Entry |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `VAT Amt.` | Decimal |  | Amount of VAT; FlowField, not in SQL, calculated from G/L Entry |
| `Additional-Currency Net Change` | Decimal |  | Net change in the period, in additional reporting currency; FlowField, not in SQL, calculated from G/L Entry |
| `Add.-Currency Balance at Date` | Decimal |  | Balance at date, in additional reporting currency; FlowField, not in SQL, calculated from G/L Entry |
| `Additional-Currency Balance` | Decimal |  | Balance, in additional reporting currency; FlowField, not in SQL, calculated from G/L Entry |
| `Exchange Rate Adjustment` | Enum |  | Method for adjusting exchange rates (0 No Adjustment, 1 Adjust Amount, 2 Adjust Additional-Currency Amount) |
| `Add.-Currency Debit Amount` | Decimal |  | Debit amount, in additional reporting currency; FlowField, not in SQL, calculated from G/L Entry |
| `Add.-Currency Credit Amount` | Decimal |  | Credit amount, in additional reporting currency; FlowField, not in SQL, calculated from G/L Entry |
| `Default IC Partner G/L Acc. No` | Code | 20 | Default intercompany partner account |
| `Omit Default Descr. in Jnl.` | Boolean |  | Do not add a default description in journals |
| `Source Currency Net Change` | Decimal |  | Net change in the period in the source currency; FlowField, not in SQL, calculated from G/L Entry |
| `Source Curr. Balance at Date` | Decimal |  | Balance at date in the source currency; FlowField, not in SQL, calculated from G/L Entry |
| `Source Currency Balance` | Decimal |  | Balance in the source currency; FlowField, not in SQL, calculated from G/L Entry |
| `Account Subcategory Entry No.` | Integer |  | Entry number of the account subcategory |
| `Account Subcategory Descript.` | Text | 80 | Description of the account subcategory; FlowField, not in SQL, calculated from G/L Account Category |
| `VAT Reporting Date Filter` | Date |  | Filter on VAT reporting date; FlowFilter, not in SQL |
| `Exclude From Consolidation` | Boolean |  | Excluded from consolidation |
| `Spend Request Required` | Enum |  | Spend request is mandatory (0 None, 1 Warning, 2 Required) |
| `Dimension Set ID Filter` | Integer |  | Filter on dimension set numbers; FlowFilter, not in SQL |
| `Cost Type No.` | Code | 20 | Account in the chart of cost types |
| `Default Deferral Template Code` | Code | 10 | Default deferral template code |
| `API Account Type` | Enum |  | Account type shown in the API (0 Posting, 1 Heading, 2 Total, 3 Begin-Total, 4 End-Total) |
| `Default Sust. Account` | Code | 20 | Default sustainability account; added by Sustainability |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Withholding tax product posting group; added by Withholding Tax |
| `Automatic Account Group` | Code | 10 | Automatic account group; added by Automatic Account Codes |
| `Review Policy` | Enum |  | Review policy for entries; added by Review General Ledger Entries |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Global Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Source Currency Code` | [`Currency`](#currency) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Default IC Partner G/L Acc. No` | [`IC G/L Account`](19-sirketler-arasi.md#ic-gl-account) | Matches No. |
| `Account Subcategory Entry No.` | [`G/L Account Category`](#gl-account-category) | Matches Entry No. |
| `Cost Type No.` | [`Cost Type`](18-maliyet-nakit.md#cost-type) | Matches No. |
| `Default Deferral Template Code` | [`Deferral Template`](#deferral-template) | Matches Deferral Code |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Matches Code |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | Matches No. |

## G/L Entry

G/L entries (journal lines posted to the general ledger)

> Table number 17. SQL name: `[COMPANY NAME$G_L Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$G_L Entry]` in NAV (if that version has it).

> `Amount` is in local currency: debits are positive and credits negative. `Debit Amount` and `Credit Amount` are stored too.

> Year-end closing entries carry a closing date: in SQL the time part of the date is 23:59:59.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Review General Ledger Entries `$87990153-0e35-4e5d-ba61-2e93077d1699`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Source Currency Amount` | Decimal |  | Amount in the source currency |
| `Source Currency VAT Amount` | Decimal |  | VAT amount in the source currency |
| `Source Currency Code` | Code | 10 | Currency of the original transaction |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Prior-Year Entry` | Boolean |  | Posting to a closed year |
| `Job No.` | Code | 20 | Project number |
| `Quantity` | Decimal |  | Number of units |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Business Unit Code` | Code | 20 | Business unit (company) in the consolidation |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Posting Type` | Enum |  | General posting type (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Additional-Currency Amount` | Decimal |  | Amount, in additional reporting currency |
| `Add.-Currency Debit Amount` | Decimal |  | Debit amount, in additional reporting currency |
| `Add.-Currency Credit Amount` | Decimal |  | Credit amount, in additional reporting currency |
| `Close Income Statement Dim. ID` | Integer |  | Dimension number for closing the income statement |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Reversed` | Boolean |  | The entry has been reversed |
| `Reversed by Entry No.` | Integer |  | Number of the entry that reverses this one |
| `Reversed Entry No.` | Integer |  | Number of the entry that was reversed |
| `G/L Account Name` | Text | 100 | G/L account name; FlowField, not in SQL, calculated from G/L Account |
| `Journal Templ. Name` | Code | 10 | Name of the journal template |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `G/L Register No.` | Integer |  | Number of the G/L register |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8; FlowField, not in SQL, calculated from Dimension Set Entry |
| `Last Dim. Correction Entry No.` | Integer |  | Entry number of the last dimension correction |
| `Last Dim. Correction Node` | Integer |  | Node of the last dimension correction |
| `Dimension Changes Count` | Integer |  | Number of dimension changes |
| `Allocation Account No.` | Code | 20 | Number of the allocation account |
| `Alloc. Journal Line SystemId` | Guid |  | SystemId of the allocated journal line |
| `Prod. Order No.` | Code | 20 | Production order number |
| `FA Entry Type` | Option |  | Type of the fixed asset ledger entry (0 blank, 1 Fixed Asset, 2 Maintenance) |
| `FA Entry No.` | Integer |  | Number of the fixed asset entry |
| `Comment` | Text | 250 | Free text comment |
| `Non-Deductible VAT Amount` | Decimal |  | Part of the VAT that cannot be deducted |
| `Non-Deductible VAT Amount ACY` | Decimal |  | Non-deductible VAT amount, in additional reporting currency |
| `Src. Curr. Non-Ded. VAT Amount` | Decimal |  | Non-deductible VAT amount in the source currency |
| `Account Id` | Guid |  | SystemId of the account; FlowField, not in SQL, calculated from G/L Account |
| `Last Modified DateTime` | DateTime |  | Date and time last changed |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to; added by Subscription Billing |
| `Reviewed` | Boolean |  | Has been reviewed; FlowField, not in SQL, calculated from G/L Entry Review Log; added by Review General Ledger Entries |
| `Reviewed By` | Code | 50 | User who reviewed it; FlowField, not in SQL, calculated from G/L Entry Review Log; added by Review General Ledger Entries |
| `Reviewed Date` | DateTime |  | Date reviewed; FlowField, not in SQL, calculated from G/L Entry Review Log; added by Review General Ledger Entries |
| `Reviewed Identifier` | Integer |  | Review identifier; FlowField, not in SQL, calculated from G/L Entry Review Log; added by Review General Ledger Entries |
| `Reviewed Amount` | Decimal |  | Amount reviewed; FlowField, not in SQL, calculated from G/L Entry Review Log; added by Review General Ledger Entries |
| `Amount to Review` | Decimal |  | Amount to review; added by Review General Ledger Entries |
| `Review Policy` | Enum |  | Review policy for entries; FlowField, not in SQL, calculated from G/L Account; added by Review General Ledger Entries |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `G/L Account No.` | [`G/L Account`](#gl-account) | Matches No. |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Bal. Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Bal. Account Type = IC Partner |
| `Bal. Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Bal. Account Type = Employee |
| `Source Currency Code` | [`Currency`](#currency) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Matches Code |
| `Transaction No.` | [`G/L Transaction`](#gl-transaction) | Matches No. |
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Source No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Source Type = Bank Account |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Source Type = Fixed Asset |
| `Source No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Source Type = Employee |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Reversed by Entry No.` | [`G/L Entry`](#gl-entry) | Matches Entry No. |
| `Reversed Entry No.` | [`G/L Entry`](#gl-entry) | Matches Entry No. |
| `G/L Register No.` | [`G/L Register`](#gl-register) | Matches No. |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Matches Dimension Set ID |
| `FA Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Matches Entry No.; when FA Entry Type = Fixed Asset |
| `FA Entry No.` | [`Maintenance Ledger Entry`](13-duran-varlik.md#maintenance-ledger-entry) | Matches Entry No.; when FA Entry Type = Maintenance |
| `Subscription Contract No.` | [`Customer Subscription Contract`](25-abonelik.md#customer-subscription-contract) | Matches No.; when Source Type = Customer |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](25-abonelik.md#vendor-subscription-contract) | Matches No.; when Source Type = Vendor |

## G/L Register

G/L registers: first and last entry numbers of each posting

> Table number 45. SQL name: `[COMPANY NAME$G_L Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$G_L Register]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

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
| `From VAT Entry No.` | Integer |  | First VAT entry number |
| `To VAT Entry No.` | Integer |  | Last VAT entry number |
| `Reversed` | Boolean |  | The entry has been reversed |
| `Creation Time` | Time |  | Time created |
| `Journal Templ. Name` | Code | 10 | Name of the journal template |
| `No. of Transactions` | Integer |  | Number of transactions; FlowField, not in SQL, calculated from G/L Transaction |
| `Posting Date` | Date |  | Date the entry is posted on |
| `From Withholding Tax Entry No.` | Integer |  | First withholding tax entry number; added by Withholding Tax |
| `To Withholding Tax Entry No.` | Integer |  | Last withholding tax entry number; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `From Entry No.` | [`G/L Entry`](#gl-entry) | Matches Entry No. |
| `To Entry No.` | [`G/L Entry`](#gl-entry) | Matches Entry No. |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `From VAT Entry No.` | [`VAT Entry`](17-kdv-vergi.md#vat-entry) | Matches Entry No. |
| `To VAT Entry No.` | [`VAT Entry`](17-kdv-vergi.md#vat-entry) | Matches Entry No. |
| `From Withholding Tax Entry No.` | [`Withholding Tax Entry`](29-diger-eklentiler.md#withholding-tax-entry) | Matches Entry No. |
| `To Withholding Tax Entry No.` | [`Withholding Tax Entry`](29-diger-eklentiler.md#withholding-tax-entry) | Matches Entry No. |

## Gen. Journal Line

General journal lines that are not posted yet (vouchers, receipts, payments, transfers)

> Table number 81. SQL name: `[COMPANY NAME$Gen_ Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Gen_ Journal Line]` in NAV (if that version has it).

> Rows in this table are not posted yet; posted entries are in `G/L Entry`.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Primary key:** `Journal Template Name, Journal Batch Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Account Type` | Enum |  | Account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Balance (LCY)` | Decimal |  | Balance, in local currency |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Sales/Purch. (LCY)` | Decimal |  | Sales or purchase amount excluding VAT, in local currency |
| `Profit (LCY)` | Decimal |  | Profit, in local currency |
| `Inv. Discount (LCY)` | Decimal |  | Invoice discount, in local currency |
| `Bill-to/Pay-to No.` | Code | 20 | Number of the customer billed or the vendor paid |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `Pending Approval` | Boolean |  | Waiting for approval |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Your Reference` | Text | 35 | The other party's reference |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Job No.` | Code | 20 | Project number |
| `Quantity` | Decimal |  | Number of units |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `VAT Posting` | Option |  | Whether the VAT entry is manual or automatic (0 Automatic VAT Entry, 1 Manual VAT Entry) |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Applies-to ID` | Code | 50 | Application mark (entries with the same value are applied together) |
| `Business Unit Code` | Code | 20 | Business unit (company) in the consolidation |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Recurring Method` | Enum |  | Recurring method (0 blank, 1 F  Fixed, 2 V  Variable, 3 B  Balance, 4 RF Reversing Fixed, 5 RV Reversing Variable, 6 RB Reversing Balance, 7 BD Balance by Dimension, 8 RBD Reversing Balance by Dimension) |
| `Expiration Date` | Date |  | End date or expiration date |
| `Recurring Frequency` | DateFormula |  | How often it is repeated, as a date formula |
| `Allocated Amt. (LCY)` | Decimal |  | Allocated amount, in local currency; FlowField, not in SQL, calculated from Gen. Jnl. Allocation |
| `Gen. Posting Type` | Enum |  | General posting type (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Allow Application` | Boolean |  | Allow application |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Bal. Gen. Posting Type` | Enum |  | Balancing account: general posting type (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `Bal. Gen. Bus. Posting Group` | Code | 20 | Balancing account: general business posting group |
| `Bal. Gen. Prod. Posting Group` | Code | 20 | Balancing account: general product posting group |
| `Bal. VAT Calculation Type` | Enum |  | Balancing account: VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Bal. VAT %` | Decimal |  | Balancing account: VAT rate (%) |
| `Bal. VAT Amount` | Decimal |  | Balancing account: VAT amount |
| `Bank Payment Type` | Enum |  | Bank payment type (0 blank, 1 Computer Check, 2 Manual Check, 3 Electronic Payment, 4 Electronic Payment-IAT) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Bal. VAT Base Amount` | Decimal |  | Balancing account: VAT base amount |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Print Posted Documents` | Boolean |  | Print posted documents |
| `Check Printed` | Boolean |  | Check has been printed |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `Bal. Tax Area Code` | Code | 20 | Balancing account: tax area code |
| `Bal. Tax Liable` | Boolean |  | Balancing account: whether it is liable for sales tax |
| `Bal. Tax Group Code` | Code | 20 | Balancing account: tax group code |
| `Bal. Use Tax` | Boolean |  | Balancing account: use tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Bal. VAT Bus. Posting Group` | Code | 20 | Balancing account: VAT business posting group |
| `Bal. VAT Prod. Posting Group` | Code | 20 | Balancing account: VAT product posting group |
| `Additional-Currency Posting` | Option |  | Entry in the additional reporting currency (0 None, 1 Amount Only, 2 Additional-Currency Amount Only) |
| `FA Add.-Currency Factor` | Decimal |  | Additional currency factor for fixed assets |
| `Source Currency Code` | Code | 10 | Currency of the original transaction |
| `Source Currency Amount` | Decimal |  | Amount in the source currency |
| `Source Curr. VAT Base Amount` | Decimal |  | VAT base amount in the source currency |
| `Source Curr. VAT Amount` | Decimal |  | VAT amount in the source currency |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `VAT Amount (LCY)` | Decimal |  | VAT amount, in local currency |
| `VAT Base Amount (LCY)` | Decimal |  | VAT base amount, in local currency |
| `Bal. VAT Amount (LCY)` | Decimal |  | Balancing account: VAT amount, in local currency |
| `Bal. VAT Base Amount (LCY)` | Decimal |  | Balancing account: VAT base amount, in local currency |
| `Reversing Entry` | Boolean |  | Reversal line |
| `Allow Zero-Amount Posting` | Boolean |  | Allow posting with a zero amount |
| `Ship-to/Order Address Code` | Code | 10 | Code of the ship-to or order address |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `Bal. VAT Difference` | Decimal |  | Balancing account: VAT difference |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Direction` | Enum |  | Intercompany direction (0 Outgoing, 1 Incoming) |
| `IC Partner Transaction No.` | Integer |  | Transaction number of the intercompany partner |
| `Sell-to/Buy-from No.` | Code | 20 | Number of the customer or vendor |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Prepayment` | Boolean |  | Prepayment (advance) |
| `Financial Void` | Boolean |  | Financial voiding of the check |
| `Copy VAT Setup to Jnl. Lines` | Boolean |  | Copy the VAT setup to journal lines |
| `VAT Base Before Pmt. Disc.` | Decimal |  | VAT base before the payment discount |
| `Orig. Pmt. Disc. Possible` | Decimal |  | Payment discount originally possible |
| `Orig. Pmt. Disc. Possible(LCY)` | Decimal |  | Payment discount originally possible, in local currency |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Zero Src. Curr. Amount` | Boolean |  | Source currency amount is zero |
| `IC Account Type` | Enum |  | Intercompany account type (0 G/L Account, 1 Bank Account) |
| `IC Account No.` | Code | 20 | Intercompany account number |
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Close` | Boolean |  | Close the spend request |
| `Job Queue Status` | Enum |  | Job queue status (0 blank, 1 Scheduled for Posting, 2 Error, 3 Posting) |
| `Job Queue Entry ID` | Guid |  | Job queue entry |
| `Incoming Document Entry No.` | Integer |  | Entry number of the incoming document |
| `Creditor No.` | Code | 20 | Number that identifies the vendor in payments |
| `Payment Reference` | Code | 50 | Reference text or number for the payment |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Applies-to Ext. Doc. No.` | Code | 35 | External number of the document to apply to |
| `Invoice Received Date` | Date |  | Date the invoice was received |
| `Keep Description` | Boolean |  | Keep the description |
| `Recipient Bank Account` | Code | 20 | Recipient's bank account |
| `Message to Recipient` | Text | 140 | Message to the recipient |
| `Exported to Payment File` | Boolean |  | Exported to a payment file |
| `Has Payment Export Error` | Boolean |  | Has payment file errors; FlowField, not in SQL, calculated from Payment Jnl. Export Error Text |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Remit-to Code` | Code | 20 | Remit-to address: code |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Unit Price (LCY)` | Decimal |  | Project unit price, in local currency |
| `Job Total Price (LCY)` | Decimal |  | Total project price, in local currency |
| `Job Quantity` | Decimal |  | Project quantity |
| `Job Unit Cost (LCY)` | Decimal |  | Project unit cost, in local currency |
| `Job Line Discount %` | Decimal |  | Project line discount (%) |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Project line discount amount, in local currency |
| `Job Unit Of Measure Code` | Code | 10 | Project unit of measure code |
| `Job Line Type` | Enum |  | Project line type (0 blank, 1 Budget, 2 Billable, 3 Both Budget and Billable) |
| `Job Unit Price` | Decimal |  | Project unit price |
| `Job Total Price` | Decimal |  | Total project price |
| `Job Unit Cost` | Decimal |  | Project unit cost |
| `Job Total Cost` | Decimal |  | Total project cost |
| `Job Line Discount Amount` | Decimal |  | Project line discount amount |
| `Job Line Amount` | Decimal |  | Project line amount |
| `Job Total Cost (LCY)` | Decimal |  | Total project cost, in local currency |
| `Job Line Amount (LCY)` | Decimal |  | Project line amount, in local currency |
| `Job Currency Factor` | Decimal |  | Project currency factor |
| `Job Currency Code` | Code | 10 | Project currency code |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Job Remaining Qty.` | Decimal |  | Quantity remaining on the project |
| `Direct Debit Mandate ID` | Code | 35 | Direct debit mandate number |
| `Data Exch. Entry No.` | Integer |  | Data exchange entry number |
| `Payer Information` | Text | 50 | Payer information |
| `Transaction Information` | Text | 100 | Transaction information |
| `Data Exch. Line No.` | Integer |  | Data exchange line number |
| `Applied Automatically` | Boolean |  | Closed automatically |
| `Linked Table ID` | Integer |  | Number of the linked table |
| `Linked System ID` | Guid |  | SystemId of the linked record |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Deferral Line No.` | Integer |  | Deferral line number |
| `Selected Alloc. Account No.` | Code | 20 | Selected allocation account |
| `Alloc. Acc. Modified by User` | Boolean |  | Allocation was changed by the user; FlowField, not in SQL |
| `Allocation Account No.` | Code | 20 | Number of the allocation account |
| `Alloc. Journal Line SystemId` | Guid |  | SystemId of the allocated journal line |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Prod. Order No.` | Code | 20 | Production order number |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `FA Posting Type` | Enum |  | Fixed asset posting type (0 blank, 1 Acquisition Cost, 2 Depreciation, 3 Write-Down, 4 Appreciation, 5 Custom 1, 6 Custom 2, 7 Disposal, 8 Maintenance, 11 Bonus Depreciation, 13 Derogatory) |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Salvage Value` | Decimal |  | Value left at the end of the depreciation |
| `No. of Depreciation Days` | Integer |  | Number of depreciation days |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
| `Depr. Acquisition Cost` | Boolean |  | Depreciate the acquisition cost |
| `Maintenance Code` | Code | 10 | Type of maintenance done |
| `Insurance No.` | Code | 20 | Insurance policy number |
| `Budgeted FA No.` | Code | 20 | Number of the budgeted fixed asset |
| `Duplicate in Depreciation Book` | Code | 10 | Depreciation book to copy to |
| `Use Duplication List` | Boolean |  | Use the copy list |
| `FA Reclassification Entry` | Boolean |  | Reclassification entry |
| `FA Error Entry No.` | Integer |  | Number of the FA error entry |
| `Index Entry` | Boolean |  | Entry that adjusts values for inflation |
| `Source Line No.` | Integer |  | Line number in the source |
| `Comment` | Text | 250 | Free text comment |
| `Check Exported` | Boolean |  | Check has been exported |
| `Check Transmitted` | Boolean |  | Check has been transmitted |
| `Reverse Date Calculation` | DateFormula |  | Calculate the date in reverse |
| `Non-Deductible VAT %` | Decimal |  | Non-deductible VAT rate (%) |
| `Non-Deductible VAT Base` | Decimal |  | Part of the base whose VAT cannot be deducted |
| `Non-Deductible VAT Amount` | Decimal |  | Part of the VAT that cannot be deducted |
| `Non-Deductible VAT Base LCY` | Decimal |  | Non-deductible VAT base, in local currency |
| `Non-Deductible VAT Amount LCY` | Decimal |  | Non-deductible VAT amount, in local currency |
| `Non-Deductible VAT Base ACY` | Decimal |  | Non-deductible VAT base, in additional reporting currency |
| `Non-Deductible VAT Amount ACY` | Decimal |  | Non-deductible VAT amount, in additional reporting currency |
| `FA G/L Account No.` | Code | 20 | G/L account number of the fixed asset |
| `Non-Deductible VAT Diff.` | Decimal |  | Non-deductible VAT difference |
| `Bal. Non-Ded. VAT %` | Decimal |  | Balancing account: non-deductible VAT rate (%) |
| `Bal. Non-Ded. VAT Base` | Decimal |  | Balancing account: non-deductible VAT base |
| `Bal. Non-Ded. VAT Amount` | Decimal |  | Balancing account: non-deductible VAT amount |
| `Bal. Non-Ded. VAT Base LCY` | Decimal |  | Balancing account: non-deductible VAT base, in local currency |
| `Bal. Non-Ded. VAT Amount LCY` | Decimal |  | Balancing account: non-deductible VAT amount, in local currency |
| `Non-Ded. VAT FA Cost` | Boolean |  | Non-deductible VAT added to the fixed asset cost |
| `Account Id` | Guid |  | SystemId of the account |
| `Customer Id` | Guid |  | SystemId of the customer |
| `Applies-to Invoice Id` | Guid |  | SystemId of the invoice to apply to |
| `Contact Graph Id` | Text | 250 | Microsoft Graph ID of the contact |
| `Last Modified DateTime` | DateTime |  | Date and time last changed |
| `Journal Batch Id` | Guid |  | SystemId of the journal batch |
| `Payment Method Id` | Guid |  | SystemId of the payment method |
| `Balance Account Id` | Guid |  | SystemId of the balancing account |
| `Vendor Id` | Guid |  | SystemId of the vendor |
| `Remit. Advice E-Doc. Created` | Boolean |  | E-document for the remittance advice has been created; added by E-Document Core |
| `Shpfy Transaction Id` | BigInteger |  | Shopify payment transaction ID; added by Shopify Connector |
| `Subscription Contract No.` | Code | 20 | Subscription contract it belongs to; added by Subscription Billing |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `Total Emission CO2` | Decimal |  | Total CO2 emission; added by Sustainability |
| `Total Emission CH4` | Decimal |  | Total CH4 emission; added by Sustainability |
| `Total Emission N2O` | Decimal |  | Total N2O emission; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Expense User No.` | Code | 20 | Number of the user who incurred the expense; added by Expense Agent |
| `Expense Category` | Code | 20 | Category of the expense, such as travel; added by Expense Agent |
| `Expense Subcategory Code` | Code | 20 | Subcategory of the expense; added by Expense Agent |
| `EA Corp Card Trans Entry No.` | Integer |  | Entry number of the card transaction; added by Expense Agent |
| `EA Corp Card Settle Entry No.` | Integer |  | Entry number of the card settlement; added by Expense Agent |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Withholding tax business posting group; added by Withholding Tax |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Withholding tax product posting group; added by Withholding Tax |
| `Withholding Tax Entry No.` | Integer |  | Withholding tax entry number; added by Withholding Tax |
| `Wthldg. Tax Report Line No.` | Code | 20 | Line number of the withholding tax report; added by Withholding Tax |
| `Skip Withholding Tax` | Boolean |  | Do not calculate withholding tax; added by Withholding Tax |
| `WHT Certificate Printed` | Boolean |  | Withholding tax certificate has been printed; added by Withholding Tax |
| `Withholding Tax Payment` | Boolean |  | Withholding tax payment; added by Withholding Tax |
| `Is Withholding Tax` | Boolean |  | Whether it is a withholding tax line; added by Withholding Tax |
| `WHT Interest Amount` | Decimal |  | Interest amount (payment with withholding tax); added by Withholding Tax |
| `WHT Interest Amount (LCY)` | Decimal |  | Interest amount (payment with withholding tax), in local currency; added by Withholding Tax |
| `WHT Actual Vendor No.` | Code | 20 | Number of the actual vendor for withholding tax; added by Withholding Tax |
| `Automatic Account Group` | Code | 10 | Automatic account group; added by Automatic Account Codes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Matches Name |
| `Account No.` | [`G/L Account`](#gl-account) | Matches No.; when Account Type = G/L Account |
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Account Type = Bank Account |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Account Type = Fixed Asset |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Account Type = IC Partner |
| `Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Account Type = Employee |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Bal. Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Bal. Account Type = IC Partner |
| `Bal. Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Bal. Account Type = Employee |
| `Currency Code` | [`Currency`](#currency) | Matches Code |
| `Bill-to/Pay-to No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Bill-to/Pay-to No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code; when Account Type = Customer |
| `Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Matches Code; when Account Type = Vendor |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Account Type = Fixed Asset |
| `Posting Group` | [`Employee Posting Group`](14-insan-kaynaklari.md#employee-posting-group) | Matches Code; when Account Type = Employee |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Matches Code |
| `Journal Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Matches Code |
| `Bal. Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Matches Code |
| `Bal. Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Matches Code |
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Source No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Source Type = Bank Account |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Source Type = Fixed Asset |
| `Source No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Source Type = Employee |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `Bal. Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Bal. Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Bal. VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Bal. VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Source Currency Code` | [`Currency`](#currency) | Matches Code |
| `Ship-to/Order Address Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Bill-to/Pay-to No.; when Account Type = Customer |
| `Ship-to/Order Address Code` | [`Order Address`](03-satici.md#order-address) | Matches Code; Vendor No. = Bill-to/Pay-to No.; when Account Type = Vendor |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Sell-to/Buy-from No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Sell-to/Buy-from No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `IC Account No.` | [`IC G/L Account`](19-sirketler-arasi.md#ic-gl-account) | Matches No.; when IC Account Type = G/L Account |
| `IC Account No.` | [`IC Bank Account`](19-sirketler-arasi.md#ic-bank-account) | Matches the key; IC Partner Code = IC Partner Code; when Account Type = Customer; when IC Account Type = Bank Account |
| `Spend Request No.` | [`Spend Request`](#spend-request) | Matches No. |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Matches Entry No. |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Recipient Bank Account` | [`Customer Bank Account`](02-musteri.md#customer-bank-account) | Matches Code; Customer No. = Account No.; when Account Type = Customer |
| `Recipient Bank Account` | [`Vendor Bank Account`](03-satici.md#vendor-bank-account) | Matches Code; Vendor No. = Account No.; when Account Type = Vendor |
| `Recipient Bank Account` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; Employee No. Filter = Account No.; when Account Type = Employee |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Matches Dimension Set ID |
| `Remit-to Code` | [`Remit Address`](03-satici.md#remit-address) | Matches Code; Vendor No. = Sell-to/Buy-from No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Job Unit Of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | Matches ID; Customer No. = Account No.; when Account Type = Customer |
| `Data Exch. Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Matches Entry No. |
| `Deferral Code` | [`Deferral Template`](#deferral-template) | Matches Deferral Code |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Matches Code |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | Matches No. |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No. |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `FA Error Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Matches Entry No. |
| `Account Id` | [`G/L Account`](#gl-account) | Matches SystemId |
| `Customer Id` | [`Customer`](02-musteri.md#customer) | Matches SystemId |
| `Journal Batch Id` | [`Gen. Journal Batch`](#gen-journal-batch) | Matches SystemId |
| `Payment Method Id` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches SystemId |
| `Balance Account Id` | [`G/L Account`](#gl-account) | Matches SystemId |
| `Vendor Id` | [`Vendor`](03-satici.md#vendor) | Matches SystemId |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Expense User No.` | [`Expense User`](28-masraf.md#expense-user) | Matches No. |
| `Expense Category` | [`Expense Category`](28-masraf.md#expense-category) | Matches Code |
| `EA Corp Card Trans Entry No.` | [`EA Corp Card Trans`](28-masraf.md#ea-corp-card-trans) | Matches Entry No. |
| `EA Corp Card Settle Entry No.` | [`EA Corp Card Settlement`](28-masraf.md#ea-corp-card-settlement) | Matches Settlement Entry No. |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Matches Code |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Matches Code |
| `WHT Actual Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | Matches No. |

## Gen. Journal Batch

General journal batches

> Table number 232. SQL name: `[COMPANY NAME$Gen_ Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Gen_ Journal Batch]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Copy VAT Setup to Jnl. Lines` | Boolean |  | Copy the VAT setup to journal lines |
| `Allow VAT Difference` | Boolean |  | Allow VAT differences |
| `Allow Payment Export` | Boolean |  | Allow payment files to be created |
| `Bank Statement Import Format` | Code | 20 | Format for importing bank statements |
| `Template Type` | Enum |  | Template type (0 General, 1 Sales, 2 Purchases, 3 Cash Receipts, 4 Payments, 5 Assets, 6 Intercompany, 7 Projects, 15 Bank Deposits); FlowField, not in SQL, calculated from Gen. Journal Template |
| `Recurring` | Boolean |  | Recurring or duplicate; FlowField, not in SQL, calculated from Gen. Journal Template |
| `Suggest Balancing Amount` | Boolean |  | Suggest the balancing amount |
| `Pending Approval` | Boolean |  | Waiting for approval |
| `Copy to Posted Jnl. Lines` | Boolean |  | Copy lines to the posted journal |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Gen. Journal Line |
| `Last Modified DateTime` | DateTime |  | Date and time last changed |
| `BalAccountId` | Guid |  | SystemId of the balancing account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Matches Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Bal. Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Bal. Account Type = IC Partner |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Bank Statement Import Format` | [`Bank Export/Import Setup`](04-banka-odeme.md#bank-exportimport-setup) | Matches Code |

## Gen. Journal Template

General journal templates

> Table number 80. SQL name: `[COMPANY NAME$Gen_ Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Gen_ Journal Template]` in NAV (if that version has it).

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
| `Type` | Enum |  | Kind of record (0 General, 1 Sales, 2 Purchases, 3 Cash Receipts, 4 Payments, 5 Assets, 6 Intercompany, 7 Projects, 15 Bank Deposits) |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Recurring` | Boolean |  | Recurring or duplicate |
| `Test Report Caption` | Text | 250 | Name of the test report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Page Caption` | Text | 250 | Page name; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Posting Report Caption` | Text | 250 | Name of the posting report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Force Doc. Balance` | Boolean |  | Each document must balance |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Copy VAT Setup to Jnl. Lines` | Boolean |  | Copy the VAT setup to journal lines |
| `Allow VAT Difference` | Boolean |  | Allow VAT differences |
| `Cust. Receipt Report ID` | Integer |  | Customer receipt report |
| `Cust. Receipt Report Caption` | Text | 250 | Name of the customer receipt report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Vendor Receipt Report ID` | Integer |  | Vendor receipt report |
| `Vendor Receipt Report Caption` | Text | 250 | Name of the vendor receipt report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Increment Batch Name` | Boolean |  | Increment the batch name |
| `Copy to Posted Jnl. Lines` | Boolean |  | Copy lines to the posted journal |
| `Allow Posting Date From` | Date |  | First date posting is allowed |
| `Allow Posting Date To` | Date |  | Last date posting is allowed |
| `Unlink Inc. Doc On Posting` | Boolean |  | Remove the link to the incoming document when posting |
| `Allow Posting From DateFormula` | DateFormula |  | Formula for the first date allowed |
| `Allow Posting To DateFormula` | DateFormula |  | Formula for the last date allowed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Bal. Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Bal. Account Type = IC Partner |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Gen. Jnl. Allocation

Account allocations of recurring journal lines

> Table number 221. SQL name: `[COMPANY NAME$Gen_ Jnl_ Allocation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Gen_ Jnl_ Allocation]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Journal Batch Name, Journal Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Journal Line No.` | Integer |  | Journal line number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Allocation Quantity` | Decimal |  | Allocation quantity |
| `Allocation %` | Decimal |  | Allocation percentage |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Gen. Posting Type` | Enum |  | General posting type (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Account Name` | Text | 100 | Name of the account; FlowField, not in SQL, calculated from G/L Account |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Additional-Currency Amount` | Decimal |  | Amount, in additional reporting currency |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Matches Name |
| `Journal Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Journal Line No.` | [`Gen. Journal Line`](#gen-journal-line) | Matches Line No.; Journal Template Name = Journal Template Name; Journal Batch Name = Journal Batch Name |
| `Account No.` | [`G/L Account`](#gl-account) | Matches No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Matches Dimension Set ID |

## Posted Gen. Journal Batch

Copy of posted general journal batches

> Table number 182. SQL name: `[COMPANY NAME$Posted Gen_ Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Gen_ Journal Batch]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Copy VAT Setup to Jnl. Lines` | Boolean |  | Copy the VAT setup to journal lines |
| `Allow VAT Difference` | Boolean |  | Allow VAT differences |
| `Allow Payment Export` | Boolean |  | Allow payment files to be created |
| `Bank Statement Import Format` | Code | 20 | Format for importing bank statements |
| `Suggest Balancing Amount` | Boolean |  | Suggest the balancing amount |
| `Copy to Posted Jnl. Lines` | Boolean |  | Copy lines to the posted journal |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Matches Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Bank Statement Import Format` | [`Bank Export/Import Setup`](04-banka-odeme.md#bank-exportimport-setup) | Matches Code |

## Posted Gen. Journal Line

Copy of posted general journal lines

> Table number 181. SQL name: `[COMPANY NAME$Posted Gen_ Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Gen_ Journal Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Primary key:** `Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Account Type` | Enum |  | Account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Balance (LCY)` | Decimal |  | Balance, in local currency |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Sales/Purch. (LCY)` | Decimal |  | Sales or purchase amount excluding VAT, in local currency |
| `Profit (LCY)` | Decimal |  | Profit, in local currency |
| `Inv. Discount (LCY)` | Decimal |  | Invoice discount, in local currency |
| `Bill-to/Pay-to No.` | Code | 20 | Number of the customer billed or the vendor paid |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `System-Created Entry` | Boolean |  | Created by the system |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Job No.` | Code | 20 | Project number |
| `Quantity` | Decimal |  | Number of units |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `VAT Posting` | Option |  | Whether the VAT entry is manual or automatic (0 Automatic VAT Entry, 1 Manual VAT Entry) |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Applies-to ID` | Code | 50 | Application mark (entries with the same value are applied together) |
| `Business Unit Code` | Code | 20 | Business unit (company) in the consolidation |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Recurring Method` | Enum |  | Recurring method (0 blank, 1 F  Fixed, 2 V  Variable, 3 B  Balance, 4 RF Reversing Fixed, 5 RV Reversing Variable, 6 RB Reversing Balance, 7 BD Balance by Dimension, 8 RBD Reversing Balance by Dimension) |
| `Expiration Date` | Date |  | End date or expiration date |
| `Recurring Frequency` | DateFormula |  | How often it is repeated, as a date formula |
| `Gen. Posting Type` | Enum |  | General posting type (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Allow Application` | Boolean |  | Allow application |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Bal. Gen. Posting Type` | Enum |  | Balancing account: general posting type (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `Bal. Gen. Bus. Posting Group` | Code | 20 | Balancing account: general business posting group |
| `Bal. Gen. Prod. Posting Group` | Code | 20 | Balancing account: general product posting group |
| `Bal. VAT Calculation Type` | Enum |  | Balancing account: VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Bal. VAT %` | Decimal |  | Balancing account: VAT rate (%) |
| `Bal. VAT Amount` | Decimal |  | Balancing account: VAT amount |
| `Bank Payment Type` | Enum |  | Bank payment type (0 blank, 1 Computer Check, 2 Manual Check, 3 Electronic Payment, 4 Electronic Payment-IAT) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Bal. VAT Base Amount` | Decimal |  | Balancing account: VAT base amount |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Print Posted Documents` | Boolean |  | Print posted documents |
| `Check Printed` | Boolean |  | Check has been printed |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `Bal. Tax Area Code` | Code | 20 | Balancing account: tax area code |
| `Bal. Tax Liable` | Boolean |  | Balancing account: whether it is liable for sales tax |
| `Bal. Tax Group Code` | Code | 20 | Balancing account: tax group code |
| `Bal. Use Tax` | Boolean |  | Balancing account: use tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Bal. VAT Bus. Posting Group` | Code | 20 | Balancing account: VAT business posting group |
| `Bal. VAT Prod. Posting Group` | Code | 20 | Balancing account: VAT product posting group |
| `Additional-Currency Posting` | Option |  | Entry in the additional reporting currency (0 None, 1 Amount Only, 2 Additional-Currency Amount Only) |
| `FA Add.-Currency Factor` | Decimal |  | Additional currency factor for fixed assets |
| `Source Currency Code` | Code | 10 | Currency of the original transaction |
| `Source Currency Amount` | Decimal |  | Amount in the source currency |
| `Source Curr. VAT Base Amount` | Decimal |  | VAT base amount in the source currency |
| `Source Curr. VAT Amount` | Decimal |  | VAT amount in the source currency |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `VAT Amount (LCY)` | Decimal |  | VAT amount, in local currency |
| `VAT Base Amount (LCY)` | Decimal |  | VAT base amount, in local currency |
| `Bal. VAT Amount (LCY)` | Decimal |  | Balancing account: VAT amount, in local currency |
| `Bal. VAT Base Amount (LCY)` | Decimal |  | Balancing account: VAT base amount, in local currency |
| `Reversing Entry` | Boolean |  | Reversal line |
| `Allow Zero-Amount Posting` | Boolean |  | Allow posting with a zero amount |
| `Ship-to/Order Address Code` | Code | 10 | Code of the ship-to or order address |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `Bal. VAT Difference` | Decimal |  | Balancing account: VAT difference |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `IC Direction` | Enum |  | Intercompany direction (0 Outgoing, 1 Incoming) |
| `IC Partner Transaction No.` | Integer |  | Transaction number of the intercompany partner |
| `Sell-to/Buy-from No.` | Code | 20 | Number of the customer or vendor |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Prepayment` | Boolean |  | Prepayment (advance) |
| `Financial Void` | Boolean |  | Financial voiding of the check |
| `Copy VAT Setup to Jnl. Lines` | Boolean |  | Copy the VAT setup to journal lines |
| `VAT Base Before Pmt. Disc.` | Decimal |  | VAT base before the payment discount |
| `Orig. Pmt. Disc. Possible` | Decimal |  | Payment discount originally possible |
| `Orig. Pmt. Disc. Possible(LCY)` | Decimal |  | Payment discount originally possible, in local currency |
| `IC Account Type` | Enum |  | Intercompany account type (0 G/L Account, 1 Bank Account) |
| `IC Account No.` | Code | 20 | Intercompany account number |
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Close` | Boolean |  | Close the spend request |
| `Job Queue Status` | Enum |  | Job queue status (0 blank, 1 Scheduled for Posting, 2 Error, 3 Posting) |
| `Job Queue Entry ID` | Guid |  | Job queue entry |
| `Incoming Document Entry No.` | Integer |  | Entry number of the incoming document |
| `Creditor No.` | Code | 20 | Number that identifies the vendor in payments |
| `Payment Reference` | Code | 50 | Reference text or number for the payment |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Applies-to Ext. Doc. No.` | Code | 35 | External number of the document to apply to |
| `Invoice Received Date` | Date |  | Date the invoice was received |
| `Recipient Bank Account` | Code | 20 | Recipient's bank account |
| `Message to Recipient` | Text | 140 | Message to the recipient |
| `Exported to Payment File` | Boolean |  | Exported to a payment file |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Unit Price (LCY)` | Decimal |  | Project unit price, in local currency |
| `Job Total Price (LCY)` | Decimal |  | Total project price, in local currency |
| `Job Quantity` | Decimal |  | Project quantity |
| `Job Unit Cost (LCY)` | Decimal |  | Project unit cost, in local currency |
| `Job Line Discount %` | Decimal |  | Project line discount (%) |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Project line discount amount, in local currency |
| `Job Unit Of Measure Code` | Code | 10 | Project unit of measure code |
| `Job Line Type` | Enum |  | Project line type (0 blank, 1 Budget, 2 Billable, 3 Both Budget and Billable) |
| `Job Unit Price` | Decimal |  | Project unit price |
| `Job Total Price` | Decimal |  | Total project price |
| `Job Unit Cost` | Decimal |  | Project unit cost |
| `Job Total Cost` | Decimal |  | Total project cost |
| `Job Line Discount Amount` | Decimal |  | Project line discount amount |
| `Job Line Amount` | Decimal |  | Project line amount |
| `Job Total Cost (LCY)` | Decimal |  | Total project cost, in local currency |
| `Job Line Amount (LCY)` | Decimal |  | Project line amount, in local currency |
| `Job Currency Factor` | Decimal |  | Project currency factor |
| `Job Currency Code` | Code | 10 | Project currency code |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Job Remaining Qty.` | Decimal |  | Quantity remaining on the project |
| `Direct Debit Mandate ID` | Code | 35 | Direct debit mandate number |
| `Data Exch. Entry No.` | Integer |  | Data exchange entry number |
| `Payer Information` | Text | 50 | Payer information |
| `Transaction Information` | Text | 100 | Transaction information |
| `Data Exch. Line No.` | Integer |  | Data exchange line number |
| `Applied Automatically` | Boolean |  | Closed automatically |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Deferral Line No.` | Integer |  | Deferral line number |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Prod. Order No.` | Code | 20 | Production order number |
| `FA Posting Date` | Date |  | Fixed asset posting date |
| `FA Posting Type` | Enum |  | Fixed asset posting type (0 blank, 1 Acquisition Cost, 2 Depreciation, 3 Write-Down, 4 Appreciation, 5 Custom 1, 6 Custom 2, 7 Disposal, 8 Maintenance, 11 Bonus Depreciation, 13 Derogatory) |
| `Depreciation Book Code` | Code | 10 | Depreciation book the values belong to |
| `Salvage Value` | Decimal |  | Value left at the end of the depreciation |
| `No. of Depreciation Days` | Integer |  | Number of depreciation days |
| `Depr. until FA Posting Date` | Boolean |  | Depreciate until the posting date |
| `Depr. Acquisition Cost` | Boolean |  | Depreciate the acquisition cost |
| `Maintenance Code` | Code | 10 | Type of maintenance done |
| `Insurance No.` | Code | 20 | Insurance policy number |
| `Budgeted FA No.` | Code | 20 | Number of the budgeted fixed asset |
| `Duplicate in Depreciation Book` | Code | 10 | Depreciation book to copy to |
| `Use Duplication List` | Boolean |  | Use the copy list |
| `FA Reclassification Entry` | Boolean |  | Reclassification entry |
| `FA Error Entry No.` | Integer |  | Number of the FA error entry |
| `Index Entry` | Boolean |  | Entry that adjusts values for inflation |
| `Source Line No.` | Integer |  | Line number in the source |
| `Comment` | Text | 250 | Free text comment |
| `Check Exported` | Boolean |  | Check has been exported |
| `Check Transmitted` | Boolean |  | Check has been transmitted |
| `Non-Deductible VAT %` | Decimal |  | Non-deductible VAT rate (%) |
| `Non-Deductible VAT Base` | Decimal |  | Part of the base whose VAT cannot be deducted |
| `Non-Deductible VAT Amount` | Decimal |  | Part of the VAT that cannot be deducted |
| `Non-Deductible VAT Base LCY` | Decimal |  | Non-deductible VAT base, in local currency |
| `Non-Deductible VAT Amount LCY` | Decimal |  | Non-deductible VAT amount, in local currency |
| `Non-Deductible VAT Base ACY` | Decimal |  | Non-deductible VAT base, in additional reporting currency |
| `Non-Deductible VAT Amount ACY` | Decimal |  | Non-deductible VAT amount, in additional reporting currency |
| `Non-Deductible VAT Diff.` | Decimal |  | Non-deductible VAT difference |
| `Account Id` | Guid |  | SystemId of the account |
| `Customer Id` | Guid |  | SystemId of the customer |
| `Applies-to Invoice Id` | Guid |  | SystemId of the invoice to apply to |
| `Contact Graph Id` | Text | 250 | Microsoft Graph ID of the contact |
| `Last Modified DateTime` | DateTime |  | Date and time last changed |
| `Journal Batch Id` | Guid |  | SystemId of the journal batch |
| `Payment Method Id` | Guid |  | SystemId of the payment method |
| `G/L Register No.` | Integer |  | Number of the G/L register |
| `Indentation` | Integer |  | Indentation level |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `Total Emission CO2` | Decimal |  | Total CO2 emission; added by Sustainability |
| `Total Emission CH4` | Decimal |  | Total CH4 emission; added by Sustainability |
| `Total Emission N2O` | Decimal |  | Total N2O emission; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Automatic Account Group` | Code | 10 | Automatic account group; added by Automatic Account Codes |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Account No.` | [`G/L Account`](#gl-account) | Matches No.; when Account Type = G/L Account |
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Account Type = Bank Account |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Account Type = Fixed Asset |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Account Type = IC Partner |
| `Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Account Type = Employee |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Bal. Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Bal. Account Type = IC Partner |
| `Bal. Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Bal. Account Type = Employee |
| `Currency Code` | [`Currency`](#currency) | Matches Code |
| `Bill-to/Pay-to No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Bill-to/Pay-to No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code; when Account Type = Customer |
| `Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Matches Code; when Account Type = Vendor |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Account Type = Fixed Asset |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Matches Code |
| `Journal Batch Name` | [`Posted Gen. Journal Batch`](#posted-gen-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Matches Code |
| `Bal. Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Matches Code |
| `Bal. Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Matches Code |
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Source No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Source Type = Bank Account |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Source Type = Fixed Asset |
| `Source No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Source Type = Employee |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `Bal. Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Bal. Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Bal. VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Bal. VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Source Currency Code` | [`Currency`](#currency) | Matches Code |
| `Ship-to/Order Address Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Bill-to/Pay-to No.; when Account Type = Customer |
| `Ship-to/Order Address Code` | [`Order Address`](03-satici.md#order-address) | Matches Code; Vendor No. = Bill-to/Pay-to No.; when Account Type = Vendor |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Sell-to/Buy-from No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Sell-to/Buy-from No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `IC Account No.` | [`IC G/L Account`](19-sirketler-arasi.md#ic-gl-account) | Matches No.; when IC Account Type = G/L Account |
| `IC Account No.` | [`IC Bank Account`](19-sirketler-arasi.md#ic-bank-account) | Matches the key; IC Partner Code = IC Partner Code; when Account Type = Customer; when IC Account Type = Bank Account |
| `Spend Request No.` | [`Spend Request`](#spend-request) | Matches No. |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Matches Entry No. |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Recipient Bank Account` | [`Customer Bank Account`](02-musteri.md#customer-bank-account) | Matches Code; Customer No. = Account No.; when Account Type = Customer |
| `Recipient Bank Account` | [`Vendor Bank Account`](03-satici.md#vendor-bank-account) | Matches Code; Vendor No. = Account No.; when Account Type = Vendor |
| `Recipient Bank Account` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; Employee No. Filter = Account No.; when Account Type = Employee |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Matches Dimension Set ID |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Job Unit Of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | Matches ID; Customer No. = Account No.; when Account Type = Customer |
| `Data Exch. Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Matches Entry No. |
| `Deferral Code` | [`Deferral Template`](#deferral-template) | Matches Deferral Code |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Matches Code |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | Matches No. |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No. |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Matches Code |
| `FA Error Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Matches Entry No. |
| `Account Id` | [`G/L Account`](#gl-account) | Matches SystemId |
| `Customer Id` | [`Customer`](02-musteri.md#customer) | Matches SystemId |
| `Applies-to Invoice Id` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | Matches SystemId |
| `Journal Batch Id` | [`Gen. Journal Batch`](#gen-journal-batch) | Matches SystemId |
| `Payment Method Id` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches SystemId |
| `G/L Register No.` | [`G/L Register`](#gl-register) | Matches No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | Matches No. |

## Standard General Journal

Headers of reusable standard journals

> Table number 750. SQL name: `[COMPANY NAME$Standard General Journal$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard General Journal]` in NAV (if that version has it).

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
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Matches Name |

## Standard General Journal Line

Lines of reusable standard journals

> Table number 751. SQL name: `[COMPANY NAME$Standard General Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard General Journal Line]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Standard Journal Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Account Type` | Enum |  | Account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Description` | Text | 100 | Text that describes the record |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Balance (LCY)` | Decimal |  | Balance, in local currency |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Sales/Purch. (LCY)` | Decimal |  | Sales or purchase amount excluding VAT, in local currency |
| `Profit (LCY)` | Decimal |  | Profit, in local currency |
| `Inv. Discount (LCY)` | Decimal |  | Invoice discount, in local currency |
| `Bill-to/Pay-to No.` | Code | 20 | Number of the customer billed or the vendor paid |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `On Hold` | Code | 3 | On hold mark |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Job No.` | Code | 20 | Project number |
| `Quantity` | Decimal |  | Number of units |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Business Unit Code` | Code | 20 | Business unit (company) in the consolidation |
| `Standard Journal Code` | Code | 10 | Standard journal code |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Posting Type` | Enum |  | General posting type (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Bal. Gen. Posting Type` | Enum |  | Balancing account: general posting type (0 blank, 1 Purchase, 2 Sale, 3 Settlement) |
| `Bal. Gen. Bus. Posting Group` | Code | 20 | Balancing account: general business posting group |
| `Bal. Gen. Prod. Posting Group` | Code | 20 | Balancing account: general product posting group |
| `Bal. VAT Calculation Type` | Enum |  | Balancing account: VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Bal. VAT %` | Decimal |  | Balancing account: VAT rate (%) |
| `Bal. VAT Amount` | Decimal |  | Balancing account: VAT amount |
| `Bank Payment Type` | Enum |  | Bank payment type (0 blank, 1 Computer Check, 2 Manual Check, 3 Electronic Payment, 4 Electronic Payment-IAT) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Bal. VAT Base Amount` | Decimal |  | Balancing account: VAT base amount |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Source Type` | Option |  | Type of record it comes from (0 blank, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `Use Tax` | Boolean |  | Buyer pays the sales tax (US) |
| `Bal. Tax Area Code` | Code | 20 | Balancing account: tax area code |
| `Bal. Tax Liable` | Boolean |  | Balancing account: whether it is liable for sales tax |
| `Bal. Tax Group Code` | Code | 20 | Balancing account: tax group code |
| `Bal. Use Tax` | Boolean |  | Balancing account: use tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Bal. VAT Bus. Posting Group` | Code | 20 | Balancing account: VAT business posting group |
| `Bal. VAT Prod. Posting Group` | Code | 20 | Balancing account: VAT product posting group |
| `Ship-to/Order Address Code` | Code | 10 | Code of the ship-to or order address |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `Bal. VAT Difference` | Decimal |  | Balancing account: VAT difference |
| `IC Partner Code` | Code | 20 | Intercompany partner code |
| `Sell-to/Buy-from No.` | Code | 20 | Number of the customer or vendor |
| `IC Account Type` | Enum |  | Intercompany account type (0 G/L Account, 1 Bank Account) |
| `IC Account No.` | Code | 20 | Intercompany account number |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Index Entry` | Boolean |  | Entry that adjusts values for inflation |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Matches Name |
| `Account No.` | [`G/L Account`](#gl-account) | Matches No.; when Account Type = G/L Account |
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Account Type = Bank Account |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Account Type = Fixed Asset |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Account Type = IC Partner |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Bal. Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code; when Bal. Account Type = IC Partner |
| `Currency Code` | [`Currency`](#currency) | Matches Code |
| `Bill-to/Pay-to No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Bill-to/Pay-to No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code; when Account Type = Customer |
| `Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Matches Code; when Account Type = Vendor |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Matches Code; when Account Type = Fixed Asset |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Matches Code |
| `Standard Journal Code` | [`Standard General Journal`](#standard-general-journal) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Matches Code |
| `Bal. Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Matches Code |
| `Bal. Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Matches Code |
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Source No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Source Type = Bank Account |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Source Type = Fixed Asset |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `Bal. Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Bal. Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Bal. VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Bal. VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Ship-to/Order Address Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Bill-to/Pay-to No.; when Account Type = Customer |
| `Ship-to/Order Address Code` | [`Order Address`](03-satici.md#order-address) | Matches Code; Vendor No. = Bill-to/Pay-to No.; when Account Type = Vendor |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Matches Code |
| `Sell-to/Buy-from No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Sell-to/Buy-from No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `IC Account No.` | [`IC G/L Account`](19-sirketler-arasi.md#ic-gl-account) | Matches No.; when IC Account Type = G/L Account |
| `IC Account No.` | [`IC Bank Account`](19-sirketler-arasi.md#ic-bank-account) | Matches the key; IC Partner Code = IC Partner Code; when Account Type = Customer; when IC Account Type = Bank Account |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Matches Dimension Set ID |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | Matches No. |

## Reversal Entry

Lines prepared while entries are being reversed

> Table number 179. SQL name: `[COMPANY NAME$Reversal Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Reversal Entry]` in NAV (if that version has it).

**Primary key:** `Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Entry Type` | Enum |  | Entry type (0 blank, 1 G/L Account, 2 Customer, 3 Vendor, 4 Bank Account, 5 Fixed Asset, 6 Maintenance, 7 VAT, 8 Employee, 2625 Statistical Account) |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `G/L Register No.` | Integer |  | Number of the G/L register |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Transaction No.` | Integer |  | Number shared by all entries posted together |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee) |
| `Source No.` | Code | 20 | Number of the source or resource |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Description` | Text | 100 | Text that describes the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Debit Amount (LCY)` | Decimal |  | Debit amount, in local currency |
| `Credit Amount (LCY)` | Decimal |  | Credit amount, in local currency |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Account Name` | Text | 100 | Name of the account |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Fixed Asset, 5 IC Partner, 6 Employee, 10 Allocation Account) |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `FA Posting Category` | Enum |  | Fixed asset posting category (0 blank, 1 Disposal, 2 Bal. Disposal) |
| `FA Posting Type` | Enum |  | Fixed asset posting type (0 blank, 1 Acquisition Cost, 2 Depreciation, 3 Write-Down, 4 Appreciation, 5 Custom 1, 6 Custom 2, 7 Proceeds on Disposal, 8 Salvage Value, 9 Gain/Loss, 10 Book Value on Disposal) |
| `Reversal Type` | Option |  | Reversal type (0 Transaction, 1 Register) |
| `Source Currency Amount` | Decimal |  | Amount in the source currency |
| `Source Currency VAT Amount` | Decimal |  | VAT amount in the source currency |
| `Source Currency Code` | Code | 10 | Currency of the original transaction |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Entry No.` | [`G/L Entry`](#gl-entry) | Matches Entry No.; when Entry Type = G/L Account |
| `Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Matches Entry No.; when Entry Type = Customer |
| `Entry No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Matches Entry No.; when Entry Type = Vendor |
| `Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Matches Entry No.; when Entry Type = Bank Account |
| `Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Matches Entry No.; when Entry Type = Fixed Asset |
| `Entry No.` | [`Maintenance Ledger Entry`](13-duran-varlik.md#maintenance-ledger-entry) | Matches Entry No.; when Entry Type = Maintenance |
| `Entry No.` | [`VAT Entry`](17-kdv-vergi.md#vat-entry) | Matches Entry No.; when Entry Type = VAT |
| `Entry No.` | [`Employee Ledger Entry`](14-insan-kaynaklari.md#employee-ledger-entry) | Matches Entry No.; when Entry Type = Employee |
| `G/L Register No.` | [`G/L Register`](#gl-register) | Matches No. |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Source No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Source Type = Customer |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Source Type = Vendor |
| `Source No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Source Type = Bank Account |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Source Type = Fixed Asset |
| `Source No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Source Type = Employee |
| `Currency Code` | [`Currency`](#currency) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Bal. Account Type = Customer |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Bal. Account Type = Vendor |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Bal. Account Type = Fixed Asset |
| `Source Currency Code` | [`Currency`](#currency) | Matches Code |

## General Ledger Setup

General ledger setup (single row)

> Table number 98. SQL name: `[COMPANY NAME$General Ledger Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$General Ledger Setup]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Allow Posting From` | Date |  | First date posting is allowed |
| `Allow Posting To` | Date |  | Last date posting is allowed |
| `Register Time` | Boolean |  | Register the user's time |
| `Allow Deferral Posting From` | Date |  | First date deferral posting is allowed |
| `Allow Deferral Posting To` | Date |  | Last date deferral posting is allowed |
| `VAT Reporting Date` | Enum |  | Default for the VAT reporting date (0 Posting Date, 1 Document Date) |
| `VAT Reporting Date Usage` | Enum |  | How the VAT reporting date is used (0 Enabled, 1 Enabled (Prevent modification), 2 Disabled) |
| `Pmt. Disc. Excl. VAT` | Boolean |  | Payment discount is calculated excluding VAT |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Cust. Balances Due` | Decimal |  | Customer balance due; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Vendor Balances Due` | Decimal |  | Vendor balance due; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Unrealized VAT` | Boolean |  | Unrealized VAT is used |
| `Adjust for Payment Disc.` | Boolean |  | VAT is adjusted for payment discounts |
| `Post with Job Queue` | Boolean |  | Post with the job queue |
| `Job Queue Category Code` | Code | 10 | Jobs in the same category do not run at the same time |
| `Job Queue Priority for Post` | Integer |  | Priority of the posting job |
| `Post & Print with Job Queue` | Boolean |  | Post and print with the job queue |
| `Job Q. Prio. for Post & Print` | Integer |  | Priority of the post-and-print job |
| `Notify On Success` | Boolean |  | Notify on success |
| `Mark Cr. Memos as Corrections` | Boolean |  | Post credit memos as corrections |
| `Local Address Format` | Option |  | Local address format (0 Post Code+City, 1 City+Post Code, 2 City+County+Post Code, 3 Blank Line+Post Code+City) |
| `Inv. Rounding Precision (LCY)` | Decimal |  | Rounding precision for invoices, in local currency |
| `Inv. Rounding Type (LCY)` | Option |  | Rounding type for invoices (0 Nearest, 1 Up, 2 Down), in local currency |
| `Local Cont. Addr. Format` | Option |  | Contact address format for the local country (0 First, 1 After Company Name, 2 Last) |
| `Report Output Type` | Enum |  | Report output type (0 PDF, 3 Print) |
| `Bank Account Nos.` | Code | 20 | Number series for bank accounts |
| `Spend Request No. Series` | Code | 20 | Number series for spend requests |
| `Summarize G/L Entries` | Boolean |  | Summarize G/L entries |
| `Amount Decimal Places` | Text | 5 | Decimal places in amounts |
| `Unit-Amount Decimal Places` | Text | 5 | Decimal places in unit amounts |
| `Additional Reporting Currency` | Code | 10 | Additional reporting currency |
| `VAT Tolerance %` | Decimal |  | VAT tolerance (%) |
| `EMU Currency` | Boolean |  | Member of the euro area |
| `LCY Code` | Code | 10 | Code of the local currency |
| `VAT Exchange Rate Adjustment` | Enum |  | VAT exchange rate adjustment (0 No Adjustment, 1 Adjust Amount, 2 Adjust Additional-Currency Amount) |
| `Amount Rounding Precision` | Decimal |  | Rounding precision for amounts |
| `Unit-Amount Rounding Precision` | Decimal |  | Rounding precision for unit amounts |
| `Appln. Rounding Precision` | Decimal |  | Rounding precision for applications |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Shortcut Dimension 3 Code` | Code | 20 | Value code of shortcut dimension 3 |
| `Shortcut Dimension 4 Code` | Code | 20 | Value code of shortcut dimension 4 |
| `Shortcut Dimension 5 Code` | Code | 20 | Value code of shortcut dimension 5 |
| `Shortcut Dimension 6 Code` | Code | 20 | Value code of shortcut dimension 6 |
| `Shortcut Dimension 7 Code` | Code | 20 | Value code of shortcut dimension 7 |
| `Shortcut Dimension 8 Code` | Code | 20 | Value code of shortcut dimension 8 |
| `Max. VAT Difference Allowed` | Decimal |  | Maximum VAT difference allowed |
| `VAT Rounding Type` | Option |  | VAT rounding type (0 Nearest, 1 Up, 2 Down) |
| `Pmt. Disc. Tolerance Posting` | Option |  | Payment discount tolerance posting (0 Payment Tolerance Accounts, 1 Payment Discount Accounts) |
| `Payment Discount Grace Period` | DateFormula |  | Grace period for payment discounts |
| `Payment Tolerance %` | Decimal |  | Payment tolerance (%) |
| `Max. Payment Tolerance Amount` | Decimal |  | Maximum payment tolerance amount |
| `Allow G/L Acc. Deletion Before` | Date |  | Accounts with entries before this date can be deleted |
| `Check G/L Account Usage` | Boolean |  | Check account usage before deleting |
| `Payment Tolerance Posting` | Option |  | Payment tolerance posting (0 Payment Tolerance Accounts, 1 Payment Discount Accounts) |
| `Pmt. Disc. Tolerance Warning` | Boolean |  | Payment discount tolerance warning |
| `Payment Tolerance Warning` | Boolean |  | Payment tolerance warning |
| `Last IC Transaction No.` | Integer |  | Last intercompany transaction number |
| `Bill-to/Sell-to VAT Calc.` | Enum |  | Whether VAT follows the bill-to or the sell-to customer (0 Bill-to/Pay-to No., 1 Sell-to/Buy-from No.) |
| `Block Deletion of G/L Accounts` | Boolean |  | Block deletion of G/L accounts |
| `Fin. Rep. for Balance Sheet` | Code | 10 | Financial report for the balance sheet |
| `Fin. Rep. for Income Stmt.` | Code | 10 | Financial report for the income statement |
| `Fin. Rep. for Cash Flow Stmt` | Code | 10 | Financial report for the cash flow statement |
| `Fin. Rep. for Retained Earn.` | Code | 10 | Financial report for retained earnings |
| `Tax Invoice Renaming Threshold` | Decimal |  | Renaming threshold for tax invoices |
| `Req.Country/Reg. Code in Addr.` | Boolean |  | Country/region code is mandatory in addresses |
| `Print VAT specification in LCY` | Boolean |  | Print the VAT breakdown in local currency |
| `Prepayment Unrealized VAT` | Boolean |  | Unrealized VAT on prepayments |
| `Payroll Trans. Import Format` | Code | 20 | Format for importing payroll transactions |
| `Local Currency Symbol` | Text | 10 | Symbol of the local currency |
| `Local Currency Description` | Text | 60 | Description of the local currency |
| `Show Amounts` | Option |  | Amounts to show (0 Amount Only, 1 Debit/Credit Only, 2 All Amounts) |
| `Posting Preview Type` | Enum |  | Type of posting preview (0 Standard, 1 Extended) |
| `SEPA Non-Euro Export` | Boolean |  | Allow SEPA files in currencies other than euro |
| `SEPA Export w/o Bank Acc. Data` | Boolean |  | Allow SEPA files without bank account data |
| `Journal Templ. Name Mandatory` | Boolean |  | Journal template name is mandatory |
| `Hide Payment Method Code` | Boolean |  | Hide the payment method code |
| `Enable Data Check` | Boolean |  | Data check is on |
| `Document Retention Period` | Enum |  | Document retention period |
| `Apply Jnl. Template Name` | Code | 10 | Journal template for application entries |
| `Apply Jnl. Batch Name` | Code | 10 | Journal batch for application entries |
| `Job WIP Jnl. Template Name` | Code | 10 | Journal template for project WIP entries |
| `Job WIP Jnl. Batch Name` | Code | 10 | Journal batch for project WIP entries |
| `Adjust ARC Jnl. Template Name` | Code | 10 | Journal template for the additional currency adjustment |
| `Adjust ARC Jnl. Batch Name` | Code | 10 | Journal batch for the additional currency adjustment |
| `Bank Acc. Recon. Template Name` | Code | 10 | Journal template of the bank reconciliation |
| `Bank Acc. Recon. Batch Name` | Code | 10 | Journal batch of the bank reconciliation |
| `Control VAT Period` | Enum |  | VAT period check (0 Block posting within closed and warn for released period, 1 Block posting within closed period, 2 Warn when posting in closed period, 3 Disabled) |
| `Allow Query From Consolid.` | Boolean |  | Allow outside queries for consolidation |
| `Acc. Receivables Category` | Integer |  | Category for trade receivables |
| `App. Dimension Posting` | Enum |  | Dimensions to use on application entries (0 Source Entry Dimensions, 1 No Dimensions, 2 G/L Account Dimensions) |
| `Hide Company Bank Account` | Boolean |  | Hide the company bank account on documents |
| `Check Source Curr. Consistency` | Boolean |  | Check consistency of source currency amounts |
| `Acc. Payables Category` | Integer |  | Category for trade payables |
| `Fin. Rep. Period Type` | Enum |  | Default period type for financial reports (0 Day, 1 Week, 2 Month, 3 Quarter, 4 Year, 5 Accounting Period) |
| `Fin. Rep. Neg. Amount Format` | Enum |  | How negative amounts are shown in financial reports (0 Minus Sign, 1 Parentheses) |
| `Fin. Rep. Company Logo Pos.` | Enum |  | Position of the logo in financial reports (0 No Logo, 1 Left, 2 Center, 3 Right) |
| `Fin. Rep. Bal. Sheet Row` | Code | 10 | Default row definition for the balance sheet |
| `Fin. Rep. Income Stmt. Row` | Code | 10 | Default row definition for the income statement |
| `Fin. Rep. Cash Flow Stmt. Row` | Code | 10 | Default row definition for the cash flow statement |
| `Fin. Rep. Retained Earn. Row` | Code | 10 | Default row definition for retained earnings |
| `Fin. Rep. Bal. Sheet Column` | Code | 10 | Default column definition for the balance sheet |
| `Fin. Rep. Net Change Column` | Code | 10 | Default column definition for net change |
| `DefaultFinancialReportStatus` | Code | 10 | Default status of the financial report |
| `Allow Posting From DateFormula` | DateFormula |  | Formula for the first date allowed |
| `Allow Posting To DateFormula` | DateFormula |  | Formula for the last date allowed |
| `Use Concurrent Posting` | Boolean |  | Allow concurrent posting |
| `Show Currency` | Enum |  | How the currency is shown (0 Never, 1 FCY Symbol Only, 2 FCY Currency Code Only, 3 LCY and FCY Symbol, 4 LCY and FCY Currency Code) |
| `Currency Symbol Position` | Enum |  | Position of the currency symbol (0 Before Amount, 1 After Amount) |
| `Dimension Code Cust. Contr.` | Code | 20 | Code of the customer contract dimension; added by Subscription Billing |
| `Enable Withholding Tax` | Boolean |  | Withholding tax is used; added by Withholding Tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Job Queue Category Code` | [`Job Queue Category`](21-sistem.md#job-queue-category) | Matches Code |
| `Bank Account Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Spend Request No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Additional Reporting Currency` | [`Currency`](#currency) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension`](#dimension) | Matches Code |
| `Global Dimension 2 Code` | [`Dimension`](#dimension) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension`](#dimension) | Matches Code |
| `Shortcut Dimension 2 Code` | [`Dimension`](#dimension) | Matches Code |
| `Shortcut Dimension 3 Code` | [`Dimension`](#dimension) | Matches Code |
| `Shortcut Dimension 4 Code` | [`Dimension`](#dimension) | Matches Code |
| `Shortcut Dimension 5 Code` | [`Dimension`](#dimension) | Matches Code |
| `Shortcut Dimension 6 Code` | [`Dimension`](#dimension) | Matches Code |
| `Shortcut Dimension 7 Code` | [`Dimension`](#dimension) | Matches Code |
| `Shortcut Dimension 8 Code` | [`Dimension`](#dimension) | Matches Code |
| `Fin. Rep. for Balance Sheet` | [`Financial Report`](#financial-report) | Matches Name |
| `Fin. Rep. for Income Stmt.` | [`Financial Report`](#financial-report) | Matches Name |
| `Fin. Rep. for Cash Flow Stmt` | [`Financial Report`](#financial-report) | Matches Name |
| `Fin. Rep. for Retained Earn.` | [`Financial Report`](#financial-report) | Matches Name |
| `Payroll Trans. Import Format` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Matches Code |
| `Apply Jnl. Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Matches Name |
| `Apply Jnl. Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Matches Name; Journal Template Name = Apply Jnl. Template Name; when Apply Jnl. Template Name ≠ '' |
| `Job WIP Jnl. Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Matches Name |
| `Job WIP Jnl. Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Matches Name; Journal Template Name = Job WIP Jnl. Template Name; when Job WIP Jnl. Template Name ≠ '' |
| `Adjust ARC Jnl. Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Matches Name |
| `Adjust ARC Jnl. Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Matches Name; Journal Template Name = Adjust ARC Jnl. Template Name; when Adjust ARC Jnl. Template Name ≠ '' |
| `Bank Acc. Recon. Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Matches Name |
| `Bank Acc. Recon. Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Matches Name; Journal Template Name = Bank Acc. Recon. Template Name; when Bank Acc. Recon. Template Name ≠ '' |
| `Acc. Receivables Category` | [`G/L Account Category`](#gl-account-category) | Matches Entry No. |
| `Acc. Payables Category` | [`G/L Account Category`](#gl-account-category) | Matches Entry No. |
| `Fin. Rep. Bal. Sheet Row` | [`Acc. Schedule Name`](#acc-schedule-name) | Matches Name |
| `Fin. Rep. Income Stmt. Row` | [`Acc. Schedule Name`](#acc-schedule-name) | Matches Name |
| `Fin. Rep. Cash Flow Stmt. Row` | [`Acc. Schedule Name`](#acc-schedule-name) | Matches Name |
| `Fin. Rep. Retained Earn. Row` | [`Acc. Schedule Name`](#acc-schedule-name) | Matches Name |
| `Fin. Rep. Bal. Sheet Column` | [`Column Layout Name`](#column-layout-name) | Matches Name |
| `Fin. Rep. Net Change Column` | [`Column Layout Name`](#column-layout-name) | Matches Name |
| `DefaultFinancialReportStatus` | [`Financial Report Status`](#financial-report-status) | Matches Code |
| `Dimension Code Cust. Contr.` | [`Dimension`](#dimension) | Matches Code |

## General Posting Setup

General posting setup: sales, purchase and cost accounts by business and product group

> Table number 252. SQL name: `[COMPANY NAME$General Posting Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$General Posting Setup]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`.

**Primary key:** `Gen. Bus. Posting Group, Gen. Prod. Posting Group`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Sales Account` | Code | 20 | Account for sales |
| `Sales Line Disc. Account` | Code | 20 | Account for sales line discounts |
| `Sales Inv. Disc. Account` | Code | 20 | Account for sales invoice discounts |
| `Sales Pmt. Disc. Debit Acc.` | Code | 20 | Debit account for sales payment discounts |
| `Purch. Account` | Code | 20 | Account for purchases |
| `Purch. Line Disc. Account` | Code | 20 | Account for purchase line discounts |
| `Purch. Inv. Disc. Account` | Code | 20 | Account for purchase invoice discounts |
| `Purch. Pmt. Disc. Credit Acc.` | Code | 20 | Credit account for purchase payment discounts |
| `COGS Account` | Code | 20 | Account for cost of goods sold |
| `Inventory Adjmt. Account` | Code | 20 | Account for inventory adjustments |
| `Sales Credit Memo Account` | Code | 20 | Account for sales credit memos |
| `Purch. Credit Memo Account` | Code | 20 | Account for purchase credit memos |
| `Sales Pmt. Disc. Credit Acc.` | Code | 20 | Credit account for sales payment discounts |
| `Purch. Pmt. Disc. Debit Acc.` | Code | 20 | Debit account for purchase payment discounts |
| `Sales Pmt. Tol. Debit Acc.` | Code | 20 | Debit account for sales payment tolerance |
| `Sales Pmt. Tol. Credit Acc.` | Code | 20 | Credit account for sales payment tolerance |
| `Purch. Pmt. Tol. Debit Acc.` | Code | 20 | Debit account for purchase payment tolerance |
| `Purch. Pmt. Tol. Credit Acc.` | Code | 20 | Credit account for purchase payment tolerance |
| `Sales Prepayments Account` | Code | 20 | Account for sales prepayments (advances received) |
| `Purch. Prepayments Account` | Code | 20 | Account for purchase prepayments (advances paid) |
| `Description` | Text | 100 | Text that describes the record |
| `View All Accounts on Lookup` | Boolean |  | Show all accounts in lookups |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Purch. FA Disc. Account` | Code | 20 | Account for fixed asset purchase discounts |
| `Invt. Accrual Acc. (Interim)` | Code | 20 | Interim account for inventory accruals |
| `COGS Account (Interim)` | Code | 20 | Interim account for cost of goods sold |
| `Direct Cost Non-Inv. App. Acc.` | Code | 20 | Account for direct cost applied on non-inventory items |
| `Direct Cost Applied Account` | Code | 20 | Account for direct cost applied |
| `Overhead Applied Account` | Code | 20 | Account for overhead applied |
| `Purchase Variance Account` | Code | 20 | Account for purchase variance |
| `Cust. Sub. Contract Account` | Code | 20 | Revenue account for customer subscription contracts; added by Subscription Billing |
| `Cust. Sub. Contr. Def Account` | Code | 20 | Deferral account for customer subscription contracts; added by Subscription Billing |
| `Vend. Sub. Contract Account` | Code | 20 | Expense account for vendor subscription contracts; added by Subscription Billing |
| `Vend. Sub. Contr. Def. Account` | Code | 20 | Deferral account for vendor subscription contracts; added by Subscription Billing |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Matches Code |
| `Sales Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Sales Line Disc. Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Sales Inv. Disc. Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Sales Pmt. Disc. Debit Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `Purch. Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Purch. Line Disc. Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Purch. Inv. Disc. Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Purch. Pmt. Disc. Credit Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `COGS Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Inventory Adjmt. Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Sales Credit Memo Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Purch. Credit Memo Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Sales Pmt. Disc. Credit Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `Purch. Pmt. Disc. Debit Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `Sales Pmt. Tol. Debit Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `Sales Pmt. Tol. Credit Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `Purch. Pmt. Tol. Debit Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `Purch. Pmt. Tol. Credit Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `Sales Prepayments Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Purch. Prepayments Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Purch. FA Disc. Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Invt. Accrual Acc. (Interim)` | [`G/L Account`](#gl-account) | Matches No. |
| `COGS Account (Interim)` | [`G/L Account`](#gl-account) | Matches No. |
| `Direct Cost Non-Inv. App. Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `Direct Cost Applied Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Overhead Applied Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Purchase Variance Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Cust. Sub. Contract Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Cust. Sub. Contr. Def Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Vend. Sub. Contract Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Vend. Sub. Contr. Def. Account` | [`G/L Account`](#gl-account) | Matches No. |

## Gen. Business Posting Group

General business posting groups (with whom: domestic, export and so on)

> Table number 250. SQL name: `[COMPANY NAME$Gen_ Business Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Gen_ Business Posting Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Def. VAT Bus. Posting Group` | Code | 20 | Default VAT business posting group |
| `Auto Insert Default` | Boolean |  | Insert the VAT group automatically |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Def. VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |

## Gen. Product Posting Group

General product posting groups (what: goods, services and so on)

> Table number 251. SQL name: `[COMPANY NAME$Gen_ Product Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Gen_ Product Posting Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Def. VAT Prod. Posting Group` | Code | 20 | Default VAT product posting group |
| `Auto Insert Default` | Boolean |  | Insert the VAT group automatically |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Def. VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |

## G/L Account Category

G/L account categories and subcategories

> Table number 570. SQL name: `[COMPANY NAME$G_L Account Category$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$G_L Account Category]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Parent Entry No.` | Integer |  | Number of the parent record |
| `Sibling Sequence No.` | Integer |  | Sequence number within the same level |
| `Presentation Order` | Text | 100 | Display order |
| `Indentation` | Integer |  | Indentation level |
| `Description` | Text | 80 | Text that describes the record |
| `Account Category` | Option |  | Category of the account in reports (0 blank, 1 Assets, 2 Liabilities, 3 Equity, 4 Income, 5 Cost of Goods Sold, 6 Expense) |
| `Income/Balance` | Enum |  | Income statement or balance sheet account (0 Income Statement, 1 Balance Sheet) |
| `Additional Report Definition` | Option |  | Additional report definition (0 blank, 1 Operating Activities, 2 Investing Activities, 3 Financing Activities, 4 Cash Accounts, 5 Retained Earnings, 6 Distribution to Shareholders) |
| `System Generated` | Boolean |  | Created by the system |
| `Has Children` | Boolean |  | Has child records; FlowField, not in SQL, calculated from G/L Account Category |

## G/L Account Source Currency

Source currency settings and balances of G/L accounts

> Table number 589. SQL name: `[COMPANY NAME$G_L Account Source Currency$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$G_L Account Source Currency]` in NAV (if that version has it).

**Primary key:** `G/L Account No., Currency Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Balance at Date` | Decimal |  | Balance at date; FlowField, not in SQL, calculated from G/L Entry |
| `Source Currency Net Change` | Decimal |  | Net change in the period in the source currency; FlowField, not in SQL, calculated from G/L Entry |
| `Source Curr. Balance at Date` | Decimal |  | Balance at date in the source currency; FlowField, not in SQL, calculated from G/L Entry |
| `Entries Exists` | Boolean |  | Whether it has entries; FlowField, not in SQL, calculated from G/L Entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `G/L Account No.` | [`G/L Account`](#gl-account) | Matches No. |
| `Currency Code` | [`Currency`](#currency) | Matches Code |

## G/L Budget Name

G/L budget headers

> Table number 95. SQL name: `[COMPANY NAME$G_L Budget Name$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$G_L Budget Name]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Budget Dimension 1 Code` | Code | 20 | Code of budget dimension 1 |
| `Budget Dimension 2 Code` | Code | 20 | Code of budget dimension 2 |
| `Budget Dimension 3 Code` | Code | 20 | Code of budget dimension 3 |
| `Budget Dimension 4 Code` | Code | 20 | Code of budget dimension 4 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Budget Dimension 1 Code` | [`Dimension`](#dimension) | Matches Code |
| `Budget Dimension 2 Code` | [`Dimension`](#dimension) | Matches Code |
| `Budget Dimension 3 Code` | [`Dimension`](#dimension) | Matches Code |
| `Budget Dimension 4 Code` | [`Dimension`](#dimension) | Matches Code |

## G/L Budget Entry

G/L budget entries

> Table number 96. SQL name: `[COMPANY NAME$G_L Budget Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$G_L Budget Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Budget Name` | Code | 10 | Budget it belongs to |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Date` | Date |  | Date of the record |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Description` | Text | 100 | Text that describes the record |
| `Business Unit Code` | Code | 20 | Business unit (company) in the consolidation |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Budget Dimension 1 Code` | Code | 20 | Code of budget dimension 1 |
| `Budget Dimension 2 Code` | Code | 20 | Code of budget dimension 2 |
| `Budget Dimension 3 Code` | Code | 20 | Code of budget dimension 3 |
| `Budget Dimension 4 Code` | Code | 20 | Code of budget dimension 4 |
| `Last Date Modified` | Date |  | Date last changed |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Budget Name` | [`G/L Budget Name`](#gl-budget-name) | Matches Name |
| `G/L Account No.` | [`G/L Account`](#gl-account) | Matches No. |
| `Global Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Matches Dimension Set ID |

## Accounting Period

Accounting periods and fiscal year starts

> Table number 50. SQL name: `[COMPANY NAME$Accounting Period$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Accounting Period]` in NAV (if that version has it).

**Primary key:** `Starting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Name` | Text | 10 | Name shown for the record |
| `New Fiscal Year` | Boolean |  | Start of the fiscal year |
| `Closed` | Boolean |  | No longer open for processing |
| `Date Locked` | Boolean |  | Date is locked |
| `Average Cost Calc. Type` | Enum |  | How the average cost is calculated (0 blank, 1 Item, 2 Item & Location & Variant) |
| `Average Cost Period` | Enum |  | Average cost period (0 blank, 1 Day, 2 Week, 3 Month, 4 Quarter, 5 Year, 6 Accounting Period) |

## Dimension

Dimension definitions (department, project, region and so on)

> Table number 348. SQL name: `[COMPANY NAME$Dimension$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dimension]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 30 | Name shown for the record |
| `Code Caption` | Text | 80 | Caption of the code field |
| `Filter Caption` | Text | 80 | Caption of the filter field |
| `Description` | Text | 100 | Text that describes the record |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Consolidation Code` | Code | 20 | Consolidation code |
| `Map-to IC Dimension Code` | Code | 20 | Code of the mapped intercompany dimension |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Map-to IC Dimension Code` | [`IC Dimension`](19-sirketler-arasi.md#ic-dimension) | Matches Code |

## Dimension Value

Dimension values

> Table number 349. SQL name: `[COMPANY NAME$Dimension Value$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dimension Value]` in NAV (if that version has it).

**Primary key:** `Dimension Code, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Dimension Code` | Code | 20 | Dimension it refers to, such as department |
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Dimension Value Type` | Option |  | Type of the dimension value (0 Standard, 1 Heading, 2 Total, 3 Begin-Total, 4 End-Total) |
| `Totaling` | Text | 250 | Range of accounts to total |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Consolidation Code` | Code | 20 | Consolidation code |
| `Indentation` | Integer |  | Indentation level |
| `Global Dimension No.` | Integer |  | Position of the global dimension (1 and 2 global, 3-8 shortcut) |
| `Map-to IC Dimension Code` | Code | 20 | Code of the mapped intercompany dimension |
| `Map-to IC Dimension Value Code` | Code | 20 | Code of the mapped intercompany dimension value |
| `Dimension Value ID` | Integer |  | Dimension value number |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |
| `Dimension Id` | Guid |  | SystemId of the dimension |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Dimension Code` | [`Dimension`](#dimension) | Matches Code |
| `Totaling` | [`Dimension Value`](#dimension-value) | Matches Dimension Code; Dimension Code = Dimension Code; when Dimension Value Type = Total |
| `Map-to IC Dimension Value Code` | [`IC Dimension Value`](19-sirketler-arasi.md#ic-dimension-value) | Matches Code; Dimension Code = Map-to IC Dimension Code |
| `Dimension Id` | [`Dimension`](#dimension) | Matches SystemId |

## Dimension Set Entry

Dimension sets: all dimensions and values linked to a record

> Table number 480. SQL name: `[COMPANY NAME$Dimension Set Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dimension Set Entry]` in NAV (if that version has it).

> The `Dimension Set ID` of entries refers to this table. The first two global dimensions are also stored in fields of the entry itself.

**Primary key:** `Dimension Set ID, Dimension Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Dimension Code` | Code | 20 | Dimension it refers to, such as department |
| `Dimension Value Code` | Code | 20 | Value chosen for the dimension |
| `Dimension Value ID` | Integer |  | Dimension value number |
| `Dimension Name` | Text | 30 | Dimension name; FlowField, not in SQL, calculated from Dimension |
| `Dimension Value Name` | Text | 50 | Name of the dimension value; FlowField, not in SQL, calculated from Dimension Value |
| `Global Dimension No.` | Integer |  | Position of the global dimension (1 and 2 global, 3-8 shortcut) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Dimension Code` | [`Dimension`](#dimension) | Matches Code |
| `Dimension Value Code` | [`Dimension Value`](#dimension-value) | Matches Code; Dimension Code = Dimension Code |

## Dimension Set Tree Node

Tree used to find dimension sets

> Table number 481. SQL name: `[COMPANY NAME$Dimension Set Tree Node$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dimension Set Tree Node]` in NAV (if that version has it).

**Primary key:** `Parent Dimension Set ID, Dimension Value ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Parent Dimension Set ID` | Integer |  | Number of the parent dimension set |
| `Dimension Value ID` | Integer |  | Dimension value number |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `In Use` | Boolean |  | In use |

## Default Dimension

Default dimensions linked to master records (accounts, customers, items and so on)

> Table number 352. SQL name: `[COMPANY NAME$Default Dimension$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Default Dimension]` in NAV (if that version has it).

**Primary key:** `Table ID, No., Dimension Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `No.` | Code | 20 | Number that identifies the record |
| `Dimension Code` | Code | 20 | Dimension it refers to, such as department |
| `Dimension Value Code` | Code | 20 | Value chosen for the dimension |
| `Value Posting` | Enum |  | Rule for when a dimension value is mandatory (0 blank, 1 Code Mandatory, 2 Same Code, 3 No Code) |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Multi Selection Action` | Option |  | Bulk selection action (0 blank, 1 Change, 2 Delete) |
| `Parent Type` | Enum |  | Type of the parent record (0 blank, 1 Customer, 2 Item, 3 Vendor, 4 Employee) |
| `Allowed Values Filter` | Text | 250 | Filter on allowed values |
| `Dimension Value Name` | Text | 50 | Name of the dimension value; FlowField, not in SQL, calculated from Dimension Value |
| `ParentId` | Guid |  | SystemId of the parent record |
| `DimensionId` | Guid |  | SystemId of the dimension |
| `DimensionValueId` | Guid |  | SystemId of the dimension value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Dimension Code` | [`Dimension`](#dimension) | Matches Code |
| `Dimension Value Code` | [`Dimension Value`](#dimension-value) | Matches Code; Dimension Code = Dimension Code |
| `ParentId` | [`G/L Account`](#gl-account) | Matches SystemId; when Table ID = 15 |
| `ParentId` | [`Customer`](02-musteri.md#customer) | Matches SystemId; when Table ID = 18 |
| `ParentId` | [`Vendor`](03-satici.md#vendor) | Matches SystemId; when Table ID = 23 |
| `ParentId` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches SystemId; when Table ID = 5200 |
| `DimensionId` | [`Dimension`](#dimension) | Matches SystemId |
| `DimensionValueId` | [`Dimension Value`](#dimension-value) | Matches SystemId |

## Default Dimension Priority

Priority of default dimensions by table

> Table number 354. SQL name: `[COMPANY NAME$Default Dimension Priority$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Default Dimension Priority]` in NAV (if that version has it).

**Primary key:** `Source Code, Table ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Priority` | Integer |  | Order of importance |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |

## Dimension Combination

Dimensions that can be used together

> Table number 350. SQL name: `[COMPANY NAME$Dimension Combination$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dimension Combination]` in NAV (if that version has it).

**Primary key:** `Dimension 1 Code, Dimension 2 Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Dimension 1 Code` | Code | 20 | Code of dimension 1 |
| `Dimension 2 Code` | Code | 20 | Code of dimension 2 |
| `Combination Restriction` | Option |  | Combination restriction (0 Limited, 1 Blocked) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Dimension 1 Code` | [`Dimension`](#dimension) | Matches Code |
| `Dimension 2 Code` | [`Dimension`](#dimension) | Matches Code |

## Dimension Value Combination

Dimension values that cannot be used together

> Table number 351. SQL name: `[COMPANY NAME$Dimension Value Combination$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dimension Value Combination]` in NAV (if that version has it).

**Primary key:** `Dimension 1 Code, Dimension 1 Value Code, Dimension 2 Code, Dimension 2 Value Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Dimension 1 Code` | Code | 20 | Code of dimension 1 |
| `Dimension 1 Value Code` | Code | 20 | Value code of dimension 1 |
| `Dimension 2 Code` | Code | 20 | Code of dimension 2 |
| `Dimension 2 Value Code` | Code | 20 | Value code of dimension 2 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Dimension 1 Code` | [`Dimension`](#dimension) | Matches Code |
| `Dimension 1 Value Code` | [`Dimension Value`](#dimension-value) | Matches Code; Dimension Code = Dimension 1 Code |
| `Dimension 2 Code` | [`Dimension`](#dimension) | Matches Code |
| `Dimension 2 Value Code` | [`Dimension Value`](#dimension-value) | Matches Code; Dimension Code = Dimension 2 Code |

## Dimension Translation

Translations of dimension names

> Table number 388. SQL name: `[COMPANY NAME$Dimension Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dimension Translation]` in NAV (if that version has it).

**Primary key:** `Code, Language ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Language ID` | Integer |  | Language number (Windows LCID; Turkish is 1055) |
| `Name` | Text | 30 | Name shown for the record |
| `Code Caption` | Text | 80 | Caption of the code field |
| `Filter Caption` | Text | 80 | Caption of the filter field |
| `Language Name` | Text | 80 | Language name; FlowField, not in SQL, calculated from Windows Language |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`Dimension`](#dimension) | Matches Code |

## Currency

Currencies and their exchange difference accounts

> Table number 4. SQL name: `[COMPANY NAME$Currency$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Currency]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Last Date Modified` | Date |  | Date last changed |
| `Last Date Adjusted` | Date |  | Date of the last exchange rate adjustment |
| `ISO Code` | Code | 3 | ISO code |
| `ISO Numeric Code` | Code | 3 | ISO numeric code |
| `Unrealized Gains Acc.` | Code | 20 | Account for unrealized exchange gains |
| `Realized Gains Acc.` | Code | 20 | Account for realized exchange gains |
| `Unrealized Losses Acc.` | Code | 20 | Account for unrealized exchange losses |
| `Realized Losses Acc.` | Code | 20 | Account for realized exchange losses |
| `Invoice Rounding Precision` | Decimal |  | Rounding precision for invoices |
| `Invoice Rounding Type` | Option |  | Rounding type for invoices (0 Nearest, 1 Up, 2 Down) |
| `Amount Rounding Precision` | Decimal |  | Rounding precision for amounts |
| `Unit-Amount Rounding Precision` | Decimal |  | Rounding precision for unit amounts |
| `Description` | Text | 30 | Text that describes the record |
| `Amount Decimal Places` | Text | 5 | Decimal places in amounts |
| `Unit-Amount Decimal Places` | Text | 5 | Decimal places in unit amounts |
| `Customer Filter` | Code | 20 | Filter on customers; FlowFilter, not in SQL |
| `Vendor Filter` | Code | 20 | Filter on vendors; FlowFilter, not in SQL |
| `Global Dimension 1 Filter` | Code | 20 | Filter on global dimension 1; FlowFilter, not in SQL |
| `Global Dimension 2 Filter` | Code | 20 | Filter on global dimension 2; FlowFilter, not in SQL |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Cust. Ledg. Entries in Filter` | Boolean |  | Filter: customer has entries in this currency; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Customer Balance` | Decimal |  | Customer balance; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Customer Outstanding Orders` | Decimal |  | Open orders of customers; FlowField, not in SQL, calculated from Sales Line |
| `Customer Shipped Not Invoiced` | Decimal |  | Shipped to customers but not invoiced; FlowField, not in SQL, calculated from Sales Line |
| `Customer Balance Due` | Decimal |  | Balance due from customers; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Vendor Ledg. Entries in Filter` | Boolean |  | Filter: vendor has entries in this currency; FlowField, not in SQL, calculated from Vendor Ledger Entry |
| `Vendor Balance` | Decimal |  | Vendor balance; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Vendor Outstanding Orders` | Decimal |  | Open orders with vendors; FlowField, not in SQL, calculated from Purchase Line |
| `Vendor Amt. Rcd. Not Invoiced` | Decimal |  | Received from vendors but not invoiced; FlowField, not in SQL, calculated from Purchase Line |
| `Vendor Balance Due` | Decimal |  | Balance due to vendors; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Customer Balance (LCY)` | Decimal |  | Customer balance, in local currency; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Vendor Balance (LCY)` | Decimal |  | Vendor balance, in local currency; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Realized G/L Gains Account` | Code | 20 | Account for realized G/L exchange gains |
| `Realized G/L Losses Account` | Code | 20 | Account for realized G/L exchange losses |
| `Appln. Rounding Precision` | Decimal |  | Rounding precision for applications |
| `EMU Currency` | Boolean |  | Member of the euro area |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Residual Gains Account` | Code | 20 | Account for residual exchange gains |
| `Residual Losses Account` | Code | 20 | Account for residual exchange losses |
| `Conv. LCY Rndg. Debit Acc.` | Code | 20 | Debit account for rounding when converting to local currency |
| `Conv. LCY Rndg. Credit Acc.` | Code | 20 | Credit account for rounding when converting to local currency |
| `Max. VAT Difference Allowed` | Decimal |  | Maximum VAT difference allowed |
| `VAT Rounding Type` | Option |  | VAT rounding type (0 Nearest, 1 Up, 2 Down) |
| `Payment Tolerance %` | Decimal |  | Payment tolerance (%) |
| `Max. Payment Tolerance Amount` | Decimal |  | Maximum payment tolerance amount |
| `Symbol` | Text | 10 | Symbol |
| `Last Modified Date Time` | DateTime |  | Date and time last changed |
| `Currency Symbol Position` | Enum |  | Position of the currency symbol (0 Before Amount, 1 After Amount) |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Unrealized Gains Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `Realized Gains Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `Unrealized Losses Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `Realized Losses Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `Realized G/L Gains Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Realized G/L Losses Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Residual Gains Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Residual Losses Account` | [`G/L Account`](#gl-account) | Matches No. |
| `Conv. LCY Rndg. Debit Acc.` | [`G/L Account`](#gl-account) | Matches No. |
| `Conv. LCY Rndg. Credit Acc.` | [`G/L Account`](#gl-account) | Matches No. |

## Currency Exchange Rate

Currency exchange rates

> Table number 330. SQL name: `[COMPANY NAME$Currency Exchange Rate$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Currency Exchange Rate]` in NAV (if that version has it).

> 1 unit of foreign currency = `Relational Exch. Rate Amount` / `Exchange Rate Amount` in local currency. The rate for a date is the latest row up to that date.

**Primary key:** `Currency Code, Starting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Exchange Rate Amount` | Decimal |  | Quantity side of the exchange rate (foreign currency) |
| `Adjustment Exch. Rate Amount` | Decimal |  | Quantity side of the adjustment rate (foreign currency) |
| `Relational Currency Code` | Code | 10 | Relational currency code (blank: local currency) |
| `Relational Exch. Rate Amount` | Decimal |  | Relational exchange rate amount (local currency side) |
| `Fix Exchange Rate Amount` | Enum |  | Side of the exchange rate that is fixed (0 Currency, 1 Relational Currency, 2 Both) |
| `Relational Adjmt Exch Rate Amt` | Decimal |  | Relational adjustment exchange rate amount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](#currency) | Matches Code |
| `Relational Currency Code` | [`Currency`](#currency) | Matches Code |

## Currency Amount

Amounts by currency and date

> Table number 264. SQL name: `[COMPANY NAME$Currency Amount$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Currency Amount]` in NAV (if that version has it).

**Primary key:** `Currency Code, Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Date` | Date |  | Date of the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](#currency) | Matches Code |

## Exch. Rate Adjmt. Reg.

Summary of exchange rate adjustment runs

> Table number 86. SQL name: `[COMPANY NAME$Exch_ Rate Adjmt_ Reg_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Exch_ Rate Adjmt_ Reg_]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `Creation Date` | Date |  | Date created |
| `Account Type` | Enum |  | Account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Employee) |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Adjusted Base` | Decimal |  | Adjusted base amount |
| `Adjusted Base (LCY)` | Decimal |  | Adjusted base amount, in local currency |
| `Adjusted Amt. (LCY)` | Decimal |  | Adjustment amount, in local currency |
| `Adjusted Base (Add.-Curr.)` | Decimal |  | Adjusted base amount, in additional reporting currency |
| `Adjusted Amt. (Add.-Curr.)` | Decimal |  | Adjustment amount, in additional reporting currency |
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Adjusted Customers` | Integer |  | Number of customers adjusted; FlowField, not in SQL, calculated from Detailed Cust. Ledg. Entry |
| `Adjusted Vendors` | Integer |  | Number of vendors adjusted; FlowField, not in SQL, calculated from Detailed Vendor Ledg. Entry |
| `Adjustment Amount` | Decimal |  | Exchange rate difference amount; FlowField, not in SQL, calculated from Exch. Rate Adjmt. Ledg. Entry |
| `Adjusted Employees` | Integer |  | Number of employees adjusted; FlowField, not in SQL, calculated from Detailed Employee Ledger Entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code; when Account Type = Customer |
| `Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Matches Code; when Account Type = Vendor |
| `Posting Group` | [`Bank Account Posting Group`](04-banka-odeme.md#bank-account-posting-group) | Matches Code; when Account Type = Bank Account |
| `Posting Group` | [`Employee Posting Group`](14-insan-kaynaklari.md#employee-posting-group) | Matches Code; when Account Type = Employee |
| `Currency Code` | [`Currency`](#currency) | Matches Code |

## Exch. Rate Adjmt. Ledg. Entry

Details of exchange rate adjustment entries

> Table number 186. SQL name: `[COMPANY NAME$Exch_ Rate Adjmt_ Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Exch_ Rate Adjmt_ Ledg_ Entry]` in NAV (if that version has it).

**Primary key:** `Register No., Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Register No.` | Integer |  | Register number |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Account Type` | Enum |  | Account type (0 G/L Account, 1 Customer, 2 Vendor, 3 Bank Account, 4 Employee) |
| `Account Name` | Text | 100 | Name of the account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Base Amount` | Decimal |  | Base amount |
| `Base Amount (LCY)` | Decimal |  | Base amount, in local currency |
| `Adjustment Amount` | Decimal |  | Exchange rate difference amount |
| `Detailed Ledger Entry Type` | Enum |  | Type of the detailed entry |
| `Detailed Ledger Entry No.` | Decimal |  | Number of the detailed entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Account No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Account Type = Customer |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Account Type = Vendor |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Account Type = Bank Account |
| `Currency Code` | [`Currency`](#currency) | Matches Code |

## Deferral Template

Templates for deferring revenue and expenses

> Table number 1700. SQL name: `[COMPANY NAME$Deferral Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Deferral Template]` in NAV (if that version has it).

**Primary key:** `Deferral Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Deferral Code` | Code | 10 | Deferral template code |
| `Description` | Text | 100 | Text that describes the record |
| `Deferral Account` | Code | 20 | Deferral account |
| `Deferral %` | Decimal |  | Deferred percentage |
| `Calc. Method` | Enum |  | Calculation method (0 Straight-Line, 1 Equal per Period, 2 Days per Period, 3 User-Defined) |
| `Start Date` | Enum |  | First day it is valid or takes place (0 Posting Date, 1 Beginning of Period, 2 End of Period, 3 Beginning of Next Period, 4 Beginning of Next Calendar Year) |
| `No. of Periods` | Integer |  | How many periods it covers |
| `Period Description` | Text | 100 | Period description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Deferral Account` | [`G/L Account`](#gl-account) | Matches No. |

## Deferral Header

Deferral schedule headers of unposted documents

> Table number 1701. SQL name: `[COMPANY NAME$Deferral Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Deferral Header]` in NAV (if that version has it).

**Primary key:** `Deferral Doc. Type, Gen. Jnl. Template Name, Gen. Jnl. Batch Name, Document Type, Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Deferral Doc. Type` | Enum |  | Document type of the deferral (0 Purchase, 1 Sales, 2 G/L) |
| `Gen. Jnl. Template Name` | Code | 10 | Name of the general journal template |
| `Gen. Jnl. Batch Name` | Code | 10 | Name of the general journal batch |
| `Document Type` | Integer |  | Type of document the record belongs to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Amount to Defer` | Decimal |  | Amount to defer |
| `Amount to Defer (LCY)` | Decimal |  | Amount to defer, in local currency |
| `Calc. Method` | Enum |  | Calculation method (0 Straight-Line, 1 Equal per Period, 2 Days per Period, 3 User-Defined) |
| `Start Date` | Date |  | First day it is valid or takes place |
| `No. of Periods` | Integer |  | How many periods it covers |
| `Schedule Description` | Text | 100 | Schedule description |
| `Initial Amount to Defer` | Decimal |  | Initial amount to defer |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Schedule Line Total` | Decimal |  | Total of the schedule lines; FlowField, not in SQL, calculated from Deferral Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](#currency) | Matches Code |

## Deferral Line

Deferral schedule lines of unposted documents

> Table number 1702. SQL name: `[COMPANY NAME$Deferral Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Deferral Line]` in NAV (if that version has it).

**Primary key:** `Deferral Doc. Type, Gen. Jnl. Template Name, Gen. Jnl. Batch Name, Document Type, Document No., Line No., Posting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Deferral Doc. Type` | Enum |  | Document type of the deferral (0 Purchase, 1 Sales, 2 G/L) |
| `Gen. Jnl. Template Name` | Code | 10 | Name of the general journal template |
| `Gen. Jnl. Batch Name` | Code | 10 | Name of the general journal batch |
| `Document Type` | Integer |  | Type of document the record belongs to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Description` | Text | 100 | Text that describes the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Deferral Doc. Type` | [`Deferral Header`](#deferral-header) | Matches Deferral Doc. Type |
| `Gen. Jnl. Template Name` | [`Deferral Header`](#deferral-header) | Matches Gen. Jnl. Template Name |
| `Gen. Jnl. Batch Name` | [`Deferral Header`](#deferral-header) | Matches Gen. Jnl. Batch Name |
| `Document Type` | [`Deferral Header`](#deferral-header) | Matches Document Type |
| `Document No.` | [`Deferral Header`](#deferral-header) | Matches Document No. |
| `Line No.` | [`Deferral Header`](#deferral-header) | Matches Line No. |

## Posted Deferral Header

Deferral schedule headers of posted documents

> Table number 1704. SQL name: `[COMPANY NAME$Posted Deferral Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Deferral Header]` in NAV (if that version has it).

**Primary key:** `Deferral Doc. Type, Gen. Jnl. Document No., Account No., Document Type, Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Deferral Doc. Type` | Enum |  | Document type of the deferral (0 Purchase, 1 Sales, 2 G/L) |
| `Gen. Jnl. Document No.` | Code | 20 | Document number for the general journal |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Document Type` | Integer |  | Type of document the record belongs to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Amount to Defer` | Decimal |  | Amount to defer |
| `Amount to Defer (LCY)` | Decimal |  | Amount to defer, in local currency |
| `Calc. Method` | Enum |  | Calculation method (0 Straight-Line, 1 Equal per Period, 2 Days per Period, 3 User-Defined) |
| `Start Date` | Date |  | First day it is valid or takes place |
| `No. of Periods` | Integer |  | How many periods it covers |
| `Schedule Description` | Text | 100 | Schedule description |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Deferral Account` | Code | 20 | Deferral account |
| `CustVendorNo` | Code | 20 | Number of the customer or vendor |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Entry No.` | Integer |  | Running number that identifies the entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Account No.` | [`G/L Account`](#gl-account) | Matches No. |
| `Deferral Code` | [`Deferral Template`](#deferral-template) | Matches Deferral Code |
| `Currency Code` | [`Currency`](#currency) | Matches Code |
| `Deferral Account` | [`G/L Account`](#gl-account) | Matches No. |

## Posted Deferral Line

Deferral schedule lines of posted documents

> Table number 1705. SQL name: `[COMPANY NAME$Posted Deferral Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Deferral Line]` in NAV (if that version has it).

**Primary key:** `Deferral Doc. Type, Gen. Jnl. Document No., Account No., Document Type, Document No., Line No., Posting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Deferral Doc. Type` | Enum |  | Document type of the deferral (0 Purchase, 1 Sales, 2 G/L) |
| `Gen. Jnl. Document No.` | Code | 20 | Document number for the general journal |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Document Type` | Integer |  | Type of document the record belongs to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Description` | Text | 100 | Text that describes the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Deferral Account` | Code | 20 | Deferral account |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Deferral Doc. Type` | [`Posted Deferral Header`](#posted-deferral-header) | Matches Deferral Doc. Type |
| `Gen. Jnl. Document No.` | [`Posted Deferral Header`](#posted-deferral-header) | Matches Gen. Jnl. Document No. |
| `Account No.` | [`Posted Deferral Header`](#posted-deferral-header) | Matches Account No. |
| `Document Type` | [`Posted Deferral Header`](#posted-deferral-header) | Matches Document Type |
| `Document No.` | [`Posted Deferral Header`](#posted-deferral-header) | Matches Document No. |
| `Line No.` | [`Posted Deferral Header`](#posted-deferral-header) | Matches Line No. |
| `Deferral Account` | [`G/L Account`](#gl-account) | Matches No. |

## Alloc. Account Distribution

Share lines of an allocation account

> Table number 2671. SQL name: `[COMPANY NAME$Alloc_ Account Distribution$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Alloc_ Account Distribution]` in NAV (if that version has it).

**Primary key:** `Allocation Account No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Allocation Account No.` | Code | 20 | Number of the allocation account |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Account Type` | Option |  | Account type (0 blank, 1 Variable) |
| `Share` | Decimal |  | Share |
| `Percent` | Decimal |  | Percentage |
| `Share Updated at` | DateTime |  | Time the share was updated |
| `Destination Account Type` | Enum |  | Target account type (0 G/L Account, 1 Bank Account, 2 Inherit from parent) |
| `Destination Account Number` | Code | 20 | Target account number |
| `Breakdown Account Type` | Enum |  | Account type of the allocation basis (0 G/L Account, 1 Bank Account, 2632 Statistical Account) |
| `Breakdown Account Number` | Code | 20 | Account number of the allocation basis |
| `Calculation Period` | Enum |  | Calculation period (0 Balance at Date, 1 Fiscal Year, 2 Week, 3 Last Week, 4 Month, 5 Last Month, 6 Quarter, 7 Last quarter, 8 Year, 9 Last Year, 10 Month of Last Year, 11 Period, 12 Last Period, 13 Period of Last Year, 14 Last Fiscal Year) |
| `Dimension 1 Filter` | Text | 1024 | Filter on dimension 1 |
| `Dimension 2 Filter` | Text | 1024 | Filter on dimension 2 |
| `Dimension 3 Filter` | Text | 1024 | Filter on dimension 3 |
| `Dimension 4 Filter` | Text | 1024 | Filter on dimension 4 |
| `Dimension 5 Filter` | Text | 1024 | Filter on dimension 5 |
| `Dimension 6 Filter` | Text | 1024 | Filter on dimension 6 |
| `Dimension 7 Filter` | Text | 1024 | Filter on dimension 7 |
| `Dimension 8 Filter` | Text | 1024 | Filter on dimension 8 |
| `Business Unit Code Filter` | Text | 1024 | Filter on business unit code |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Destination Account Number` | [`G/L Account`](#gl-account) | Matches No.; when Destination Account Type = G/L Account |
| `Destination Account Number` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Destination Account Type = Bank Account |
| `Global Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Matches Dimension Set ID |

## Alloc. Acc. Manual Override

Allocation shares changed manually on a document

> Table number 2673. SQL name: `[COMPANY NAME$Alloc_ Acc_ Manual Override$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Alloc_ Acc_ Manual Override]` in NAV (if that version has it).

**Primary key:** `Parent Table Id, Parent System Id, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Parent Table Id` | Integer |  | Table number of the parent record |
| `Parent System Id` | Guid |  | SystemId of the parent record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Destination Account Type` | Enum |  | Target account type (0 G/L Account, 1 Bank Account, 2 Inherit from parent) |
| `Destination Account Number` | Code | 20 | Target account number |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Allocation Account No.` | Code | 20 | Number of the allocation account |
| `Percentage` | Decimal |  | Percentage |
| `Quantity` | Decimal |  | Number of units |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Global Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Matches Dimension Set ID |

## Analysis View

Views for analysis by dimensions

> Table number 363. SQL name: `[COMPANY NAME$Analysis View$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Analysis View]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Statistical Accounts `$ea130081-c669-460f-a5f4-5dde14f03131`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Account Source` | Enum |  | Account source (0 G/L Account, 1 Cash Flow Account, 2630 Statistical Account, 6210 Sust. Account) |
| `Last Entry No.` | Integer |  | Last record processed |
| `Last Budget Entry No.` | Integer |  | Last budget entry processed |
| `Last Date Updated` | Date |  | Date last updated |
| `Update on Posting` | Boolean |  | Update when posting |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Account Filter` | Code | 250 | Filter on accounts |
| `Business Unit Filter` | Code | 250 | Filter on business units |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Date Compression` | Option |  | Date compression period (0 None, 1 Day, 2 Week, 3 Month, 4 Quarter, 5 Year, 6 Period) |
| `Dimension 1 Code` | Code | 20 | Code of dimension 1 |
| `Dimension 2 Code` | Code | 20 | Code of dimension 2 |
| `Dimension 3 Code` | Code | 20 | Code of dimension 3 |
| `Dimension 4 Code` | Code | 20 | Code of dimension 4 |
| `Include Budgets` | Boolean |  | Includes budgets |
| `Refresh When Unblocked` | Boolean |  | Renew when unblocked |
| `Reset Needed` | Boolean |  | Clearing is required |
| `Statistical Account Filter` | Code | 250 | Filter on statistical accounts; added by Statistical Accounts |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Account Filter` | [`G/L Account`](#gl-account) | Matches No.; when Account Source = G/L Account |
| `Account Filter` | [`Cash Flow Account`](18-maliyet-nakit.md#cash-flow-account) | Matches No.; when Account Source = Cash Flow Account |
| `Business Unit Filter` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Matches Code |
| `Dimension 1 Code` | [`Dimension`](#dimension) | Matches Code |
| `Dimension 2 Code` | [`Dimension`](#dimension) | Matches Code |
| `Dimension 3 Code` | [`Dimension`](#dimension) | Matches Code |
| `Dimension 4 Code` | [`Dimension`](#dimension) | Matches Code |
| `Statistical Account Filter` | [`Statistical Account`](29-diger-eklentiler.md#statistical-account) | Matches No. |

## Analysis View Entry

G/L entries summarized for analysis by dimensions

> Table number 365. SQL name: `[COMPANY NAME$Analysis View Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Analysis View Entry]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `Analysis View Code, Account No., Account Source, Dimension 1 Value Code, Dimension 2 Value Code, Dimension 3 Value Code, Dimension 4 Value Code, Business Unit Code, Posting Date, Entry No., Cash Flow Forecast No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Analysis View Code` | Code | 10 | Code of the analysis view |
| `Business Unit Code` | Code | 20 | Business unit (company) in the consolidation |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Dimension 1 Value Code` | Code | 20 | Value code of dimension 1 |
| `Dimension 2 Value Code` | Code | 20 | Value code of dimension 2 |
| `Dimension 3 Value Code` | Code | 20 | Value code of dimension 3 |
| `Dimension 4 Value Code` | Code | 20 | Value code of dimension 4 |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Debit Amount` | Decimal |  | Amount if the entry is a debit |
| `Credit Amount` | Decimal |  | Amount if the entry is a credit |
| `Add.-Curr. Amount` | Decimal |  | Amount, in additional reporting currency |
| `Add.-Curr. Debit Amount` | Decimal |  | Debit amount, in additional reporting currency |
| `Add.-Curr. Credit Amount` | Decimal |  | Credit amount, in additional reporting currency |
| `Account Source` | Enum |  | Account source (0 G/L Account, 1 Cash Flow Account, 2630 Statistical Account, 6210 Sust. Account) |
| `Cash Flow Forecast No.` | Code | 20 | Cash flow forecast number |
| `Emission CO2` | Decimal |  | CO2 emission; added by Sustainability |
| `Emission CH4` | Decimal |  | CH4 emission; added by Sustainability |
| `Emission N2O` | Decimal |  | N2O emission; added by Sustainability |
| `CO2e Emission` | Decimal |  | CO2 equivalent emission; added by Sustainability |
| `Carbon Fee` | Decimal |  | Carbon fee; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Analysis View Code` | [`Analysis View`](#analysis-view) | Matches Code; Account Source = Account Source |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Matches Code |
| `Account No.` | [`G/L Account`](#gl-account) | Matches No.; when Account Source = G/L Account |
| `Account No.` | [`Cash Flow Account`](18-maliyet-nakit.md#cash-flow-account) | Matches No.; when Account Source = Cash Flow Account |
| `Cash Flow Forecast No.` | [`Cash Flow Forecast`](18-maliyet-nakit.md#cash-flow-forecast) | Matches No. |

## Analysis View Budget Entry

Budget entries summarized for analysis by dimensions

> Table number 366. SQL name: `[COMPANY NAME$Analysis View Budget Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Analysis View Budget Entry]` in NAV (if that version has it).

**Primary key:** `Analysis View Code, Budget Name, G/L Account No., Dimension 1 Value Code, Dimension 2 Value Code, Dimension 3 Value Code, Dimension 4 Value Code, Business Unit Code, Posting Date, Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Analysis View Code` | Code | 10 | Code of the analysis view |
| `Budget Name` | Code | 10 | Budget it belongs to |
| `Business Unit Code` | Code | 20 | Business unit (company) in the consolidation |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Dimension 1 Value Code` | Code | 20 | Value code of dimension 1 |
| `Dimension 2 Value Code` | Code | 20 | Value code of dimension 2 |
| `Dimension 3 Value Code` | Code | 20 | Value code of dimension 3 |
| `Dimension 4 Value Code` | Code | 20 | Value code of dimension 4 |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Amount` | Decimal |  | Amount, usually in the document currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Analysis View Code` | [`Analysis View`](#analysis-view) | Matches Code |
| `Budget Name` | [`G/L Budget Name`](#gl-budget-name) | Matches Name |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Matches Code |
| `G/L Account No.` | [`G/L Account`](#gl-account) | Matches No. |

## Analysis View Filter

Dimension filters of analysis views

> Table number 364. SQL name: `[COMPANY NAME$Analysis View Filter$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Analysis View Filter]` in NAV (if that version has it).

**Primary key:** `Analysis View Code, Dimension Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Analysis View Code` | Code | 10 | Code of the analysis view |
| `Dimension Code` | Code | 20 | Dimension it refers to, such as department |
| `Dimension Value Filter` | Code | 250 | Dimension value filter (a stored field) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Analysis View Code` | [`Analysis View`](#analysis-view) | Matches Code |
| `Dimension Code` | [`Dimension`](#dimension) | Matches Code |
| `Dimension Value Filter` | [`Dimension Value`](#dimension-value) | Matches Code; Dimension Code = Dimension Code |

## Acc. Schedule Name

Row definition header of a financial report (formerly account schedule)

> Table number 84. SQL name: `[COMPANY NAME$Acc_ Schedule Name$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Acc_ Schedule Name]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Analysis View Name` | Code | 10 | Name of the analysis view |
| `Internal Description` | Text | 500 | Description seen only inside the company |
| `Status` | Code | 10 | Stage the record is in |
| `Status Blocked` | Boolean |  | Blocked because of its status; FlowField, not in SQL, calculated from Financial Report Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Analysis View Name` | [`Analysis View`](#analysis-view) | Matches Code |
| `Status` | [`Financial Report Status`](#financial-report-status) | Matches Code |

## Acc. Schedule Line

Rows of a financial report row definition

> Table number 85. SQL name: `[COMPANY NAME$Acc_ Schedule Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Acc_ Schedule Line]` in NAV (if that version has it).

**Primary key:** `Schedule Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Schedule Name` | Code | 10 | Name of the row definition |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Row No.` | Code | 10 | Row number shown in the report |
| `Description` | Text | 100 | Text that describes the record |
| `Totaling` | Text | 250 | Range of accounts to total |
| `Totaling Type` | Enum |  | Totaling type (0 Posting Accounts, 1 Total Accounts, 2 Formula, 5 Set Base For Percent, 6 Cost Type, 7 Cost Type Total, 8 Cash Flow Entry Accounts, 9 Cash Flow Total Accounts, 10 Account Category, 2620 Statistical Account, 6210 Sustainability Accounts) |
| `New Page` | Boolean |  | Start on a new page in the report |
| `Indentation` | Integer |  | Indentation level |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Dimension 1 Filter` | Code | 20 | Filter on dimension 1; FlowFilter, not in SQL |
| `Dimension 2 Filter` | Code | 20 | Filter on dimension 2; FlowFilter, not in SQL |
| `G/L Budget Filter` | Code | 10 | Filter on G/L budgets; FlowFilter, not in SQL |
| `Business Unit Filter` | Code | 20 | Filter on business units; FlowFilter, not in SQL |
| `Show` | Enum |  | Condition for showing the line (0 Yes, 1 No, 2 If Any Column Not Zero, 3 When Positive Balance, 4 When Negative Balance) |
| `Dimension 3 Filter` | Code | 20 | Filter on dimension 3; FlowFilter, not in SQL |
| `Dimension 4 Filter` | Code | 20 | Filter on dimension 4; FlowFilter, not in SQL |
| `Dimension 1 Totaling` | Text | 250 | Totaling range for dimension 1 |
| `Dimension 2 Totaling` | Text | 250 | Totaling range for dimension 2 |
| `Dimension 3 Totaling` | Text | 250 | Totaling range for dimension 3 |
| `Dimension 4 Totaling` | Text | 250 | Totaling range for dimension 4 |
| `Bold` | Boolean |  | Bold |
| `Italic` | Boolean |  | Italic |
| `Underline` | Boolean |  | Underlined |
| `Show Opposite Sign` | Boolean |  | Show with the opposite sign |
| `Row Type` | Option |  | Line type (0 Net Change, 1 Balance at Date, 2 Beginning Balance) |
| `Amount Type` | Enum |  | Amount type (0 Net Amount, 1 Debit Amount, 2 Credit Amount, 6210 Carbon Fee, 6211 CO2e) |
| `Double Underline` | Boolean |  | Double underlined |
| `Hide Currency Symbol` | Boolean |  | Hide the currency symbol |
| `Dimension 5 Filter` | Text | 250 | Filter on dimension 5; FlowFilter, not in SQL |
| `Dimension 6 Filter` | Text | 250 | Filter on dimension 6; FlowFilter, not in SQL |
| `Dimension 7 Filter` | Text | 250 | Filter on dimension 7; FlowFilter, not in SQL |
| `Dimension 8 Filter` | Text | 250 | Filter on dimension 8; FlowFilter, not in SQL |
| `Internal Description` | Text | 500 | Description seen only inside the company |
| `Cash Flow Forecast Filter` | Code | 20 | Filter on cash flow forecasts; FlowFilter, not in SQL |
| `Cost Center Filter` | Code | 20 | Filter on cost centers; FlowFilter, not in SQL |
| `Cost Object Filter` | Code | 20 | Filter on cost objects; FlowFilter, not in SQL |
| `Cost Center Totaling` | Text | 80 | Total of the cost centers |
| `Cost Object Totaling` | Text | 80 | Total of the cost objects |
| `Cost Budget Filter` | Code | 10 | Filter on cost budgets; FlowFilter, not in SQL |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Schedule Name` | [`Acc. Schedule Name`](#acc-schedule-name) | Matches Name |
| `Totaling` | [`G/L Account`](#gl-account) | Matches No.; when Totaling Type = Posting Accounts |
| `Totaling` | [`G/L Account Category`](#gl-account-category) | Matches Entry No.; when Totaling Type = Account Category |
| `Totaling` | [`Cash Flow Account`](18-maliyet-nakit.md#cash-flow-account) | Matches No.; when Totaling Type = Cash Flow Entry Accounts |
| `Totaling` | [`Cost Type`](18-maliyet-nakit.md#cost-type) | Matches No.; when Totaling Type = Cost Type |

## Column Layout Name

Column definition header of a financial report

> Table number 333. SQL name: `[COMPANY NAME$Column Layout Name$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Column Layout Name]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 80 | Text that describes the record |
| `Analysis View Name` | Code | 10 | Name of the analysis view |
| `Internal Description` | Text | 500 | Description seen only inside the company |
| `Status` | Code | 10 | Stage the record is in |
| `Status Blocked` | Boolean |  | Blocked because of its status; FlowField, not in SQL, calculated from Financial Report Status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Analysis View Name` | [`Analysis View`](#analysis-view) | Matches Code |
| `Status` | [`Financial Report Status`](#financial-report-status) | Matches Code |

## Column Layout

Columns of a financial report column definition

> Table number 334. SQL name: `[COMPANY NAME$Column Layout$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Column Layout]` in NAV (if that version has it).

**Primary key:** `Column Layout Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Column Layout Name` | Code | 10 | Name of the column definition |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Column No.` | Code | 10 | Position of the column |
| `Column Header` | Text | 30 | Column heading |
| `Column Type` | Enum |  | Column type (0 Formula, 1 Net Change, 2 Balance at Date, 3 Beginning Balance, 4 Year to Date, 5 Rest of Fiscal Year, 6 Entire Fiscal Year, 7 Month to Date) |
| `Ledger Entry Type` | Enum |  | Source of the entry (0 Entries, 1 Budget Entries) |
| `Amount Type` | Enum |  | Amount type (0 Net Amount, 1 Debit Amount, 2 Credit Amount, 6210 Carbon Fee, 6211 CO2e) |
| `Formula` | Code | 80 | Formula |
| `Comparison Date Formula` | DateFormula |  | Comparison date formula |
| `Show Opposite Sign` | Boolean |  | Show with the opposite sign |
| `Show` | Enum |  | Condition for showing the line (0 Always, 1 Never, 2 When Positive, 3 When Negative) |
| `Rounding Factor` | Enum |  | Rounding factor |
| `Show Indented Lines` | Option |  | Show indented lines (0 All, 1 Indented Only, 2 Non-Indented Only) |
| `Comparison Period Formula` | Code | 20 | Comparison period formula |
| `Business Unit Totaling` | Text | 80 | Total of the business units |
| `Dimension 1 Totaling` | Text | 80 | Totaling range for dimension 1 |
| `Dimension 2 Totaling` | Text | 80 | Totaling range for dimension 2 |
| `Dimension 3 Totaling` | Text | 80 | Totaling range for dimension 3 |
| `Dimension 4 Totaling` | Text | 80 | Totaling range for dimension 4 |
| `Cost Center Totaling` | Text | 80 | Total of the cost centers |
| `Cost Object Totaling` | Text | 80 | Total of the cost objects |
| `Comparison Period Formula LCID` | Integer |  | Language the period formula is written in (LCID) |
| `Budget Name` | Code | 10 | Budget it belongs to |
| `Hide Currency Symbol` | Boolean |  | Hide the currency symbol |
| `Include Date In Header` | Enum |  | Include the date in the column heading (0 Blank, 1 Weekday, 2 Week, 3 Month, 4 Month and Year, 5 Quarter, 6 Quarter and Year, 7 Year, 10 Full Date) |
| `G/L Account Totaling` | Text | 250 | G/L account totaling |
| `Show in ACY` | Boolean |  | Show in the additional reporting currency |
| `Internal Description` | Text | 500 | Description seen only inside the company |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Column Layout Name` | [`Column Layout Name`](#column-layout-name) | Matches Name |
| `Business Unit Totaling` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Matches Code |
| `Budget Name` | [`G/L Budget Name`](#gl-budget-name) | Matches Name |

## Financial Report

Financial report definitions (combine a row and a column definition)

> Table number 88. SQL name: `[COMPANY NAME$Financial Report$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Financial Report]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `UseAmountsInAddCurrency` | Boolean |  | Show amounts in the additional reporting currency |
| `PeriodType` | Enum |  | Period type (0 Day, 1 Week, 2 Month, 3 Quarter, 4 Year, 5 Accounting Period); to be removed |
| `ShowLinesWithShowNo` | Boolean |  | Also print lines whose Show option is No |
| `Dim1Filter` | Text | 2048 | Filter on dimension 1 |
| `Dim2Filter` | Text | 2048 | Filter on dimension 2 |
| `Dim3Filter` | Text | 2048 | Filter on dimension 3 |
| `Dim4Filter` | Text | 2048 | Filter on dimension 4 |
| `CostCenterFilter` | Text | 2048 | Filter on cost centers |
| `CostObjectFilter` | Text | 2048 | Filter on cost objects |
| `CashFlowFilter` | Text | 2048 | Filter on cash flow |
| `GLBudgetFilter` | Text | 2048 | Filter on G/L budgets |
| `CostBudgetFilter` | Text | 2048 | Filter on cost budgets |
| `DateFilter` | Text | 2048 | Date filter (stored) |
| `Excel Template Code` | Code | 50 | Excel template code |
| `NegativeAmountFormat` | Enum |  | How negative amounts are shown (0 Minus Sign, 1 Parentheses); to be removed |
| `PeriodTypeDefault` | Enum |  | Use the default period type (0 Day, 1 Week, 2 Month, 3 Quarter, 4 Year, 5 Accounting Period, 99 Default) |
| `NegativeAmountFormatDefault` | Enum |  | Use the default format for negative amounts (0 Minus Sign, 1 Parentheses, 100 Default) |
| `Description` | Text | 80 | Text that describes the record |
| `Financial Report Row Group` | Code | 10 | Row group of the financial report |
| `Financial Report Column Group` | Code | 10 | Column group of the financial report |
| `Internal Description` | Text | 500 | Description seen only inside the company |
| `Introductory Paragraph` | Blob |  | Introductory paragraph |
| `Closing Paragraph` | Blob |  | Closing text |
| `StartDateFilterFormula` | DateFormula |  | Starting date formula |
| `EndDateFilterFormula` | DateFormula |  | Ending date formula |
| `DateFilterPeriodFormula` | Code | 20 | Period formula |
| `DateFilterPeriodFormulaLID` | Integer |  | Language the period formula is written in (LCID) |
| `LogoPositionDefault` | Enum |  | Use the default logo position (0 No Logo, 1 Left, 2 Center, 3 Right, 100 Default) |
| `DimPerspective` | Code | 10 | Dimension perspective |
| `Last Run by User` | DateTime |  | Time last run (all users); FlowField, not in SQL, calculated from Financial Report Audit Log; to be removed |
| `CategoryCode` | Code | 20 | Report category code |
| `Status` | Code | 10 | Stage the record is in |
| `Status Blocked` | Boolean |  | Blocked because of its status; FlowField, not in SQL, calculated from Financial Report Status |
| `Last Run by Current User` | DateTime |  | Last run by the current user; FlowField, not in SQL, calculated from Financial Report Audit Log |
| `User Security ID Filter` | Guid |  | Filter on the user's security ID (GUID); FlowFilter, not in SQL |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Excel Template Code` | [`Fin. Report Excel Template`](#fin-report-excel-template) | Matches Code; Financial Report Name = Name |
| `Financial Report Row Group` | [`Acc. Schedule Name`](#acc-schedule-name) | Matches Name |
| `Financial Report Column Group` | [`Column Layout Name`](#column-layout-name) | Matches Name |
| `DimPerspective` | [`Dimension Perspective Name`](#dimension-perspective-name) | Matches Name |
| `CategoryCode` | [`Financial Report Category`](#financial-report-category) | Matches Code |
| `Status` | [`Financial Report Status`](#financial-report-status) | Matches Code |

## G/L Transaction

Summary of G/L transactions (vouchers) and the number of entries created

> Table number 57. SQL name: `[COMPANY NAME$G_L Transaction$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$G_L Transaction]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `G/L Register No.` | Integer |  | Number of the G/L register |
| `No. of G/L Entries` | Integer |  | Number of G/L entries; FlowField, not in SQL, calculated from G/L Entry |
| `No. of VAT Entries` | Integer |  | Number of VAT entries; FlowField, not in SQL, calculated from VAT Entry |
| `No. of Customer Ledger Entries` | Integer |  | Number of customer ledger entries; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `No. of Vendor Ledger Entries` | Integer |  | Number of vendor ledger entries; FlowField, not in SQL, calculated from Vendor Ledger Entry |
| `No. of Employee Ledger Entries` | Integer |  | Number of employee ledger entries; FlowField, not in SQL, calculated from Employee Ledger Entry |

## Gen. Jnl. Dim. Filter

Filters for balances by dimension in recurring journals

> Table number 357. SQL name: `[COMPANY NAME$Gen_ Jnl_ Dim_ Filter$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Gen_ Jnl_ Dim_ Filter]` in NAV (if that version has it).

**Primary key:** `Journal Template Name, Journal Batch Name, Journal Line No., Dimension Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Journal Template Name` | Code | 10 | Name of the journal template |
| `Journal Batch Name` | Code | 10 | Name of the journal batch |
| `Journal Line No.` | Integer |  | Journal line number |
| `Dimension Code` | Code | 20 | Dimension it refers to, such as department |
| `Dimension Value Filter` | Text | 250 | Dimension value filter (a stored field) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Matches Name |
| `Journal Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Matches Name; Journal Template Name = Journal Template Name |
| `Journal Line No.` | [`Gen. Journal Line`](#gen-journal-line) | Matches Line No.; Journal Template Name = Journal Template Name; Journal Batch Name = Journal Batch Name |
| `Dimension Code` | [`Dimension`](#dimension) | Matches Code |

## Deferral Header Archive

Deferral schedule headers of archived documents

> Table number 5127. SQL name: `[COMPANY NAME$Deferral Header Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Deferral Header Archive]` in NAV (if that version has it).

**Primary key:** `Deferral Doc. Type, Document Type, Document No., Doc. No. Occurrence, Version No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Deferral Doc. Type` | Enum |  | Document type of the deferral (0 Purchase, 1 Sales, 2 G/L) |
| `Document Type` | Integer |  | Type of document the record belongs to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Amount to Defer` | Decimal |  | Amount to defer |
| `Amount to Defer (LCY)` | Decimal |  | Amount to defer, in local currency |
| `Calc. Method` | Enum |  | Calculation method (0 Straight-Line, 1 Equal per Period, 2 Days per Period, 3 User-Defined) |
| `Start Date` | Date |  | First day it is valid or takes place |
| `No. of Periods` | Integer |  | How many periods it covers |
| `Schedule Description` | Text | 100 | Schedule description |
| `Initial Amount to Defer` | Decimal |  | Initial amount to defer |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Version No.` | Integer |  | Number of the archived version |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Deferral Code` | [`Deferral Template`](#deferral-template) | Matches Deferral Code |
| `Currency Code` | [`Currency`](#currency) | Matches Code |

## Deferral Line Archive

Deferral schedule lines of archived documents

> Table number 5128. SQL name: `[COMPANY NAME$Deferral Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Deferral Line Archive]` in NAV (if that version has it).

**Primary key:** `Deferral Doc. Type, Document Type, Document No., Doc. No. Occurrence, Version No., Line No., Posting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Deferral Doc. Type` | Enum |  | Document type of the deferral (0 Purchase, 1 Sales, 2 G/L) |
| `Document Type` | Integer |  | Type of document the record belongs to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Description` | Text | 100 | Text that describes the record |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Version No.` | Integer |  | Number of the archived version |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Deferral Doc. Type` | [`Deferral Header Archive`](#deferral-header-archive) | Matches Deferral Doc. Type |
| `Document Type` | [`Deferral Header Archive`](#deferral-header-archive) | Matches Document Type |
| `Document No.` | [`Deferral Header Archive`](#deferral-header-archive) | Matches Document No. |
| `Line No.` | [`Deferral Header Archive`](#deferral-header-archive) | Matches Line No. |

## Curr. Exch. Rate Update Setup

Settings for getting exchange rates from a web service

> Table number 1650. SQL name: `[COMPANY NAME$Curr_ Exch_ Rate Update Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Curr_ Exch_ Rate Update Setup]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 250 | Text that describes the record |
| `Web Service URL` | Blob |  | Web address of the exchange rate service |
| `Enabled` | Boolean |  | In use at the moment |
| `Service Provider` | Text | 30 | Service provider |
| `Terms of Service` | Text | 250 | Link to the terms of service |
| `Data Exch. Def Code` | Code | 20 | Data exchange definition code |
| `Log Web Requests` | Boolean |  | Write web requests to the log |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Matches Code |

## Dimension Correction

Corrections of dimensions on posted G/L entries

> Table number 2582. SQL name: `[COMPANY NAME$Dimension Correction$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dimension Correction]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Status` | Option |  | Stage the record is in (0 Draft, 1 In Process, 2 Validation in Process, 3 Failed, 4 Completed, 5 Undo in Process, 6 Undo Completed) |
| `Description` | Text | 250 | Text that describes the record |
| `Generated Set IDs` | Boolean |  | Dimension sets have been generated |
| `Total Updated Ledger Entries` | Integer |  | Total number of entries updated |
| `Invalidated` | Boolean |  | Invalidated; FlowField, not in SQL, calculated from Invalidated Dim Correction |
| `Total Selected Ledger Entries` | Integer |  | Total number of selected entries |
| `Undo Last Ledger Entry No.` | Integer |  | Last entry reached by the undo |
| `Error Message` | Text | 2048 | Text of the error that occurred |
| `Completed` | Boolean |  | Completed |
| `Last Job Queue Entry ID` | Guid |  | Last job queue entry |
| `Generated Selected Entries` | Boolean |  | Selected entries have been generated |
| `Validated Selected Entries` | Boolean |  | Selected entries have been validated |
| `Last Updated Entry No.` | Integer |  | Last entry number updated |
| `Last Validated Entry No.` | Integer |  | Last entry number verified |
| `Started Correction` | Boolean |  | Correction has started |
| `Validation Errors Register ID` | Guid |  | Register number of the validation errors |
| `Validated At` | DateTime |  | Time validated |
| `Validation Message` | Blob |  | Validation message |
| `Update Analysis Views` | Boolean |  | Update analysis views as well |
| `Update Analysis Views Status` | Option |  | Update status of the analysis view (0 blank, 1 In Process, 2 Failed, 3 Completed) |
| `Update Analysis Views Error` | Blob |  | Update error of the analysis view |
| `Analysis View Update Type` | Option |  | Update type of the analysis view (0 blank, 1 All) |
| `Update Analysis View Job ID` | Guid |  | Job that updates the analysis view |

## Dim Correction Change

Dimension values to change in a dimension correction

> Table number 2581. SQL name: `[COMPANY NAME$Dim Correction Change$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dim Correction Change]` in NAV (if that version has it).

**Primary key:** `Dimension Correction Entry No., Dimension Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Dimension Correction Entry No.` | Integer |  | Entry number of the dimension correction |
| `Dimension Code` | Code | 20 | Dimension it refers to, such as department |
| `Dimension Value` | Text | 100 | Previous dimension value |
| `New Value` | Text | 100 | Value after the change |
| `New Value ID` | Integer |  | Number of the new dimension value |
| `Change Type` | Option |  | Type of change (0 blank, 1 Change, 2 Add, 3 Remove) |
| `Dimension Values` | Blob |  | Dimension values affected |
| `Dimension Value Count` | Integer |  | Number of dimension values |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Dimension Correction Entry No.` | [`Dimension Correction`](#dimension-correction) | Matches Entry No. |
| `Dimension Code` | [`Dimension`](#dimension) | Matches Code |
| `Dimension Value` | [`Dimension Value`](#dimension-value) | Matches Name; Dimension Code = Dimension Code |

## Dim Correct Selection Criteria

Criteria that select entries for a dimension correction

> Table number 2585. SQL name: `[COMPANY NAME$Dim Correct Selection Criteria$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dim Correct Selection Criteria]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Dimension Correction Entry No.` | Integer |  | Entry number of the dimension correction |
| `Selection Filter` | Blob |  | Selection filter |
| `Filter Type` | Option |  | Selection method (0 blank, 1 Excluded, 2 Related Entries, 3 Custom Filter, 4 By Dimension) |
| `Dimension Set IDs` | Blob |  | Dimension set numbers |
| `Last Entry No.` | Integer |  | Last record processed |
| `Language Id` | Integer |  | Language number |
| `UTF16 Encoding` | Boolean |  | Text is stored as UTF-16 |

## Dim Correction Entry Log

Entry ranges processed by a dimension correction

> Table number 2583. SQL name: `[COMPANY NAME$Dim Correction Entry Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dim Correction Entry Log]` in NAV (if that version has it).

**Primary key:** `Dimension Correction Entry No., Start Entry No., End Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Dimension Correction Entry No.` | Integer |  | Entry number of the dimension correction |
| `Start Entry No.` | Integer |  | First entry number |
| `End Entry No.` | Integer |  | Last entry number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Dimension Correction Entry No.` | [`Dimension Correction`](#dimension-correction) | Matches Entry No. |
| `Start Entry No.` | [`Dimension Correction`](#dimension-correction) | Matches Entry No. |
| `End Entry No.` | [`Dimension Correction`](#dimension-correction) | Matches Entry No. |

## Invalidated Dim Correction

Dimension corrections invalidated by a later correction

> Table number 2587. SQL name: `[COMPANY NAME$Invalidated Dim Correction$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Invalidated Dim Correction]` in NAV (if that version has it).

**Primary key:** `Node Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Node Id` | Integer |  | Node number |
| `Parent Node Id` | Integer |  | Number of the parent node |
| `Invalidated Entry No.` | Integer |  | Number of the invalidated correction |
| `Invalidated By Entry No.` | Integer |  | Number of the correction that invalidated it |

## Dim. Value per Account

Dimension values allowed for each account

> Table number 356. SQL name: `[COMPANY NAME$Dim_ Value per Account$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dim_ Value per Account]` in NAV (if that version has it).

**Primary key:** `Table ID, No., Dimension Code, Dimension Value Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `No.` | Code | 20 | Number that identifies the record |
| `Dimension Code` | Code | 20 | Dimension it refers to, such as department |
| `Dimension Value Code` | Code | 20 | Value chosen for the dimension |
| `Dimension Value Name` | Text | 50 | Name of the dimension value; FlowField, not in SQL, calculated from Dimension Value |
| `Dimension Value Type` | Option |  | Type of the dimension value (0 Standard, 1 Heading, 2 Total, 3 Begin-Total, 4 End-Total); FlowField, not in SQL, calculated from Dimension Value |
| `Indentation` | Integer |  | Indentation level; FlowField, not in SQL, calculated from Dimension Value |
| `Allowed` | Boolean |  | Can be used with this account |

## Dimensions Template

Default dimensions linked to master record templates

> Table number 1302. SQL name: `[COMPANY NAME$Dimensions Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dimensions Template]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Dimension Code` | Code | 20 | Dimension it refers to, such as department |
| `Dimension Value Code` | Code | 20 | Value chosen for the dimension |
| `Value Posting` | Enum |  | Rule for when a dimension value is mandatory (0 blank, 1 Code Mandatory, 2 Same Code, 3 No Code) |
| `Description` | Text | 100 | Text that describes the record |
| `Table Id` | Integer |  | Number of the table referred to |
| `Master Record Template Code` | Code | 10 | Master record template code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Dimension Code` | [`Dimension`](#dimension) | Matches Code |
| `Dimension Value Code` | [`Dimension Value`](#dimension-value) | Matches Code; Dimension Code = Dimension Code |

## Change Global Dim. Header

Settings of the job that changes global dimensions

> Table number 484. SQL name: `[COMPANY NAME$Change Global Dim_ Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Change Global Dim_ Header]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Old Global Dimension 1 Code` | Code | 20 | Previous code of global dimension 1 |
| `Old Global Dimension 2 Code` | Code | 20 | Previous code of global dimension 2 |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Parallel Processing` | Boolean |  | Run in parallel |
| `Change Type 1` | Option |  | Change to make to dimension 1 (0 None, 1 Blank, 2 Replace, 3 New) |
| `Change Type 2` | Option |  | Change to make to dimension 2 (0 None, 1 Blank, 2 Replace, 3 New) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Old Global Dimension 1 Code` | [`Dimension`](#dimension) | Matches Code |
| `Old Global Dimension 2 Code` | [`Dimension`](#dimension) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension`](#dimension) | Matches Code |
| `Global Dimension 2 Code` | [`Dimension`](#dimension) | Matches Code |

## Change Global Dim. Log Entry

Progress of the global dimension change by table

> Table number 483. SQL name: `[COMPANY NAME$Change Global Dim_ Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Change Global Dim_ Log Entry]` in NAV (if that version has it).

**Primary key:** `Table ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Name` | Text | 50 | Name of the table referred to |
| `Total Records` | Integer |  | Total number of records |
| `Completed Records` | Integer |  | Number of records processed |
| `Progress` | Decimal |  | Progress (%) |
| `Status` | Option |  | Stage the record is in (0 blank, 1 Scheduled, 2 In Progress, 3 Completed, 4 Incomplete) |
| `Task ID` | Guid |  | Scheduled task ID |
| `Session ID` | Integer |  | Session number |
| `Change Type 1` | Option |  | Change to make to dimension 1 (0 None, 1 Blank, 2 Replace, 3 New) |
| `Change Type 2` | Option |  | Change to make to dimension 2 (0 None, 1 Blank, 2 Replace, 3 New) |
| `Global Dim.1 Field No.` | Integer |  | Field number of global dimension 1 in the table |
| `Global Dim.2 Field No.` | Integer |  | Field number of global dimension 2 in the table |
| `Dim. Set ID Field No.` | Integer |  | Field number of the dimension set in the table |
| `Primary Key Field No.` | Integer |  | Field number of the primary key |
| `Parent Table ID` | Integer |  | Number of the parent table |
| `Is Parent Table` | Boolean |  | Whether it is the parent table |
| `Earliest Start Date/Time` | DateTime |  | Earliest start date and time |
| `Remaining Duration` | Duration |  | Remaining time |
| `Server Instance ID` | Integer |  | Server instance number |

## Date Compr. Register

Date compression runs

> Table number 87. SQL name: `[COMPANY NAME$Date Compr_ Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Date Compr_ Register]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `Creation Date` | Date |  | Date created |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Period Length` | Option |  | Period length (0 Day, 1 Week, 2 Month, 3 Quarter, 4 Year, 5 Period) |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `No. of New Records` | Integer |  | Number of new records created |
| `No. Records Deleted` | Integer |  | Number of records deleted |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Filter` | Text | 250 | Filter |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Table ID` | Integer |  | Number of the table referred to |
| `Register No.` | Integer |  | Register number |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Retain Field Contents` | Text | 80 | Protected field contents |
| `Retain Totals` | Text | 80 | Totals that are retained |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Register No.` | [`G/L Register`](#gl-register) | Matches No.; when Table ID = 17 |
| `Register No.` | [`Item Register`](08-stok.md#item-register) | Matches No.; when Table ID = 32 |
| `Register No.` | [`Resource Register`](12-proje-kaynak.md#resource-register) | Matches No.; when Table ID = 203 |
| `Register No.` | [`Job Register`](12-proje-kaynak.md#job-register) | Matches No.; when Table ID = 169 |
| `Register No.` | [`FA Register`](13-duran-varlik.md#fa-register) | Matches No.; when Table ID = 5601 |
| `Register No.` | [`Insurance Register`](13-duran-varlik.md#insurance-register) | Matches No.; when Table ID = 5629 |
| `Register No.` | [`Warehouse Register`](09-depo.md#warehouse-register) | Matches No.; when Table ID = 7312 |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |

## Dimension Perspective Name

Dimension perspectives for financial reports

> Table number 8363. SQL name: `[COMPANY NAME$Dimension Perspective Name$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dimension Perspective Name]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Internal Description` | Text | 250 | Description seen only inside the company |
| `Perspective Type` | Enum |  | Perspective type (0 Custom, 1 Dimension 1, 2 Dimension 2, 3 Dimension 3, 4 Dimension 4, 5 Dimension 5, 6 Dimension 6, 7 Dimension 7, 8 Dimension 8, 9 Business Unit) |
| `Analysis View Name` | Code | 10 | Name of the analysis view |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Analysis View Name` | [`Analysis View`](#analysis-view) | Matches Code |

## Dimension Perspective Line

Lines of a dimension perspective

> Table number 8364. SQL name: `[COMPANY NAME$Dimension Perspective Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Dimension Perspective Line]` in NAV (if that version has it).

**Primary key:** `Name, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 10 | Name shown for the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Perspective Header` | Text | 30 | Perspective header |
| `Business Unit Totaling` | Text | 80 | Total of the business units |
| `Dimension 1 Totaling` | Text | 80 | Totaling range for dimension 1 |
| `Dimension 2 Totaling` | Text | 80 | Totaling range for dimension 2 |
| `Dimension 3 Totaling` | Text | 80 | Totaling range for dimension 3 |
| `Dimension 4 Totaling` | Text | 80 | Totaling range for dimension 4 |
| `Dimension 5 Totaling` | Text | 80 | Totaling range for dimension 5 |
| `Dimension 6 Totaling` | Text | 80 | Totaling range for dimension 6 |
| `Dimension 7 Totaling` | Text | 80 | Totaling range for dimension 7 |
| `Dimension 8 Totaling` | Text | 80 | Totaling range for dimension 8 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Name` | [`Dimension Perspective Name`](#dimension-perspective-name) | Matches Name |
| `Business Unit Totaling` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Matches Code |

## Financial Report Category

Financial report categories

> Table number 8391. SQL name: `[COMPANY NAME$Financial Report Category$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Financial Report Category]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Description` | Text | 250 | Text that describes the record |

## Financial Report Status

Financial report statuses

> Table number 8395. SQL name: `[COMPANY NAME$Financial Report Status$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Financial Report Status]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Description` | Text | 100 | Text that describes the record |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |

## Financial Report Schedule

Scheduled sending of financial reports

> Table number 8360. SQL name: `[COMPANY NAME$Financial Report Schedule$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Financial Report Schedule]` in NAV (if that version has it).

**Primary key:** `Financial Report Name, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Financial Report Name` | Code | 10 | Name of the financial report |
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Export to Excel` | Boolean |  | Export to Excel |
| `Export to PDF` | Boolean |  | Export to PDF |
| `Excel Template Code` | Code | 20 | Excel template code |
| `Send Email` | Boolean |  | Send email |
| `Next Run Date/Time` | DateTime |  | Time of the next run |
| `Recurrence Run Date Formula` | DateFormula |  | Recurrence date formula |
| `Expiration Date/Time` | DateTime |  | Latest end date and time |
| `Report Filters` | Blob |  | Report filters |
| `Report Parameters` | Blob |  | Report parameters |
| `Financial Report Row Group` | Code | 10 | Row group of the financial report |
| `Financial Report Column Group` | Code | 10 | Column group of the financial report |
| `Start Date Filter Formula` | DateFormula |  | Starting date formula |
| `End Date Filter Formula` | DateFormula |  | Ending date formula |
| `Date Filter Period Formula` | Code | 20 | Period formula |
| `Date Filter Period Formula LID` | Integer |  | Language the period formula is written in (LCID) |
| `No. of Recipients` | Integer |  | Number of recipients; FlowField, not in SQL, calculated from Financial Report Recipient |
| `Custom Filters` | Boolean |  | Has custom filters |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Financial Report Name` | [`Financial Report`](#financial-report) | Matches Name |
| `Excel Template Code` | [`Fin. Report Excel Template`](#fin-report-excel-template) | Matches Code; Financial Report Name = Financial Report Name |
| `Financial Report Row Group` | [`Acc. Schedule Name`](#acc-schedule-name) | Matches Name |
| `Financial Report Column Group` | [`Column Layout Name`](#column-layout-name) | Matches Name |

## Financial Report Recipient

Recipients of a scheduled financial report

> Table number 8362. SQL name: `[COMPANY NAME$Financial Report Recipient$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Financial Report Recipient]` in NAV (if that version has it).

**Primary key:** `Financial Report Name, Financial Report Schedule Code, User ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Financial Report Name` | Code | 10 | Name of the financial report |
| `Financial Report Schedule Code` | Code | 20 | Schedule code of the financial report |
| `User ID` | Text | 65 | User the record belongs to or who created it |
| `User Full Name` | Text | 100 | Full name of the user; FlowField, not in SQL, calculated from User |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Financial Report Name` | [`Financial Report`](#financial-report) | Matches Name |
| `Financial Report Schedule Code` | [`Financial Report Schedule`](#financial-report-schedule) | Matches Code; Financial Report Name = Financial Report Name |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Financial Report Export Log

Log of financial reports that were sent

> Table number 8361. SQL name: `[COMPANY NAME$Financial Report Export Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Financial Report Export Log]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Financial Report Name` | Code | 10 | Name of the financial report |
| `Financial Report Schedule Code` | Code | 20 | Schedule code of the financial report |
| `Start Date/Time` | DateTime |  | Start date and time |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Financial Report Name` | [`Financial Report`](#financial-report) | Matches Name |
| `Financial Report Schedule Code` | [`Financial Report Schedule`](#financial-report-schedule) | Matches Code; Financial Report Name = Financial Report Name |

## Financial Report Audit Log

Who ran which financial report and when

> Table number 8390. SQL name: `[COMPANY NAME$Financial Report Audit Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Financial Report Audit Log]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Report Name` | Code | 10 | Name of the report |
| `Report Description` | Text | 80 | Description of the report; FlowField, not in SQL, calculated from Financial Report |
| `User` | Code | 50 | User the record belongs to or who created it |
| `Format` | Enum |  | Format (0 View, 1 PDF, 2 Excel) |
| `Scheduled` | Boolean |  | Scheduled |
| `Run at Date (UTC)` | Date |  | Date run (UTC) |
| `Run at Time (UTC)` | Time |  | Time run (UTC) |
| `Date Filter Type` | Enum |  | Date filter type (0 Blank, 1 Last 30 Days, 2 Year to Date); FlowFilter, not in SQL |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Report Name` | [`Financial Report`](#financial-report) | Matches Name |
| `User` | [`User`](30-platform.md#user) | Matches User Name |

## Fin. Report Excel Template

Excel templates of financial reports

> Table number 764. SQL name: `[COMPANY NAME$Fin_ Report Excel Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Fin_ Report Excel Template]` in NAV (if that version has it).

**Primary key:** `Financial Report Name, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Financial Report Name` | Code | 10 | Name of the financial report |
| `Code` | Code | 50 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Template` | Blob |  | Template it is based on |
| `File Name` | Text | 250 | Name of the file with its extension |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Financial Report Name` | [`Financial Report`](#financial-report) | Matches Name |

## Financial Report Package

Financial report packages sent together

> Table number 8371. SQL name: `[COMPANY NAME$Financial Report Package$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Financial Report Package]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `InternalDescription` | Text | 500 | Description seen only inside the company |
| `No. of Schedules` | Integer |  | Number of schedules; FlowField, not in SQL, calculated from Fin. Report Package Schedule |

## Fin. Report Package Report

Financial reports in a package

> Table number 8372. SQL name: `[COMPANY NAME$Fin_ Report Package Report$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Fin_ Report Package Report]` in NAV (if that version has it).

**Primary key:** `Package Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Package Code` | Code | 20 | Configuration package it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Financial Report Name` | Code | 10 | Name of the financial report |
| `Start Date Filter Formula` | DateFormula |  | Starting date formula |
| `End Date Filter Formula` | DateFormula |  | Ending date formula |
| `Report Parameters` | Blob |  | Report parameters |
| `Date Filter Period Formula` | Code | 20 | Period formula |
| `Date Filter Period Formula LID` | Integer |  | Language the period formula is written in (LCID) |
| `Custom Filters` | Boolean |  | Has custom filters |
| `Report Filters` | Blob |  | Report filters |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Package Code` | [`Financial Report Package`](#financial-report-package) | Matches Code |
| `Financial Report Name` | [`Financial Report`](#financial-report) | Matches Name |

## Fin. Report Package Schedule

Sending schedule of a financial report package

> Table number 8373. SQL name: `[COMPANY NAME$Fin_ Report Package Schedule$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Fin_ Report Package Schedule]` in NAV (if that version has it).

**Primary key:** `Package Code, Schedule Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Package Code` | Code | 20 | Configuration package it belongs to |
| `Schedule Code` | Code | 20 | Schedule code |
| `Name` | Text | 100 | Name shown for the record |
| `Send Email` | Boolean |  | Send email |
| `Next Run Date/Time` | DateTime |  | Time of the next run |
| `Recurrence Run Date Formula` | DateFormula |  | Recurrence date formula |
| `Expiration Date/Time` | DateTime |  | Latest end date and time |
| `No. of Recipients` | Integer |  | Number of recipients; FlowField, not in SQL, calculated from Fin. Report Package Recipient |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Package Code` | [`Financial Report Package`](#financial-report-package) | Matches Code |

## Fin. Report Package Recipient

Recipients of a financial report package

> Table number 8374. SQL name: `[COMPANY NAME$Fin_ Report Package Recipient$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Fin_ Report Package Recipient]` in NAV (if that version has it).

**Primary key:** `Package Code, Schedule Code, User ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Package Code` | Code | 20 | Configuration package it belongs to |
| `Schedule Code` | Code | 20 | Schedule code |
| `User ID` | Text | 50 | User the record belongs to or who created it |
| `User Full Name` | Text | 80 | Full name of the user; FlowField, not in SQL, calculated from User |
| `User Email` | Text | 100 | Email of the user; FlowField, not in SQL, calculated from User Setup |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Package Code` | [`Fin. Report Package Schedule`](#fin-report-package-schedule) | Matches Package Code |
| `Schedule Code` | [`Fin. Report Package Schedule`](#fin-report-package-schedule) | Matches Schedule Code; Package Code = Package Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Acc. Sched. KPI Web Srv. Setup

Settings for publishing financial KPIs as a web service

> Table number 135. SQL name: `[COMPANY NAME$Acc_ Sched_ KPI Web Srv_ Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Acc_ Sched_ KPI Web Srv_ Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Forecasted Values Start` | Option |  | Where the forecasted values start (0 After Latest Closed Period, 1 After Current Date) |
| `G/L Budget Name` | Code | 10 | Name of the G/L budget |
| `Period` | Option |  | Period length (0 Fiscal Year - Last Locked Period, 1 Current Fiscal Year, 2 Current Calendar Year, 3 Current Calendar Quarter, 4 Current Month, 5 Today, 6 Current Period, 7 Last Locked Period, 8 Current Fiscal Year + 3 Previous Years) |
| `View By` | Option |  | Period to view by (0 Day, 1 Week, 2 Month, 3 Quarter, 4 Year, 5 Period) |
| `Web Service Name` | Text | 240 | Name of the web service |
| `Published` | Boolean |  | Published; FlowField, not in SQL, calculated from Web Service |
| `Data Last Updated` | DateTime |  | Time the data was updated |
| `Last G/L Entry Included` | Integer |  | Last G/L entry included in the calculation |
| `Data Time To Live (hours)` | Integer |  | How long the data stays valid (hours) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `G/L Budget Name` | [`G/L Budget Name`](#gl-budget-name) | Matches Name |

## Acc. Sched. KPI Web Srv. Line

Row definitions published as a web service

> Table number 136. SQL name: `[COMPANY NAME$Acc_ Sched_ KPI Web Srv_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Acc_ Sched_ KPI Web Srv_ Line]` in NAV (if that version has it).

**Primary key:** `Acc. Schedule Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Acc. Schedule Name` | Code | 10 | Name of the row definition |
| `Acc. Schedule Description` | Text | 80 | Description of the row definition; FlowField, not in SQL, calculated from Acc. Schedule Name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Acc. Schedule Name` | [`Acc. Schedule Name`](#acc-schedule-name) | Matches Name |

## Account Schedules Chart Setup

User settings of financial report charts

> Table number 762. SQL name: `[COMPANY NAME$Account Schedules Chart Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Account Schedules Chart Setup]` in NAV (if that version has it).

**Primary key:** `User ID, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User ID` | Text | 132 | User the record belongs to or who created it |
| `Name` | Text | 30 | Name shown for the record |
| `Description` | Text | 250 | Text that describes the record |
| `Account Schedule Name` | Code | 10 | Name of the row definition |
| `Column Layout Name` | Code | 10 | Name of the column definition |
| `Base X-Axis on` | Option |  | What the horizontal axis shows (0 Period, 1 Acc. Sched. Line, 2 Acc. Sched. Column) |
| `Start Date` | Date |  | First day it is valid or takes place |
| `End Date` | Date |  | Last day it is valid or takes place |
| `Period Length` | Option |  | Period length (0 Day, 1 Week, 2 Month, 3 Quarter, 4 Year) |
| `No. of Periods` | Integer |  | How many periods it covers |
| `Last Viewed` | Boolean |  | Chart viewed last |
| `Look Ahead` | Boolean |  | Look ahead |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Account Schedule Name` | [`Acc. Schedule Name`](#acc-schedule-name) | Matches Name |
| `Column Layout Name` | [`Column Layout Name`](#column-layout-name) | Matches Name |

## Acc. Sched. Chart Setup Line

Measures of a financial report chart

> Table number 763. SQL name: `[COMPANY NAME$Acc_ Sched_ Chart Setup Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Acc_ Sched_ Chart Setup Line]` in NAV (if that version has it).

**Primary key:** `User ID, Name, Account Schedule Line No., Column Layout Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User ID` | Text | 132 | User the record belongs to or who created it |
| `Name` | Text | 30 | Name shown for the record |
| `Account Schedule Name` | Code | 10 | Name of the row definition |
| `Account Schedule Line No.` | Integer |  | Line number in the row definition |
| `Column Layout Name` | Code | 10 | Name of the column definition |
| `Column Layout Line No.` | Integer |  | Line number in the column definition |
| `Original Measure Name` | Text | 111 | Original name of the measure |
| `Measure Name` | Text | 111 | Name of the measure |
| `Measure Value` | Text | 30 | Value of the measure |
| `Chart Type` | Enum |  | Chart type (0 blank, 1 Line, 2 StepLine, 3 Column, 4 StackedColumn) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`Account Schedules Chart Setup`](#account-schedules-chart-setup) | Matches User ID; Name = Name |
| `Name` | [`Account Schedules Chart Setup`](#account-schedules-chart-setup) | Matches Name; User ID = User ID |
| `Account Schedule Name` | [`Acc. Schedule Name`](#acc-schedule-name) | Matches Name |
| `Account Schedule Line No.` | [`Acc. Schedule Line`](#acc-schedule-line) | Matches Line No.; Schedule Name = Account Schedule Name |
| `Column Layout Name` | [`Column Layout Name`](#column-layout-name) | Matches Name |
| `Column Layout Line No.` | [`Column Layout`](#column-layout) | Matches Line No.; Column Layout Name = Column Layout Name |

## Spend Request

Spend requests (spending approved before posting)

> Table number 6840. SQL name: `[COMPANY NAME$Spend Request$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Spend Request]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 6900 Travel Request) |
| `Requested By` | Code | 20 | Requested by |
| `Status` | Enum |  | Stage the record is in (0 Open, 1 Submitted, 2 Approved, 3 Rejected, 4 Closed) |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Purpose` | Text | 1000 | Purpose of the spending |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Total Expected Amount` | Decimal |  | Expected total amount |
| `Currency Exchange Rate` | Decimal |  | Currency exchange rate |
| `Total Expected Amount (LCY)` | Decimal |  | Expected total amount, in local currency |
| `Expected Start Date` | Date |  | Expected starting date |
| `Expected End Date` | Date |  | Expected ending date |
| `Approved/Rejected by User ID` | Guid |  | User who approved or rejected it |
| `Approved/Rejected by User Name` | Code | 50 | Name of the user who approved or rejected |
| `Approved/Rejected At` | DateTime |  | Time it was approved or rejected |
| `Closed At` | DateTime |  | Time closed |
| `Closed By Document No.` | Code | 20 | Number of the closing document |
| `Total Spent Amount (LCY)` | Decimal |  | Total amount spent, in local currency; FlowField, not in SQL, calculated from Spend Request To G/L Link |
| `Total Line Amount (LCY)` | Decimal |  | Total amount of the lines, in local currency; FlowField, not in SQL, calculated from Spend Request Detail |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Requested For` | Code | 20 | Who it is requested for; added by Expense Agent |
| `Business Justification` | Text | 2048 | Business justification; added by Expense Agent |
| `Travel Policy Acknowledgment` | Boolean |  | Acknowledgment of the travel policy; added by Expense Agent |
| `International Travel` | Boolean |  | International travel; added by Expense Agent |
| `Origin Country/Region Code` | Code | 10 | Country/region code of origin; added by Expense Agent |
| `Dest. Country/Region Code` | Code | 10 | Destination country/region code; added by Expense Agent |
| `Expense Location` | Code | 20 | Place that decides the per diem rates; added by Expense Agent |
| `Requested For Name` | Text | 100 | Name of the person it is requested for; FlowField, not in SQL, calculated from Expense User; added by Expense Agent |
| `Actual Start Date and Time` | DateTime |  | Actual start date and time; added by Expense Agent |
| `Actual End Date and Time` | DateTime |  | Actual end date and time; added by Expense Agent |
| `Submitted By Expense User No.` | Code | 20 | Number of the expense user who submitted it; added by Expense Agent |
| `Submitted At` | DateTime |  | Time it was sent; added by Expense Agent |
| `Approval Expense User No.` | Code | 20 | Number of the approving expense user; added by Expense Agent |
| `Rejection Reason` | Text | 2048 | Reason for the rejection; added by Expense Agent |
| `Approval Expense User Name` | Text | 100 | Name of the approving expense user; FlowField, not in SQL, calculated from Expense User; added by Expense Agent |
| `Submitter Comment` | Text | 2048 | Comment from the submitter; added by Expense Agent |
| `Approver Expense User No.` | Code | 20 | Number of the expense user who has to approve it; added by Expense Agent |
| `Alternate Approver No.` | Code | 20 | Number of the alternate approver; added by Expense Agent |
| `Alternate Approver Name` | Text | 100 | Name of the alternate approver; FlowField, not in SQL, calculated from Expense User; added by Expense Agent |
| `Primary Approver No.` | Code | 20 | Number of the primary approver; added by Expense Agent |
| `Start Time Zone` | Text | 180 | Time zone of the start time; added by Expense Agent |
| `End Time Zone` | Text | 180 | Time zone of the end time; added by Expense Agent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Requested By` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |
| `G/L Account No.` | [`G/L Account`](#gl-account) | Matches No. |
| `Currency Code` | [`Currency`](#currency) | Matches Code |
| `Approved/Rejected by User ID` | [`User`](30-platform.md#user) | Matches User Security ID |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Matches Dimension Set ID |
| `Requested For` | [`Expense User`](28-masraf.md#expense-user) | Matches No. |
| `Origin Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Dest. Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Expense Location` | [`Expense Location`](28-masraf.md#expense-location) | Matches No. |
| `Submitted By Expense User No.` | [`Expense User`](28-masraf.md#expense-user) | Matches No. |
| `Approval Expense User No.` | [`Expense User`](28-masraf.md#expense-user) | Matches No. |
| `Approver Expense User No.` | [`Expense User`](28-masraf.md#expense-user) | Matches No. |
| `Alternate Approver No.` | [`Expense User`](28-masraf.md#expense-user) | Matches No. |
| `Primary Approver No.` | [`Expense User`](28-masraf.md#expense-user) | Matches No. |

## Spend Request Detail

Lines of a spend request

> Table number 6841. SQL name: `[COMPANY NAME$Spend Request Detail$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Spend Request Detail]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Primary key:** `Spend Request No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Description` | Text | 100 | Text that describes the record |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Expected Amount` | Decimal |  | Expected amount |
| `Currency Exchange Rate` | Decimal |  | Currency exchange rate |
| `Expected Amount (LCY)` | Decimal |  | Expected amount, in local currency |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Type` | Enum |  | Kind of record; added by Expense Agent |
| `Expense Category Code` | Code | 20 | Category of the expense, such as travel; added by Expense Agent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Spend Request No.` | [`Spend Request`](#spend-request) | Matches No. |
| `Currency Code` | [`Currency`](#currency) | Matches Code |
| `G/L Account No.` | [`G/L Account`](#gl-account) | Matches No. |
| `Expense Category Code` | [`Expense Category`](28-masraf.md#expense-category) | Matches Code |

## Spend Request To G/L Link

Link between a spend request and G/L entries

> Table number 6845. SQL name: `[COMPANY NAME$Spend Request To G_L Link$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Spend Request To G_L Link]` in NAV (if that version has it).

**Primary key:** `Spend Request No., Spend Request Detail No., G/L Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Spend Request No.` | Code | 20 | Spend request it was approved under |
| `Spend Request Detail No.` | Integer |  | Line number of the spend request |
| `G/L Entry No.` | Integer |  | Entry in the general ledger |
| `G/L Account No.` | Code | 20 | Account in the chart of accounts |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Detail Description` | Text | 100 | Line description; FlowField, not in SQL, calculated from Spend Request Detail |
| `Posting Description` | Text | 100 | Description copied to the posted entries; FlowField, not in SQL, calculated from G/L Entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Spend Request No.` | [`Spend Request`](#spend-request) | Matches No. |
| `G/L Entry No.` | [`G/L Entry`](#gl-entry) | Matches Entry No. |
| `G/L Account No.` | [`G/L Account`](#gl-account) | Matches No. |

## Payroll Setup

Payroll import setup (single row)

> Table number 1660. SQL name: `[COMPANY NAME$Payroll Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Payroll Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Integer |  | Primary key (the table has a single row, the value is blank) |
| `General Journal Template Name` | Code | 10 | Name of the general journal template |
| `General Journal Batch Name` | Code | 10 | Name of the general journal batch |
| `User Name` | Code | 50 | Sign-in name of the user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `General Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Matches Name |
| `General Journal Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Matches Name; Journal Template Name = General Journal Template Name |
