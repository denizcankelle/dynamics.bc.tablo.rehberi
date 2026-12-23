# CRM and Relationship Management

[← Home](../README.md) · [Türkçe](../../moduller/16-crm.md) · 57 tables

| Table | Description |
|---|---|
| [`Contact`](#contact) | Contact card for persons and companies (CRM) |
| [`Contact Business Relation`](#contact-business-relation) | Link between a contact and a customer, vendor, bank or employee |
| [`Business Relation`](#business-relation) | Business relation types |
| [`Contact Alt. Address`](#contact-alt-address) | Alternative addresses of contacts |
| [`Contact Industry Group`](#contact-industry-group) | Industry groups of contacts |
| [`Industry Group`](#industry-group) | Industry group definitions |
| [`Contact Job Responsibility`](#contact-job-responsibility) | Job responsibilities of contacts |
| [`Job Responsibility`](#job-responsibility) | Definitions of job responsibilities |
| [`Contact Mailing Group`](#contact-mailing-group) | Mailing groups of contacts |
| [`Mailing Group`](#mailing-group) | Mailing group definitions |
| [`Contact Web Source`](#contact-web-source) | Web sources for contacts |
| [`Web Source`](#web-source) | Web source definitions |
| [`Contact Profile Answer`](#contact-profile-answer) | Profile answers of contacts |
| [`Profile Questionnaire Header`](#profile-questionnaire-header) | Profile questionnaire headers |
| [`Profile Questionnaire Line`](#profile-questionnaire-line) | Questions and answers of profile questionnaires |
| [`Organizational Level`](#organizational-level) | Organizational levels |
| [`Salutation`](#salutation) | Salutations |
| [`Salutation Formula`](#salutation-formula) | Salutation formulas |
| [`Interaction Log Entry`](#interaction-log-entry) | Logged interactions (calls, emails, meetings) |
| [`Interaction Template`](#interaction-template) | Interaction templates |
| [`Interaction Group`](#interaction-group) | Interaction groups |
| [`Attachment`](#attachment) | CRM attachments |
| [`Campaign`](#campaign) | Campaigns |
| [`Campaign Entry`](#campaign-entry) | Campaign entries |
| [`Campaign Status`](#campaign-status) | Campaign statuses |
| [`Campaign Target Group`](#campaign-target-group) | Target group of a campaign |
| [`Opportunity`](#opportunity) | Sales opportunities |
| [`Opportunity Entry`](#opportunity-entry) | Stage history of opportunities |
| [`Sales Cycle`](#sales-cycle) | Sales cycles |
| [`Sales Cycle Stage`](#sales-cycle-stage) | Stages of a sales cycle |
| [`Close Opportunity Code`](#close-opportunity-code) | Reasons for closing opportunities |
| [`Segment Header`](#segment-header) | Segment headers |
| [`Segment Line`](#segment-line) | Contacts in a segment |
| [`To-do`](#to-do) | To-dos |
| [`Attendee`](#attendee) | Meeting attendees |
| [`Activity`](#activity) | Activity definitions (sets of interactions and to-dos) |
| [`Activity Step`](#activity-step) | Steps of activities |
| [`Team`](#team) | Sales teams |
| [`Team Salesperson`](#team-salesperson) | Salespeople in each team |
| [`Salesperson/Purchaser`](#salespersonpurchaser) | Salespeople and purchasers |
| [`Rlshp. Mgt. Comment Line`](#rlshp-mgt-comment-line) | CRM comments |
| [`Marketing Setup`](#marketing-setup) | Marketing setup (single row) |
| [`Contact Alt. Addr. Date Range`](#contact-alt-addr-date-range) | Validity dates of a contact's alternative address |
| [`Contact Duplicate`](#contact-duplicate) | Contacts that may be duplicates |
| [`Cont. Duplicate Search String`](#cont-duplicate-search-string) | Texts used when searching for duplicate contacts |
| [`Duplicate Search String Setup`](#duplicate-search-string-setup) | Fields used when searching for duplicate contacts |
| [`Rating`](#rating) | Points given to answers in profile ratings |
| [`Inter. Log Entry Comment Line`](#inter-log-entry-comment-line) | Comments on logged interactions |
| [`Interaction Tmpl. Language`](#interaction-tmpl-language) | Attachments of an interaction template by language |
| [`Interaction Template Setup`](#interaction-template-setup) | Interaction templates by document type (single row) |
| [`Segment Criteria Line`](#segment-criteria-line) | Criteria that build a segment |
| [`Saved Segment Criteria`](#saved-segment-criteria) | Saved segment criteria |
| [`Saved Segment Criteria Line`](#saved-segment-criteria-line) | Lines of saved segment criteria |
| [`Segment Interaction Language`](#segment-interaction-language) | Attachments of a segment interaction by language |
| [`Segment History`](#segment-history) | History of additions to and removals from a segment |
| [`Logged Segment`](#logged-segment) | Segments logged as interactions |
| [`To-do Interaction Language`](#to-do-interaction-language) | Attachments of the to-do by language |

## Contact

Contact card for persons and companies (CRM)

> Table number 5050. SQL name: `[COMPANY NAME$Contact$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contact]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number of the contact card |
| `Name` | Text | 100 | Name shown for the record |
| `Search Name` | Code | 100 | Alternative name used when searching |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Phone No.` | Text | 30 | Phone |
| `Telex No.` | Text | 20 | Telex number (old field) |
| `Territory Code` | Code | 10 | Sales territory it belongs to |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Registration Number` | Text | 50 | Official registration number of the company |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Rlshp. Mgt. Comment Line |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Last Date Modified` | Date |  | Date last changed |
| `Fax No.` | Text | 30 | Fax |
| `Telex Answer Back` | Text | 20 | Telex answer back code |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Image` | Media |  | Image (media) |
| `Privacy Blocked` | Boolean |  | Blocked for privacy reasons |
| `Minor` | Boolean |  | Is a minor |
| `Parental Consent Received` | Boolean |  | Parental consent received |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Type` | Enum |  | Kind of record (0 Company, 1 Person) |
| `Company No.` | Code | 20 | Contact number of the company the person belongs to |
| `Company Name` | Text | 100 | Name of the company the record belongs to |
| `Lookup Contact No.` | Code | 20 | Contact number used in the search |
| `First Name` | Text | 30 | Name shown for the record |
| `Middle Name` | Text | 30 | Middle name |
| `Surname` | Text | 30 | Family name |
| `Job Title` | Text | 30 | Position of the person in the company |
| `Initials` | Text | 30 | Initials |
| `Extension No.` | Text | 30 | Phone extension |
| `Mobile Phone No.` | Text | 30 | Mobile phone |
| `Pager` | Text | 30 | Pager |
| `Organizational Level Code` | Code | 10 | Organizational level code |
| `Exclude from Segment` | Boolean |  | Exclude from segments |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Next Task Date` | Date |  | Date of the next to-do; FlowField, not in SQL, calculated from To-do |
| `Last Date Attempted` | Date |  | Date of the last attempt to reach the contact; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Date of Last Interaction` | Date |  | Date of the last interaction; FlowField, not in SQL, calculated from Interaction Log Entry |
| `No. of Job Responsibilities` | Integer |  | Number of job responsibilities; FlowField, not in SQL, calculated from Contact Job Responsibility |
| `No. of Industry Groups` | Integer |  | Number of industry groups; FlowField, not in SQL, calculated from Contact Industry Group |
| `No. of Business Relations` | Integer |  | Number of business relations; FlowField, not in SQL, calculated from Contact Business Relation |
| `No. of Mailing Groups` | Integer |  | Number of mailing groups; FlowField, not in SQL, calculated from Contact Mailing Group |
| `External ID` | Code | 20 | External number |
| `No. of Interactions` | Integer |  | Number of interactions; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Cost (LCY)` | Decimal |  | Cost, in local currency; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Duration (Min.)` | Decimal |  | Duration (minutes); FlowField, not in SQL, calculated from Interaction Log Entry |
| `No. of Opportunities` | Integer |  | Number of opportunities; FlowField, not in SQL, calculated from Opportunity Entry |
| `Estimated Value (LCY)` | Decimal |  | Estimated value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Calcd. Current Value (LCY)` | Decimal |  | Calculated current value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Opportunity Entry Exists` | Boolean |  | Has opportunities; FlowField, not in SQL, calculated from Opportunity Entry |
| `Task Entry Exists` | Boolean |  | Has to-dos; FlowField, not in SQL, calculated from To-do |
| `Salesperson Filter` | Code | 20 | Filter on salespeople; FlowFilter, not in SQL |
| `Campaign Filter` | Code | 20 | Filter on campaigns; FlowFilter, not in SQL |
| `Contact Business Relation` | Enum |  | Business relation (0 blank, 1 Customer, 2 Vendor, 3 Bank Account, 4 Employee, 100 None, 101 Other, 102 Multiple) |
| `Action Taken Filter` | Enum |  | Filter on action taken (0 blank, 1 Next, 2 Previous, 3 Updated, 4 Jumped, 5 Won, 6 Lost); FlowFilter, not in SQL |
| `Sales Cycle Filter` | Code | 10 | Filter on sales cycles; FlowFilter, not in SQL |
| `Sales Cycle Stage Filter` | Integer |  | Filter on sales cycle stages; FlowFilter, not in SQL |
| `Probability % Filter` | Decimal |  | Filter on probability (%); FlowFilter, not in SQL |
| `Completed % Filter` | Decimal |  | Filter on completion (%); FlowFilter, not in SQL |
| `Estimated Value Filter` | Decimal |  | Filter on estimated value; FlowFilter, not in SQL |
| `Calcd. Current Value Filter` | Decimal |  | Filter on the calculated current value; FlowFilter, not in SQL |
| `Chances of Success % Filter` | Decimal |  | Filter on the chance of success (%); FlowFilter, not in SQL |
| `Task Status Filter` | Enum |  | Filter on task status (0 Not Started, 1 In Progress, 2 Completed, 3 Waiting, 4 Postponed); FlowFilter, not in SQL |
| `Task Closed Filter` | Boolean |  | Filter on closed to-dos; FlowFilter, not in SQL |
| `Priority Filter` | Option |  | Filter on priority (0 Low, 1 Normal, 2 High); FlowFilter, not in SQL |
| `Team Filter` | Code | 10 | Filter on teams; FlowFilter, not in SQL |
| `Close Opportunity Filter` | Code | 10 | Filter on close opportunity codes; FlowFilter, not in SQL |
| `Correspondence Type` | Enum |  | Correspondence type (0 blank, 1 Hard Copy, 2 Email) |
| `Salutation Code` | Code | 10 | Salutation code |
| `Search E-Mail` | Code | 80 | Email used in the search |
| `Last Time Modified` | Time |  | Time last changed |
| `E-Mail 2` | Text | 80 | Second email address |
| `Job Responsibility Filter` | Code | 10 | Filter on job responsibilities; FlowFilter, not in SQL |
| `Xrm Id` | Guid |  | GUID of the Dataverse (CRM) record |
| `Cust. Subscription Contracts` | Integer |  | Number of customer subscription contracts; FlowField, not in SQL, calculated from Customer Subscription Contract; added by Subscription Billing |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Territory Code` | [`Territory`](20-genel.md#territory) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Company No.` | [`Contact`](#contact) | Matches No. |
| `Company Name` | [`Contact`](#contact) | Matches Name |
| `Lookup Contact No.` | [`Contact`](#contact) | Matches No. |
| `Organizational Level Code` | [`Organizational Level`](#organizational-level) | Matches Code |
| `Salutation Code` | [`Salutation`](#salutation) | Matches Code |

## Contact Business Relation

Link between a contact and a customer, vendor, bank or employee

> Table number 5054. SQL name: `[COMPANY NAME$Contact Business Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contact Business Relation]` in NAV (if that version has it).

> The link between a customer and a contact is made here: `Link to Table` = 1 and `No.` = customer number.

**Primary key:** `Contact No., Business Relation Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contact No.` | Code | 20 | Number of the contact card |
| `Business Relation Code` | Code | 10 | Business relation code |
| `Link to Table` | Enum |  | Table it is linked to (0 blank, 1 Customer, 2 Vendor, 3 Bank Account, 4 Employee) |
| `No.` | Code | 20 | Number that identifies the record |
| `Business Relation Description` | Text | 100 | Description of the business relation; FlowField, not in SQL, calculated from Business Relation |
| `Contact Name` | Text | 100 | Name of the contact person; FlowField, not in SQL, calculated from Contact |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `Business Relation Code` | [`Business Relation`](#business-relation) | Matches Code |
| `No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Link to Table = Customer |
| `No.` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Link to Table = Vendor |
| `No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Link to Table = Bank Account |
| `No.` | [`Employee`](14-insan-kaynaklari.md#employee) | Matches No.; when Link to Table = Employee |

## Business Relation

Business relation types

> Table number 5053. SQL name: `[COMPANY NAME$Business Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Business Relation]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `No. of Contacts` | Integer |  | Number of contacts; FlowField, not in SQL, calculated from Contact Business Relation |

## Contact Alt. Address

Alternative addresses of contacts

> Table number 5051. SQL name: `[COMPANY NAME$Contact Alt_ Address$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contact Alt_ Address]` in NAV (if that version has it).

**Primary key:** `Contact No., Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contact No.` | Code | 20 | Number of the contact card |
| `Code` | Code | 10 | Short code that identifies the record |
| `Company Name` | Text | 100 | Name of the company the record belongs to |
| `Company Name 2` | Text | 50 | Second line of the company name |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Phone No.` | Text | 30 | Phone |
| `Telex No.` | Text | 20 | Telex number (old field) |
| `Extension No.` | Text | 30 | Phone extension |
| `Mobile Phone No.` | Text | 30 | Mobile phone |
| `Pager` | Text | 30 | Pager |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `Fax No.` | Text | 30 | Fax |
| `Telex Answer Back` | Text | 20 | Telex answer back code |
| `Last Date Modified` | Date |  | Date last changed |
| `Search E-Mail` | Code | 80 | Email used in the search |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |

## Contact Industry Group

Industry groups of contacts

> Table number 5058. SQL name: `[COMPANY NAME$Contact Industry Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contact Industry Group]` in NAV (if that version has it).

**Primary key:** `Contact No., Industry Group Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contact No.` | Code | 20 | Number of the contact card |
| `Industry Group Code` | Code | 10 | Industry group code |
| `Industry Group Description` | Text | 100 | Description of the industry group; FlowField, not in SQL, calculated from Industry Group |
| `Contact Name` | Text | 100 | Name of the contact person; FlowField, not in SQL, calculated from Contact |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `Industry Group Code` | [`Industry Group`](#industry-group) | Matches Code |

## Industry Group

Industry group definitions

> Table number 5057. SQL name: `[COMPANY NAME$Industry Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Industry Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `No. of Contacts` | Integer |  | Number of contacts; FlowField, not in SQL, calculated from Contact Industry Group |

## Contact Job Responsibility

Job responsibilities of contacts

> Table number 5067. SQL name: `[COMPANY NAME$Contact Job Responsibility$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contact Job Responsibility]` in NAV (if that version has it).

**Primary key:** `Contact No., Job Responsibility Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contact No.` | Code | 20 | Number of the contact card |
| `Job Responsibility Code` | Code | 10 | Job responsibility code |
| `Job Responsibility Description` | Text | 100 | Description of the job responsibility; FlowField, not in SQL, calculated from Job Responsibility |
| `Contact Name` | Text | 100 | Name of the contact person; FlowField, not in SQL, calculated from Contact |
| `Contact Company Name` | Text | 100 | Company of the contact; FlowField, not in SQL, calculated from Contact |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `Job Responsibility Code` | [`Job Responsibility`](#job-responsibility) | Matches Code |

## Job Responsibility

Definitions of job responsibilities

> Table number 5066. SQL name: `[COMPANY NAME$Job Responsibility$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Job Responsibility]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `No. of Contacts` | Integer |  | Number of contacts; FlowField, not in SQL, calculated from Contact Job Responsibility |

## Contact Mailing Group

Mailing groups of contacts

> Table number 5056. SQL name: `[COMPANY NAME$Contact Mailing Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contact Mailing Group]` in NAV (if that version has it).

**Primary key:** `Contact No., Mailing Group Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contact No.` | Code | 20 | Number of the contact card |
| `Mailing Group Code` | Code | 10 | Mailing group code |
| `Contact Name` | Text | 100 | Name of the contact person; FlowField, not in SQL, calculated from Contact |
| `Contact Company Name` | Text | 100 | Company of the contact; FlowField, not in SQL, calculated from Contact |
| `Mailing Group Description` | Text | 100 | Description of the mailing group; FlowField, not in SQL, calculated from Mailing Group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `Mailing Group Code` | [`Mailing Group`](#mailing-group) | Matches Code |

## Mailing Group

Mailing group definitions

> Table number 5055. SQL name: `[COMPANY NAME$Mailing Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Mailing Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `No. of Contacts` | Integer |  | Number of contacts; FlowField, not in SQL, calculated from Contact Mailing Group |

## Contact Web Source

Web sources for contacts

> Table number 5060. SQL name: `[COMPANY NAME$Contact Web Source$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contact Web Source]` in NAV (if that version has it).

**Primary key:** `Contact No., Web Source Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contact No.` | Code | 20 | Number of the contact card |
| `Web Source Code` | Code | 10 | Web source code |
| `Search Word` | Text | 30 | Term to find |
| `Web Source Description` | Text | 100 | Description of the web source; FlowField, not in SQL, calculated from Web Source |
| `Contact Name` | Text | 100 | Name of the contact person; FlowField, not in SQL, calculated from Contact |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `Web Source Code` | [`Web Source`](#web-source) | Matches Code |

## Web Source

Web source definitions

> Table number 5059. SQL name: `[COMPANY NAME$Web Source$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Web Source]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `URL` | Text | 250 | Web address |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Rlshp. Mgt. Comment Line |

## Contact Profile Answer

Profile answers of contacts

> Table number 5089. SQL name: `[COMPANY NAME$Contact Profile Answer$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contact Profile Answer]` in NAV (if that version has it).

**Primary key:** `Contact No., Profile Questionnaire Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contact No.` | Code | 20 | Number of the contact card |
| `Contact Company No.` | Code | 20 | Number of the contact's company |
| `Profile Questionnaire Code` | Code | 20 | Profile questionnaire code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Answer` | Text | 250 | Answer; FlowField, not in SQL, calculated from Profile Questionnaire Line |
| `Contact Company Name` | Text | 100 | Company of the contact; FlowField, not in SQL, calculated from Contact |
| `Contact Name` | Text | 100 | Name of the contact person; FlowField, not in SQL, calculated from Contact |
| `Profile Questionnaire Priority` | Enum |  | Priority of the profile questionnaire (0 Very Low, 1 Low, 2 Normal, 3 High, 4 Very High) |
| `Answer Priority` | Enum |  | Priority of the answer (0 Very Low (Hidden), 1 Low, 2 Normal, 3 High, 4 Very High) |
| `Last Date Updated` | Date |  | Date last updated |
| `Questions Answered (%)` | Decimal |  | Questions answered (%) |
| `Profile Questionnaire Value` | Text | 250 | Value of the profile questionnaire |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `Contact Company No.` | [`Contact`](#contact) | Matches No. |
| `Profile Questionnaire Code` | [`Profile Questionnaire Header`](#profile-questionnaire-header) | Matches Code |
| `Line No.` | [`Profile Questionnaire Line`](#profile-questionnaire-line) | Matches Line No.; Profile Questionnaire Code = Profile Questionnaire Code |

## Profile Questionnaire Header

Profile questionnaire headers

> Table number 5087. SQL name: `[COMPANY NAME$Profile Questionnaire Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Profile Questionnaire Header]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 250 | Text that describes the record |
| `Contact Type` | Enum |  | Contact type (0 blank, 1 Companies, 2 People) |
| `Business Relation Code` | Code | 10 | Business relation code |
| `Priority` | Enum |  | Order of importance (0 Very Low, 1 Low, 2 Normal, 3 High, 4 Very High) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Business Relation Code` | [`Business Relation`](#business-relation) | Matches Code |

## Profile Questionnaire Line

Questions and answers of profile questionnaires

> Table number 5088. SQL name: `[COMPANY NAME$Profile Questionnaire Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Profile Questionnaire Line]` in NAV (if that version has it).

**Primary key:** `Profile Questionnaire Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Profile Questionnaire Code` | Code | 20 | Profile questionnaire code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 Question, 1 Answer) |
| `Description` | Text | 250 | Text that describes the record |
| `Multiple Answers` | Boolean |  | Multiple answers |
| `Auto Contact Classification` | Boolean |  | Automatic classification |
| `Customer Class. Field` | Enum |  | Field used to classify customers (0 blank, 1 Sales (LCY), 2 Profit (LCY), 3 Sales Frequency (Invoices/Year), 4 Avg. Invoice Amount (LCY), 5 Discount (%), 6 Avg. Overdue (Day)) |
| `Vendor Class. Field` | Enum |  | Field used to classify vendors (0 blank, 1 Purchase (LCY), 2 Purchase Frequency (Invoices/Year), 3 Avg. Ticket Size (LCY), 4 Discount (%), 5 Avg. Overdue (Day)) |
| `Contact Class. Field` | Enum |  | Field used to classify contacts (0 blank, 1 Interaction Quantity, 2 Interaction Frequency (No./Year), 3 Avg. Interaction Cost (LCY), 4 Avg. Interaction Duration (Min.), 5 Opportunity Won (%), 6 Rating) |
| `Starting Date Formula` | DateFormula |  | Starting date formula |
| `Ending Date Formula` | DateFormula |  | Ending date formula |
| `Classification Method` | Option |  | Classification method (0 blank, 1 Defined Value, 2 Percentage of Value, 3 Percentage of Contacts) |
| `Sorting Method` | Option |  | Sorting method (0 blank, 1 Descending, 2 Ascending) |
| `From Value` | Decimal |  | From value |
| `To Value` | Decimal |  | To value |
| `No. of Contacts` | Integer |  | Number of contacts; FlowField, not in SQL, calculated from Contact Profile Answer |
| `Priority` | Enum |  | Order of importance (0 Very Low (Hidden), 1 Low, 2 Normal, 3 High, 4 Very High) |
| `No. of Decimals` | Integer |  | Number of decimal places |
| `Min. % Questions Answered` | Decimal |  | Minimum share of questions to answer (%) |
| `Wizard Step` | Option |  | Step the wizard is on |
| `Interval Option` | Option |  | Range option (0 Minimum, 1 Maximum, 2 Interval) |
| `Answer Option` | Option |  | Answer option (0 HighLow, 1 ABC, 2 Custom) |
| `Answer Description` | Text | 250 | Answer description |
| `Wizard From Value` | Decimal |  | Wizard: lower value |
| `Wizard To Value` | Decimal |  | Wizard: upper value |
| `Wizard From Line No.` | Integer |  | Wizard: starting line number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Profile Questionnaire Code` | [`Profile Questionnaire Header`](#profile-questionnaire-header) | Matches Code |

## Organizational Level

Organizational levels

> Table number 5070. SQL name: `[COMPANY NAME$Organizational Level$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Organizational Level]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Salutation

Salutations

> Table number 5068. SQL name: `[COMPANY NAME$Salutation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Salutation]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Salutation Formula

Salutation formulas

> Table number 5069. SQL name: `[COMPANY NAME$Salutation Formula$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Salutation Formula]` in NAV (if that version has it).

**Primary key:** `Salutation Code, Language Code, Salutation Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Salutation Code` | Code | 10 | Salutation code |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Salutation Type` | Enum |  | Salutation type (0 Formal, 1 Informal) |
| `Salutation` | Text | 50 | Salutation |
| `Name 1` | Enum |  | First name field (0 blank, 1 Job Title, 2 First Name, 3 Middle Name, 4 Surname, 5 Initials, 6 Company Name) |
| `Name 2` | Enum |  | Second name field (0 blank, 1 Job Title, 2 First Name, 3 Middle Name, 4 Surname, 5 Initials, 6 Company Name) |
| `Name 3` | Enum |  | Third name field (0 blank, 1 Job Title, 2 First Name, 3 Middle Name, 4 Surname, 5 Initials, 6 Company Name) |
| `Name 4` | Enum |  | Fourth name field (0 blank, 1 Job Title, 2 First Name, 3 Middle Name, 4 Surname, 5 Initials, 6 Company Name) |
| `Name 5` | Enum |  | Fifth name field (0 blank, 1 Job Title, 2 First Name, 3 Middle Name, 4 Surname, 5 Initials, 6 Company Name) |
| `Contact No. Filter` | Code | 20 | Filter on contact number; FlowFilter, not in SQL |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Salutation Code` | [`Salutation`](#salutation) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Interaction Log Entry

Logged interactions (calls, emails, meetings)

> Table number 5065. SQL name: `[COMPANY NAME$Interaction Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Interaction Log Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Contact No.` | Code | 20 | Number of the contact card |
| `Contact Company No.` | Code | 20 | Number of the contact's company |
| `Date` | Date |  | Date of the record |
| `Description` | Text | 100 | Text that describes the record |
| `Information Flow` | Option |  | Direction of the information flow (0 blank, 1 Outbound, 2 Inbound) |
| `Initiated By` | Option |  | Initiating party (0 blank, 1 Us, 2 Them) |
| `Attachment No.` | Integer |  | Attachment linked to the record |
| `Cost (LCY)` | Decimal |  | Cost, in local currency |
| `Duration (Min.)` | Decimal |  | Duration (minutes) |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Interaction Group Code` | Code | 10 | Interaction group code |
| `Interaction Template Code` | Code | 10 | Template used to log the interaction |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Campaign Entry No.` | Integer |  | Campaign entry number |
| `Campaign Response` | Boolean |  | Response to the campaign |
| `Campaign Target` | Boolean |  | Campaign target |
| `Segment No.` | Code | 20 | Segment of contacts it belongs to |
| `Evaluation` | Enum |  | Assessment (0 blank, 1 Very Positive, 2 Positive, 3 Neutral, 4 Negative, 5 Very Negative) |
| `Time of Interaction` | Time |  | Time of the interaction |
| `Attempt Failed` | Boolean |  | Could not be reached |
| `To-do No.` | Code | 20 | To-do number |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Delivery Status` | Enum |  | Certificate of supply status (0 blank, 1 In Progress, 2 Error) |
| `Canceled` | Boolean |  | The document has been canceled |
| `Correspondence Type` | Enum |  | Correspondence type (0 blank, 1 Hard Copy, 2 Email) |
| `Contact Alt. Address Code` | Code | 10 | Alternative address code of the contact |
| `Logged Segment Entry No.` | Integer |  | Number of the logged segment |
| `Document Type` | Enum |  | Type of document the record belongs to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Version No.` | Integer |  | Number of the archived version |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Contact Via` | Text | 80 | Communication method |
| `Send Word Docs. as Attmt.` | Boolean |  | Send the Word document as an attachment |
| `Interaction Language Code` | Code | 10 | Language code of the interaction |
| `E-Mail Logged` | Boolean |  | Email has been logged |
| `Subject` | Text | 100 | Subject line of the message |
| `Contact Name` | Text | 100 | Name of the contact person; FlowField, not in SQL, calculated from Contact |
| `Contact Company Name` | Text | 100 | Company of the contact; FlowField, not in SQL, calculated from Contact |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Inter. Log Entry Comment Line |
| `Opportunity No.` | Code | 20 | Sales opportunity it is linked to |
| `Postponed` | Boolean |  | Postponed |
| `Word Template Code` | Code | 30 | Word template that is used |
| `Merged` | Boolean |  | Merged |
| `Modified Word Template` | Integer |  | Modified Word template |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `Contact Company No.` | [`Contact`](#contact) | Matches No. |
| `Attachment No.` | [`Attachment`](#attachment) | Matches No. |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Interaction Group Code` | [`Interaction Group`](#interaction-group) | Matches Code |
| `Interaction Template Code` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Campaign No.` | [`Campaign`](#campaign) | Matches No. |
| `Campaign Entry No.` | [`Campaign Entry`](#campaign-entry) | Matches Entry No.; Campaign No. = Campaign No. |
| `To-do No.` | [`To-do`](#to-do) | Matches No. |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Matches Code |
| `Contact Alt. Address Code` | [`Contact Alt. Address`](#contact-alt-address) | Matches Code; Contact No. = Contact No. |
| `Logged Segment Entry No.` | [`Logged Segment`](#logged-segment) | Matches Entry No. |
| `Interaction Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Opportunity No.` | [`Opportunity`](#opportunity) | Matches No. |

## Interaction Template

Interaction templates

> Table number 5064. SQL name: `[COMPANY NAME$Interaction Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Interaction Template]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Interaction Group Code` | Code | 10 | Interaction group code |
| `Description` | Text | 100 | Text that describes the record |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Unit Duration (Min.)` | Decimal |  | Time per unit (minutes) |
| `Information Flow` | Option |  | Direction of the information flow (0 blank, 1 Outbound, 2 Inbound) |
| `Initiated By` | Option |  | Initiating party (0 blank, 1 Us, 2 Them) |
| `Attachment No.` | Integer |  | Attachment linked to the record; FlowField, not in SQL, calculated from Interaction Tmpl. Language |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Campaign Target` | Boolean |  | Campaign target |
| `Campaign Response` | Boolean |  | Response to the campaign |
| `Correspondence Type (Default)` | Enum |  | Default correspondence type (0 blank, 1 Hard Copy, 2 Email) |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `No. of Interactions` | Integer |  | Number of interactions; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Cost (LCY)` | Decimal |  | Cost, in local currency; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Duration (Min.)` | Decimal |  | Duration (minutes); FlowField, not in SQL, calculated from Interaction Log Entry |
| `Language Code (Default)` | Code | 10 | Default language code |
| `Wizard Action` | Enum |  | Wizard action (0 blank, 1 Open, 2 Import, 3 Merge) |
| `Ignore Contact Corres. Type` | Boolean |  | Ignore the contact's correspondence type |
| `Word Template Code` | Code | 30 | Word template that is used |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Interaction Group Code` | [`Interaction Group`](#interaction-group) | Matches Code |
| `Campaign No.` | [`Campaign`](#campaign) | Matches No. |
| `Language Code (Default)` | [`Interaction Tmpl. Language`](#interaction-tmpl-language) | Matches Language Code; Interaction Template Code = Code |
| `Word Template Code` | [`Word Template`](21-sistem.md#word-template) | Matches Code |

## Interaction Group

Interaction groups

> Table number 5063. SQL name: `[COMPANY NAME$Interaction Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Interaction Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `No. of Interactions` | Integer |  | Number of interactions; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Cost (LCY)` | Decimal |  | Cost, in local currency; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Duration (Min.)` | Decimal |  | Duration (minutes); FlowField, not in SQL, calculated from Interaction Log Entry |

## Attachment

CRM attachments

> Table number 5062. SQL name: `[COMPANY NAME$Attachment$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Attachment]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `Attachment File` | Blob |  | Attachment file |
| `Storage Type` | Enum |  | Storage type (0 Embedded, 1 Disk File, 2 Exchange Storage) |
| `Storage Pointer` | Text | 250 | Storage location |
| `File Extension` | Text | 250 | File name extension |
| `Read Only` | Boolean |  | Read-only |
| `Last Date Modified` | Date |  | Date last changed |
| `Last Time Modified` | Time |  | Time last changed |
| `Merge Source` | Blob |  | Merge source |
| `Email Message ID` | Blob |  | Email message number |
| `Email Entry ID` | Blob |  | Email entry number |
| `Email Message Checksum` | Integer |  | Email checksum value |
| `Email Message Url` | Blob |  | Email link |

## Campaign

Campaigns

> Table number 5071. SQL name: `[COMPANY NAME$Campaign$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Campaign]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Marketing campaign it is linked to |
| `Description` | Text | 100 | Text that describes the record |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Rlshp. Mgt. Comment Line |
| `Last Date Modified` | Date |  | Date last changed |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Status Code` | Code | 10 | Code that shows the stage or result |
| `Target Contacts Contacted` | Integer |  | Number of target contacts reached; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Contacts Responded` | Integer |  | Number of people who responded; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Duration (Min.)` | Decimal |  | Duration (minutes); FlowField, not in SQL, calculated from Interaction Log Entry |
| `Cost (LCY)` | Decimal |  | Cost, in local currency; FlowField, not in SQL, calculated from Interaction Log Entry |
| `No. of Opportunities` | Integer |  | Number of opportunities; FlowField, not in SQL, calculated from Opportunity Entry |
| `Estimated Value (LCY)` | Decimal |  | Estimated value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Calcd. Current Value (LCY)` | Decimal |  | Calculated current value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Action Taken Filter` | Enum |  | Filter on action taken (0 blank, 1 Next, 2 Previous, 3 Updated, 4 Jumped, 5 Won, 6 Lost); FlowFilter, not in SQL |
| `Sales Cycle Filter` | Code | 10 | Filter on sales cycles; FlowFilter, not in SQL |
| `Sales Cycle Stage Filter` | Integer |  | Filter on sales cycle stages; FlowFilter, not in SQL |
| `Probability % Filter` | Decimal |  | Filter on probability (%); FlowFilter, not in SQL |
| `Completed % Filter` | Decimal |  | Filter on completion (%); FlowFilter, not in SQL |
| `Contact Filter` | Code | 20 | Filter on contacts; FlowFilter, not in SQL |
| `Contact Company Filter` | Code | 20 | Filter on the contact's company; FlowFilter, not in SQL |
| `Estimated Value Filter` | Decimal |  | Filter on estimated value; FlowFilter, not in SQL |
| `Calcd. Current Value Filter` | Decimal |  | Filter on the calculated current value; FlowFilter, not in SQL |
| `Chances of Success % Filter` | Decimal |  | Filter on the chance of success (%); FlowFilter, not in SQL |
| `Task Status Filter` | Enum |  | Filter on task status (0 Not Started, 1 In Progress, 2 Completed, 3 Waiting, 4 Postponed); FlowFilter, not in SQL |
| `Task Closed Filter` | Boolean |  | Filter on closed to-dos; FlowFilter, not in SQL |
| `Priority Filter` | Option |  | Filter on priority (0 Low, 1 Normal, 2 High); FlowFilter, not in SQL |
| `Team Filter` | Code | 10 | Filter on teams; FlowFilter, not in SQL |
| `Salesperson Filter` | Code | 20 | Filter on salespeople; FlowFilter, not in SQL |
| `Opportunity Entry Exists` | Boolean |  | Has opportunities; FlowField, not in SQL, calculated from Opportunity Entry |
| `Task Entry Exists` | Boolean |  | Has to-dos; FlowField, not in SQL, calculated from To-do |
| `Close Opportunity Filter` | Code | 10 | Filter on close opportunity codes; FlowFilter, not in SQL |
| `Activated` | Boolean |  | Activated; FlowField, not in SQL, calculated from Campaign Target Group |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Status Code` | [`Campaign Status`](#campaign-status) | Matches Code |

## Campaign Entry

Campaign entries

> Table number 5072. SQL name: `[COMPANY NAME$Campaign Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Campaign Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Description` | Text | 100 | Text that describes the record |
| `Date` | Date |  | Date of the record |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Segment No.` | Code | 20 | Segment of contacts it belongs to |
| `Canceled` | Boolean |  | The document has been canceled |
| `No. of Interactions` | Integer |  | Number of interactions; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Cost (LCY)` | Decimal |  | Cost, in local currency; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Duration (Min.)` | Decimal |  | Duration (minutes); FlowField, not in SQL, calculated from Interaction Log Entry |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Register No.` | Integer |  | Register number |
| `Document Type` | Enum |  | Type of document the record belongs to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Campaign No.` | [`Campaign`](#campaign) | Matches No. |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Segment No.` | [`Segment Header`](#segment-header) | Matches No. |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Matches Code |
| `Register No.` | [`Logged Segment`](#logged-segment) | Matches Entry No. |

## Campaign Status

Campaign statuses

> Table number 5073. SQL name: `[COMPANY NAME$Campaign Status$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Campaign Status]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Campaign Target Group

Target group of a campaign

> Table number 7030. SQL name: `[COMPANY NAME$Campaign Target Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Campaign Target Group]` in NAV (if that version has it).

**Primary key:** `Type, No., Campaign No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Option |  | Kind of record (0 Customer, 1 Contact) |
| `No.` | Code | 20 | Number that identifies the record |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Customer`](02-musteri.md#customer) | Matches No.; when Type = Customer |
| `No.` | [`Contact`](#contact) | Matches No.; when Type = Contact |
| `Campaign No.` | [`Campaign`](#campaign) | Matches No. |

## Opportunity

Sales opportunities

> Table number 5092. SQL name: `[COMPANY NAME$Opportunity$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Opportunity]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Sales opportunity it is linked to |
| `Description` | Text | 100 | Text that describes the record |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Contact No.` | Code | 20 | Number of the contact card |
| `Contact Company No.` | Code | 20 | Number of the contact's company |
| `Sales Cycle Code` | Code | 10 | Sales cycle code |
| `Sales Document No.` | Code | 20 | Sales document number |
| `Creation Date` | Date |  | Date created |
| `Status` | Enum |  | Stage the record is in (0 Not Started, 1 In Progress, 2 Won, 3 Lost) |
| `Priority` | Enum |  | Order of importance (0 Low, 1 Normal, 2 High) |
| `Closed` | Boolean |  | No longer open for processing |
| `Date Closed` | Date |  | Closing date |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Rlshp. Mgt. Comment Line |
| `Current Sales Cycle Stage` | Integer |  | Current sales cycle stage; FlowField, not in SQL, calculated from Opportunity Entry |
| `Estimated Value (LCY)` | Decimal |  | Estimated value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Probability %` | Decimal |  | Probability (%); FlowField, not in SQL, calculated from Opportunity Entry |
| `Calcd. Current Value (LCY)` | Decimal |  | Calculated current value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Chances of Success %` | Decimal |  | Chance of success (%); FlowField, not in SQL, calculated from Opportunity Entry |
| `Completed %` | Decimal |  | Completion (%); FlowField, not in SQL, calculated from Opportunity Entry |
| `Contact Name` | Text | 100 | Name of the contact person; FlowField, not in SQL, calculated from Contact |
| `Contact Company Name` | Text | 100 | Company of the contact; FlowField, not in SQL, calculated from Contact |
| `Salesperson Name` | Text | 50 | Salesperson name; FlowField, not in SQL, calculated from Salesperson/Purchaser |
| `Campaign Description` | Text | 100 | Campaign description; FlowField, not in SQL, calculated from Campaign |
| `Segment No.` | Code | 20 | Segment of contacts it belongs to |
| `Estimated Closing Date` | Date |  | Estimated closing date; FlowField, not in SQL, calculated from Opportunity Entry |
| `Sales Document Type` | Enum |  | Sales document type (0 blank, 1 Quote, 2 Order, 3 Posted Invoice) |
| `No. of Interactions` | Integer |  | Number of interactions; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Wizard Step` | Option |  | Step the wizard is on |
| `Activate First Stage` | Boolean |  | Activate the first stage |
| `Segment Description` | Text | 100 | Segment description |
| `Wizard Estimated Value (LCY)` | Decimal |  | Wizard: estimated value, in local currency |
| `Wizard Chances of Success %` | Decimal |  | Wizard: chance of success (%) |
| `Wizard Estimated Closing Date` | Date |  | Wizard: estimated closing date |
| `Wizard Contact Name` | Text | 100 | Wizard: contact name |
| `Wizard Campaign Description` | Text | 100 | Wizard: campaign description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Matches Code |
| `Campaign No.` | [`Campaign`](#campaign) | Matches No. |
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `Contact Company No.` | [`Contact`](#contact) | Matches No. |
| `Sales Cycle Code` | [`Sales Cycle`](#sales-cycle) | Matches Code |
| `Sales Document No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No.; Sell-to Contact No. = Contact No.; when Sales Document Type = Quote |
| `Sales Document No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | Matches No.; Sell-to Contact No. = Contact No.; when Sales Document Type = Posted Invoice |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Segment No.` | [`Segment Header`](#segment-header) | Matches No. |

## Opportunity Entry

Stage history of opportunities

> Table number 5093. SQL name: `[COMPANY NAME$Opportunity Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Opportunity Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Opportunity No.` | Code | 20 | Sales opportunity it is linked to |
| `Sales Cycle Code` | Code | 10 | Sales cycle code |
| `Sales Cycle Stage` | Integer |  | Sales cycle stage |
| `Contact No.` | Code | 20 | Number of the contact card |
| `Contact Company No.` | Code | 20 | Number of the contact's company |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Date of Change` | Date |  | Date of the change |
| `Active` | Boolean |  | In use at the moment |
| `Date Closed` | Date |  | Closing date |
| `Days Open` | Decimal |  | Number of days open |
| `Action Taken` | Enum |  | Action taken (0 blank, 1 Next, 2 Previous, 3 Updated, 4 Jumped, 5 Won, 6 Lost) |
| `Estimated Value (LCY)` | Decimal |  | Estimated value, in local currency |
| `Calcd. Current Value (LCY)` | Decimal |  | Calculated current value, in local currency |
| `Completed %` | Decimal |  | Completion (%) |
| `Chances of Success %` | Decimal |  | Chance of success (%) |
| `Probability %` | Decimal |  | Probability (%) |
| `Close Opportunity Code` | Code | 10 | Close opportunity code |
| `Previous Sales Cycle Stage` | Integer |  | Previous sales cycle stage |
| `Estimated Close Date` | Date |  | Estimated closing date |
| `Wizard Step` | Option |  | Step the wizard is on |
| `Cancel Old To Do` | Boolean |  | Cancel the old to-do |
| `Action Type` | Option |  | Type of transaction or action (0 blank, 1 First, 2 Next, 3 Previous, 4 Skip, 5 Update, 6 Jump) |
| `Sales Cycle Stage Description` | Text | 100 | Description of the sales cycle stage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Opportunity No.` | [`Opportunity`](#opportunity) | Matches No. |
| `Sales Cycle Code` | [`Sales Cycle`](#sales-cycle) | Matches Code |
| `Sales Cycle Stage` | [`Sales Cycle Stage`](#sales-cycle-stage) | Matches Stage; Sales Cycle Code = Sales Cycle Code |
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `Contact Company No.` | [`Contact`](#contact) | Matches No. |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Matches Code |
| `Campaign No.` | [`Campaign`](#campaign) | Matches No. |
| `Close Opportunity Code` | [`Close Opportunity Code`](#close-opportunity-code) | Matches Code; when Action Taken = Won |
| `Previous Sales Cycle Stage` | [`Sales Cycle Stage`](#sales-cycle-stage) | Matches Stage; Sales Cycle Code = Sales Cycle Code |

## Sales Cycle

Sales cycles

> Table number 5090. SQL name: `[COMPANY NAME$Sales Cycle$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Cycle]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Probability Calculation` | Option |  | Method for calculating the probability (0 Multiply, 1 Add, 2 Chances of Success %, 3 Completed %) |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `No. of Opportunities` | Integer |  | Number of opportunities; FlowField, not in SQL, calculated from Opportunity Entry |
| `Estimated Value (LCY)` | Decimal |  | Estimated value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Calcd. Current Value (LCY)` | Decimal |  | Calculated current value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Rlshp. Mgt. Comment Line |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |

## Sales Cycle Stage

Stages of a sales cycle

> Table number 5091. SQL name: `[COMPANY NAME$Sales Cycle Stage$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Sales Cycle Stage]` in NAV (if that version has it).

**Primary key:** `Sales Cycle Code, Stage`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Sales Cycle Code` | Code | 10 | Sales cycle code |
| `Stage` | Integer |  | Stage number |
| `Description` | Text | 100 | Text that describes the record |
| `Completed %` | Decimal |  | Completion (%) |
| `Activity Code` | Code | 10 | Activity code |
| `Quote Required` | Boolean |  | Quote is mandatory |
| `Allow Skip` | Boolean |  | Skipping is allowed |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Rlshp. Mgt. Comment Line |
| `No. of Opportunities` | Integer |  | Number of opportunities; FlowField, not in SQL, calculated from Opportunity Entry |
| `Estimated Value (LCY)` | Decimal |  | Estimated value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Calcd. Current Value (LCY)` | Decimal |  | Calculated current value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Average No. of Days` | Decimal |  | Average number of days; FlowField, not in SQL, calculated from Opportunity Entry |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Date Formula` | DateFormula |  | Date formula |
| `Chances of Success %` | Decimal |  | Chance of success (%) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sales Cycle Code` | [`Sales Cycle`](#sales-cycle) | Matches Code |
| `Activity Code` | [`Activity`](#activity) | Matches Code |

## Close Opportunity Code

Reasons for closing opportunities

> Table number 5094. SQL name: `[COMPANY NAME$Close Opportunity Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Close Opportunity Code]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `No. of Opportunities` | Integer |  | Number of opportunities; FlowField, not in SQL, calculated from Opportunity Entry |
| `Type` | Option |  | Kind of record (0 Won, 1 Lost) |

## Segment Header

Segment headers

> Table number 5076. SQL name: `[COMPANY NAME$Segment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Segment Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Correspondence Type (Default)` | Enum |  | Default correspondence type (0 blank, 1 Hard Copy, 2 Email) |
| `Interaction Template Code` | Code | 10 | Template used to log the interaction |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Unit Duration (Min.)` | Decimal |  | Time per unit (minutes) |
| `Attachment No.` | Integer |  | Attachment linked to the record; FlowField, not in SQL, calculated from Segment Interaction Language |
| `Date` | Date |  | Date of the record |
| `Campaign Target` | Boolean |  | Campaign target |
| `Information Flow` | Option |  | Direction of the information flow (0 blank, 1 Outbound, 2 Inbound) |
| `Initiated By` | Option |  | Initiating party (0 blank, 1 Us, 2 Them) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Campaign Response` | Boolean |  | Response to the campaign |
| `No. of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Segment Line |
| `Cost (LCY)` | Decimal |  | Cost, in local currency; FlowField, not in SQL, calculated from Segment Line |
| `Duration (Min.)` | Decimal |  | Duration (minutes); FlowField, not in SQL, calculated from Segment Line |
| `Language Code (Default)` | Code | 10 | Default language code |
| `Interaction Group Code` | Code | 10 | Interaction group code |
| `No. of Criteria Actions` | Integer |  | Number of criteria actions; FlowField, not in SQL, calculated from Segment Criteria Line |
| `Send Word Docs. as Attmt.` | Boolean |  | Send the Word document as an attachment |
| `Ignore Contact Corres. Type` | Boolean |  | Ignore the contact's correspondence type |
| `Subject (Default)` | Text | 100 | Default subject |
| `Campaign Description` | Text | 100 | Campaign description; FlowField, not in SQL, calculated from Campaign |
| `Word Template Code` | Code | 30 | Word template that is used |
| `Modified Word Template` | Integer |  | Modified Word template; FlowField, not in SQL, calculated from Segment Interaction Language |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Campaign No.` | [`Campaign`](#campaign) | Matches No. |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Matches Code |
| `Interaction Template Code` | [`Interaction Template`](#interaction-template) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Language Code (Default)` | [`Language`](20-genel.md#language) | Matches Code |
| `Interaction Group Code` | [`Interaction Group`](#interaction-group) | Matches Code |
| `Word Template Code` | [`Word Template`](21-sistem.md#word-template) | Matches Code |

## Segment Line

Contacts in a segment

> Table number 5077. SQL name: `[COMPANY NAME$Segment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Segment Line]` in NAV (if that version has it).

**Primary key:** `Segment No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Segment No.` | Code | 20 | Segment of contacts it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Contact No.` | Code | 20 | Number of the contact card |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Correspondence Type` | Enum |  | Correspondence type (0 blank, 1 Hard Copy, 2 Email) |
| `Interaction Template Code` | Code | 10 | Template used to log the interaction |
| `Cost (LCY)` | Decimal |  | Cost, in local currency |
| `Duration (Min.)` | Decimal |  | Duration (minutes) |
| `Attachment No.` | Integer |  | Attachment linked to the record |
| `Campaign Response` | Boolean |  | Response to the campaign |
| `Contact Name` | Text | 100 | Name of the contact person; FlowField, not in SQL, calculated from Contact |
| `Information Flow` | Option |  | Direction of the information flow (0 blank, 1 Outbound, 2 Inbound) |
| `Initiated By` | Option |  | Initiating party (0 blank, 1 Us, 2 Them) |
| `Contact Alt. Address Code` | Code | 10 | Alternative address code of the contact |
| `Evaluation` | Enum |  | Assessment (0 blank, 1 Very Positive, 2 Positive, 3 Neutral, 4 Negative, 5 Very Negative) |
| `Campaign Target` | Boolean |  | Campaign target |
| `Contact Company Name` | Text | 100 | Company of the contact; FlowField, not in SQL, calculated from Contact |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Description` | Text | 100 | Text that describes the record |
| `Date` | Date |  | Date of the record |
| `Time of Interaction` | Time |  | Time of the interaction |
| `Attempt Failed` | Boolean |  | Could not be reached |
| `To-do No.` | Code | 20 | To-do number |
| `Contact Company No.` | Code | 20 | Number of the contact's company |
| `Campaign Entry No.` | Integer |  | Campaign entry number |
| `Interaction Group Code` | Code | 10 | Interaction group code |
| `Document Type` | Enum |  | Type of document the record belongs to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Send Word Doc. As Attmt.` | Boolean |  | Send the Word document as an attachment |
| `Contact Via` | Text | 80 | Communication method |
| `Version No.` | Integer |  | Number of the archived version |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Subject` | Text | 100 | Subject line of the message |
| `Opportunity No.` | Code | 20 | Sales opportunity it is linked to |
| `Contact Phone No.` | Text | 30 | Phone of the contact; FlowField, not in SQL, calculated from Contact |
| `Contact Mobile Phone No.` | Text | 30 | Mobile phone of the contact; FlowField, not in SQL, calculated from Contact |
| `Contact Email` | Text | 80 | Email of the contact; FlowField, not in SQL, calculated from Contact |
| `Word Template Code` | Code | 30 | Word template that is used |
| `Merged` | Boolean |  | Merged |
| `Wizard Step` | Enum |  | Step the wizard is on |
| `Wizard Contact Name` | Text | 100 | Wizard: contact name |
| `Opportunity Description` | Text | 100 | Opportunity description |
| `Campaign Description` | Text | 100 | Campaign description |
| `Interaction Successful` | Boolean |  | Interaction was successful |
| `Dial Contact` | Boolean |  | Call the contact |
| `Mail Contact` | Boolean |  | Send mail to the person |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Segment No.` | [`Segment Header`](#segment-header) | Matches No. |
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `Campaign No.` | [`Campaign`](#campaign) | Matches No. |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Matches Code |
| `Interaction Template Code` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Attachment No.` | [`Attachment`](#attachment) | Matches No. |
| `Contact Alt. Address Code` | [`Contact Alt. Address`](#contact-alt-address) | Matches Code; Contact No. = Contact No. |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `To-do No.` | [`To-do`](#to-do) | Matches No. |
| `Contact Company No.` | [`Contact`](#contact) | Matches No. |
| `Campaign Entry No.` | [`Campaign Entry`](#campaign-entry) | Matches Entry No. |
| `Interaction Group Code` | [`Interaction Group`](#interaction-group) | Matches Code |
| `Opportunity No.` | [`Opportunity`](#opportunity) | Matches No. |
| `Word Template Code` | [`Word Template`](21-sistem.md#word-template) | Matches Code |

## To-do

To-dos

> Table number 5080. SQL name: `[COMPANY NAME$To-do$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$To-do]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Team Code` | Code | 10 | Team code |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Campaign No.` | Code | 20 | Marketing campaign it is linked to |
| `Contact No.` | Code | 20 | Number of the contact card |
| `Opportunity No.` | Code | 20 | Sales opportunity it is linked to |
| `Segment No.` | Code | 20 | Segment of contacts it belongs to |
| `Type` | Enum |  | Kind of record (0 blank, 1 Meeting, 2 Phone Call) |
| `Date` | Date |  | Date of the record |
| `Status` | Enum |  | Stage the record is in (0 Not Started, 1 In Progress, 2 Completed, 3 Waiting, 4 Postponed) |
| `Priority` | Option |  | Order of importance (0 Low, 1 Normal, 2 High) |
| `Description` | Text | 100 | Text that describes the record |
| `Closed` | Boolean |  | No longer open for processing |
| `Date Closed` | Date |  | Closing date |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Rlshp. Mgt. Comment Line |
| `Canceled` | Boolean |  | The document has been canceled |
| `Contact Name` | Text | 100 | Name of the contact person; FlowField, not in SQL, calculated from Contact |
| `Team Name` | Text | 50 | Team name; FlowField, not in SQL, calculated from Team |
| `Salesperson Name` | Text | 50 | Salesperson name; FlowField, not in SQL, calculated from Salesperson/Purchaser |
| `Campaign Description` | Text | 100 | Campaign description; FlowField, not in SQL, calculated from Campaign |
| `Contact Company No.` | Code | 20 | Number of the contact's company |
| `Contact Company Name` | Text | 100 | Company of the contact; FlowField, not in SQL, calculated from Contact |
| `Recurring` | Boolean |  | Recurring or duplicate |
| `Recurring Date Interval` | DateFormula |  | Recurrence interval |
| `Calc. Due Date From` | Option |  | Date the due date is calculated from (0 blank, 1 Due Date, 2 Closing Date) |
| `Opportunity Description` | Text | 100 | Opportunity description; FlowField, not in SQL, calculated from Opportunity |
| `Start Time` | Time |  | Time of day it starts |
| `Duration` | Duration |  | Duration |
| `Opportunity Entry No.` | Integer |  | Number of the opportunity entry |
| `Last Date Modified` | Date |  | Date last changed |
| `Last Time Modified` | Time |  | Time last changed |
| `All Day Event` | Boolean |  | All-day event |
| `Location` | Text | 100 | Location |
| `Organizer To-do No.` | Code | 20 | To-do number of the organizer |
| `Interaction Template Code` | Code | 10 | Template used to log the interaction |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Attachment No.` | Integer |  | Attachment linked to the record |
| `Subject` | Text | 100 | Subject line of the message |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `Unit Duration (Min.)` | Decimal |  | Time per unit (minutes) |
| `No. of Attendees` | Integer |  | Number of attendees; FlowField, not in SQL, calculated from Attendee |
| `Attendees Accepted No.` | Integer |  | Number of attendees who accepted; FlowField, not in SQL, calculated from Attendee |
| `System To-do Type` | Option |  | System to-do type (0 Organizer, 1 Salesperson Attendee, 2 Contact Attendee, 3 Team) |
| `Completed By` | Code | 20 | Completed by |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Ending Time` | Time |  | Time of day it ends |
| `Wizard Step` | Option |  | Step the wizard is on |
| `Team To-do` | Boolean |  | Team to-do |
| `Send on finish` | Boolean |  | Send when finished |
| `Segment Description` | Text | 100 | Segment description |
| `Team Meeting Organizer` | Code | 20 | Organizer of the team meeting |
| `Activity Code` | Code | 10 | Activity code |
| `Wizard Contact Name` | Text | 100 | Wizard: contact name |
| `Wizard Campaign Description` | Text | 100 | Wizard: campaign description |
| `Wizard Opportunity Description` | Text | 100 | Wizard: opportunity description |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Team Code` | [`Team`](#team) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Matches Code |
| `Campaign No.` | [`Campaign`](#campaign) | Matches No. |
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `Opportunity No.` | [`Opportunity`](#opportunity) | Matches No. |
| `Segment No.` | [`Segment Header`](#segment-header) | Matches No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Contact Company No.` | [`Contact`](#contact) | Matches No. |
| `Opportunity Entry No.` | [`Opportunity Entry`](#opportunity-entry) | Matches Entry No. |
| `Organizer To-do No.` | [`To-do`](#to-do) | Matches No. |
| `Interaction Template Code` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Completed By` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Matches Code |
| `Activity Code` | [`Activity`](#activity) | Matches Code |

## Attendee

Meeting attendees

> Table number 5199. SQL name: `[COMPANY NAME$Attendee$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Attendee]` in NAV (if that version has it).

**Primary key:** `To-do No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `To-do No.` | Code | 20 | To-do number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Attendance Type` | Option |  | Attendance type (0 Required, 1 Optional, 2 To-do Organizer) |
| `Attendee Type` | Option |  | Participant type (0 Contact, 1 Salesperson) |
| `Attendee No.` | Code | 20 | Attendee or participant number |
| `Attendee Name` | Text | 100 | Attendee name |
| `Send Invitation` | Boolean |  | Send an invitation |
| `Invitation Response Type` | Option |  | Response to the invitation (0 None, 1 Accepted, 2 Declined, 3 Tentative) |
| `Invitation Sent` | Boolean |  | Invitation was sent |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `To-do No.` | [`To-do`](#to-do) | Matches No. |
| `Attendee No.` | [`Contact`](#contact) | Matches No.; No. = Attendee No.; when Attendee Type = Contact |
| `Attendee No.` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Matches Code; Code = Attendee No.; when Attendee Type = Salesperson |

## Activity

Activity definitions (sets of interactions and to-dos)

> Table number 5081. SQL name: `[COMPANY NAME$Activity$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Activity]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Activity Step

Steps of activities

> Table number 5082. SQL name: `[COMPANY NAME$Activity Step$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Activity Step]` in NAV (if that version has it).

**Primary key:** `Activity Code, Step No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Activity Code` | Code | 10 | Activity code |
| `Step No.` | Integer |  | Step number |
| `Type` | Enum |  | Kind of record (0 blank, 1 Meeting, 2 Phone Call) |
| `Description` | Text | 100 | Text that describes the record |
| `Priority` | Option |  | Order of importance (0 Low, 1 Normal, 2 High) |
| `Date Formula` | DateFormula |  | Date formula |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Activity Code` | [`Activity`](#activity) | Matches Code |

## Team

Sales teams

> Table number 5083. SQL name: `[COMPANY NAME$Team$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Team]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Next Task Date` | Date |  | Date of the next to-do; FlowField, not in SQL, calculated from To-do |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Contact Filter` | Code | 20 | Filter on contacts; FlowFilter, not in SQL |
| `Contact Company Filter` | Code | 20 | Filter on the contact's company; FlowFilter, not in SQL |
| `Task Status Filter` | Enum |  | Filter on task status (0 Not Started, 1 In Progress, 2 Completed, 3 Waiting, 4 Postponed); FlowFilter, not in SQL |
| `Task Closed Filter` | Boolean |  | Filter on closed to-dos; FlowFilter, not in SQL |
| `Priority Filter` | Option |  | Filter on priority (0 Low, 1 Normal, 2 High); FlowFilter, not in SQL |
| `Salesperson Filter` | Code | 20 | Filter on salespeople; FlowFilter, not in SQL |
| `Campaign Filter` | Code | 20 | Filter on campaigns; FlowFilter, not in SQL |
| `Task Entry Exists` | Boolean |  | Has to-dos; FlowField, not in SQL, calculated from To-do |

## Team Salesperson

Salespeople in each team

> Table number 5084. SQL name: `[COMPANY NAME$Team Salesperson$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Team Salesperson]` in NAV (if that version has it).

**Primary key:** `Team Code, Salesperson Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Team Code` | Code | 10 | Team code |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Team Name` | Text | 50 | Team name; FlowField, not in SQL, calculated from Team |
| `Salesperson Name` | Text | 50 | Salesperson name; FlowField, not in SQL, calculated from Salesperson/Purchaser |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Team Code` | [`Team`](#team) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Matches Code |

## Salesperson/Purchaser

Salespeople and purchasers

> Table number 13. SQL name: `[COMPANY NAME$Salesperson_Purchaser$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Salesperson_Purchaser]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 50 | Name shown for the record |
| `Commission %` | Decimal |  | Commission (%) |
| `Image` | Media |  | Image (media) |
| `Privacy Blocked` | Boolean |  | Blocked for privacy reasons |
| `Coupled to Dataverse` | Boolean |  | Coupled to Dataverse; FlowField, not in SQL, calculated from CRM Integration Record |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `E-Mail` | Text | 80 | Email address |
| `Phone No.` | Text | 30 | Phone |
| `Next Task Date` | Date |  | Date of the next to-do; FlowField, not in SQL, calculated from To-do |
| `No. of Opportunities` | Integer |  | Number of opportunities; FlowField, not in SQL, calculated from Opportunity Entry |
| `Estimated Value (LCY)` | Decimal |  | Estimated value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Calcd. Current Value (LCY)` | Decimal |  | Calculated current value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `No. of Interactions` | Integer |  | Number of interactions; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Cost (LCY)` | Decimal |  | Cost, in local currency; FlowField, not in SQL, calculated from Interaction Log Entry |
| `Duration (Min.)` | Decimal |  | Duration (minutes); FlowField, not in SQL, calculated from Interaction Log Entry |
| `Job Title` | Text | 30 | Position of the person in the company |
| `Action Taken Filter` | Enum |  | Filter on action taken (0 blank, 1 Next, 2 Previous, 3 Updated, 4 Jumped, 5 Won, 6 Lost); FlowFilter, not in SQL |
| `Sales Cycle Filter` | Code | 10 | Filter on sales cycles; FlowFilter, not in SQL |
| `Sales Cycle Stage Filter` | Integer |  | Filter on sales cycle stages; FlowFilter, not in SQL |
| `Probability % Filter` | Decimal |  | Filter on probability (%); FlowFilter, not in SQL |
| `Completed % Filter` | Decimal |  | Filter on completion (%); FlowFilter, not in SQL |
| `Avg. Estimated Value (LCY)` | Decimal |  | Average estimated value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Avg.Calcd. Current Value (LCY)` | Decimal |  | Average calculated current value, in local currency; FlowField, not in SQL, calculated from Opportunity Entry |
| `Contact Filter` | Code | 20 | Filter on contacts; FlowFilter, not in SQL |
| `Contact Company Filter` | Code | 20 | Filter on the contact's company; FlowFilter, not in SQL |
| `Campaign Filter` | Code | 20 | Filter on campaigns; FlowFilter, not in SQL |
| `Estimated Value Filter` | Decimal |  | Filter on estimated value; FlowFilter, not in SQL |
| `Calcd. Current Value Filter` | Decimal |  | Filter on the calculated current value; FlowFilter, not in SQL |
| `Chances of Success % Filter` | Decimal |  | Filter on the chance of success (%); FlowFilter, not in SQL |
| `Task Status Filter` | Enum |  | Filter on task status (0 Not Started, 1 In Progress, 2 Completed, 3 Waiting, 4 Postponed); FlowFilter, not in SQL |
| `Closed Task Filter` | Boolean |  | Filter on closed to-dos; FlowFilter, not in SQL |
| `Priority Filter` | Option |  | Filter on priority (0 Low, 1 Normal, 2 High); FlowFilter, not in SQL |
| `Team Filter` | Code | 10 | Filter on teams; FlowFilter, not in SQL |
| `Opportunity Entry Exists` | Boolean |  | Has opportunities; FlowField, not in SQL, calculated from Opportunity Entry |
| `Task Entry Exists` | Boolean |  | Has to-dos; FlowField, not in SQL, calculated from To-do |
| `Close Opportunity Filter` | Code | 10 | Filter on close opportunity codes; FlowFilter, not in SQL |
| `Search E-Mail` | Code | 80 | Email used in the search |
| `E-Mail 2` | Text | 80 | Second email address |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |

## Rlshp. Mgt. Comment Line

CRM comments

> Table number 5061. SQL name: `[COMPANY NAME$Rlshp_ Mgt_ Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Rlshp_ Mgt_ Comment Line]` in NAV (if that version has it).

**Primary key:** `Table Name, No., Sub No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table Name` | Enum |  | Name of the table referred to (0 Contact, 1 Campaign, 2 To-do, 3 Web Source, 4 Sales Cycle, 5 Sales Cycle Stage, 6 Opportunity) |
| `No.` | Code | 20 | Number that identifies the record |
| `Sub No.` | Integer |  | Subnumber |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |
| `Last Date Modified` | Date |  | Date last changed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Contact`](#contact) | Matches No.; when Table Name = Contact |
| `No.` | [`Campaign`](#campaign) | Matches No.; when Table Name = Campaign |
| `No.` | [`To-do`](#to-do) | Matches No.; when Table Name = To-do |
| `No.` | [`Web Source`](#web-source) | Matches Code; when Table Name = Web Source |
| `No.` | [`Sales Cycle`](#sales-cycle) | Matches Code; when Table Name = Sales Cycle |
| `No.` | [`Sales Cycle Stage`](#sales-cycle-stage) | Matches the key; when Table Name = Sales Cycle Stage |
| `No.` | [`Opportunity`](#opportunity) | Matches No.; when Table Name = Opportunity |
| `Sub No.` | [`Sales Cycle Stage`](#sales-cycle-stage) | Matches Stage; Sales Cycle Code = No.; when Table Name = Sales Cycle Stage |

## Marketing Setup

Marketing setup (single row)

> Table number 5079. SQL name: `[COMPANY NAME$Marketing Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Marketing Setup]` in NAV (if that version has it).

> Lists the 36 most prominent of the 38 fields in the table.

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Contact Nos.` | Code | 20 | Number series for contacts |
| `Campaign Nos.` | Code | 20 | Number series for campaigns |
| `Segment Nos.` | Code | 20 | Number series for segments |
| `To-do Nos.` | Code | 20 | Number series for to-dos |
| `Opportunity Nos.` | Code | 20 | Number series for opportunities |
| `Bus. Rel. Code for Customers` | Code | 10 | Business relation code for customers |
| `Bus. Rel. Code for Vendors` | Code | 10 | Business relation code for vendors |
| `Bus. Rel. Code for Bank Accs.` | Code | 10 | Business relation code for bank accounts |
| `Bus. Rel. Code for Employees` | Code | 10 | Business relation code for employees |
| `Inherit Salesperson Code` | Boolean |  | Take the salesperson from the company contact |
| `Inherit Territory Code` | Boolean |  | Take the territory from the company contact |
| `Inherit Country/Region Code` | Boolean |  | Take the country/region from the company contact |
| `Inherit Language Code` | Boolean |  | Take the language from the company contact |
| `Inherit Address Details` | Boolean |  | Take the address from the company contact |
| `Inherit Communication Details` | Boolean |  | Take the communication details from the company contact |
| `Default Salesperson Code` | Code | 20 | Default salesperson |
| `Default Territory Code` | Code | 10 | Default territory |
| `Default Country/Region Code` | Code | 10 | Default country/region |
| `Default Language Code` | Code | 10 | Default language |
| `Default Format Region` | Text | 80 | Default region for number and date formats |
| `Default Sales Cycle Code` | Code | 10 | Default sales cycle |
| `Attachment Storage Type` | Enum |  | How attachments are stored (0 Embedded, 1 Disk File) |
| `Attachment Storage Location` | Text | 250 | Where attachments are stored |
| `Autosearch for Duplicates` | Boolean |  | Search for duplicate contacts automatically |
| `Search Hit %` | Integer |  | Duplicate threshold (%) |
| `Maintain Dupl. Search Strings` | Boolean |  | Keep duplicate search texts up to date |
| `Mergefield Language ID` | Integer |  | Language number of the merge fields |
| `Def. Company Salutation Code` | Code | 10 | Default salutation code for companies |
| `Default Person Salutation Code` | Code | 10 | Default salutation code for persons |
| `Default Correspondence Type` | Enum |  | Default correspondence type (0 blank, 1 Hard Copy, 2 Email) |
| `Default To-do Date Calculation` | DateFormula |  | Default formula for the to-do date |
| `WebHook Run Notification As` | Guid |  | User who runs the webhook notification |
| `Cust. Template Company Code` | Code | 10 | Template for creating a customer from a company contact |
| `Cust. Template Person Code` | Code | 10 | Template for creating a customer from a contact |
| `Inherit Format Region` | Boolean |  | Take the format region from the company contact |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contact Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Campaign Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Segment Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `To-do Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Opportunity Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Bus. Rel. Code for Customers` | [`Business Relation`](#business-relation) | Matches Code |
| `Bus. Rel. Code for Vendors` | [`Business Relation`](#business-relation) | Matches Code |
| `Bus. Rel. Code for Bank Accs.` | [`Business Relation`](#business-relation) | Matches Code |
| `Bus. Rel. Code for Employees` | [`Business Relation`](#business-relation) | Matches Code |
| `Default Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Matches Code |
| `Default Territory Code` | [`Territory`](20-genel.md#territory) | Matches Code |
| `Default Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Default Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Default Sales Cycle Code` | [`Sales Cycle`](#sales-cycle) | Matches Code |
| `Def. Company Salutation Code` | [`Salutation`](#salutation) | Matches Code |
| `Default Person Salutation Code` | [`Salutation`](#salutation) | Matches Code |

## Contact Alt. Addr. Date Range

Validity dates of a contact's alternative address

> Table number 5052. SQL name: `[COMPANY NAME$Contact Alt_ Addr_ Date Range$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contact Alt_ Addr_ Date Range]` in NAV (if that version has it).

**Primary key:** `Contact No., Starting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contact No.` | Code | 20 | Number of the contact card |
| `Contact Alt. Address Code` | Code | 10 | Alternative address code of the contact |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `Contact Alt. Address Code` | [`Contact Alt. Address`](#contact-alt-address) | Matches Code; Contact No. = Contact No. |

## Contact Duplicate

Contacts that may be duplicates

> Table number 5085. SQL name: `[COMPANY NAME$Contact Duplicate$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contact Duplicate]` in NAV (if that version has it).

**Primary key:** `Contact No., Duplicate Contact No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contact No.` | Code | 20 | Number of the contact card |
| `Duplicate Contact No.` | Code | 20 | Number of the duplicate contact |
| `Separate Contacts` | Boolean |  | Confirmed as separate contacts |
| `No. of Matching Strings` | Integer |  | Number of text matches |
| `Contact Name` | Text | 100 | Name of the contact person; FlowField, not in SQL, calculated from Contact |
| `Duplicate Contact Name` | Text | 100 | Name of the duplicate contact; FlowField, not in SQL, calculated from Contact |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | Matches No. |
| `Duplicate Contact No.` | [`Contact`](#contact) | Matches No. |

## Cont. Duplicate Search String

Texts used when searching for duplicate contacts

> Table number 5086. SQL name: `[COMPANY NAME$Cont_ Duplicate Search String$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Cont_ Duplicate Search String]` in NAV (if that version has it).

**Primary key:** `Contact Company No., Field No., Part of Field`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contact Company No.` | Code | 20 | Number of the contact's company |
| `Field No.` | Integer |  | Number of the field in its table |
| `Part of Field` | Enum |  | Part of the field that is used (0 First, 1 Last) |
| `Search String` | Text | 10 | Search text |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contact Company No.` | [`Contact`](#contact) | Matches No. |

## Duplicate Search String Setup

Fields used when searching for duplicate contacts

> Table number 5095. SQL name: `[COMPANY NAME$Duplicate Search String Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Duplicate Search String Setup]` in NAV (if that version has it).

**Primary key:** `Field No., Part of Field`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Field No.` | Integer |  | Number of the field in its table |
| `Part of Field` | Enum |  | Part of the field that is used (0 First, 1 Last) |
| `Length` | Integer |  | Number of characters or the measured length |
| `Field Name` | Text | 30 | Name of the field in its table |

## Rating

Points given to answers in profile ratings

> Table number 5111. SQL name: `[COMPANY NAME$Rating$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Rating]` in NAV (if that version has it).

**Primary key:** `Profile Questionnaire Code, Profile Questionnaire Line No., Rating Profile Quest. Code, Rating Profile Quest. Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Profile Questionnaire Code` | Code | 20 | Profile questionnaire code |
| `Profile Questionnaire Line No.` | Integer |  | Line number of the profile questionnaire |
| `Rating Profile Quest. Code` | Code | 20 | Code of the rated questionnaire |
| `Rating Profile Quest. Line No.` | Integer |  | Line number of the rated questionnaire |
| `Points` | Decimal |  | Points or score |
| `Profile Question Description` | Text | 250 | Description of the problem; FlowField, not in SQL, calculated from Profile Questionnaire Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Profile Questionnaire Code` | [`Profile Questionnaire Header`](#profile-questionnaire-header) | Matches Code |
| `Profile Questionnaire Line No.` | [`Profile Questionnaire Line`](#profile-questionnaire-line) | Matches Line No.; Profile Questionnaire Code = Profile Questionnaire Code |
| `Rating Profile Quest. Code` | [`Profile Questionnaire Header`](#profile-questionnaire-header) | Matches Code |
| `Rating Profile Quest. Line No.` | [`Profile Questionnaire Line`](#profile-questionnaire-line) | Matches Line No.; Profile Questionnaire Code = Rating Profile Quest. Code |

## Inter. Log Entry Comment Line

Comments on logged interactions

> Table number 5123. SQL name: `[COMPANY NAME$Inter_ Log Entry Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Inter_ Log Entry Comment Line]` in NAV (if that version has it).

**Primary key:** `Entry No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Code` | Code | 10 | Short code that identifies the record |
| `Comment` | Text | 80 | Free text comment |
| `Last Date Modified` | Date |  | Date last changed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Entry No.` | [`Interaction Log Entry`](#interaction-log-entry) | Matches Entry No. |

## Interaction Tmpl. Language

Attachments of an interaction template by language

> Table number 5103. SQL name: `[COMPANY NAME$Interaction Tmpl_ Language$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Interaction Tmpl_ Language]` in NAV (if that version has it).

**Primary key:** `Interaction Template Code, Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Interaction Template Code` | Code | 10 | Template used to log the interaction |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Description` | Text | 100 | Text that describes the record |
| `Attachment No.` | Integer |  | Attachment linked to the record |
| `Custom Layout Code` | Code | 20 | Custom layout code |
| `Custom Layout Description` | Text | 250 | Description of the custom layout; FlowField, not in SQL, calculated from Custom Report Layout |
| `Word Template Code` | Code | 30 | Word template that is used |
| `Report Layout Name` | Text | 250 | Name of the report layout |
| `Report Layout AppID` | Guid |  | App ID of the report layout |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Interaction Template Code` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Custom Layout Code` | [`Custom Report Layout`](20-genel.md#custom-report-layout) | Matches Code |
| `Word Template Code` | [`Word Template`](21-sistem.md#word-template) | Matches Code; Language Code = Language Code |

## Interaction Template Setup

Interaction templates by document type (single row)

> Table number 5122. SQL name: `[COMPANY NAME$Interaction Template Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Interaction Template Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Sales Invoices` | Code | 10 | Template for sales invoices |
| `Sales Cr. Memo` | Code | 10 | Template for sales credit memos |
| `Sales Ord. Cnfrmn.` | Code | 10 | Template for sales order confirmations |
| `Sales Quotes` | Code | 10 | Template for sales quotes |
| `Purch Invoices` | Code | 10 | Template for purchase invoices |
| `Purch Cr Memos` | Code | 10 | Template for purchase credit memos |
| `Purch. Orders` | Code | 10 | Template for purchase orders |
| `Purch. Quotes` | Code | 10 | Template for purchase quotes |
| `E-Mails` | Code | 10 | Email template |
| `Cover Sheets` | Code | 10 | Template for cover sheets |
| `Outg. Calls` | Code | 10 | Template for outgoing calls |
| `Sales Blnkt. Ord` | Code | 10 | Template for blanket sales orders |
| `Serv Ord Post` | Code | 10 | Template for service order posting |
| `Sales Shpt. Note` | Code | 10 | Template for sales shipments |
| `Sales Statement` | Code | 10 | Template for customer statements |
| `Sales Rmdr.` | Code | 10 | Template for reminders |
| `Serv Ord Create` | Code | 10 | Template for service order creation |
| `Purch Blnkt Ord` | Code | 10 | Template for blanket purchase orders |
| `Purch. Rcpt.` | Code | 10 | Template for purchase receipts |
| `Sales Return Order` | Code | 10 | Interaction template for sales return orders |
| `Sales Return Receipt` | Code | 10 | Interaction template for sales return receipts |
| `Sales Finance Charge Memo` | Code | 10 | Template for finance charge memos |
| `Purch. Return Shipment` | Code | 10 | Purchase return shipment |
| `Purch. Return Ord. Cnfrmn.` | Code | 10 | Approval of purchase return orders |
| `Service Contract` | Code | 10 | Service contract |
| `Service Contract Quote` | Code | 10 | Service contract quote |
| `Service Quote` | Code | 10 | Interaction template for service quotes |
| `Meeting Invitation` | Code | 10 | Template for meeting invitations |
| `E-Mail Draft` | Code | 10 | Template for the draft email |
| `Sales Draft Invoices` | Code | 10 | Template for draft sales invoices |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sales Invoices` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Sales Cr. Memo` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Sales Ord. Cnfrmn.` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Sales Quotes` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Purch Invoices` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Purch Cr Memos` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Purch. Orders` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Purch. Quotes` | [`Interaction Template`](#interaction-template) | Matches Code |
| `E-Mails` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Cover Sheets` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Outg. Calls` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Sales Blnkt. Ord` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Serv Ord Post` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Sales Shpt. Note` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Sales Statement` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Sales Rmdr.` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Serv Ord Create` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Purch Blnkt Ord` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Purch. Rcpt.` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Sales Return Order` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Sales Return Receipt` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Sales Finance Charge Memo` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Purch. Return Shipment` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Purch. Return Ord. Cnfrmn.` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Service Contract` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Service Contract Quote` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Service Quote` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Meeting Invitation` | [`Interaction Template`](#interaction-template) | Matches Code |
| `E-Mail Draft` | [`Interaction Template`](#interaction-template) | Matches Code |
| `Sales Draft Invoices` | [`Interaction Template`](#interaction-template) | Matches Code |

## Segment Criteria Line

Criteria that build a segment

> Table number 5097. SQL name: `[COMPANY NAME$Segment Criteria Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Segment Criteria Line]` in NAV (if that version has it).

**Primary key:** `Segment No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Segment No.` | Code | 20 | Segment of contacts it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Option |  | Kind of record (0 Action, 1 Filter) |
| `Action` | Enum |  | Action (0 blank, 1 Add Contacts, 2 Remove Contacts (Reduce), 3 Remove Contacts (Refine)) |
| `Table No.` | Integer |  | Number of the table referred to |
| `Table View` | Text | 2048 | Table filter applied |
| `Allow Existing Contacts` | Boolean |  | Allow existing contacts |
| `Expand Contact` | Boolean |  | Include the persons as well |
| `Allow Company with Persons` | Boolean |  | Allow a company that already has contacts |
| `Ignore Exclusion` | Boolean |  | Ignore the exclusion mark |
| `Entire Companies` | Boolean |  | Include the company with all its persons |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `No. of Filters` | Integer |  | Number of filters |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Segment No.` | [`Segment Header`](#segment-header) | Matches No. |

## Saved Segment Criteria

Saved segment criteria

> Table number 5098. SQL name: `[COMPANY NAME$Saved Segment Criteria$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Saved Segment Criteria]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `No. of Actions` | Integer |  | Number of actions; FlowField, not in SQL, calculated from Saved Segment Criteria Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Saved Segment Criteria Line

Lines of saved segment criteria

> Table number 5099. SQL name: `[COMPANY NAME$Saved Segment Criteria Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Saved Segment Criteria Line]` in NAV (if that version has it).

**Primary key:** `Segment Criteria Code, Line No., Action`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Segment Criteria Code` | Code | 10 | Segment criteria code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Option |  | Kind of record (0 Action, 1 Filter) |
| `Action` | Enum |  | Action (0 blank, 1 Add Contacts, 2 Remove Contacts (Reduce), 3 Remove Contacts (Refine)) |
| `Table No.` | Integer |  | Number of the table referred to |
| `Table View` | Text | 2048 | Table filter applied |
| `Allow Existing Contacts` | Boolean |  | Allow existing contacts |
| `Expand Contact` | Boolean |  | Include the persons as well |
| `Allow Company with Persons` | Boolean |  | Allow a company that already has contacts |
| `Ignore Exclusion` | Boolean |  | Ignore the exclusion mark |
| `Entire Companies` | Boolean |  | Include the company with all its persons |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `No. of Filters` | Integer |  | Number of filters |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Segment Criteria Code` | [`Saved Segment Criteria`](#saved-segment-criteria) | Matches Code |

## Segment Interaction Language

Attachments of a segment interaction by language

> Table number 5104. SQL name: `[COMPANY NAME$Segment Interaction Language$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Segment Interaction Language]` in NAV (if that version has it).

**Primary key:** `Segment No., Segment Line No., Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Segment No.` | Code | 20 | Segment of contacts it belongs to |
| `Segment Line No.` | Integer |  | Segment line number |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Description` | Text | 100 | Text that describes the record |
| `Attachment No.` | Integer |  | Attachment linked to the record |
| `Subject` | Text | 100 | Subject line of the message |
| `Word Template Code` | Code | 30 | Word template that is used |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Segment No.` | [`Segment Header`](#segment-header) | Matches No. |
| `Segment Line No.` | [`Segment Line`](#segment-line) | Matches Line No.; Segment No. = Segment No. |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Word Template Code` | [`Word Template`](21-sistem.md#word-template) | Matches Code |

## Segment History

History of additions to and removals from a segment

> Table number 5078. SQL name: `[COMPANY NAME$Segment History$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Segment History]` in NAV (if that version has it).

**Primary key:** `Segment No., Segment Action No., Segment Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Segment No.` | Code | 20 | Segment of contacts it belongs to |
| `Segment Action No.` | Integer |  | Transaction number of the segment |
| `Segment Line No.` | Integer |  | Segment line number |
| `Contact No.` | Code | 20 | Number of the contact card |
| `Action Taken` | Option |  | Action taken (0 Insertion, 1 Deletion) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Segment No.` | [`Segment Header`](#segment-header) | Matches No. |
| `Contact No.` | [`Contact`](#contact) | Matches No. |

## Logged Segment

Segments logged as interactions

> Table number 5075. SQL name: `[COMPANY NAME$Logged Segment$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Logged Segment]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Segment No.` | Code | 20 | Segment of contacts it belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `No. of Interactions` | Integer |  | Number of interactions; FlowField, not in SQL, calculated from Interaction Log Entry |
| `No. of Campaign Entries` | Integer |  | Number of campaign entries; FlowField, not in SQL, calculated from Campaign Entry |
| `Creation Date` | Date |  | Date created |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Canceled` | Boolean |  | The document has been canceled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## To-do Interaction Language

Attachments of the to-do by language

> Table number 5196. SQL name: `[COMPANY NAME$To-do Interaction Language$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$To-do Interaction Language]` in NAV (if that version has it).

**Primary key:** `To-do No., Language Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `To-do No.` | Code | 20 | To-do number |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Description` | Text | 100 | Text that describes the record |
| `Attachment No.` | Integer |  | Attachment linked to the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `To-do No.` | [`To-do`](#to-do) | Matches No. |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Attachment No.` | [`Attachment`](#attachment) | Matches No. |
