# System and Approvals

[← Home](../README.md) · [Türkçe](../../moduller/21-sistem.md) · 98 tables

| Table | Description |
|---|---|
| [`User Setup`](#user-setup) | User settings: posting date range, approval limits, salesperson code |
| [`Approval Entry`](#approval-entry) | Approval requests |
| [`Posted Approval Entry`](#posted-approval-entry) | Approval history of posted documents |
| [`Approval Comment Line`](#approval-comment-line) | Approval comments |
| [`Posted Approval Comment Line`](#posted-approval-comment-line) | Approval comments of posted documents |
| [`Restricted Record`](#restricted-record) | Records whose use is restricted until approval is complete |
| [`Workflow`](#workflow) | Workflows |
| [`Workflow Step`](#workflow-step) | Steps of a workflow |
| [`Workflow Step Instance`](#workflow-step-instance) | Steps of running workflows |
| [`Workflow Event`](#workflow-event) | Workflow events |
| [`Workflow Response`](#workflow-response) | Workflow responses |
| [`Workflow User Group`](#workflow-user-group) | Workflow user groups |
| [`Workflow User Group Member`](#workflow-user-group-member) | Members of a workflow user group |
| [`Notification Entry`](#notification-entry) | Notifications waiting to be sent |
| [`Notification Setup`](#notification-setup) | Notification settings |
| [`Job Queue Entry`](#job-queue-entry) | Scheduled jobs in the job queue |
| [`Job Queue Log Entry`](#job-queue-log-entry) | Run log of the job queue |
| [`Job Queue Category`](#job-queue-category) | Job queue categories |
| [`Change Log Setup`](#change-log-setup) | Change log setup (single row) |
| [`Change Log Setup (Table)`](#change-log-setup-table) | Tables whose changes are logged |
| [`Change Log Setup (Field)`](#change-log-setup-field) | Fields whose changes are logged |
| [`Change Log Entry`](#change-log-entry) | Change log: who changed what and when |
| [`Activity Log`](#activity-log) | Log of background operations |
| [`Error Message`](#error-message) | Error messages |
| [`Error Message Register`](#error-message-register) | Error message register |
| [`Incoming Document`](#incoming-document) | Incoming documents (scanned vendor invoices and so on) |
| [`Incoming Document Attachment`](#incoming-document-attachment) | Files of incoming documents |
| [`Document Attachment`](#document-attachment) | Files attached to cards and documents |
| [`Email Message`](#email-message) | Email messages |
| [`Email Outbox`](#email-outbox) | Emails waiting to be sent |
| [`Sent Email`](#sent-email) | Sent emails |
| [`Email Scenario`](#email-scenario) | Sending account for each email scenario |
| [`Email Recipient`](#email-recipient) | Email recipients |
| [`User Task`](#user-task) | User tasks |
| [`User Task Group`](#user-task-group) | User groups that tasks are assigned to |
| [`AAD Application`](#aad-application) | Microsoft Entra applications that can access the API |
| [`Retention Period`](#retention-period) | Data retention periods |
| [`Retention Policy Setup`](#retention-policy-setup) | Data retention policies by table |
| [`Retention Policy Setup Line`](#retention-policy-setup-line) | Detail lines of a retention policy |
| [`Workflow Step Argument`](#workflow-step-argument) | Settings of a workflow step (approver, due date, notification) |
| [`Workflow Step Argument Archive`](#workflow-step-argument-archive) | Settings of completed workflow steps |
| [`Workflow Step Instance Archive`](#workflow-step-instance-archive) | Steps of completed workflows |
| [`Workflow Rule`](#workflow-rule) | Workflow conditions that watch a field for changes |
| [`Workflow Category`](#workflow-category) | Workflow categories |
| [`Workflow - Record Change`](#workflow---record-change) | Field changes waiting for approval |
| [`Workflow Record Change Archive`](#workflow-record-change-archive) | Field changes that have been decided |
| [`Workflow - Table Relation`](#workflow---table-relation) | Fields that relate tables to each other in workflows |
| [`Workflow Table Relation Value`](#workflow-table-relation-value) | Values of the relation fields in a running workflow |
| [`WF Event/Response Combination`](#wf-eventresponse-combination) | Which responses can follow which events |
| [`Workflow Event Queue`](#workflow-event-queue) | Workflow events waiting in the queue |
| [`Workflow Webhook Entry`](#workflow-webhook-entry) | Approvals sent to external workflows such as Power Automate |
| [`Workflow Webhook Notification`](#workflow-webhook-notification) | Notifications sent to an external workflow |
| [`Workflow Webhook Subscription`](#workflow-webhook-subscription) | Subscriptions of external workflows |
| [`Overdue Approval Entry`](#overdue-approval-entry) | Reminders sent for overdue approvals |
| [`Notification Schedule`](#notification-schedule) | Schedule for sending notifications to the user |
| [`Sent Notification Entry`](#sent-notification-entry) | Notifications that were sent |
| [`My Notifications`](#my-notifications) | Notifications a user has turned on or off |
| [`Job Queue Notification Setup`](#job-queue-notification-setup) | Notification settings for job queue errors (single row) |
| [`Job Queue Notified Admin`](#job-queue-notified-admin) | Administrators notified about job queue errors |
| [`Incoming Document Approver`](#incoming-document-approver) | Users who can approve incoming documents |
| [`Incoming Documents Setup`](#incoming-documents-setup) | Incoming document setup (single row) |
| [`OCR Service Setup`](#ocr-service-setup) | OCR service setup (single row) |
| [`OCR Service Document Template`](#ocr-service-document-template) | OCR document templates |
| [`Doc. Exch. Service Setup`](#doc-exch-service-setup) | Document exchange service setup (single row) |
| [`Report Inbox`](#report-inbox) | Output of reports run in the background |
| [`Email Message Attachment`](#email-message-attachment) | Email attachments |
| [`Email Related Record`](#email-related-record) | Records an email relates to |
| [`Email Error`](#email-error) | Errors in sending email |
| [`Email Retry`](#email-retry) | Attempts to resend email |
| [`Email Inbox`](#email-inbox) | Received emails |
| [`Email Rate Limit`](#email-rate-limit) | Sending limits of email accounts |
| [`Email View Policy`](#email-view-policy) | Which emails a user can see |
| [`Email Scenario Attachments`](#email-scenario-attachments) | Default attachments of an email scenario |
| [`User Task Group Member`](#user-task-group-member) | Members of a task group |
| [`User Login`](#user-login) | First and last sign-in dates of users |
| [`User Plan`](#user-plan) | License plans of users |
| [`Plan`](#plan) | License plans |
| [`Default Permission Set In Plan`](#default-permission-set-in-plan) | Default permission sets of a license plan |
| [`Custom Permission Set In Plan`](#custom-permission-set-in-plan) | Permission sets the company added to a license plan |
| [`Security Group`](#security-group) | Microsoft Entra or Windows groups with permissions |
| [`Experience Tier Setup`](#experience-tier-setup) | Experience level of the company (Essentials, Premium) |
| [`Cue Setup`](#cue-setup) | Color thresholds of role center cues |
| [`Word Template`](#word-template) | Word templates |
| [`Word Template Field`](#word-template-field) | Fields of a Word template |
| [`Word Templates Table`](#word-templates-table) | Tables Word templates can be created for |
| [`Word Templates Related Table`](#word-templates-related-table) | Related tables of a Word template |
| [`Excel Template Storage`](#excel-template-storage) | Excel template files for financial statements |
| [`Translation`](#translation) | Translations of text fields in records |
| [`Object Translation`](#object-translation) | Translations of the names of objects such as reports |
| [`Recurrence Schedule`](#recurrence-schedule) | Recurrence schedules |
| [`Retention Policy Log Entry`](#retention-policy-log-entry) | Log of the data retention job |
| [`Retention Policy Allowed Table`](#retention-policy-allowed-table) | Tables that can have a retention policy |
| [`Table Information Cache`](#table-information-cache) | Number of records and size of tables |
| [`Upgrade Tags`](#upgrade-tags) | Data conversions run during a version upgrade |
| [`OAuth 2.0 Setup`](#oauth-20-setup) | OAuth 2.0 connection settings |
| [`Data Privacy Records`](#data-privacy-records) | Personal data collected for a privacy request |
| [`Persistent Blob`](#persistent-blob) | Stored file contents |
| [`File Scenario`](#file-scenario) | Storage account used for each file scenario |

## User Setup

User settings: posting date range, approval limits, salesperson code

> Table number 91. SQL name: `[COMPANY NAME$User Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$User Setup]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Primary key:** `User ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Allow Posting From` | Date |  | First date posting is allowed |
| `Allow Posting To` | Date |  | Last date posting is allowed |
| `Register Time` | Boolean |  | Register the user's time |
| `Allow Deferral Posting From` | Date |  | First date deferral posting is allowed |
| `Allow Deferral Posting To` | Date |  | Last date deferral posting is allowed |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `Approver ID` | Code | 50 | User who has to approve it |
| `Sales Amount Approval Limit` | Integer |  | Approval limit for sales |
| `Purchase Amount Approval Limit` | Integer |  | Approval limit for purchases |
| `Unlimited Sales Approval` | Boolean |  | Unlimited sales approval |
| `Unlimited Purchase Approval` | Boolean |  | Unlimited purchase approval |
| `Substitute` | Code | 50 | Substitute user |
| `E-Mail` | Text | 100 | Email address |
| `Phone No.` | Text | 30 | Phone |
| `Request Amount Approval Limit` | Integer |  | Approval limit for requests |
| `Unlimited Request Approval` | Boolean |  | Unlimited request approval |
| `Approval Administrator` | Boolean |  | Approval administrator |
| `Allow VAT Date From` | Date |  | First date allowed as VAT date |
| `Allow VAT Date To` | Date |  | Last date allowed as VAT date |
| `License Type` | Option |  | License type (0 Full User, 1 Limited User, 2 Device Only User, 3 Windows Group, 4 External User, 5 External Administrator, 6 External Accountant, 7 Application, 8 Microsoft Entra group); FlowField, not in SQL, calculated from User |
| `Sales Invoice Posting Policy` | Enum |  | Posting policy for sales invoices (0 Allowed, 1 Prohibited, 2 Mandatory) |
| `Purch. Invoice Posting Policy` | Enum |  | Posting policy for purchase invoices (0 Allowed, 1 Prohibited, 2 Mandatory) |
| `Time Sheet Admin.` | Boolean |  | Time sheet administrator |
| `Allow FA Posting From` | Date |  | First date fixed asset posting is allowed |
| `Allow FA Posting To` | Date |  | Last date fixed asset posting is allowed |
| `Sales Resp. Ctr. Filter` | Code | 10 | Filter on sales responsibility center |
| `Purchase Resp. Ctr. Filter` | Code | 10 | Filter on purchase responsibility center |
| `Service Resp. Ctr. Filter` | Code | 10 | Filter on service responsibility center |
| `Service Invoice Posting Policy` | Enum |  | Posting policy for service invoices (0 Allowed, 1 Prohibited, 2 Mandatory) |
| `Allow Posting From DateFormula` | DateFormula |  | Formula for the first date allowed |
| `Allow Posting To DateFormula` | DateFormula |  | Formula for the last date allowed |
| `Auto Contract Billing` | Boolean |  | Permission to run automatic contract billing; added by Subscription Billing |
| `Sustainability Manager` | Boolean |  | Sustainability manager; added by Sustainability |
| `Unlimited Expense Approval` | Boolean |  | Unlimited expense approval; added by Expense Agent |
| `Expense Amount Approval Limit` | Decimal |  | Approval limit for expenses; added by Expense Agent |
| `Interim Approver ID` | Code | 50 | Interim approver; added by Expense Agent |
| `Employee No.` | Code | 20 | Number of the employee card; added by Expense Agent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Approver ID` | [`User Setup`](#user-setup) | Matches User ID |
| `Substitute` | [`User Setup`](#user-setup) | Matches User ID |
| `Sales Resp. Ctr. Filter` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Purchase Resp. Ctr. Filter` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Service Resp. Ctr. Filter` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Interim Approver ID` | [`User Setup`](#user-setup) | Matches User ID |
| `Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No. |

## Approval Entry

Approval requests

> Table number 454. SQL name: `[COMPANY NAME$Approval Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Approval Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order, 6 blank, 7 Payment, 20400 Quality Inspection) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Sequence No.` | Integer |  | Position in the order |
| `Approval Code` | Code | 20 | Approval code |
| `Sender ID` | Code | 50 | User who sent it for approval |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `Approver ID` | Code | 50 | User who has to approve it |
| `Status` | Enum |  | Stage the record is in (0 Created, 1 Open, 2 Canceled, 3 Rejected, 4 Approved, 5 blank) |
| `Date-Time Sent for Approval` | DateTime |  | Time it was sent for approval |
| `Last Date-Time Modified` | DateTime |  | Date and time of the last change |
| `Last Modified By User ID` | Code | 50 | User who last changed it |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Approval Comment Line |
| `Due Date` | Date |  | Due date for the approval |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Approval Type` | Enum |  | Approval type (0 Workflow User Group, 1 Sales Pers./Purchaser, 2 Approver) |
| `Limit Type` | Enum |  | Limit type (0 Approval Limits, 1 Credit Limits, 2 Request Limits, 3 No Limits) |
| `Available Credit Limit (LCY)` | Decimal |  | Available credit limit, in local currency |
| `Pending Approvals` | Integer |  | Number of pending approvals; FlowField, not in SQL, calculated from Approval Entry |
| `Record ID to Approve` | RecordId |  | RecordID of the record to approve |
| `Delegation Date Formula` | DateFormula |  | Formula for the delegation period |
| `Number of Approved Requests` | Integer |  | Number of approved requests; FlowField, not in SQL, calculated from Approval Entry |
| `Number of Rejected Requests` | Integer |  | Number of rejected requests; FlowField, not in SQL, calculated from Approval Entry |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Workflow Step Instance ID` | Guid |  | Workflow step instance (GUID) |
| `Related to Change` | Boolean |  | Related to a change request; FlowField, not in SQL, calculated from Workflow - Record Change |
| `Approver Full Name` | Text | 80 | Full name of the approver; FlowField, not in SQL, calculated from User |
| `Sender Full Name` | Text | 80 | Full name of the sender; FlowField, not in SQL, calculated from User |
| `Salespers./Purch. Name` | Text | 80 | Name of the salesperson/purchaser; FlowField, not in SQL, calculated from Salesperson/Purchaser |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sender ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Approver ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Last Modified By User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Posted Approval Entry

Approval history of posted documents

> Table number 456. SQL name: `[COMPANY NAME$Posted Approval Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Approval Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Sequence No.` | Integer |  | Position in the order |
| `Approval Code` | Code | 20 | Approval code |
| `Sender ID` | Code | 50 | User who sent it for approval |
| `Salespers./Purch. Code` | Code | 20 | Salesperson or purchaser code |
| `Approver ID` | Code | 50 | User who has to approve it |
| `Status` | Enum |  | Stage the record is in (0 Created, 1 Open, 2 Canceled, 3 Rejected, 4 Approved, 5 blank) |
| `Date-Time Sent for Approval` | DateTime |  | Time it was sent for approval |
| `Last Date-Time Modified` | DateTime |  | Date and time of the last change |
| `Last Modified By ID` | Code | 50 | User who last changed it |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Posted Approval Comment Line |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Approval Type` | Enum |  | Approval type (0 Workflow User Group, 1 Sales Pers./Purchaser, 2 Approver) |
| `Limit Type` | Enum |  | Limit type (0 Approval Limits, 1 Credit Limits, 2 Request Limits, 3 No Limits) |
| `Available Credit Limit (LCY)` | Decimal |  | Available credit limit, in local currency |
| `Posted Record ID` | RecordId |  | RecordID of the posted document |
| `Delegation Date Formula` | DateFormula |  | Formula for the delegation period |
| `Number of Approved Requests` | Integer |  | Number of approved requests |
| `Number of Rejected Requests` | Integer |  | Number of rejected requests |
| `Iteration No.` | Integer |  | Occurrence number |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Approver Full Name` | Text | 80 | Full name of the approver; FlowField, not in SQL, calculated from User |
| `Sender Full Name` | Text | 80 | Full name of the sender; FlowField, not in SQL, calculated from User |
| `Salespers./Purch. Name` | Text | 80 | Name of the salesperson/purchaser; FlowField, not in SQL, calculated from Salesperson/Purchaser |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sender ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Approver ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Last Modified By ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Approval Comment Line

Approval comments

> Table number 455. SQL name: `[COMPANY NAME$Approval Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Approval Comment Line]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Table ID` | Integer |  | Number of the table referred to |
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order, 6 blank, 7 Payment, 20400 Quality Inspection) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Date and Time` | DateTime |  | Date and time |
| `Comment` | Text | 80 | Free text comment |
| `Record ID to Approve` | RecordId |  | RecordID of the record to approve |
| `Workflow Step Instance ID` | Guid |  | Workflow step instance (GUID) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Posted Approval Comment Line

Approval comments of posted documents

> Table number 457. SQL name: `[COMPANY NAME$Posted Approval Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Posted Approval Comment Line]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Table ID` | Integer |  | Number of the table referred to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Date and Time` | DateTime |  | Date and time |
| `Comment` | Text | 80 | Free text comment |
| `Posted Record ID` | RecordId |  | RecordID of the posted document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Restricted Record

Records whose use is restricted until approval is complete

> Table number 1550. SQL name: `[COMPANY NAME$Restricted Record$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Restricted Record]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | BigInteger |  | Identification number |
| `Record ID` | RecordId |  | RecordID of the record |
| `Details` | Text | 250 | Details |

## Workflow

Workflows

> Table number 1501. SQL name: `[COMPANY NAME$Workflow$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Enabled` | Boolean |  | In use at the moment |
| `Template` | Boolean |  | Whether it is a template |
| `Category` | Code | 20 | Category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Category` | [`Workflow Category`](#workflow-category) | Matches Code |

## Workflow Step

Steps of a workflow

> Table number 1502. SQL name: `[COMPANY NAME$Workflow Step$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Step]` in NAV (if that version has it).

**Primary key:** `Workflow Code, ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Step number |
| `Workflow Code` | Code | 20 | Workflow it belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Entry Point` | Boolean |  | Whether this is the entry point step |
| `Previous Workflow Step ID` | Integer |  | Number of the previous step |
| `Next Workflow Step ID` | Integer |  | Number of the next step |
| `Type` | Option |  | Kind of record (0 Event, 1 Response, 2 Sub-Workflow) |
| `Function Name` | Code | 128 | Name of the workflow event or response function |
| `Argument` | Guid |  | Argument of the step (GUID) |
| `Sequence No.` | Integer |  | Position in the order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Workflow Code` | [`Workflow`](#workflow) | Matches Code |
| `Previous Workflow Step ID` | [`Workflow Step`](#workflow-step) | Matches ID; Workflow Code = Workflow Code |
| `Next Workflow Step ID` | [`Workflow Step`](#workflow-step) | Matches ID; Workflow Code = Workflow Code |
| `Function Name` | [`Workflow Event`](#workflow-event) | Matches Function Name; when Type = Event |
| `Function Name` | [`Workflow Response`](#workflow-response) | Matches Function Name; when Type = Response |
| `Function Name` | [`Workflow`](#workflow) | Matches Code; when Type = Sub-Workflow |
| `Argument` | [`Workflow Step Argument`](#workflow-step-argument) | Matches ID; Type = Type |

## Workflow Step Instance

Steps of running workflows

> Table number 1504. SQL name: `[COMPANY NAME$Workflow Step Instance$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Step Instance]` in NAV (if that version has it).

**Primary key:** `ID, Workflow Code, Workflow Step ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | Identification number |
| `Workflow Code` | Code | 20 | Workflow it belongs to |
| `Workflow Step ID` | Integer |  | Workflow step number |
| `Description` | Text | 100 | Text that describes the record |
| `Entry Point` | Boolean |  | Whether this is the entry point step |
| `Record ID` | RecordId |  | RecordID of the record |
| `Created Date-Time` | DateTime |  | Date and time created |
| `Created By User ID` | Code | 50 | User who created it |
| `Last Modified Date-Time` | DateTime |  | Date and time of the last change |
| `Last Modified By User ID` | Code | 50 | User who last changed it |
| `Status` | Option |  | Stage the record is in (0 Inactive, 1 Active, 2 Completed, 3 Ignored, 4 Processing) |
| `Previous Workflow Step ID` | Integer |  | Number of the previous step |
| `Next Workflow Step ID` | Integer |  | Number of the next step |
| `Type` | Option |  | Kind of record (0 Event, 1 Response) |
| `Function Name` | Code | 128 | Name of the workflow event or response function |
| `Argument` | Guid |  | Argument of the step (GUID) |
| `Original Workflow Code` | Code | 20 | Code of the first workflow |
| `Original Workflow Step ID` | Integer |  | Number of the first workflow step |
| `Sequence No.` | Integer |  | Position in the order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Workflow Code` | [`Workflow Step`](#workflow-step) | Matches Workflow Code |
| `Workflow Step ID` | [`Workflow Step`](#workflow-step) | Matches ID; Workflow Code = Workflow Code |
| `Created By User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Last Modified By User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Function Name` | [`Workflow Event`](#workflow-event) | Matches Function Name; when Type = Event |
| `Function Name` | [`Workflow Response`](#workflow-response) | Matches Function Name; when Type = Response |
| `Argument` | [`Workflow Step Argument`](#workflow-step-argument) | Matches ID; Type = Type |
| `Original Workflow Code` | [`Workflow Step`](#workflow-step) | Matches Workflow Code |
| `Original Workflow Step ID` | [`Workflow Step`](#workflow-step) | Matches ID; Workflow Code = Original Workflow Code |

## Workflow Event

Workflow events

> Table number 1520. SQL name: `[COMPANY NAME$Workflow Event$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Event]` in NAV (if that version has it).

**Primary key:** `Function Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Function Name` | Code | 128 | Name of the workflow event or response function |
| `Table ID` | Integer |  | Number of the table referred to |
| `Description` | Text | 250 | Text that describes the record |
| `Request Page ID` | Integer |  | Number of the request page |
| `Dynamic Req. Page Entity Name` | Code | 20 | Name of the dynamic request page |
| `Used for Record Change` | Boolean |  | Used for record changes |
| `Independent` | Boolean |  | Independent |

## Workflow Response

Workflow responses

> Table number 1521. SQL name: `[COMPANY NAME$Workflow Response$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Response]` in NAV (if that version has it).

**Primary key:** `Function Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Function Name` | Code | 128 | Name of the workflow event or response function |
| `Table ID` | Integer |  | Number of the table referred to |
| `Description` | Text | 250 | Text that describes the record |
| `Response Option Group` | Code | 20 | Answer option set |
| `Independent` | Boolean |  | Independent |

## Workflow User Group

Workflow user groups

> Table number 1540. SQL name: `[COMPANY NAME$Workflow User Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow User Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Workflow User Group Member

Members of a workflow user group

> Table number 1541. SQL name: `[COMPANY NAME$Workflow User Group Member$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow User Group Member]` in NAV (if that version has it).

**Primary key:** `Workflow User Group Code, User Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Workflow User Group Code` | Code | 20 | Workflow user group code |
| `User Name` | Code | 50 | Sign-in name of the user |
| `Sequence No.` | Integer |  | Position in the order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Workflow User Group Code` | [`Workflow User Group`](#workflow-user-group) | Matches Code |
| `User Name` | [`User Setup`](#user-setup) | Matches User ID |

## Notification Entry

Notifications waiting to be sent

> Table number 1511. SQL name: `[COMPANY NAME$Notification Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Notification Entry]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Type` | Enum |  | Kind of record (0 New Record, 1 Approval, 2 Overdue) |
| `Recipient User ID` | Code | 50 | Receiving user |
| `Triggered By Record` | RecordId |  | Record that triggered the notification |
| `Link Target Page` | Integer |  | Page the link opens |
| `Custom Link` | Text | 250 | Custom link |
| `Error Message` | Text | 2048 | Text of the error that occurred |
| `Created Date-Time` | DateTime |  | Date and time created |
| `Created By` | Code | 50 | User who created it |
| `Sender User ID` | Code | 50 | User who sent it |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Recipient User ID` | [`User Setup`](#user-setup) | Matches User ID |
| `Created By` | [`User`](30-platform.md#user) | Matches User Name |
| `Sender User ID` | [`User Setup`](#user-setup) | Matches User ID |

## Notification Setup

Notification settings

> Table number 1512. SQL name: `[COMPANY NAME$Notification Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Notification Setup]` in NAV (if that version has it).

**Primary key:** `User ID, Notification Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Notification Type` | Enum |  | Notification type (0 New Record, 1 Approval, 2 Overdue) |
| `Notification Method` | Enum |  | Notification method (0 Email, 1 Note) |
| `Schedule` | Enum |  | Schedule (0 Instantly, 1 Daily, 2 Weekly, 3 Monthly); FlowField, not in SQL, calculated from Notification Schedule |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User Setup`](#user-setup) | Matches User ID |

## Job Queue Entry

Scheduled jobs in the job queue

> Table number 472. SQL name: `[COMPANY NAME$Job Queue Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Queue Entry]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | Identification number |
| `User ID` | Text | 65 | User the record belongs to or who created it |
| `XML` | Blob |  | Job parameters (XML) |
| `Last Ready State` | DateTime |  | Time it was last ready |
| `Expiration Date/Time` | DateTime |  | Latest end date and time |
| `Earliest Start Date/Time` | DateTime |  | Earliest start date and time |
| `Object Type to Run` | Option |  | Type of the object to run (0 blank, 1 blank, 2 blank, 3 Report, 4 blank, 5 Codeunit) |
| `Object ID to Run` | Integer |  | Number of the object to run |
| `Object Caption to Run` | Text | 250 | Name of the object to run; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Report Output Type` | Enum |  | Report output type (0 PDF, 1 Word, 2 Excel, 3 Print, 4 None (Processing only)) |
| `Maximum No. of Attempts to Run` | Integer |  | Maximum number of attempts |
| `No. of Attempts to Run` | Integer |  | Number of attempts |
| `Status` | Option |  | Stage the record is in (0 Ready, 1 In Process, 2 Error, 3 On Hold, 4 Finished, 5 On Hold with Inactivity Timeout, 6 Waiting) |
| `Record ID to Process` | RecordId |  | RecordID of the record to process |
| `Parameter String` | Text | 250 | Parameter text |
| `Recurring Job` | Boolean |  | Recurring job |
| `No. of Minutes between Runs` | Integer |  | Minutes between runs |
| `Run on Mondays` | Boolean |  | Works on Mondays |
| `Run on Tuesdays` | Boolean |  | Works on Tuesdays |
| `Run on Wednesdays` | Boolean |  | Works on Wednesdays |
| `Run on Thursdays` | Boolean |  | Works on Thursdays |
| `Run on Fridays` | Boolean |  | Works on Fridays |
| `Run on Saturdays` | Boolean |  | Works on Saturdays |
| `Run on Sundays` | Boolean |  | Works on Sundays |
| `Starting Time` | Time |  | Time of day it starts |
| `Ending Time` | Time |  | Time of day it ends |
| `Reference Starting Time` | DateTime |  | Starting time of the reference |
| `Next Run Date Formula` | DateFormula |  | Formula for the next run date |
| `Description` | Text | 250 | Text that describes the record |
| `Run in User Session` | Boolean |  | Run in the user's session |
| `User Session ID` | Integer |  | Number of the user session |
| `Job Queue Category Code` | Code | 10 | Jobs in the same category do not run at the same time |
| `Error Message` | Text | 2048 | Text of the error that occurred |
| `User Service Instance ID` | Integer |  | Server instance number |
| `User Session Started` | DateTime |  | Time the session started |
| `Notify On Success` | Boolean |  | Notify on success |
| `User Language ID` | Integer |  | Language number of the user |
| `Printer Name` | Text | 250 | Printer name |
| `Report Request Page Options` | Boolean |  | Options of the report request page |
| `Rerun Delay (sec.)` | Integer |  | Delay before rerunning (seconds) |
| `System Task ID` | Guid |  | System task number |
| `Scheduled` | Boolean |  | Scheduled; FlowField, not in SQL, calculated from Scheduled Task |
| `Manual Recurrence` | Boolean |  | Manual recurrence |
| `Inactivity Timeout Period` | Integer |  | Inactivity period |
| `Error Message Register Id` | Guid |  | Number of the error message register |
| `Job Timeout` | Duration |  | Job timeout |
| `Entry No.` | BigInteger |  | Running number that identifies the entry |
| `Priority Within Category` | Enum |  | Priority within the category |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Job Queue Category Code` | [`Job Queue Category`](#job-queue-category) | Matches Code |
| `Error Message Register Id` | [`Error Message Register`](#error-message-register) | Matches ID |

## Job Queue Log Entry

Run log of the job queue

> Table number 474. SQL name: `[COMPANY NAME$Job Queue Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Queue Log Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `ID` | Guid |  | Identification number |
| `User ID` | Text | 65 | User the record belongs to or who created it |
| `Start Date/Time` | DateTime |  | Start date and time |
| `End Date/Time` | DateTime |  | End date and time |
| `Object Type to Run` | Option |  | Type of the object to run (0 blank, 1 blank, 2 blank, 3 Report, 4 blank, 5 Codeunit) |
| `Object ID to Run` | Integer |  | Number of the object to run |
| `Object Caption to Run` | Text | 250 | Name of the object to run; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Status` | Option |  | Stage the record is in (0 Success, 1 In Process, 2 Error) |
| `Description` | Text | 250 | Text that describes the record |
| `Error Message` | Text | 2048 | Text of the error that occurred |
| `Job Queue Category Code` | Code | 10 | Jobs in the same category do not run at the same time |
| `Error Call Stack` | Blob |  | Code path that led to the error |
| `Parameter String` | Text | 250 | Parameter text |
| `Error Message Register Id` | Guid |  | Number of the error message register |
| `XML` | Blob |  | Job parameters (XML) |
| `System Task Id` | Guid |  | System task number |
| `User Session ID` | Integer |  | Number of the user session |
| `User Service Instance ID` | Integer |  | Server instance number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Job Queue Category Code` | [`Job Queue Category`](#job-queue-category) | Matches Code |
| `Error Message Register Id` | [`Error Message Register`](#error-message-register) | Matches ID |

## Job Queue Category

Job queue categories

> Table number 471. SQL name: `[COMPANY NAME$Job Queue Category$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Queue Category]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 30 | Text that describes the record |
| `Recovery Task Id` | Guid |  | Number of the recovery task |
| `Recovery Task Start Time` | DateTime |  | Start of the recovery task |

## Change Log Setup

Change log setup (single row)

> Table number 402. SQL name: `[COMPANY NAME$Change Log Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Change Log Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Change Log Activated` | Boolean |  | Change log is on |

## Change Log Setup (Table)

Tables whose changes are logged

> Table number 403. SQL name: `[COMPANY NAME$Change Log Setup (Table)$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Change Log Setup (Table)]` in NAV (if that version has it).

**Primary key:** `Table No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table No.` | Integer |  | Number of the table referred to |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Log Insertion` | Option |  | Log insertions (0 blank, 1 Some Fields, 2 All Fields) |
| `Log Modification` | Option |  | Log changes (0 blank, 1 Some Fields, 2 All Fields) |
| `Log Deletion` | Option |  | Log deletions (0 blank, 1 Some Fields, 2 All Fields) |
| `Monitor Sensitive Field` | Boolean |  | Monitor the sensitive field |

## Change Log Setup (Field)

Fields whose changes are logged

> Table number 404. SQL name: `[COMPANY NAME$Change Log Setup (Field)$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Change Log Setup (Field)]` in NAV (if that version has it).

**Primary key:** `Table No., Field No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table No.` | Integer |  | Number of the table referred to |
| `Field No.` | Integer |  | Number of the field in its table |
| `Field Caption` | Text | 100 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Log Insertion` | Boolean |  | Log insertions |
| `Log Modification` | Boolean |  | Log changes |
| `Log Deletion` | Boolean |  | Log deletions |
| `Monitor Sensitive Field` | Boolean |  | Monitor the sensitive field |
| `Notify` | Boolean |  | Notify |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Table No.` | [`Change Log Setup (Table)`](#change-log-setup-table) | Matches Table No. |

## Change Log Entry

Change log: who changed what and when

> Table number 405. SQL name: `[COMPANY NAME$Change Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Change Log Entry]` in NAV (if that version has it).

> Filled only if the change log is on and the table is set up in `Change Log Setup (Table)`.

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | BigInteger |  | Running number that identifies the entry |
| `Date and Time` | DateTime |  | Date and time |
| `Time` | Time |  | Time |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Table No.` | Integer |  | Number of the table referred to |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Field No.` | Integer |  | Number of the field in its table |
| `Field Caption` | Text | 80 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Type of Change` | Enum |  | Type of change (0 Insertion, 1 Modification, 2 Deletion) |
| `Old Value` | Text | 2048 | Value before the change |
| `New Value` | Text | 2048 | Value after the change |
| `Primary Key` | Text | 250 | Key of the changed record (as text) |
| `Primary Key Field 1 No.` | Integer |  | Field number of key field 1 |
| `Primary Key Field 1 Caption` | Text | 80 | Field name of key field 1; FlowField, not in SQL, calculated from Field |
| `Primary Key Field 1 Value` | Text | 50 | Value of key field 1 |
| `Primary Key Field 2 No.` | Integer |  | Field number of key field 2 |
| `Primary Key Field 2 Caption` | Text | 80 | Field name of key field 2; FlowField, not in SQL, calculated from Field |
| `Primary Key Field 2 Value` | Text | 50 | Value of key field 2 |
| `Primary Key Field 3 No.` | Integer |  | Field number of key field 3 |
| `Primary Key Field 3 Caption` | Text | 80 | Field name of key field 3; FlowField, not in SQL, calculated from Field |
| `Primary Key Field 3 Value` | Text | 50 | Value of key field 3 |
| `Record ID` | RecordId |  | RecordID of the record |
| `Protected` | Boolean |  | Protected |
| `Changed Record SystemId` | Guid |  | SystemId of the changed record |
| `Notification Status` | Enum |  | Notification status |
| `Field Log Entry Feature` | Enum |  | Feature that wrote the log entry |
| `Notification Message Id` | Guid |  | ID of the notification message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Activity Log

Log of background operations

> Table number 710. SQL name: `[COMPANY NAME$Activity Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Activity Log]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Record ID` | RecordId |  | RecordID of the record |
| `Activity Date` | DateTime |  | Transaction time |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Status` | Option |  | Stage the record is in (0 Success, 1 Failed) |
| `Context` | Text | 30 | Context |
| `Description` | Text | 250 | Text that describes the record |
| `Activity Message` | Text | 250 | Transaction message |
| `Detailed Info` | Blob |  | Detailed information |
| `Table No Filter` | Integer |  | Filter on table number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Error Message

Error messages

> Table number 700. SQL name: `[COMPANY NAME$Error Message$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Error Message]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Record ID` | RecordId |  | RecordID of the record |
| `Field Number` | Integer |  | Number of the field in its table |
| `Message Type` | Option |  | Message type (0 Error, 1 Warning, 2 Information) |
| `Additional Information` | Text | 250 | Extra information about the record |
| `Support Url` | Text | 250 | Support link |
| `Table Number` | Integer |  | Number of the table referred to |
| `Context Record ID` | RecordId |  | RecordID of the record in the context |
| `Field Name` | Text | 80 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Table Name` | Text | 80 | Name of the table referred to; FlowField, not in SQL, calculated from Table Metadata |
| `Context Field Number` | Integer |  | Field number in the context |
| `Context Table Number` | Integer |  | Table number of the context |
| `Context Field Name` | Text | 80 | Field name in the context; FlowField, not in SQL, calculated from Field |
| `Register ID` | Guid |  | Number of the error register |
| `Created On` | DateTime |  | Date and time created |
| `Context` | Boolean |  | Whether it is a context record |
| `Duplicate` | Boolean |  | Recurring or duplicate |
| `Error Call Stack` | Blob |  | Code path that led to the error |
| `Message` | Text | 2048 | Text of the message |
| `Reg. Err. Msg. System ID` | Guid |  | SystemId of the message in the error register |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Register ID` | [`Error Message Register`](#error-message-register) | Matches ID |

## Error Message Register

Error message register

> Table number 701. SQL name: `[COMPANY NAME$Error Message Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Error Message Register]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | Identification number |
| `Created On` | DateTime |  | Date and time created |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Errors` | Integer |  | Number of errors; FlowField, not in SQL, calculated from Error Message |
| `Warnings` | Integer |  | Number of warnings; FlowField, not in SQL, calculated from Error Message |
| `Information` | Integer |  | Number of information messages; FlowField, not in SQL, calculated from Error Message |
| `Message` | Text | 2048 | Text of the message |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Incoming Document

Incoming documents (scanned vendor invoices and so on)

> Table number 130. SQL name: `[COMPANY NAME$Incoming Document$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Incoming Document]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Description` | Text | 100 | Text that describes the record |
| `Created Date-Time` | DateTime |  | Date and time created |
| `Created By User ID` | Guid |  | User who created it |
| `Created By User Name` | Code | 50 | Name of the user who created it; FlowField, not in SQL, calculated from User |
| `Released` | Boolean |  | Released |
| `Released Date-Time` | DateTime |  | Time it was released |
| `Released By User ID` | Guid |  | User who released it |
| `Released By User Name` | Code | 50 | Name of the user who released it; FlowField, not in SQL, calculated from User |
| `Last Date-Time Modified` | DateTime |  | Date and time of the last change |
| `Last Modified By User ID` | Guid |  | User who last changed it |
| `Last Modified By User Name` | Code | 50 | Name of the user who last changed it; FlowField, not in SQL, calculated from User |
| `Posted` | Boolean |  | The record has been posted |
| `Posted Date-Time` | DateTime |  | Time posted |
| `Document Type` | Enum |  | Type of document the record belongs to (0 Journal, 1 Sales Invoice, 2 Sales Credit Memo, 3 Purchase Invoice, 4 Purchase Credit Memo, 5 blank, 6 Service Invoice, 7 Service Credit Memo) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Status` | Enum |  | Stage the record is in (0 New, 1 Released, 2 Rejected, 3 Posted, 4 Created, 5 Failed, 6 Pending Approval) |
| `URL` | Text | 1024 | Web address |
| `Vendor Name` | Text | 100 | Vendor name |
| `Vendor VAT Registration No.` | Text | 30 | VAT registration number of the vendor |
| `Vendor IBAN` | Code | 50 | IBAN of the vendor |
| `Document Date` | Date |  | Date on the document itself |
| `Vendor Bank Branch No.` | Text | 20 | Bank branch code of the vendor |
| `Vendor Bank Account No.` | Text | 30 | Bank account number of the vendor |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Data Exchange Type` | Code | 20 | Data exchange type |
| `OCR Data Corrected` | Boolean |  | OCR data was corrected |
| `OCR Status` | Option |  | OCR status (0 blank, 1 Ready, 2 Sent, 3 Error, 4 Success, 5 Awaiting Verification) |
| `OCR Track ID` | Text | 20 | OCR tracking number |
| `OCR Service Doc. Template Code` | Code | 20 | Code of the OCR document template |
| `OCR Service Doc. Template Name` | Text | 50 | Name of the OCR document template; FlowField, not in SQL, calculated from OCR Service Document Template |
| `OCR Process Finished` | Boolean |  | OCR processing is finished |
| `Created Doc. Error Msg. Type` | Option |  | Type of the document creation error (0 blank, 1 Error, 2 Warning) |
| `Vendor Id` | Guid |  | SystemId of the vendor |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Amount Excl. VAT` | Decimal |  | Amount excluding VAT |
| `Amount Incl. VAT` | Decimal |  | Total with VAT added |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Vendor Invoice No.` | Code | 35 | Invoice number of the vendor |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Vendor Phone No.` | Text | 30 | Phone of the vendor |
| `Related Record ID` | RecordId |  | RecordID of the related record |
| `Job Queue Status` | Enum |  | Job queue status (0 blank, 1 Scheduled, 2 Error, 3 Processing) |
| `Job Queue Entry ID` | Guid |  | Job queue entry |
| `Processed` | Boolean |  | Processed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Created By User ID` | [`User`](30-platform.md#user) | Matches User Security ID |
| `Released By User ID` | [`User`](30-platform.md#user) | Matches User Security ID |
| `Last Modified By User ID` | [`User`](30-platform.md#user) | Matches User Security ID |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Data Exchange Type` | [`Data Exchange Type`](23-veri-entegrasyon.md#data-exchange-type) | Matches Code |
| `OCR Service Doc. Template Code` | [`OCR Service Document Template`](#ocr-service-document-template) | Matches Code |
| `Vendor Id` | [`Vendor`](03-satici.md#vendor) | Matches SystemId |

## Incoming Document Attachment

Files of incoming documents

> Table number 133. SQL name: `[COMPANY NAME$Incoming Document Attachment$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Incoming Document Attachment]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Enforced Digital Vouchers `$e2ae191d-8829-44c3-a373-3749a2742d4e`.

**Primary key:** `Incoming Document Entry No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Incoming Document Entry No.` | Integer |  | Entry number of the incoming document |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Created Date-Time` | DateTime |  | Date and time created |
| `Created By User Name` | Code | 50 | Name of the user who created it |
| `Name` | Text | 250 | Name shown for the record |
| `Type` | Option |  | Kind of record (0 blank, 1 Image, 2 PDF, 3 Word, 4 Excel, 5 PowerPoint, 6 Email, 7 XML, 8 Other) |
| `File Extension` | Text | 30 | File name extension |
| `Content` | Blob |  | Content |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Document Table No. Filter` | Integer |  | Filter on the document's table number; FlowFilter, not in SQL |
| `Document Type Filter` | Enum |  | Filter on document type (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order); FlowFilter, not in SQL |
| `Document No. Filter` | Code | 20 | Filter on document numbers; FlowFilter, not in SQL |
| `Journal Template Name Filter` | Code | 20 | Filter on journal template name; FlowFilter, not in SQL |
| `Journal Batch Name Filter` | Code | 20 | Filter on journal batch name; FlowFilter, not in SQL |
| `Journal Line No. Filter` | Integer |  | Filter on journal line number; FlowFilter, not in SQL |
| `Default` | Boolean |  | Used when nothing else is chosen |
| `Use for OCR` | Boolean |  | Use for OCR |
| `External Document Reference` | Text | 50 | Link to the external document |
| `OCR Service Document Reference` | Text | 50 | Document reference in the OCR service |
| `Generated from OCR` | Boolean |  | Created by OCR |
| `Main Attachment` | Boolean |  | Main attachment |
| `Is E-Document` | Boolean |  | Whether it is an e-document; added by Enforced Digital Vouchers |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Incoming Document Entry No.` | [`Incoming Document`](#incoming-document) | Matches Entry No. |

## Document Attachment

Files attached to cards and documents

> Table number 1173. SQL name: `[COMPANY NAME$Document Attachment$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Document Attachment]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Primary key:** `Table ID, No., Document Type, Line No., ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Table ID` | Integer |  | Number of the table referred to |
| `No.` | Code | 20 | Number that identifies the record |
| `Attached Date` | DateTime |  | Time it was attached |
| `File Name` | Text | 250 | Name of the file with its extension |
| `File Type` | Enum |  | File type (0 blank, 1 Image, 2 PDF, 3 Word, 4 Excel, 5 PowerPoint, 6 Email, 7 XML, 8 Other) |
| `File Extension` | Text | 30 | File name extension |
| `Document Reference ID` | Media |  | Document content (media) |
| `Attached By` | Guid |  | User who attached it |
| `User` | Code | 50 | User the record belongs to or who created it; FlowField, not in SQL, calculated from User |
| `Document Flow Purchase` | Boolean |  | Copy to purchase documents |
| `Document Flow Sales` | Boolean |  | Copy to sales documents |
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order, 6 VAT Return Submission, 7 VAT Return Response, 20 Service Contract Quote, 21 Service Contract, 61 Simulated Production Order, 62 Planned Production Order, 63 Firm Planned Production Order, 64 Released Production Order, 65 Finished Production Order, 6900 Expense) |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `VAT Report Config. Code` | Enum |  | VAT report configuration code (0 EC Sales List, 1 VAT Return, 2 Intrastat Report, 5010 Service Declaration) |
| `Document Flow Service` | Boolean |  | Copy to service documents |
| `Document Flow Production` | Boolean |  | Copy to production documents |
| `E-Document Attachment` | Boolean |  | E-document attachment; added by E-Document Core |
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to; added by E-Document Core |
| `No Receipt Declaration` | Boolean |  | Declaration for an expense without a receipt; added by Expense Agent |
| `System Generated` | Boolean |  | Created by the system; added by Expense Agent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Attached By` | [`User`](30-platform.md#user) | Matches User Security ID |
| `VAT Report Config. Code` | [`VAT Reports Configuration`](17-kdv-vergi.md#vat-reports-configuration) | Matches VAT Report Type |
| `E-Document Entry No.` | [`E-Document`](22-e-belge.md#e-document) | Matches Entry No |

## Email Message

Email messages

> Table number 8900. SQL name: `[COMPANY NAME$Email Message$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Guid |  | Record ID (GUID) |
| `Subject` | Text | 2048 | Subject line of the message |
| `Body` | Blob |  | Body |
| `Editable` | Boolean |  | Editable |
| `HTML Formatted Body` | Boolean |  | Body is in HTML format |
| `No. of Modifies` | Integer |  | Number of changes |
| `External Id` | Text | 2048 | External message ID |
| `Message Headers` | Blob |  | Message headers |

## Email Outbox

Emails waiting to be sent

> Table number 8888. SQL name: `[COMPANY NAME$Email Outbox$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Running number that identifies the entry |
| `Message Id` | Guid |  | Message number |
| `Account Id` | Guid |  | SystemId of the account |
| `Connector` | Enum |  | Extension that makes the connection |
| `User Security Id` | Guid |  | Security ID (GUID) of the user |
| `Description` | Text | 2048 | Text that describes the record |
| `Status` | Enum |  | Stage the record is in (0 blank, 1 Draft, 2 Pending, 3 Processing, 4 Failed) |
| `Task Scheduler Id` | Guid |  | Scheduled task number |
| `Sender` | Code | 50 | Sender; FlowField, not in SQL, calculated from User |
| `Date Queued` | DateTime |  | Time it was queued |
| `Date Failed` | DateTime |  | Time it failed |
| `Send From` | Text | 250 | Sending address |
| `Error Message` | Text | 2048 | Text of the error that occurred |
| `Date Sending` | DateTime |  | Date and time sent |
| `External Id` | Text | 2048 | External message ID |
| `Retry No.` | Integer |  | Retry number |
| `Is Background Task` | Boolean |  | Background task |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Message Id` | [`Email Message`](#email-message) | Matches Id |

## Sent Email

Sent emails

> Table number 8889. SQL name: `[COMPANY NAME$Sent Email$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Running number that identifies the entry |
| `Message Id` | Guid |  | Message number |
| `Account Id` | Guid |  | SystemId of the account |
| `Connector` | Enum |  | Extension that makes the connection |
| `User Security Id` | Guid |  | Security ID (GUID) of the user |
| `Description` | Text | 2048 | Text that describes the record |
| `Date Time Sent` | DateTime |  | Time it was sent |
| `Sender` | Code | 50 | Sender; FlowField, not in SQL, calculated from User |
| `Sent From` | Text | 250 | Sending address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Message Id` | [`Email Message`](#email-message) | Matches Id |

## Email Scenario

Sending account for each email scenario

> Table number 8906. SQL name: `[COMPANY NAME$Email Scenario$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Scenario`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Scenario` | Enum |  | Scenario |
| `Connector` | Enum |  | Extension that makes the connection |
| `Account Id` | Guid |  | SystemId of the account |

## Email Recipient

Email recipients

> Table number 8903. SQL name: `[COMPANY NAME$Email Recipient$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Email Message Id, Email Address, Email Recipient Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Email Message Id` | Guid |  | Email message number |
| `Email Address` | Text | 250 | Email address |
| `Email Recipient Type` | Enum |  | Recipient type (0 To, 1 Cc, 3 Bcc) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Email Message Id` | [`Email Message`](#email-message) | Matches Id |

## User Task

User tasks

> Table number 1170. SQL name: `[COMPANY NAME$User Task$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$User Task]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Title` | Text | 250 | Title |
| `Created By` | Guid |  | User who created it |
| `Created DateTime` | DateTime |  | Date and time created |
| `Assigned To` | Guid |  | Assigned user |
| `Completed By` | Guid |  | Completed by |
| `Completed DateTime` | DateTime |  | Time completed |
| `Due DateTime` | DateTime |  | Due date and time |
| `Percent Complete` | Integer |  | Completion percentage |
| `Start DateTime` | DateTime |  | Start date and time |
| `Priority` | Option |  | Order of importance (0 blank, 1 Low, 2 Normal, 3 High) |
| `Description` | Blob |  | Text that describes the record |
| `Created By User Name` | Code | 50 | Name of the user who created it; FlowField, not in SQL, calculated from User |
| `Assigned To User Name` | Code | 50 | Name of the assigned user; FlowField, not in SQL, calculated from User |
| `Completed By User Name` | Code | 50 | Name of the user who completed it; FlowField, not in SQL, calculated from User |
| `Object Type` | Option |  | Type of the object to open (0 blank, 1 blank, 2 blank, 3 Report, 4 blank, 5 blank, 6 blank, 7 blank, 8 Page) |
| `Object ID` | Integer |  | Number of the object to open |
| `Parent ID` | Integer |  | Number of the parent task |
| `User Task Group Assigned To` | Code | 20 | Task group it is assigned to |
| `ShouldShowPendingTasks` | Boolean |  | Show outstanding tasks; FlowFilter, not in SQL |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Created By` | [`User`](30-platform.md#user) | Matches User Security ID |
| `Assigned To` | [`User`](30-platform.md#user) | Matches User Security ID |
| `Completed By` | [`User`](30-platform.md#user) | Matches User Security ID |
| `User Task Group Assigned To` | [`User Task Group`](#user-task-group) | Matches Code |

## User Task Group

User groups that tasks are assigned to

> Table number 1175. SQL name: `[COMPANY NAME$User Task Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$User Task Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## AAD Application

Microsoft Entra applications that can access the API

> Table number 9012. SQL name: `[AAD Application$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[AAD Application]` in NAV (if that version has it).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Client Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Client Id` | Guid |  | Application (client) ID |
| `State` | Option |  | Stage the record is in (0 Enabled, 1 Disabled) |
| `App ID` | Guid |  | GUID of the app (extension) |
| `App Name` | Text | 250 | App name |
| `Description` | Text | 50 | Text that describes the record |
| `Contact Information` | Text | 50 | Communication information |
| `Permission Granted` | Boolean |  | Allowed |
| `User ID` | Guid |  | User the record belongs to or who created it |

## Retention Period

Data retention periods

> Table number 3900. SQL name: `[COMPANY NAME$Retention Period$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Retention Period` | Enum |  | Retention period (0 Never Delete, 1 Custom, 2 1 Week, 3 1 Month, 4 3 Months, 5 6 Months, 6 1 Year, 7 5 Years, 8 28 Days, 9 3 Years) |
| `Ret. Period Calculation` | DateFormula |  | Formula for calculating the retention period |

## Retention Policy Setup

Data retention policies by table

> Table number 3901. SQL name: `[COMPANY NAME$Retention Policy Setup$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Table Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Id` | Integer |  | Number of the table referred to |
| `Table Name` | Text | 30 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Table Caption` | Text | 249 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Retention Period` | Code | 20 | Retention period |
| `Enabled` | Boolean |  | In use at the moment |
| `Apply to all records` | Boolean |  | Apply to all entries |
| `Date Field No.` | Integer |  | Number of the date field |
| `Date Field Name` | Text | 30 | Name of the date field; FlowField, not in SQL, calculated from Field |
| `Date Field Caption` | Text | 80 | Caption of the date field; FlowField, not in SQL, calculated from Field |
| `Manual` | Boolean |  | Manual |
| `Number Of Records Deleted` | Integer |  | Number of records deleted |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Retention Period` | [`Retention Period`](#retention-period) | Matches Code |

## Retention Policy Setup Line

Detail lines of a retention policy

> Table number 3902. SQL name: `[COMPANY NAME$Retention Policy Setup Line$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

> Fields added by the Base Application app: `Keep Last Version`. In SQL, `$437dbf0e-84ff-417a-965d-ed2bb9650972` is appended to the column name.

**Primary key:** `Table ID, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Name` | Text | 30 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Table Caption` | Text | 249 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Enabled` | Boolean |  | In use at the moment |
| `Retention Period` | Code | 20 | Retention period |
| `Date Field No.` | Integer |  | Number of the date field |
| `Date Field Name` | Text | 30 | Name of the date field; FlowField, not in SQL, calculated from Field |
| `Date Field Caption` | Text | 80 | Caption of the date field; FlowField, not in SQL, calculated from Field |
| `Table Filter` | Blob |  | Filter on table name |
| `Table Filter Text` | Text | 2048 | Table filter text |
| `Locked` | Boolean |  | Locked |
| `Keep Last Version` | Boolean |  | Keep the last version |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Retention Period` | [`Retention Period`](#retention-period) | Matches Code |

## Workflow Step Argument

Settings of a workflow step (approver, due date, notification)

> Table number 1523. SQL name: `[COMPANY NAME$Workflow Step Argument$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Step Argument]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`.

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | Identification number |
| `Type` | Option |  | Kind of record (0 Event, 1 Response) |
| `General Journal Template Name` | Code | 10 | Name of the general journal template |
| `General Journal Batch Name` | Code | 10 | Name of the general journal batch |
| `Notification User ID` | Code | 50 | User to notify |
| `Notification User License Type` | Option |  | License type of the notification user (0 Full User, 1 Limited User, 2 Device Only User, 3 Windows Group, 4 External User); FlowField, not in SQL, calculated from User |
| `Response Function Name` | Code | 128 | Name of the response function |
| `Notify Sender` | Boolean |  | Notify the sender as well |
| `Link Target Page` | Integer |  | Page the link opens |
| `Custom Link` | Text | 250 | Custom link |
| `Event Conditions` | Blob |  | Event conditions (filter, XML) |
| `Approver Type` | Enum |  | Approver type (0 Salesperson/Purchaser, 1 Approver, 2 Workflow User Group) |
| `Approver Limit Type` | Enum |  | Approval limit type (0 Approver Chain, 1 Direct Approver, 2 First Qualified Approver, 3 Specific Approver) |
| `Workflow User Group Code` | Code | 20 | Workflow user group code |
| `Due Date Formula` | DateFormula |  | Formula for the approval due date |
| `Message` | Text | 250 | Text of the message |
| `Delegate After` | Option |  | Delegate after (0 Never, 1 1 day, 2 2 days, 3 5 days) |
| `Show Confirmation Message` | Boolean |  | Show a confirmation message |
| `Table No.` | Integer |  | Number of the table referred to |
| `Field No.` | Integer |  | Number of the field in its table |
| `Field Caption` | Text | 80 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Approver User ID` | Code | 50 | User who has to approve it |
| `Response Type` | Option |  | Response type (0 Not Expected, 1 User ID) |
| `Response User ID` | Code | 50 | User who has to respond |
| `Notification Entry Type` | Enum |  | Type of the notification entry (0 New Record, 1 Approval, 2 Overdue) |
| `Response Option Group` | Code | 20 | Answer option set; FlowField, not in SQL, calculated from Workflow Response |
| `E-Document Service` | Code | 20 | E-document service; added by E-Document Core |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Type` | [`Workflow Step`](#workflow-step) | Matches Type; Argument = ID |
| `General Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `General Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Matches Name; Journal Template Name = General Journal Template Name |
| `Notification User ID` | [`User Setup`](#user-setup) | Matches User ID |
| `Response Function Name` | [`Workflow Response`](#workflow-response) | Matches Function Name |
| `Workflow User Group Code` | [`Workflow User Group`](#workflow-user-group) | Matches Code |
| `Approver User ID` | [`User Setup`](#user-setup) | Matches User ID |
| `Response User ID` | [`User Setup`](#user-setup) | Matches User ID |
| `E-Document Service` | [`E-Document Service`](22-e-belge.md#e-document-service) | Matches Code |

## Workflow Step Argument Archive

Settings of completed workflow steps

> Table number 1531. SQL name: `[COMPANY NAME$Workflow Step Argument Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Step Argument Archive]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`.

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | Identification number |
| `Type` | Option |  | Kind of record (0 Event, 1 Response) |
| `General Journal Template Name` | Code | 10 | Name of the general journal template |
| `General Journal Batch Name` | Code | 10 | Name of the general journal batch |
| `Notification User ID` | Code | 50 | User to notify |
| `Notification User License Type` | Option |  | License type of the notification user (0 Full User, 1 Limited User, 2 Device Only User, 3 Windows Group, 4 External User); FlowField, not in SQL, calculated from User |
| `Response Function Name` | Code | 128 | Name of the response function |
| `Link Target Page` | Integer |  | Page the link opens |
| `Custom Link` | Text | 250 | Custom link |
| `Event Conditions` | Blob |  | Event conditions (filter, XML) |
| `Approver Type` | Enum |  | Approver type (0 Salesperson/Purchaser, 1 Approver, 2 Workflow User Group) |
| `Approver Limit Type` | Enum |  | Approval limit type (0 Approver Chain, 1 Direct Approver, 2 First Qualified Approver, 3 Specific Approver) |
| `Workflow User Group Code` | Code | 20 | Workflow user group code |
| `Due Date Formula` | DateFormula |  | Formula for the approval due date |
| `Message` | Text | 250 | Text of the message |
| `Delegate After` | Option |  | Delegate after (0 Never, 1 1 day, 2 2 days, 3 5 days) |
| `Show Confirmation Message` | Boolean |  | Show a confirmation message |
| `Table No.` | Integer |  | Number of the table referred to |
| `Field No.` | Integer |  | Number of the field in its table |
| `Field Caption` | Text | 80 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Approver User ID` | Code | 50 | User who has to approve it |
| `Response Type` | Option |  | Response type (0 Not Expected, 1 User ID) |
| `Response User ID` | Code | 50 | User who has to respond |
| `Response Option Group` | Code | 20 | Answer option set; FlowField, not in SQL, calculated from Workflow Response |
| `Original Record ID` | RecordId |  | RecordID of the original record |
| `E-Document Service` | Code | 20 | E-document service; added by E-Document Core |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Service` | [`E-Document Service`](22-e-belge.md#e-document-service) | Matches Code |

## Workflow Step Instance Archive

Steps of completed workflows

> Table number 1530. SQL name: `[COMPANY NAME$Workflow Step Instance Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Step Instance Archive]` in NAV (if that version has it).

**Primary key:** `ID, Workflow Code, Workflow Step ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | Identification number |
| `Workflow Code` | Code | 20 | Workflow it belongs to |
| `Workflow Step ID` | Integer |  | Workflow step number |
| `Description` | Text | 100 | Text that describes the record |
| `Entry Point` | Boolean |  | Port or airport the goods enter the country through |
| `Record ID` | RecordId |  | RecordID of the record |
| `Created Date-Time` | DateTime |  | Date and time created |
| `Created By User ID` | Code | 50 | User who created it |
| `Last Modified Date-Time` | DateTime |  | Date and time of the last change |
| `Last Modified By User ID` | Code | 50 | User who last changed it |
| `Status` | Option |  | Stage the record is in (0 Inactive, 1 Active, 2 Completed, 3 Ignored, 4 Processing) |
| `Previous Workflow Step ID` | Integer |  | Number of the previous step |
| `Next Workflow Step ID` | Integer |  | Number of the next step |
| `Type` | Option |  | Kind of record (0 Event, 1 Response) |
| `Function Name` | Code | 128 | Name of the workflow event or response function |
| `Argument` | Guid |  | Argument of the step (GUID) |
| `Original Workflow Code` | Code | 20 | Code of the first workflow |
| `Original Workflow Step ID` | Integer |  | Number of the first workflow step |
| `Sequence No.` | Integer |  | Position in the order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Last Modified By User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Workflow Rule

Workflow conditions that watch a field for changes

> Table number 1524. SQL name: `[COMPANY NAME$Workflow Rule$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Rule]` in NAV (if that version has it).

**Primary key:** `Workflow Code, Workflow Step ID, ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Table ID` | Integer |  | Number of the table referred to |
| `Field No.` | Integer |  | Number of the field in its table |
| `Operator` | Option |  | Comparison operator (0 Increased, 1 Decreased, 2 Changed) |
| `Workflow Code` | Code | 20 | Workflow it belongs to |
| `Workflow Step ID` | Integer |  | Workflow step number |
| `Field Caption` | Text | 250 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Workflow Step Instance ID` | Guid |  | Workflow step instance (GUID) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Workflow Code` | [`Workflow`](#workflow) | Matches Code |
| `Workflow Step ID` | [`Workflow Step`](#workflow-step) | Matches ID; Workflow Code = Workflow Code |

## Workflow Category

Workflow categories

> Table number 1508. SQL name: `[COMPANY NAME$Workflow Category$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Category]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Workflow - Record Change

Field changes waiting for approval

> Table number 1525. SQL name: `[COMPANY NAME$Workflow - Record Change$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow - Record Change]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Table No.` | Integer |  | Number of the table referred to |
| `Field No.` | Integer |  | Number of the field in its table |
| `Old Value` | Text | 250 | Value before the change |
| `New Value` | Text | 250 | Value after the change |
| `Record ID` | RecordId |  | RecordID of the record |
| `Workflow Step Instance ID` | Guid |  | Workflow step instance (GUID) |
| `Field Caption` | Text | 250 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Inactive` | Boolean |  | Not in use at the moment |

## Workflow Record Change Archive

Field changes that have been decided

> Table number 1526. SQL name: `[COMPANY NAME$Workflow Record Change Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Record Change Archive]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Table No.` | Integer |  | Number of the table referred to |
| `Field No.` | Integer |  | Number of the field in its table |
| `Old Value` | Text | 250 | Value before the change |
| `New Value` | Text | 250 | Value after the change |
| `Record ID` | RecordId |  | RecordID of the record |
| `Workflow Step Instance ID` | Guid |  | Workflow step instance (GUID) |
| `Inactive` | Boolean |  | Not in use at the moment |

## Workflow - Table Relation

Fields that relate tables to each other in workflows

> Table number 1505. SQL name: `[COMPANY NAME$Workflow - Table Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow - Table Relation]` in NAV (if that version has it).

**Primary key:** `Table ID, Field ID, Related Table ID, Related Field ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `Field ID` | Integer |  | Number of the field in its table |
| `Related Table ID` | Integer |  | Number of the related table |
| `Related Field ID` | Integer |  | Number of the related field |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Field Caption` | Text | 250 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Related Table Caption` | Text | 250 | Name of the related table; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Related Field Caption` | Text | 250 | Name of the related field; FlowField, not in SQL, calculated from Field |

## Workflow Table Relation Value

Values of the relation fields in a running workflow

> Table number 1506. SQL name: `[COMPANY NAME$Workflow Table Relation Value$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Table Relation Value]` in NAV (if that version has it).

**Primary key:** `Workflow Step Instance ID, Workflow Code, Workflow Step ID, Table ID, Field ID, Related Table ID, Related Field ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Workflow Step Instance ID` | Guid |  | Workflow step instance (GUID) |
| `Workflow Code` | Code | 20 | Workflow it belongs to |
| `Workflow Step ID` | Integer |  | Workflow step number |
| `Table ID` | Integer |  | Number of the table referred to |
| `Field ID` | Integer |  | Number of the field in its table |
| `Related Table ID` | Integer |  | Number of the related table |
| `Related Field ID` | Integer |  | Number of the related field |
| `Value` | Text | 250 | Stored value |
| `Record ID` | RecordId |  | RecordID of the record |

## WF Event/Response Combination

Which responses can follow which events

> Table number 1509. SQL name: `[COMPANY NAME$WF Event_Response Combination$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$WF Event_Response Combination]` in NAV (if that version has it).

**Primary key:** `Type, Function Name, Predecessor Type, Predecessor Function Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Option |  | Kind of record (0 Event, 1 Response) |
| `Function Name` | Code | 128 | Name of the workflow event or response function |
| `Predecessor Type` | Option |  | Type of the preceding element (0 Event, 1 Response) |
| `Predecessor Function Name` | Code | 128 | Name of the preceding function |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Function Name` | [`Workflow Event`](#workflow-event) | Matches Function Name; when Type = Event |
| `Function Name` | [`Workflow Response`](#workflow-response) | Matches Function Name; when Type = Response |
| `Predecessor Function Name` | [`Workflow Event`](#workflow-event) | Matches Function Name; when Predecessor Type = Event |
| `Predecessor Function Name` | [`Workflow Response`](#workflow-response) | Matches Function Name; when Predecessor Type = Response |

## Workflow Event Queue

Workflow events waiting in the queue

> Table number 1522. SQL name: `[COMPANY NAME$Workflow Event Queue$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Event Queue]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Session ID` | Integer |  | Session number |
| `Step Record ID` | RecordId |  | RecordID of the waiting step |
| `Record ID` | RecordId |  | RecordID of the record |
| `Status` | Option |  | Stage the record is in (0 Queued, 1 Executing, 2 Executed) |
| `Record Index` | Integer |  | Position of the record in memory |
| `xRecord Index` | Integer |  | Position of the previous record in memory |

## Workflow Webhook Entry

Approvals sent to external workflows such as Power Automate

> Table number 467. SQL name: `[COMPANY NAME$Workflow Webhook Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Webhook Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Workflow Step Instance ID` | Guid |  | Workflow step instance (GUID) |
| `Initiated By User ID` | Code | 50 | User who started it |
| `Response` | Option |  | Response received (0 NotExpected, 1 Pending, 2 Cancel, 3 Continue, 4 Reject) |
| `Response Argument` | Guid |  | Argument of the response (GUID) |
| `Date-Time Initiated` | DateTime |  | Time it was initiated |
| `Last Date-Time Modified` | DateTime |  | Date and time of the last change |
| `Last Modified By User ID` | Code | 50 | User who last changed it |
| `Data ID` | Guid |  | ID of the related record |
| `Record ID` | RecordId |  | RecordID of the record |

## Workflow Webhook Notification

Notifications sent to an external workflow

> Table number 468. SQL name: `[COMPANY NAME$Workflow Webhook Notification$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Webhook Notification]` in NAV (if that version has it).

**Primary key:** `Notification No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Notification No.` | Integer |  | Notification number |
| `Workflow Step Instance ID` | Guid |  | Workflow step instance (GUID) |
| `Date-Time Created` | DateTime |  | Date and time created |
| `Created By User ID` | Code | 50 | User who created it |
| `Status` | Option |  | Stage the record is in (0 Pending, 1 Sent, 2 Failed) |
| `Error Message` | Text | 250 | Text of the error that occurred |
| `Error Details` | Blob |  | Error details |

## Workflow Webhook Subscription

Subscriptions of external workflows

> Table number 469. SQL name: `[COMPANY NAME$Workflow Webhook Subscription$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Workflow Webhook Subscription]` in NAV (if that version has it).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Guid |  | Record ID (GUID) |
| `WF Definition Id` | Code | 20 | ID of the external workflow definition |
| `Conditions` | Blob |  | Conditions |
| `Notification Url` | Blob |  | Notification address |
| `Enabled` | Boolean |  | In use at the moment |
| `User Id` | Code | 50 | User the record belongs to or who created it |
| `Client Id` | Guid |  | Application (client) ID |
| `Client Type` | Text | 50 | Client type |
| `Event Code` | Code | 128 | Event code |
| `Created Date` | DateTime |  | Date created |

## Overdue Approval Entry

Reminders sent for overdue approvals

> Table number 458. SQL name: `[COMPANY NAME$Overdue Approval Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Overdue Approval Entry]` in NAV (if that version has it).

**Primary key:** `Table ID, Document Type, Document No., Sequence No., Sent Date, Sent Time, Record ID to Approve`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order, 6 blank, 7 Payment, 20400 Quality Inspection) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Sent to ID` | Code | 50 | User it was sent to |
| `Sent Time` | Time |  | Time sent |
| `Sent Date` | Date |  | Date sent |
| `E-Mail` | Text | 100 | Email address |
| `Sent to Name` | Text | 30 | Name of the person it was sent to |
| `Sequence No.` | Integer |  | Position in the order |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Approver ID` | Code | 50 | User who has to approve it |
| `Approval Code` | Code | 20 | Approval code |
| `Approval Type` | Enum |  | Approval type (0 Workflow User Group, 1 Sales Pers./Purchaser, 2 Approver) |
| `Limit Type` | Enum |  | Limit type (0 Approval Limits, 1 Credit Limits, 2 Request Limits, 3 No Limits) |
| `Record ID to Approve` | RecordId |  | RecordID of the record to approve |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; Document Type = Document Type; when Table ID = 36 |
| `Document No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No.; Document Type = Document Type; when Table ID = 38 |
| `Sent to ID` | [`User Setup`](#user-setup) | Matches User ID |
| `Approver ID` | [`User`](30-platform.md#user) | Matches User Name |

## Notification Schedule

Schedule for sending notifications to the user

> Table number 1513. SQL name: `[COMPANY NAME$Notification Schedule$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Notification Schedule]` in NAV (if that version has it).

**Primary key:** `User ID, Notification Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Notification Type` | Enum |  | Notification type (0 New Record, 1 Approval, 2 Overdue) |
| `Recurrence` | Enum |  | Recurrence (0 Instantly, 1 Daily, 2 Weekly, 3 Monthly) |
| `Time` | Time |  | Time |
| `Daily Frequency` | Option |  | Daily frequency (0 Weekday, 1 Daily) |
| `Monday` | Boolean |  | On Mondays |
| `Tuesday` | Boolean |  | On Tuesdays |
| `Wednesday` | Boolean |  | On Wednesdays |
| `Thursday` | Boolean |  | On Thursdays |
| `Friday` | Boolean |  | On Fridays |
| `Saturday` | Boolean |  | On Saturdays |
| `Sunday` | Boolean |  | On Sundays |
| `Date of Month` | Integer |  | Day of the month |
| `Monthly Notification Date` | Option |  | Day of the monthly notification (0 First Workday, 1 Last Workday, 2 Custom) |
| `Last Scheduled Job` | Guid |  | Last scheduled job |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User Setup`](#user-setup) | Matches User ID |
| `Last Scheduled Job` | [`Job Queue Entry`](#job-queue-entry) | Matches ID |

## Sent Notification Entry

Notifications that were sent

> Table number 1514. SQL name: `[COMPANY NAME$Sent Notification Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sent Notification Entry]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Type` | Enum |  | Kind of record (0 New Record, 1 Approval, 2 Overdue) |
| `Recipient User ID` | Code | 50 | Receiving user |
| `Triggered By Record` | RecordId |  | Record that triggered the notification |
| `Link Target Page` | Integer |  | Page the link opens |
| `Custom Link` | Text | 250 | Custom link |
| `Created Date-Time` | DateTime |  | Date and time created |
| `Created By` | Code | 50 | User who created it |
| `Sent Date-Time` | DateTime |  | Date and time sent |
| `Notification Content` | Blob |  | Content of the notification |
| `Notification Method` | Enum |  | Notification method (0 Email, 1 Note) |
| `Aggregated with Entry` | Integer |  | Number of the notification it was merged into |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Created By` | [`User`](30-platform.md#user) | Matches User Name |
| `Aggregated with Entry` | [`Sent Notification Entry`](#sent-notification-entry) | Matches ID |

## My Notifications

Notifications a user has turned on or off

> Table number 1518. SQL name: `[COMPANY NAME$My Notifications$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$My Notifications]` in NAV (if that version has it).

**Primary key:** `User Id, Notification Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User Id` | Code | 50 | User the record belongs to or who created it |
| `Notification Id` | Guid |  | Notification ID |
| `Apply to Table Id` | Integer |  | Number of the table it applies to |
| `Enabled` | Boolean |  | In use at the moment |
| `Apply to Table Filter` | Blob |  | Table filter applied |
| `Name` | Text | 128 | Name shown for the record |
| `Description` | Blob |  | Text that describes the record |

## Job Queue Notification Setup

Notification settings for job queue errors (single row)

> Table number 9066. SQL name: `[COMPANY NAME$Job Queue Notification Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Queue Notification Setup]` in NAV (if that version has it).

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Integer |  | Running number that identifies the entry |
| `NotifyUserInitiatingTask` | Boolean |  | Notify the user who started the job |
| `NotifyJobQueueAdmin` | Boolean |  | Notify the job queue administrator |
| `InProductNotification` | Boolean |  | Notify inside the program |
| `PowerAutomateFlowNotification` | Boolean |  | Notify through a Power Automate flow |
| `NotifyWhenJobFailed` | Boolean |  | Notify when a job fails |
| `NotifyAfterThreshold` | Boolean |  | Notify when the threshold is exceeded |
| `Threshold1` | Decimal |  | First threshold |
| `Threshold2` | Decimal |  | Second threshold |

## Job Queue Notified Admin

Administrators notified about job queue errors

> Table number 9067. SQL name: `[COMPANY NAME$Job Queue Notified Admin$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Queue Notified Admin]` in NAV (if that version has it).

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User Name` | Code | 50 | Sign-in name of the user |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User Name` | [`User`](30-platform.md#user) | Matches User Name |

## Incoming Document Approver

Users who can approve incoming documents

> Table number 132. SQL name: `[COMPANY NAME$Incoming Document Approver$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Incoming Document Approver]` in NAV (if that version has it).

**Primary key:** `User ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User ID` | Guid |  | User the record belongs to or who created it |

## Incoming Documents Setup

Incoming document setup (single row)

> Table number 131. SQL name: `[COMPANY NAME$Incoming Documents Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Incoming Documents Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `General Journal Template Name` | Code | 10 | Name of the general journal template |
| `General Journal Batch Name` | Code | 10 | Name of the general journal batch |
| `Require Approval To Create` | Boolean |  | Approval is required to create a document |
| `Require Approval To Post` | Boolean |  | Approval is required before posting |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `General Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `General Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Matches Name; Journal Template Name = General Journal Template Name |

## OCR Service Setup

OCR service setup (single row)

> Table number 1270. SQL name: `[COMPANY NAME$OCR Service Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$OCR Service Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `User Name` | Text | 50 | Sign-in name of the user |
| `Password Key` | Guid |  | Storage ID of the password |
| `Sign-up URL` | Text | 250 | Sign-up address |
| `Service URL` | Text | 250 | Service address |
| `Sign-in URL` | Text | 250 | Sign-in address |
| `Authorization Key` | Guid |  | Storage ID of the authorization key |
| `Customer Name` | Text | 80 | Customer name |
| `Customer ID` | Text | 50 | Customer ID |
| `Customer Status` | Text | 30 | Customer status |
| `Organization ID` | Text | 50 | Organization ID |
| `Default OCR Doc. Template` | Code | 20 | Default OCR document template |
| `Enabled` | Boolean |  | In use at the moment |
| `Master Data Sync Enabled` | Boolean |  | Master data is being synchronized |
| `Master Data Last Sync` | DateTime |  | Time the master data was last synchronized |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Default OCR Doc. Template` | [`OCR Service Document Template`](#ocr-service-document-template) | Matches Code |

## OCR Service Document Template

OCR document templates

> Table number 1271. SQL name: `[COMPANY NAME$OCR Service Document Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$OCR Service Document Template]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |

## Doc. Exch. Service Setup

Document exchange service setup (single row)

> Table number 1275. SQL name: `[COMPANY NAME$Doc_ Exch_ Service Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Doc_ Exch_ Service Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Sign-up URL` | Text | 250 | Sign-up address |
| `Service URL` | Text | 250 | Service address |
| `Sign-in URL` | Text | 250 | Sign-in address |
| `User Agent` | Text | 30 | Client description (User Agent) |
| `Client Id` | Text | 250 | Application (client) ID |
| `Client Secret Key` | Guid |  | Storage key of the client secret |
| `Redirect URL` | Text | 250 | Redirect address |
| `Auth URL` | Text | 250 | Authentication address |
| `Token URL` | Text | 250 | Token address |
| `Access Token Key` | Guid |  | Storage key of the access token |
| `Refresh Token Key` | Guid |  | Storage key of the refresh token |
| `Enabled` | Boolean |  | In use at the moment |
| `Log Web Requests` | Boolean |  | Write web requests to the log |
| `Token Subject` | Text | 250 | Subject the token belongs to |
| `Token Issued At` | DateTime |  | Time the token was issued |
| `Id Token` | Text | 1024 | Storage key of the ID token |
| `Token Expired` | Boolean |  | Token has expired |

## Report Inbox

Output of reports run in the background

> Table number 477. SQL name: `[COMPANY NAME$Report Inbox$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Report Inbox]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `User ID` | Text | 65 | User the record belongs to or who created it |
| `Report Output` | Blob |  | Report output |
| `Created Date-Time` | DateTime |  | Date and time created |
| `Job Queue Log Entry ID` | Guid |  | SystemId of the job queue log entry |
| `Output Type` | Enum |  | Output type (0 PDF, 1 Word, 2 Excel, 3 Zip) |
| `Description` | Text | 250 | Text that describes the record |
| `Report ID` | Integer |  | Report number |
| `Report Name` | Text | 250 | Name of the report; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Read` | Boolean |  | Read |

## Email Message Attachment

Email attachments

> Table number 8904. SQL name: `[COMPANY NAME$Email Message Attachment$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Running number that identifies the entry |
| `Email Message Id` | Guid |  | Email message number |
| `Attachment Name` | Text | 250 | Attachment name |
| `Content Type` | Text | 250 | Content type |
| `InLine` | Boolean |  | Shown inline in the body |
| `Content Id` | Text | 40 | Content ID |
| `Length` | Integer |  | Number of characters or the measured length |
| `Data` | Media |  | Attachment data |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Email Message Id` | [`Email Message`](#email-message) | Matches Id |

## Email Related Record

Records an email relates to

> Table number 8909. SQL name: `[COMPANY NAME$Email Related Record$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Table Id, System Id, Email Message Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Email Message Id` | Guid |  | Email message number |
| `Table Id` | Integer |  | Number of the table referred to |
| `System Id` | Guid |  | SystemId of the related record |
| `Relation Type` | Enum |  | Relation type (0 Primary Source, 1 Related Entity) |
| `Relation Origin` | Enum |  | Origin of the relation (0 Email Compose Context, 1 Email Address Lookup) |

## Email Error

Errors in sending email

> Table number 8901. SQL name: `[COMPANY NAME$Email Error$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Integer |  | Running number that identifies the entry |
| `Outbox Id` | BigInteger |  | Outbox entry number |
| `Error Message` | Blob |  | Text of the error that occurred |
| `Error Callstack` | Blob |  | Code path that led to the error |
| `Error Timestamp` | DateTime |  | Time of the error |
| `Retry No.` | Integer |  | Retry number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Outbox Id` | [`Email Outbox`](#email-outbox) | Matches Id |

## Email Retry

Attempts to resend email

> Table number 8890. SQL name: `[COMPANY NAME$Email Retry$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Running number that identifies the entry |
| `Message Id` | Guid |  | ID of the message |
| `Account Id` | Guid |  | ID of the email account |
| `Connector` | Enum |  | Extension that makes the connection |
| `User Security Id` | Guid |  | Security ID (GUID) of the user |
| `Description` | Text | 2048 | Text that describes the record |
| `Status` | Enum |  | Stage the record is in (0 blank, 1 Draft, 2 Pending, 3 Processing, 4 Failed) |
| `Task Scheduler Id` | Guid |  | Scheduled task number |
| `Sender` | Code | 50 | Sender; FlowField, not in SQL, calculated from User |
| `Date Queued` | DateTime |  | Time it was queued |
| `Date Failed` | DateTime |  | Time it failed |
| `Send From` | Text | 250 | Sending address |
| `Error Message` | Text | 2048 | Text of the error that occurred |
| `Date Sending` | DateTime |  | Date and time sent |
| `Retry No.` | Integer |  | Retry number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Message Id` | [`Email Message`](#email-message) | Matches Id |

## Email Inbox

Received emails

> Table number 8886. SQL name: `[COMPANY NAME$Email Inbox$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Running number that identifies the entry |
| `Message Id` | Guid |  | ID of the message |
| `Account Id` | Guid |  | ID of the email account |
| `Connector` | Enum |  | Extension that makes the connection |
| `User Security Id` | Guid |  | Security ID (GUID) of the user |
| `Description` | Text | 2048 | Text that describes the record |
| `Conversation Id` | Text | 2048 | Conversation ID |
| `External Message Id` | Text | 2048 | External message ID |
| `Sender Name` | Text | 250 | Name of the sender |
| `Sender Address` | Text | 250 | Address of the sender |
| `Received DateTime` | DateTime |  | Time received |
| `Sent DateTime` | DateTime |  | Time it was sent |
| `Is Read` | Boolean |  | Read |
| `Is Draft` | Boolean |  | Draft |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Message Id` | [`Email Message`](#email-message) | Matches Id |

## Email Rate Limit

Sending limits of email accounts

> Table number 8912. SQL name: `[COMPANY NAME$Email Rate Limit$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Account Id, Connector`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Account Id` | Guid |  | ID of the email account |
| `Email Address` | Text | 2048 | Email address |
| `Rate Limit` | Integer |  | Sending limit per minute |
| `Connector` | Enum |  | Extension that makes the connection |
| `Concurrency Limit` | Integer |  | Concurrent sending limit |
| `Max. Retry Limit` | Integer |  | Maximum number of retries |

## Email View Policy

Which emails a user can see

> Table number 8930. SQL name: `[COMPANY NAME$Email View Policy$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `User Security ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User Security ID` | Guid |  | Security ID (GUID) of the user |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Email View Policy` | Enum |  | Visibility rule (0 View own emails, 1 View all emails, 2 View if access to all related records, 3 View if access to any related records) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Email Scenario Attachments

Default attachments of an email scenario

> Table number 8911. SQL name: `[COMPANY NAME$Email Scenario Attachments$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Running number that identifies the entry |
| `Scenario` | Enum |  | Scenario |
| `Attachment Name` | Text | 250 | Attachment name |
| `Email Attachment` | Media |  | Email attachment |
| `AttachmentDefaultStatus` | Boolean |  | Attachment is included by default |

## User Task Group Member

Members of a task group

> Table number 1176. SQL name: `[COMPANY NAME$User Task Group Member$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$User Task Group Member]` in NAV (if that version has it).

**Primary key:** `User Task Group Code, User Security ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User Task Group Code` | Code | 20 | Task group code |
| `User Security ID` | Guid |  | Security ID (GUID) of the user |
| `User Name` | Code | 50 | Sign-in name of the user; FlowField, not in SQL, calculated from User |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User Task Group Code` | [`User Task Group`](#user-task-group) | Matches Code |
| `User Security ID` | [`User`](30-platform.md#user) | Matches User Security ID |

## User Login

First and last sign-in dates of users

> Table number 9008. SQL name: `[COMPANY NAME$User Login$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `User SID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User SID` | Guid |  | Security ID (GUID) of the user |
| `First Login Date` | Date |  | Date of the first sign-in |
| `Penultimate Login Date` | DateTime |  | Date of the sign-in before the last one |
| `Last Login Date` | DateTime |  | Date last signed in |

## User Plan

License plans of users

> Table number 9005. SQL name: `[User Plan$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Plan ID, User Security ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User Security ID` | Guid |  | Security ID (GUID) of the user |
| `Plan ID` | Guid |  | License plan ID |
| `User Name` | Code | 50 | Sign-in name of the user; FlowField, not in SQL, calculated from User |
| `User Full Name` | Text | 80 | Full name of the user; FlowField, not in SQL, calculated from User |
| `Plan Name` | Text | 50 | License plan name; FlowField, not in SQL, calculated from Plan |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User Security ID` | [`User`](30-platform.md#user) | Matches User Security ID |
| `Plan ID` | [`Plan`](#plan) | Matches Plan ID |

## Plan

License plans

> Table number 9004. SQL name: `[Plan$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Plan ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Plan ID` | Guid |  | License plan ID |
| `Name` | Text | 50 | Name shown for the record |
| `Role Center ID` | Integer |  | Default role center number |

## Default Permission Set In Plan

Default permission sets of a license plan

> Table number 9019. SQL name: `[Default Permission Set In Plan$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Plan ID, Role ID, Scope, App ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Plan ID` | Guid |  | License plan ID |
| `Role ID` | Code | 20 | Permission set code |
| `Role Name` | Text | 30 | Name of the permission set; FlowField, not in SQL, calculated from Aggregate Permission Set |
| `App ID` | Guid |  | GUID of the app (extension) |
| `App Name` | Text | 250 | App name; FlowField, not in SQL, calculated from Published Application |
| `Scope` | Option |  | Scope of the permission set (0 System, 1 Tenant) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Plan ID` | [`Plan`](#plan) | Matches Plan ID |

## Custom Permission Set In Plan

Permission sets the company added to a license plan

> Table number 9018. SQL name: `[Custom Permission Set In Plan$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Integer |  | Running number that identifies the entry |
| `Plan ID` | Guid |  | License plan ID |
| `Role ID` | Code | 20 | Permission set code |
| `Role Name` | Text | 30 | Name of the permission set; FlowField, not in SQL, calculated from Aggregate Permission Set |
| `App ID` | Guid |  | GUID of the app (extension) |
| `App Name` | Text | 250 | App name; FlowField, not in SQL, calculated from Published Application |
| `Scope` | Option |  | Scope of the permission set (0 System, 1 Tenant) |
| `Company Name` | Text | 30 | Name of the company the record belongs to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Plan ID` | [`Plan`](#plan) | Matches Plan ID |
| `Company Name` | [`Company`](30-platform.md#company) | Matches Name |

## Security Group

Microsoft Entra or Windows groups with permissions

> Table number 9020. SQL name: `[Security Group$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Group User SID` | Guid |  | GUID of the user who represents the group |
| `AAD Group ID` | Text | 80 | Microsoft Entra group ID; FlowField, not in SQL, calculated from User Property |
| `Windows Group ID` | Text | 119 | Windows group ID; FlowField, not in SQL, calculated from User |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Group User SID` | [`User`](30-platform.md#user) | Matches User Security ID |

## Experience Tier Setup

Experience level of the company (Essentials, Premium)

> Table number 9176. SQL name: `[Experience Tier Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[Experience Tier Setup]` in NAV (if that version has it).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Company Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Company Name` | Text | 30 | Name of the company the record belongs to |
| `Basic` | Boolean |  | Basic experience |
| `Essential` | Boolean |  | Essentials experience |
| `Premium` | Boolean |  | Premium experience |
| `Preview` | Boolean |  | Preview features are on |
| `Advanced` | Boolean |  | Advanced experience |
| `Custom` | Boolean |  | Custom experience |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Company Name` | [`Company`](30-platform.md#company) | Matches Name |

## Cue Setup

Color thresholds of role center cues

> Table number 9701. SQL name: `[COMPANY NAME$Cue Setup$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `User Name, Table ID, Field No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User Name` | Code | 50 | Sign-in name of the user |
| `Table ID` | Integer |  | Number of the table referred to |
| `Field No.` | Integer |  | Number of the field in its table |
| `Field Name` | Text | 80 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Low Range Style` | Enum |  | Color of the low range (0 None, 7 Favorable, 8 Unfavorable, 9 Ambiguous, 10 Subordinate) |
| `Threshold 1` | Decimal |  | First threshold |
| `Middle Range Style` | Enum |  | Color of the middle range (0 None, 7 Favorable, 8 Unfavorable, 9 Ambiguous, 10 Subordinate) |
| `Threshold 2` | Decimal |  | Second threshold |
| `High Range Style` | Enum |  | Color of the high range (0 None, 7 Favorable, 8 Unfavorable, 9 Ambiguous, 10 Subordinate) |
| `Table Name` | Text | 249 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Personalized` | Boolean |  | Personalized |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User Name` | [`User`](30-platform.md#user) | Matches User Name |

## Word Template

Word templates

> Table number 9988. SQL name: `[COMPANY NAME$Word Template$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 30 | Short code that identifies the record |
| `Name` | Text | 250 | Name shown for the record |
| `Table ID` | Integer |  | Number of the table referred to |
| `Template` | Media |  | Template it is based on |
| `Table Caption` | Text | 80 | Name of the table referred to; FlowField, not in SQL, calculated from Table Metadata |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Language Name` | Text | 80 | Language name; FlowField, not in SQL, calculated from Language |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Word Template Field

Fields of a Word template

> Table number 9989. SQL name: `[COMPANY NAME$Word Template Field$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Word Template Code, Table ID, Field Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Word Template Code` | Code | 30 | Word template that is used |
| `Table ID` | Integer |  | Number of the table referred to |
| `Field Name` | Text | 30 | Name of the field in its table |
| `Field No.` | Integer |  | Number of the field in its table |
| `Exclude` | Boolean |  | Exclude from the merge |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Word Template Code` | [`Word Template`](#word-template) | Matches Code |

## Word Templates Table

Tables Word templates can be created for

> Table number 9987. SQL name: `[COMPANY NAME$Word Templates Table$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Table ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Caption` | Text | 80 | Name of the table referred to; FlowField, not in SQL, calculated from Table Metadata |

## Word Templates Related Table

Related tables of a Word template

> Table number 9990. SQL name: `[COMPANY NAME$Word Templates Related Table$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Code, Related Table ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 30 | Short code that identifies the record |
| `Table ID` | Integer |  | Number of the table referred to |
| `Related Table ID` | Integer |  | Number of the related table |
| `Related Table Caption` | Text | 249 | Name of the related table; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Field No.` | Integer |  | Number of the field in its table |
| `Field Caption` | Text | 80 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Related Table Code` | Code | 5 | Prefix of the related table |
| `Source Record ID` | Guid |  | SystemId of the source record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`Word Template`](#word-template) | Matches Code |

## Excel Template Storage

Excel template files for financial statements

> Table number 880. SQL name: `[COMPANY NAME$Excel Template Storage$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Excel Template Storage]` in NAV (if that version has it).

**Primary key:** `TemplateName`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TemplateName` | Text | 250 | Template name |
| `TemplateFile` | Blob |  | Template file |
| `TemplateFileName` | Text | 250 | Name of the template file |

## Translation

Translations of text fields in records

> Table number 3712. SQL name: `[COMPANY NAME$Translation$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Language ID, System ID, Field ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Language ID` | Integer |  | Language number (Windows LCID; Turkish is 1055) |
| `System ID` | Guid |  | SystemId of the related record |
| `Table ID` | Integer |  | Number of the table referred to |
| `Field ID` | Integer |  | Number of the field in its table |
| `Value` | Text | 2048 | Stored value |
| `Language Name` | Text | 50 | Language name; FlowField, not in SQL, calculated from Language |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Language ID` | [`Language`](20-genel.md#language) | Matches Windows Language ID |

## Object Translation

Translations of the names of objects such as reports

> Table number 377. SQL name: `[Object Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[Object Translation]` in NAV (if that version has it).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Object Type, Object ID, Language ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Object Type` | Option |  | Type of the object to open (0 blank, 1 Table, 2 Form, 3 Report, 4 blank, 5 Codeunit, 6 XMLPort, 7 MenuSuite, 8 Page) |
| `Object ID` | Integer |  | Number of the object to open |
| `Language ID` | Integer |  | Language number (Windows LCID; Turkish is 1055) |
| `Language Name` | Text | 80 | Language name; FlowField, not in SQL, calculated from Windows Language |
| `Description` | Text | 250 | Text that describes the record |
| `Object Name` | Text | 30 | Object name; FlowField, not in SQL, calculated from AllObj |

## Recurrence Schedule

Recurrence schedules

> Table number 4690. SQL name: `[COMPANY NAME$Recurrence Schedule$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | Identification number |
| `Pattern` | Enum |  | Recurrence pattern (0 Daily, 1 Weekly, 2 Monthly, 3 Yearly) |
| `Recurs Every` | Integer |  | Repeats every so many units |
| `Monthly Pattern` | Enum |  | Monthly recurrence pattern (0 Specific Day, 1 By Weekday) |
| `Recurs on Day` | Integer |  | Day of the month |
| `Ordinal Recurrence No.` | Enum |  | Week of the month (0 First, 1 Second, 2 Third, 3 Fourth, 4 Last) |
| `Start Time` | Time |  | Time of day it starts |
| `Recurs on Monday` | Boolean |  | Repeats on Mondays |
| `Recurs on Tuesday` | Boolean |  | Repeats on Tuesdays |
| `Recurs on Wednesday` | Boolean |  | Repeats on Wednesdays |
| `Recurs on Thursday` | Boolean |  | Repeats on Thursdays |
| `Recurs on Friday` | Boolean |  | Repeats on Fridays |
| `Recurs on Saturday` | Boolean |  | Repeats on Saturdays |
| `Recurs on Sunday` | Boolean |  | Repeats on Sundays |
| `Weekday` | Enum |  | Day of the week (1 Monday, 2 Tuesday, 3 Wednesday, 4 Thursday, 5 Friday, 6 Saturday, 7 Sunday, 8 Day, 9 Weekday, 10 Weekend Day) |
| `Month` | Enum |  | Month (1 January, 2 February, 3 March, 4 April, 5 May, 6 June, 7 July, 8 August, 9 September, 10 October, 11 November, 12 December) |
| `Start Date` | Date |  | First day it is valid or takes place |
| `End Date` | Date |  | Last day it is valid or takes place |

## Retention Policy Log Entry

Log of the data retention job

> Table number 3905. SQL name: `[COMPANY NAME$Retention Policy Log Entry$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | BigInteger |  | Running number that identifies the entry |
| `Session Id` | Integer |  | Session number |
| `User Id` | Code | 50 | User the record belongs to or who created it; FlowField, not in SQL, calculated from User |
| `Category` | Enum |  | Log category (0 Retention Policy - Allowed Tables, 1 Retention Policy - Period, 2 Retention Policy - Setup, 3 Retention Policy - Apply, 10 Retention Policy - Schedule) |
| `Message Type` | Enum |  | Message type (0 Error, 1 Warning, 2 Information) |
| `Message` | Text | 2048 | Text of the message |

## Retention Policy Allowed Table

Tables that can have a retention policy

> Table number 3903. SQL name: `[COMPANY NAME$Retention Policy Allowed Table$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Table Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Id` | Integer |  | Number of the table referred to |
| `Default Date Field No.` | Integer |  | Number of the default date field |
| `Mandatory Min. Reten. Days` | Integer |  | Minimum retention period (days) |
| `Reten. Pol. Filtering ` | Enum |  | Filtering method (0 Default, 3999 Document Archive Filtering) |
| `Reten. Pol. Deleting` | Enum |  | Deletion method |
| `Truncate Allowed` | Boolean |  | The table can be truncated in one go |
| `Table Filters` | Blob |  | Table filters |

## Table Information Cache

Number of records and size of tables

> Table number 8700. SQL name: `[Table Information Cache$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Company Name, Table No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Company Name` | Text | 30 | Name of the company the record belongs to |
| `Table No.` | Integer |  | Number of the table referred to |
| `Table Name` | Text | 30 | Name of the table referred to |
| `No. of Records` | Integer |  | Number of records |
| `Record Size` | Decimal |  | Average record size (bytes) |
| `Size (KB)` | Integer |  | Total size (KB) |
| `Compression` | Option |  | Compression type (0 blank, 1 Row, 2 Page, 3 Columnstore, 4 Columnstore Archive) |
| `Data Size (KB)` | Integer |  | Data size (KB) |
| `Index Size (KB)` | Integer |  | Index size (KB) |
| `Last Period Data Size (KB)` | Integer |  | Data size in the previous period (KB) |
| `Growth %` | Decimal |  | Growth (%) |
| `Last Period No. of Records` | Integer |  | Number of records in the previous period |

## Upgrade Tags

Data conversions run during a version upgrade

> Table number 9999. SQL name: `[Upgrade Tags$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Tag, Company`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Tag` | Code | 250 | Upgrade tag |
| `Tag Timestamp` | DateTime |  | Time of the tag |
| `Company` | Code | 30 | Company |
| `Skipped Upgrade` | Boolean |  | Upgrade was skipped |

## OAuth 2.0 Setup

OAuth 2.0 connection settings

> Table number 1140. SQL name: `[COMPANY NAME$OAuth 2_0 Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$OAuth 2_0 Setup]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 250 | Text that describes the record |
| `Service URL` | Text | 250 | Service address |
| `Redirect URL` | Text | 250 | Redirect address |
| `Client ID` | Guid |  | Storage key of the client ID |
| `Client Secret` | Guid |  | Storage key of the client secret |
| `Access Token` | Guid |  | Storage key of the access token |
| `Refresh Token` | Guid |  | Storage key of the refresh token |
| `Authorization URL Path` | Text | 250 | Path of the authorization URL |
| `Access Token URL Path` | Text | 250 | Path of the access token URL |
| `Refresh Token URL Path` | Text | 250 | Path of the refresh token URL |
| `Scope` | Text | 250 | Scope of the requested access |
| `Authorization Response Type` | Text | 250 | Authorization response type |
| `Status` | Option |  | Stage the record is in (0 blank, 1 Enabled, 2 Disabled, 3 Connected, 4 Error) |
| `Token DataScope` | Option |  | Data scope of the token (0 Module, 1 User, 2 Company, 3 UserAndCompany) |
| `Activity Log ID` | Integer |  | Transaction log number |
| `Daily Limit` | Integer |  | Daily request limit |
| `Daily Count` | Integer |  | Number of requests today |
| `Latest Datetime` | DateTime |  | Time of the last request |
| `Access Token Due DateTime` | DateTime |  | Time the access token expires |
| `Feature GUID` | Guid |  | GUID of the feature |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Code Challenge Method` | Enum |  | Code challenge method (0 blank, 1 S256) |
| `Code Verifier` | Guid |  | Storage ID of the code verifier |
| `Use Nonce` | Boolean |  | Use a one-time value (nonce) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Data Privacy Records

Personal data collected for a privacy request

> Table number 1181. SQL name: `[COMPANY NAME$Data Privacy Records$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Privacy Records]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Table No.` | Integer |  | Number of the table referred to |
| `Table Name` | Text | 30 | Name of the table referred to; FlowField, not in SQL, calculated from Field |
| `Field No.` | Integer |  | Number of the field in its table |
| `Field Name` | Text | 30 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Field DataType` | Text | 20 | Data type of the field |
| `Field Value` | Text | 250 | Value of the field |

## Persistent Blob

Stored file contents

> Table number 4151. SQL name: `[COMPANY NAME$Persistent Blob$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | BigInteger |  | Primary key (the table has a single row, the value is blank) |
| `Blob` | Blob |  | Content |

## File Scenario

Storage account used for each file scenario

> Table number 9454. SQL name: `[COMPANY NAME$File Scenario$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

**Primary key:** `Scenario`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Scenario` | Enum |  | Scenario |
| `Connector` | Enum |  | Extension that makes the connection |
| `Account Id` | Guid |  | ID of the file account |
