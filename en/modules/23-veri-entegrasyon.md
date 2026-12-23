# Data Transfer and Integration

[← Home](../README.md) · [Türkçe](../../moduller/23-veri-entegrasyon.md) · 61 tables

| Table | Description |
|---|---|
| [`Config. Package`](#config-package) | Configuration packages (RapidStart, data migration) |
| [`Config. Package Table`](#config-package-table) | Tables of a configuration package |
| [`Config. Package Field`](#config-package-field) | Fields of a configuration package |
| [`Config. Package Record`](#config-package-record) | Records in a configuration package |
| [`Config. Package Data`](#config-package-data) | Field values in a configuration package |
| [`Config. Package Error`](#config-package-error) | Errors of a configuration package |
| [`Config. Package Filter`](#config-package-filter) | Table filters of a configuration package |
| [`Config. Line`](#config-line) | Configuration worksheet lines |
| [`Config. Table Processing Rule`](#config-table-processing-rule) | Processing rules applied to package records |
| [`Config. Related Table`](#config-related-table) | Related tables of a configuration line |
| [`Config. Related Field`](#config-related-field) | Related fields of a configuration line |
| [`Config. Field Map`](#config-field-map) | Conversion of old to new values for a package field |
| [`Config. Selection`](#config-selection) | Configuration lines to add to a package |
| [`Config. Questionnaire`](#config-questionnaire) | Configuration questionnaires |
| [`Config. Question Area`](#config-question-area) | Question areas of a configuration questionnaire |
| [`Config. Question`](#config-question) | Questions and answers of a configuration questionnaire |
| [`Config. Template Header`](#config-template-header) | Data template headers |
| [`Config. Template Line`](#config-template-line) | Data template lines |
| [`Config. Tmpl. Selection Rules`](#config-tmpl-selection-rules) | Which data template to use in which case |
| [`Data Exch. Def`](#data-exch-def) | Data exchange definitions (bank files, e-documents) |
| [`Data Exchange Type`](#data-exchange-type) | Data exchange types for incoming documents |
| [`Data Exch. Line Def`](#data-exch-line-def) | Line types of a data exchange file |
| [`Data Exch. Column Def`](#data-exch-column-def) | Definition of file columns |
| [`Data Exch. Mapping`](#data-exch-mapping) | Table a file line is written to |
| [`Data Exch. Field Mapping`](#data-exch-field-mapping) | Mapping of a file column to a table field |
| [`Data Exch. Field Grouping`](#data-exch-field-grouping) | Fields that group lines in file exchange |
| [`Data Exch. Table Filter`](#data-exch-table-filter) | Table filters used in data exchange |
| [`Data Exch.`](#data-exch) | Data exchanges that were run |
| [`Data Exch. Field`](#data-exch-field) | Field values of the file that was read |
| [`Intermediate Data Import`](#intermediate-data-import) | Values of an incoming document in the intermediate table |
| [`Transformation Rule`](#transformation-rule) | Value conversion rules used in data exchange |
| [`XML Schema`](#xml-schema) | Imported XML schemas |
| [`XML Schema Element`](#xml-schema-element) | Elements of an XML schema |
| [`XML Schema Restriction`](#xml-schema-restriction) | Allowed values of an XML schema element |
| [`Referenced XML Schema`](#referenced-xml-schema) | Schemas an XML schema refers to |
| [`Data Migration Setup`](#data-migration-setup) | Default templates used in data migration |
| [`Data Migration Status`](#data-migration-status) | Progress of data migration by table |
| [`Data Migration Error`](#data-migration-error) | Errors in data migration |
| [`CDS Connection Setup`](#cds-connection-setup) | Dataverse connection setup (single row) |
| [`CRM Connection Setup`](#crm-connection-setup) | Dynamics 365 Sales connection setup (single row) |
| [`Integration Table Mapping`](#integration-table-mapping) | Dataverse/CRM table mappings |
| [`Integration Field Mapping`](#integration-field-mapping) | Dataverse/CRM field mappings |
| [`Integration Synch. Job`](#integration-synch-job) | Results of synchronization jobs |
| [`Integration Synch. Job Errors`](#integration-synch-job-errors) | Synchronization errors |
| [`CRM Integration Record`](#crm-integration-record) | Link between a Business Central record and a Dataverse record |
| [`CRM Option Mapping`](#crm-option-mapping) | Mapping of a Business Central code to a Dataverse option value |
| [`CRM Full Synch. Review Line`](#crm-full-synch-review-line) | Status of the first full synchronization by table |
| [`CRM Synch Status`](#crm-synch-status) | Last status of the Dynamics 365 Sales synchronization |
| [`CDS Coupled Business Unit`](#cds-coupled-business-unit) | Dataverse business unit the company is coupled to |
| [`Table Config Template`](#table-config-template) | Templates to use on this side in synchronization |
| [`Int. Table Config Template`](#int-table-config-template) | Templates to use on the other side in synchronization |
| [`Man. Integration Table Mapping`](#man-integration-table-mapping) | Manually defined table mappings |
| [`Man. Int. Field Mapping`](#man-int-field-mapping) | Manually defined field mappings |
| [`Power BI Context Settings`](#power-bi-context-settings) | Power BI item a user selected on a page |
| [`Power BI Displayed Element`](#power-bi-displayed-element) | Power BI reports and dashboards that can be shown on a page |
| [`Power BI Report Uploads`](#power-bi-report-uploads) | Upload status of the ready-made Power BI reports |
| [`Power BI Deployment`](#power-bi-deployment) | Ready-made reports uploaded to Power BI |
| [`Power BI Customer Reports`](#power-bi-customer-reports) | Power BI report files added by the company |
| [`Tenant Web Service OData`](#tenant-web-service-odata) | OData select and filter clauses of a web service |
| [`Tenant Web Service Columns`](#tenant-web-service-columns) | Columns published in a web service |
| [`Tenant Web Service Filter`](#tenant-web-service-filter) | Filters of a web service |

## Config. Package

Configuration packages (RapidStart, data migration)

> Table number 8623. SQL name: `[COMPANY NAME$Config_ Package$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Package]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Package Name` | Text | 50 | Package name |
| `Language ID` | Integer |  | Language number (Windows LCID; Turkish is 1055) |
| `No. of Tables` | Integer |  | Number of tables; FlowField, not in SQL, calculated from Config. Package Table |
| `Product Version` | Text | 248 | Product version |
| `Exclude Config. Tables` | Boolean |  | Exclude configuration tables |
| `Processing Order` | Integer |  | Processing order |
| `No. of Records` | Integer |  | Number of records; FlowField, not in SQL, calculated from Config. Package Record |
| `No. of Errors` | Integer |  | Number of errors; FlowField, not in SQL, calculated from Config. Package Error |
| `Import Status` | Option |  | Import status (0 No, 1 Scheduled, 2 InProgress, 3 Completed, 4 Error) |
| `Apply Status` | Option |  | State of the app (0 No, 1 Scheduled, 2 InProgress, 3 Completed, 4 Error) |
| `Min. Count For Async Import` | Integer |  | Minimum number of records for a background import |
| `Import Error` | Text | 2048 | Import error |
| `Apply Error` | Text | 2048 | App error |

## Config. Package Table

Tables of a configuration package

> Table number 8613. SQL name: `[COMPANY NAME$Config_ Package Table$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Package Table]` in NAV (if that version has it).

**Primary key:** `Package Code, Table ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Package Code` | Code | 20 | Configuration package it belongs to |
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Name` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `No. of Package Records` | Integer |  | Number of records in the package; FlowField, not in SQL, calculated from Config. Package Record |
| `No. of Package Errors` | Integer |  | Number of errors in the package; FlowField, not in SQL, calculated from Config. Package Error |
| `Imported Date and Time` | DateTime |  | Time imported |
| `Exported Date and Time` | DateTime |  | Time exported |
| `Comments` | Text | 250 | Comments |
| `Created Date and Time` | DateTime |  | Date and time created |
| `Company Filter (Source Table)` | Text | 30 | Company filter for the source table; FlowFilter, not in SQL |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Data Template` | Code | 10 | Data template |
| `Package Processing Order` | Integer |  | Processing order of the package |
| `Page ID` | Integer |  | Page number |
| `Processing Order` | Integer |  | Processing order |
| `No. of Fields Included` | Integer |  | Number of fields included; FlowField, not in SQL, calculated from Config. Package Field |
| `No. of Fields Available` | Integer |  | Number of available fields; FlowField, not in SQL, calculated from Config. Package Field |
| `No. of Fields to Validate` | Integer |  | Number of fields to validate; FlowField, not in SQL, calculated from Config. Package Field |
| `Package Caption` | Text | 50 | Caption of the package field; FlowField, not in SQL, calculated from Config. Package |
| `Imported by User ID` | Code | 50 | User who imported it |
| `Created by User ID` | Code | 50 | User who created it |
| `Dimensions as Columns` | Boolean |  | Dimensions as columns |
| `Filtered` | Boolean |  | Is filtered; FlowField, not in SQL, calculated from Config. Package Filter |
| `Skip Table Triggers` | Boolean |  | Skip table triggers |
| `Delete Recs Before Processing` | Boolean |  | Delete records before processing |
| `Processing Report ID` | Integer |  | Number of the processing report |
| `Parent Table ID` | Integer |  | Number of the parent table |
| `Validated` | Boolean |  | Validated |
| `Delayed Insert` | Boolean |  | Delayed insertion |
| `Cross-Column Filter` | Boolean |  | Filter on applying cross-column filters |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Matches Code |
| `Data Template` | [`Config. Template Header`](#config-template-header) | Matches Code |
| `Imported by User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Created by User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Parent Table ID` | [`Config. Package Table`](#config-package-table) | Matches Table ID; Package Code = Package Code |

## Config. Package Field

Fields of a configuration package

> Table number 8616. SQL name: `[COMPANY NAME$Config_ Package Field$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Package Field]` in NAV (if that version has it).

**Primary key:** `Package Code, Table ID, Field ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Package Code` | Code | 20 | Configuration package it belongs to |
| `Table ID` | Integer |  | Number of the table referred to |
| `Field ID` | Integer |  | Number of the field in its table |
| `Field Name` | Text | 30 | Name of the field in its table |
| `Field Caption` | Text | 250 | Name of the field in its table |
| `Validate Field` | Boolean |  | Validate the field |
| `Include Field` | Boolean |  | Include the field |
| `Localize Field` | Boolean |  | Localize the field |
| `Relation Table ID` | Integer |  | Number of the related table |
| `Relation Table Caption` | Text | 250 | Name of the related table; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Dimension` | Boolean |  | Dimension |
| `Primary Key` | Boolean |  | Whether it is a primary key field |
| `Processing Order` | Integer |  | Processing order |
| `Create Missing Codes` | Boolean |  | Create missing codes |
| `Mapping Exists` | Boolean |  | Mapping exists; FlowField, not in SQL, calculated from Config. Field Map |
| `AutoIncrement` | Boolean |  | Auto-increment field |
| `XML Field Name` | Text | 30 | XML field name |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Matches Code |

## Config. Package Record

Records in a configuration package

> Table number 8614. SQL name: `[COMPANY NAME$Config_ Package Record$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Package Record]` in NAV (if that version has it).

**Primary key:** `Package Code, Table ID, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Package Code` | Code | 20 | Configuration package it belongs to |
| `Table ID` | Integer |  | Number of the table referred to |
| `No.` | Integer |  | Number that identifies the record |
| `Invalid` | Boolean |  | Invalid |
| `Parent Record No.` | Integer |  | Number of the parent record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Matches Code |

## Config. Package Data

Field values in a configuration package

> Table number 8615. SQL name: `[COMPANY NAME$Config_ Package Data$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Package Data]` in NAV (if that version has it).

**Primary key:** `Package Code, Table ID, No., Field ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Package Code` | Code | 20 | Configuration package it belongs to |
| `Table ID` | Integer |  | Number of the table referred to |
| `No.` | Integer |  | Number that identifies the record |
| `Field ID` | Integer |  | Number of the field in its table |
| `Value` | Text | 2048 | Stored value |
| `Invalid` | Boolean |  | Invalid |
| `BLOB Value` | Blob |  | Long value (BLOB) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Matches Code |
| `No.` | [`Config. Package Record`](#config-package-record) | Matches No.; Package Code = Package Code; Table ID = Table ID |
| `Field ID` | [`Config. Package Field`](#config-package-field) | Matches Field ID; Package Code = Package Code; Table ID = Table ID |

## Config. Package Error

Errors of a configuration package

> Table number 8617. SQL name: `[COMPANY NAME$Config_ Package Error$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Package Error]` in NAV (if that version has it).

**Primary key:** `Package Code, Table ID, Record No., Field ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Package Code` | Code | 20 | Configuration package it belongs to |
| `Table ID` | Integer |  | Number of the table referred to |
| `Record No.` | Integer |  | Running number that identifies the entry |
| `Field ID` | Integer |  | Number of the field in its table |
| `Field Name` | Text | 30 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Error Text` | Text | 250 | Text of the error that occurred |
| `Field Caption` | Text | 250 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Error Type` | Option |  | Error type (0 blank, 1 TableRelation) |
| `Record ID` | RecordId |  | RecordID of the record |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Matches Code |
| `Record No.` | [`Config. Package Record`](#config-package-record) | Matches No.; Package Code = Package Code; Table ID = Table ID |

## Config. Package Filter

Table filters of a configuration package

> Table number 8626. SQL name: `[COMPANY NAME$Config_ Package Filter$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Package Filter]` in NAV (if that version has it).

**Primary key:** `Package Code, Table ID, Processing Rule No., Field ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Package Code` | Code | 20 | Configuration package it belongs to |
| `Table ID` | Integer |  | Number of the table referred to |
| `Processing Rule No.` | Integer |  | Processing rule number |
| `Field ID` | Integer |  | Number of the field in its table |
| `Field Name` | Text | 30 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Field Caption` | Text | 250 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Field Filter` | Text | 250 | Filter on the field |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Matches Code |

## Config. Line

Configuration worksheet lines

> Table number 8622. SQL name: `[COMPANY NAME$Config_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Line]` in NAV (if that version has it).

**Primary key:** `Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Line Type` | Option |  | Line type (0 Area, 1 Group, 2 Table) |
| `Table ID` | Integer |  | Number of the table referred to |
| `Name` | Text | 250 | Name shown for the record |
| `Company Filter` | Text | 30 | Filter on companies; FlowFilter, not in SQL |
| `Company Filter (Source Table)` | Text | 30 | Company filter for the source table; FlowFilter, not in SQL |
| `No. of Records` | Integer |  | Number of records; FlowField, not in SQL, calculated from Table Information |
| `No. of Records (Source Table)` | Integer |  | Number of records in the source table; FlowField, not in SQL, calculated from Table Information |
| `Licensed Table` | Boolean |  | Table is covered by the license; FlowField, not in SQL, calculated from License Permission |
| `Promoted Table` | Boolean |  | Promoted table |
| `Dimensions as Columns` | Boolean |  | Dimensions as columns |
| `Copying Available` | Boolean |  | Can be copied |
| `Page ID` | Integer |  | Page number |
| `Page Caption` | Text | 250 | Page name; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Ending Date` | Date |  | Last day it is valid or takes place |
| `Responsible ID` | Code | 50 | User responsible |
| `Status` | Option |  | Stage the record is in (0 blank, 1 In Progress, 2 Completed, 3 Ignored, 4 Blocked) |
| `Vertical Sorting` | Integer |  | Sorting value |
| `Data Origin` | Text | 50 | Where the data came from |
| `Reference` | Text | 250 | Reference |
| `Licensed Page` | Boolean |  | Page is covered by the license; FlowField, not in SQL, calculated from License Permission |
| `No. of Question Groups` | Integer |  | Number of question groups; FlowField, not in SQL, calculated from Config. Question Area |
| `Parent Line No.` | Integer |  | Number of the parent line |
| `Package Code` | Code | 20 | Configuration package it belongs to |
| `Package Caption` | Text | 50 | Caption of the package field; FlowField, not in SQL, calculated from Config. Package |
| `Package Exists` | Boolean |  | Has a package; FlowField, not in SQL, calculated from Config. Package |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Responsible ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Package Code` | [`Config. Package`](#config-package) | Matches Code |

## Config. Table Processing Rule

Processing rules applied to package records

> Table number 8631. SQL name: `[COMPANY NAME$Config_ Table Processing Rule$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Table Processing Rule]` in NAV (if that version has it).

**Primary key:** `Package Code, Table ID, Rule No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Package Code` | Code | 20 | Configuration package it belongs to |
| `Table ID` | Integer |  | Number of the table referred to |
| `Rule No.` | Integer |  | Rule number |
| `Action` | Option |  | Action (0 blank, 1 Custom, 2 Post, 3 Invoice, 4 Ship, 5 Receive) |
| `Custom Processing Codeunit ID` | Integer |  | Number of the special processing codeunit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Matches Code |

## Config. Related Table

Related tables of a configuration line

> Table number 8625. SQL name: `[COMPANY NAME$Config_ Related Table$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Related Table]` in NAV (if that version has it).

**Primary key:** `Table ID, Relation Table ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `Relation Table ID` | Integer |  | Number of the related table |
| `Relation Table Name` | Text | 250 | Name of the related table; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Related Fields` | Integer |  | Related fields; FlowField, not in SQL, calculated from Config. Related Field |
| `In Worksheet` | Boolean |  | Included in the worksheet; FlowField, not in SQL, calculated from Config. Line |

## Config. Related Field

Related fields of a configuration line

> Table number 8624. SQL name: `[COMPANY NAME$Config_ Related Field$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Related Field]` in NAV (if that version has it).

**Primary key:** `Table ID, Field ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `Field ID` | Integer |  | Number of the field in its table |
| `Field Name` | Text | 30 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Field Caption` | Text | 250 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Relation Table ID` | Integer |  | Number of the related table |
| `Relation Table Name` | Text | 250 | Name of the related table; FlowField, not in SQL, calculated from AllObjWithCaption |

## Config. Field Map

Conversion of old to new values for a package field

> Table number 8629. SQL name: `[COMPANY NAME$Config_ Field Map$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Field Map]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Package Code` | Code | 20 | Configuration package it belongs to |
| `Table ID` | Integer |  | Number of the table referred to |
| `Field ID` | Integer |  | Number of the field in its table |
| `Field Name` | Text | 30 | Name of the field in its table |
| `Old Value` | Text | 2048 | Value before the change |
| `New Value` | Text | 2048 | Value after the change |
| `ID` | BigInteger |  | Identification number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Matches Code |

## Config. Selection

Configuration lines to add to a package

> Table number 8621. SQL name: `[COMPANY NAME$Config_ Selection$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Selection]` in NAV (if that version has it).

**Primary key:** `Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Table ID` | Integer |  | Number of the table referred to |
| `Name` | Text | 250 | Name shown for the record |
| `Line Type` | Option |  | Line type (0 Area, 1 Group, 2 Table) |
| `Parent Line No.` | Integer |  | Number of the parent line |
| `Selected` | Boolean |  | Marked by the user |
| `Vertical Sorting` | Integer |  | Sorting value |

## Config. Questionnaire

Configuration questionnaires

> Table number 8610. SQL name: `[COMPANY NAME$Config_ Questionnaire$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Questionnaire]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Config. Question Area

Question areas of a configuration questionnaire

> Table number 8611. SQL name: `[COMPANY NAME$Config_ Question Area$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Question Area]` in NAV (if that version has it).

**Primary key:** `Questionnaire Code, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Questionnaire Code` | Code | 10 | Questionnaire code |
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Name` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `No. of Questions` | Integer |  | Number of questions; FlowField, not in SQL, calculated from Config. Question |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Questionnaire Code` | [`Config. Questionnaire`](#config-questionnaire) | Matches Code |

## Config. Question

Questions and answers of a configuration questionnaire

> Table number 8612. SQL name: `[COMPANY NAME$Config_ Question$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Question]` in NAV (if that version has it).

**Primary key:** `Questionnaire Code, Question Area Code, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Questionnaire Code` | Code | 10 | Questionnaire code |
| `Question Area Code` | Code | 10 | Question area code |
| `No.` | Integer |  | Number that identifies the record |
| `Question` | Text | 250 | Question |
| `Answer Option` | Text | 250 | Answer option |
| `Answer` | Text | 250 | Answer |
| `Table ID` | Integer |  | Number of the table referred to |
| `Field ID` | Integer |  | Number of the field in its table |
| `Reference` | Text | 250 | Reference |
| `Question Origin` | Text | 30 | Origin of the question |
| `Field Name` | Text | 30 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Field Caption` | Text | 250 | Name of the field in its table; FlowField, not in SQL, calculated from Field |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Questionnaire Code` | [`Config. Questionnaire`](#config-questionnaire) | Matches Code |
| `Question Area Code` | [`Config. Question Area`](#config-question-area) | Matches Code; Questionnaire Code = Questionnaire Code |

## Config. Template Header

Data template headers

> Table number 8618. SQL name: `[COMPANY NAME$Config_ Template Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Template Header]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Name` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Used In Hierarchy` | Boolean |  | Used in the hierarchy; FlowField, not in SQL, calculated from Config. Template Line |
| `Enabled` | Boolean |  | In use at the moment |
| `Instance No. Series` | Code | 20 | Number series of the record created |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Instance No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Config. Template Line

Data template lines

> Table number 8619. SQL name: `[COMPANY NAME$Config_ Template Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Template Line]` in NAV (if that version has it).

**Primary key:** `Data Template Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Data Template Code` | Code | 10 | Data template code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 Field, 1 Template, 2 Related Template) |
| `Field ID` | Integer |  | Number of the field in its table |
| `Field Name` | Text | 30 | Name of the field in its table |
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Name` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Template Code` | Code | 10 | Template it is based on |
| `Template Description` | Text | 100 | Template description; FlowField, not in SQL, calculated from Config. Template Header |
| `Mandatory` | Boolean |  | Mandatory |
| `Reference` | Text | 250 | Reference |
| `Default Value` | Text | 2048 | Default value |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Field Caption` | Text | 250 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Skip Relation Check` | Boolean |  | Skip the relation check |
| `Language ID` | Integer |  | Language number (Windows LCID; Turkish is 1055) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Template Code` | [`Config. Template Header`](#config-template-header) | Matches Code |
| `Template Code` | [`Config. Template Header`](#config-template-header) | Matches Code |

## Config. Tmpl. Selection Rules

Which data template to use in which case

> Table number 8620. SQL name: `[COMPANY NAME$Config_ Tmpl_ Selection Rules$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Config_ Tmpl_ Selection Rules]` in NAV (if that version has it).

**Primary key:** `Table ID, Template Code, Page ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Table ID` | Integer |  | Number of the table referred to |
| `Template Code` | Code | 10 | Template it is based on |
| `Selection Criteria` | Blob |  | Selection criteria |
| `Description` | Text | 250 | Text that describes the record; FlowField, not in SQL, calculated from Config. Template Header |
| `Order` | Integer |  | Position in the order |
| `Page ID` | Integer |  | Page number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Template Code` | [`Config. Template Header`](#config-template-header) | Matches Code; Table ID = Table ID |

## Data Exch. Def

Data exchange definitions (bank files, e-documents)

> Table number 1222. SQL name: `[COMPANY NAME$Data Exch_ Def$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Exch_ Def]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Type` | Enum |  | Kind of record (0 Bank Statement Import, 1 Payment Export, 2 Payroll Import, 3 Generic Import, 4 Positive Pay Export, 5 Generic Export) |
| `Reading/Writing XMLport` | Integer |  | Number of the XMLport that reads or writes the file |
| `Header Lines` | Integer |  | Number of header lines |
| `Header Tag` | Text | 250 | Caption for the header |
| `Footer Tag` | Text | 250 | Caption for the footer |
| `Column Separator` | Option |  | Column separator (0 blank, 1 Tab, 2 Semicolon, 3 Comma, 4 Space, 5 Custom) |
| `File Encoding` | Option |  | File encoding (0 MS-DOS, 1 UTF-8, 2 UTF-16, 3 WINDOWS) |
| `File Type` | Option |  | File type (0 Xml, 1 Variable Text, 2 Fixed Text, 3 Json) |
| `Ext. Data Handling Codeunit` | Integer |  | Number of the external data codeunit |
| `Reading/Writing Codeunit` | Integer |  | Number of the codeunit that reads or writes the file |
| `Validation Codeunit` | Integer |  | Number of the validation codeunit |
| `Data Handling Codeunit` | Integer |  | Number of the data handling codeunit |
| `User Feedback Codeunit` | Integer |  | Number of the feedback codeunit |
| `Custom Column Separator` | Text | 10 | Custom column separator |
| `Line Separator` | Option |  | Line separator (0 CRLF, 1 CR, 2 LF) |

## Data Exchange Type

Data exchange types for incoming documents

> Table number 1213. SQL name: `[COMPANY NAME$Data Exchange Type$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Exchange Type]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 250 | Text that describes the record |
| `Data Exch. Def. Code` | Code | 20 | Data exchange definition code |
| `Entity Type` | Option |  | Type of document the record belongs to (0 Invoice, 1 Credit Memo) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Exch. Def. Code` | [`Data Exch. Def`](#data-exch-def) | Matches Code |

## Data Exch. Line Def

Line types of a data exchange file

> Table number 1227. SQL name: `[COMPANY NAME$Data Exch_ Line Def$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Exch_ Line Def]` in NAV (if that version has it).

**Primary key:** `Data Exch. Def Code, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Data Exch. Def Code` | Code | 20 | Data exchange definition code |
| `Code` | Code | 20 | Short code that identifies the record |
| `Name` | Text | 100 | Name shown for the record |
| `Column Count` | Integer |  | Number of columns |
| `Data Line Tag` | Text | 250 | XML tag of the data line |
| `Namespace` | Text | 250 | XML namespace |
| `Parent Code` | Code | 20 | Code of the parent line definition |
| `Line Type` | Option |  | Line type (0 Detail, 1 Header, 2 Footer) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](#data-exch-def) | Matches Code |
| `Parent Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Matches Code; Data Exch. Def Code = Data Exch. Def Code |

## Data Exch. Column Def

Definition of file columns

> Table number 1223. SQL name: `[COMPANY NAME$Data Exch_ Column Def$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Exch_ Column Def]` in NAV (if that version has it).

**Primary key:** `Data Exch. Def Code, Data Exch. Line Def Code, Column No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Data Exch. Def Code` | Code | 20 | Data exchange definition code |
| `Column No.` | Integer |  | Position of the column |
| `Name` | Text | 250 | Name shown for the record |
| `Show` | Boolean |  | Show |
| `Data Type` | Option |  | Kind of data (0 Text, 1 Date, 2 Decimal, 3 DateTime, 4 Boolean) |
| `Data Format` | Text | 100 | Data format |
| `Data Formatting Culture` | Text | 10 | Culture code of the data |
| `Description` | Text | 100 | Text that describes the record |
| `Data Exch. Line Def Code` | Code | 20 | Data exchange line definition code |
| `Length` | Integer |  | Number of characters or the measured length |
| `Constant` | Text | 30 | Constant value |
| `Path` | Text | 250 | Path in the file |
| `Negative-Sign Identifier` | Text | 30 | Negative sign |
| `Text Padding Required` | Boolean |  | Text padding is required |
| `Pad Character` | Text | 1 | Padding character |
| `Justification` | Option |  | Alignment (0 Right, 1 Left) |
| `Use Node Name as Value` | Boolean |  | Use the node name as the value |
| `Blank Zero` | Boolean |  | Leave blank when zero |
| `Export If Not Blank` | Boolean |  | Transfer if not blank |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](#data-exch-def) | Matches Code |
| `Data Exch. Line Def Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Matches Code; Data Exch. Def Code = Data Exch. Def Code |

## Data Exch. Mapping

Table a file line is written to

> Table number 1224. SQL name: `[COMPANY NAME$Data Exch_ Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Exch_ Mapping]` in NAV (if that version has it).

**Primary key:** `Data Exch. Def Code, Data Exch. Line Def Code, Table ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Data Exch. Def Code` | Code | 20 | Data exchange definition code |
| `Table ID` | Integer |  | Number of the table referred to |
| `Name` | Text | 250 | Name shown for the record |
| `Mapping Codeunit` | Integer |  | Number of the mapping codeunit |
| `Data Exch. No. Field ID` | Integer |  | Field the data exchange number is written to |
| `Data Exch. Line Field ID` | Integer |  | Field the line number is written to |
| `Data Exch. Line Def Code` | Code | 20 | Data exchange line definition code |
| `Pre-Mapping Codeunit` | Integer |  | Number of the codeunit run before mapping |
| `Post-Mapping Codeunit` | Integer |  | Number of the codeunit run after mapping |
| `Use as Intermediate Table` | Boolean |  | Use as an intermediate table |
| `Key Index` | Integer |  | Index of the key to use |
| `Key` | Text | 250 | Key to use; FlowField, not in SQL, calculated from Key |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](#data-exch-def) | Matches Code |
| `Data Exch. Line Def Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Matches Code; Data Exch. Def Code = Data Exch. Def Code |

## Data Exch. Field Mapping

Mapping of a file column to a table field

> Table number 1225. SQL name: `[COMPANY NAME$Data Exch_ Field Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Exch_ Field Mapping]` in NAV (if that version has it).

**Primary key:** `Data Exch. Def Code, Data Exch. Line Def Code, Table ID, Column No., Field ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Data Exch. Def Code` | Code | 20 | Data exchange definition code |
| `Table ID` | Integer |  | Number of the table referred to |
| `Column No.` | Integer |  | Position of the column |
| `Field ID` | Integer |  | Number of the field in its table |
| `Optional` | Boolean |  | Optional |
| `Use Default Value` | Boolean |  | Use the default value |
| `Default Value` | Text | 250 | Default value |
| `Data Exch. Line Def Code` | Code | 20 | Data exchange line definition code |
| `Multiplier` | Decimal |  | Multiplier |
| `Target Table ID` | Integer |  | Number of the target table |
| `Target Field ID` | Integer |  | Number of the target field |
| `Target Table Caption` | Text | 250 | Name of the target table; FlowField, not in SQL, calculated from Table Metadata |
| `Target Table Field Caption` | Text | 80 | Name of the target field; FlowField, not in SQL, calculated from Field |
| `Transformation Rule` | Code | 20 | Transformation rule |
| `Overwrite Value` | Boolean |  | Overwrite the value |
| `Priority` | Integer |  | Order of importance |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](#data-exch-def) | Matches Code |
| `Table ID` | [`Data Exch. Mapping`](#data-exch-mapping) | Matches Table ID |
| `Column No.` | [`Data Exch. Column Def`](#data-exch-column-def) | Matches Column No.; Data Exch. Def Code = Data Exch. Def Code; Data Exch. Line Def Code = Data Exch. Line Def Code |
| `Data Exch. Line Def Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Matches Code; Data Exch. Def Code = Data Exch. Def Code |
| `Transformation Rule` | [`Transformation Rule`](#transformation-rule) | Matches Code |

## Data Exch. Field Grouping

Fields that group lines in file exchange

> Table number 1238. SQL name: `[COMPANY NAME$Data Exch_ Field Grouping$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Exch_ Field Grouping]` in NAV (if that version has it).

**Primary key:** `Data Exch. Def Code, Data Exch. Line Def Code, Table ID, Field ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Data Exch. Def Code` | Code | 20 | Data exchange definition code |
| `Table ID` | Integer |  | Number of the table referred to |
| `Data Exch. Line Def Code` | Code | 20 | Data exchange line definition code |
| `Field ID` | Integer |  | Number of the field in its table |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](#data-exch-def) | Matches Code |
| `Table ID` | [`Data Exch. Mapping`](#data-exch-mapping) | Matches Table ID |
| `Data Exch. Line Def Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Matches Code; Data Exch. Def Code = Data Exch. Def Code |

## Data Exch. Table Filter

Table filters used in data exchange

> Table number 1233. SQL name: `[COMPANY NAME$Data Exch_ Table Filter$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Exch_ Table Filter]` in NAV (if that version has it).

**Primary key:** `Data Exch. No., Table ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Data Exch. No.` | Integer |  | Data exchange number |
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Filters` | Blob |  | Table filters |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Exch. No.` | [`Data Exch.`](#data-exch) | Matches Entry No. |

## Data Exch.

Data exchanges that were run

> Table number 1220. SQL name: `[COMPANY NAME$Data Exch_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Exch_]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `File Name` | Text | 250 | Name of the file with its extension |
| `File Content` | Blob |  | File content |
| `Data Exch. Def Code` | Code | 20 | Data exchange definition code |
| `Data Exch. Line Def Code` | Code | 20 | Data exchange line definition code |
| `Table Filters` | Blob |  | Table filters |
| `Incoming Entry No.` | Integer |  | Incoming document number |
| `Related Record` | RecordId |  | Related record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](#data-exch-def) | Matches Code |
| `Data Exch. Line Def Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Matches Code; Data Exch. Def Code = Data Exch. Def Code |
| `Incoming Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Matches Entry No. |

## Data Exch. Field

Field values of the file that was read

> Table number 1221. SQL name: `[COMPANY NAME$Data Exch_ Field$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Exch_ Field]` in NAV (if that version has it).

**Primary key:** `Data Exch. No., Line No., Column No., Node ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Data Exch. No.` | Integer |  | Data exchange number |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Column No.` | Integer |  | Position of the column |
| `Value` | Text | 250 | Stored value |
| `Node ID` | Text | 250 | XML node number |
| `Data Exch. Line Def Code` | Code | 20 | Data exchange line definition code |
| `Parent Node ID` | Text | 250 | Number of the parent XML node |
| `Data Exch. Def Code` | Code | 20 | Data exchange definition code; FlowField, not in SQL, calculated from Data Exch. |
| `Value BLOB` | Blob |  | Long value (BLOB) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Exch. No.` | [`Data Exch.`](#data-exch) | Matches Entry No. |
| `Data Exch. Line Def Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Matches Code |

## Intermediate Data Import

Values of an incoming document in the intermediate table

> Table number 1214. SQL name: `[COMPANY NAME$Intermediate Data Import$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Intermediate Data Import]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Identification number |
| `Data Exch. No.` | Integer |  | Data exchange number |
| `Table ID` | Integer |  | Number of the table referred to |
| `Record No.` | Integer |  | Running number that identifies the entry |
| `Field ID` | Integer |  | Number of the field in its table |
| `Value` | Text | 250 | Stored value |
| `Validate Only` | Boolean |  | Validate only |
| `Parent Record No.` | Integer |  | Number of the parent record |
| `Value BLOB` | Blob |  | Long value (BLOB) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Data Exch. No.` | [`Data Exch.`](#data-exch) | Matches Entry No. |

## Transformation Rule

Value conversion rules used in data exchange

> Table number 1237. SQL name: `[COMPANY NAME$Transformation Rule$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Transformation Rule]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Connector - Avalara `$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Transformation Type` | Enum |  | Transformation type |
| `Find Value` | Text | 250 | Value to find |
| `Replace Value` | Text | 250 | Replacement value |
| `Starting Text` | Text | 250 | Starting text |
| `Ending Text` | Text | 250 | Ending text |
| `Start Position` | Integer |  | Start position |
| `Length` | Integer |  | Number of characters or the measured length |
| `Data Format` | Text | 100 | Data format |
| `Data Formatting Culture` | Text | 10 | Culture code of the data |
| `Next Transformation Rule` | Code | 20 | Next transformation rule |
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Source Field ID` | Integer |  | Number of the source field |
| `Source Field Caption` | Text | 250 | Name of the source field; FlowField, not in SQL, calculated from Field |
| `Target Field ID` | Integer |  | Number of the target field |
| `Target Field Caption` | Text | 250 | Name of the target field; FlowField, not in SQL, calculated from Field |
| `Field Lookup Rule` | Option |  | How to look up the field (0 blank, 1 Original If Target Is Blank) |
| `Precision` | Decimal |  | Precision |
| `Direction` | Text | 1 | Direction |
| `Extract From Date Type` | Enum |  | Part to remove from the date (1 Day, 2 Month, 3 Year) |
| `Lookup Table ID` | Integer |  | Number of the table the value is looked up in; added by E-Document Connector - Avalara |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Next Transformation Rule` | [`Transformation Rule`](#transformation-rule) | Matches Code |

## XML Schema

Imported XML schemas

> Table number 9600. SQL name: `[COMPANY NAME$XML Schema$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$XML Schema]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 80 | Text that describes the record |
| `Target Namespace` | Text | 250 | Target namespace |
| `XSD` | Blob |  | Schema file (XSD) |
| `Indentation` | Integer |  | Indentation level |
| `Path` | Text | 250 | Path in the file |
| `Target Namespace Aliases` | Text | 250 | Namespace prefixes |

## XML Schema Element

Elements of an XML schema

> Table number 9610. SQL name: `[COMPANY NAME$XML Schema Element$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$XML Schema Element]` in NAV (if that version has it).

**Primary key:** `XML Schema Code, ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `XML Schema Code` | Code | 20 | XML schema code |
| `ID` | Integer |  | Identification number |
| `Parent ID` | Integer |  | Number of the parent element |
| `Node Name` | Text | 250 | Node name |
| `Node Type` | Option |  | Node type (0 Element, 1 Attribute, 2 Definition Node) |
| `Data Type` | Text | 250 | Kind of data |
| `MinOccurs` | Integer |  | Minimum number of occurrences |
| `MaxOccurs` | Integer |  | Maximum number of occurrences |
| `Choice` | Boolean |  | Choice element |
| `Sort Key` | Text | 200 | Sort key |
| `Indentation` | Integer |  | Indentation level |
| `Visible` | Boolean |  | Visible |
| `Selected` | Boolean |  | Marked by the user |
| `Simple Data Type` | Text | 50 | Simple data type |
| `Defintion XML Schema Code` | Code | 20 | Code of the schema that contains the definition |
| `Definition XML Schema ID` | Integer |  | Number of the element that contains the definition |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `XML Schema Code` | [`XML Schema`](#xml-schema) | Matches Code |

## XML Schema Restriction

Allowed values of an XML schema element

> Table number 9611. SQL name: `[COMPANY NAME$XML Schema Restriction$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$XML Schema Restriction]` in NAV (if that version has it).

**Primary key:** `XML Schema Code, Element ID, ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `XML Schema Code` | Code | 20 | XML schema code |
| `Element ID` | Integer |  | Element number |
| `ID` | Integer |  | Identification number |
| `Value` | Text | 250 | Stored value |
| `Simple Data Type` | Text | 50 | Simple data type |
| `Type` | Option |  | Kind of record (0 Value, 1 Base) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `XML Schema Code` | [`XML Schema Element`](#xml-schema-element) | Matches XML Schema Code |
| `Element ID` | [`XML Schema Element`](#xml-schema-element) | Matches ID; XML Schema Code = XML Schema Code |

## Referenced XML Schema

Schemas an XML schema refers to

> Table number 9612. SQL name: `[COMPANY NAME$Referenced XML Schema$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Referenced XML Schema]` in NAV (if that version has it).

**Primary key:** `Code, Referenced Schema Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Referenced Schema Code` | Code | 20 | Code of the referenced schema |
| `Referenced Schema Namespace` | Text | 250 | Namespace of the referenced schema |

## Data Migration Setup

Default templates used in data migration

> Table number 1806. SQL name: `[COMPANY NAME$Data Migration Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Migration Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Default Customer Template` | Code | 10 | Default customer template |
| `Default Vendor Template` | Code | 10 | Default vendor template |
| `Default Item Template` | Code | 10 | Default item template |
| `Default Account Template` | Code | 10 | Default account template |
| `Default Posting Group Template` | Code | 10 | Default posting group template |
| `Default Cust. Posting Template` | Code | 10 | Default customer group template |
| `Default Vend. Posting Template` | Code | 10 | Default vendor group template |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Default Customer Template` | [`Config. Template Header`](#config-template-header) | Matches Code |
| `Default Vendor Template` | [`Config. Template Header`](#config-template-header) | Matches Code |
| `Default Item Template` | [`Config. Template Header`](#config-template-header) | Matches Code |

## Data Migration Status

Progress of data migration by table

> Table number 1799. SQL name: `[COMPANY NAME$Data Migration Status$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Migration Status]` in NAV (if that version has it).

**Primary key:** `Migration Type, Destination Table ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Migration Type` | Text | 250 | Migration type |
| `Destination Table ID` | Integer |  | Number of the target table |
| `Total Number` | Integer |  | Total number of records |
| `Migrated Number` | Integer |  | Number of records transferred |
| `Progress Percent` | Decimal |  | Progress (%) |
| `Status` | Option |  | Stage the record is in (0 Pending, 1 In Progress, 2 Completed, 3 Completed with Errors, 4 Stopped, 5 Failed) |
| `Source Staging Table ID` | Integer |  | Number of the source staging table |
| `Migration Codeunit To Run` | Integer |  | Number of the codeunit that runs the migration |
| `Error Count` | Integer |  | Number of errors; FlowField, not in SQL, calculated from Data Migration Error |

## Data Migration Error

Errors in data migration

> Table number 1797. SQL name: `[COMPANY NAME$Data Migration Error$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Data Migration Error]` in NAV (if that version has it).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Integer |  | Running number that identifies the entry |
| `Migration Type` | Text | 250 | Migration type |
| `Destination Table ID` | Integer |  | Number of the target table |
| `Source Staging Table Record ID` | RecordId |  | RecordID of the record in the intermediate table |
| `Error Message` | Text | 250 | Text of the error that occurred |
| `Scheduled For Retry` | Boolean |  | Will be retried |
| `Error Dismissed` | Boolean |  | Error was dismissed |
| `Exception Message` | Blob |  | Text of the error that occurred |
| `Exception Call Stack` | Blob |  | Code path that led to the error |
| `Last Record Under Processing` | Text | 2048 | Last record processed |
| `Records Under Processing Log` | Blob |  | Log of processed records |

## CDS Connection Setup

Dataverse connection setup (single row)

> Table number 7200. SQL name: `[COMPANY NAME$CDS Connection Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$CDS Connection Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 20 | Primary key (the table has a single row, the value is blank) |
| `Server Address` | Text | 250 | Dataverse address |
| `User Name` | Text | 250 | Sign-in name of the user |
| `User Password Key` | Guid |  | Storage ID of the user password |
| `Is Enabled` | Boolean |  | Connection is on |
| `Business Events Enabled` | Boolean |  | Business events are on |
| `Proxy Version` | Integer |  | Connector version |
| `CurrencyDecimalPrecision` | Integer |  | Decimal places in amounts |
| `BaseCurrencyId` | Guid |  | ID of the base currency |
| `BaseCurrencyPrecision` | Integer |  | Precision of the base currency |
| `BaseCurrencySymbol` | Text | 5 | Symbol of the base currency |
| `Authentication Type` | Option |  | Authentication type (0 OAuth 2.0, 1 AD, 2 IFD, 3 OAuth) |
| `Connection String` | Text | 2048 | Connection string |
| `Domain` | Text | 250 | Domain |
| `Disable Reason` | Text | 250 | Reason for closing |
| `Ownership Model` | Option |  | Who owns the record (0 blank, 1 Person, 2 Team) |
| `Business Unit Id` | Guid |  | SystemId of the business unit |
| `Business Unit Name` | Text | 160 | Name of the Dataverse business unit |
| `Client Id` | Text | 250 | Application (client) ID |
| `Client Secret Key` | Guid |  | Storage key of the client secret |
| `Redirect URL` | Text | 250 | Redirect address |
| `Virtual Tables Config Id` | Guid |  | ID of the virtual table configuration |
| `BaseCurrencyCode` | Text | 5 | Base currency code |
| `Dataverse Cloud` | Enum |  | Type of Dataverse cloud |

## CRM Connection Setup

Dynamics 365 Sales connection setup (single row)

> Table number 5330. SQL name: `[COMPANY NAME$CRM Connection Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$CRM Connection Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 20 | Primary key (the table has a single row, the value is blank) |
| `Server Address` | Text | 250 | Dataverse address |
| `User Name` | Text | 250 | Sign-in name of the user |
| `User Password Key` | Guid |  | Storage ID of the user password |
| `Restore Connection` | Boolean |  | Restore the connection |
| `Is Enabled` | Boolean |  | Connection is on |
| `CRM Version` | Text | 30 | CRM version |
| `Use Newest UI` | Boolean |  | Use the new user interface |
| `Newest UI AppModuleId` | Text | 50 | App ID of the new user interface |
| `Is S.Order Integration Enabled` | Boolean |  | Sales order integration is on |
| `Is CRM Solution Installed` | Boolean |  | CRM solution is installed |
| `Dynamics NAV URL` | Text | 250 | Business Central address |
| `Default CRM Price List ID` | Guid |  | Default CRM price list |
| `Proxy Version` | Integer |  | Connector version |
| `Auto Create Sales Orders` | Boolean |  | Create sales orders automatically |
| `Auto Process Sales Quotes` | Boolean |  | Process sales quotes automatically |
| `CurrencyDecimalPrecision` | Integer |  | Decimal places in amounts |
| `BaseCurrencyId` | Guid |  | ID of the base currency |
| `BaseCurrencyPrecision` | Integer |  | Precision of the base currency |
| `BaseCurrencySymbol` | Text | 5 | Symbol of the base currency |
| `Authentication Type` | Option |  | Authentication type (0 OAuth 2.0, 1 AD, 2 IFD, 3 OAuth) |
| `Connection String` | Text | 250 | Connection string |
| `Domain` | Text | 250 | Domain |
| `Server Connection String` | Blob |  | Server connection string |
| `Disable Reason` | Text | 250 | Reason for closing |
| `Item Availability Enabled` | Boolean |  | Item availability is shown |
| `Bidirectional Sales Order Int.` | Boolean |  | Two-way synchronization of sales orders |
| `Unit Group Mapping Enabled` | Boolean |  | Unit group mapping is on |

## Integration Table Mapping

Dataverse/CRM table mappings

> Table number 5335. SQL name: `[COMPANY NAME$Integration Table Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Integration Table Mapping]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Master Data Management `$a01864f8-9c3f-42f6-8328-8d7be1ce3e20`.

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 20 | Name shown for the record |
| `Table ID` | Integer |  | Number of the table referred to |
| `Integration Table ID` | Integer |  | Number of the integration (Dataverse) table |
| `Synch. Codeunit ID` | Integer |  | Number of the synchronization codeunit |
| `Integration Table UID Fld. No.` | Integer |  | Number of the key field in the integration table |
| `Int. Tbl. Modified On Fld. No.` | Integer |  | Number of the modification field in the integration table |
| `Int. Table UID Field Type` | Integer |  | Type of the key field in the integration table |
| `Table Config Template Code` | Code | 10 | Record template on this side |
| `Int. Tbl. Config Template Code` | Code | 10 | Record template on the other side |
| `Direction` | Option |  | Direction (0 Bidirectional, 1 ToIntegrationTable, 2 FromIntegrationTable) |
| `Int. Tbl. Caption Prefix` | Text | 30 | Prefix of the integration table name |
| `Synch. Int. Tbl. Mod. On Fltr.` | DateTime |  | Filter on modification time on the other side |
| `Synch. Modified On Filter` | DateTime |  | Filter on the last synchronized change |
| `Table Filter` | Blob |  | Filter on table name |
| `Integration Table Filter` | Blob |  | Filter on the integration table name |
| `Synch. Only Coupled Records` | Boolean |  | Synchronize only coupled records |
| `Parent Name` | Code | 20 | Name of the parent mapping |
| `Graph Delta Token` | Text | 250 | Change token from Microsoft Graph |
| `Int. Tbl. Delta Token Fld. No.` | Integer |  | Change token field of the integration table |
| `Int. Tbl. ChangeKey Fld. No.` | Integer |  | Version key field of the integration table |
| `Int. Tbl. State Fld. No.` | Integer |  | Status field of the integration table |
| `Delete After Synchronization` | Boolean |  | Delete after synchronization |
| `BC Rec Page Id` | Integer |  | Number of the Business Central record page |
| `CDS Rec Page Id` | Integer |  | Number of the Dataverse record page |
| `Deletion-Conflict Resolution` | Enum |  | How deletion conflicts are resolved (0 None, 1 Restore records, 2 Delete coupling) |
| `Update-Conflict Resolution` | Enum |  | How update conflicts are resolved (0 None, 1 Send data update to integration table, 2 Get data update from integration table) |
| `Uncouple Codeunit ID` | Integer |  | Number of the uncoupling codeunit |
| `Coupling Codeunit ID` | Integer |  | Number of the coupling codeunit |
| `Synch. After Bulk Coupling` | Boolean |  | Synchronize after bulk coupling |
| `Dependency Filter` | Text | 250 | Filter on dependent mappings |
| `Create New in Case of No Match` | Boolean |  | Create a new record if there is no match |
| `Type` | Enum |  | Kind of record (0 Dataverse, 7230 Master Data Management) |
| `Disable Event Job Resch.` | Boolean |  | Turn off rescheduling when an event arrives |
| `Multi Company Synch. Enabled` | Boolean |  | Multi-company synchronization is on |
| `Table Caption` | Text | 250 | Name of the table referred to |
| `No. of Errors` | Integer |  | Number of errors; FlowField, not in SQL, calculated from Integration Synch. Job |
| `No. of Skipped` | Integer |  | Number of records skipped; FlowField, not in SQL, calculated from CRM Integration Record |
| `Full Sync is Running` | Boolean |  | Full synchronization is running |
| `Full Sync Session ID` | Integer |  | Session of the full synchronization |
| `Last Full Sync Start DateTime` | DateTime |  | Time the last full synchronization started |
| `User Defined` | Boolean |  | User-defined |
| `Status` | Option |  | Stage the record is in (0 Enabled, 1 Disabled); added by Master Data Management |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Table Config Template Code` | [`Config. Template Header`](#config-template-header) | Matches Code; Table ID = Table ID |
| `Int. Tbl. Config Template Code` | [`Config. Template Header`](#config-template-header) | Matches Code; Table ID = Integration Table ID |

## Integration Field Mapping

Dataverse/CRM field mappings

> Table number 5336. SQL name: `[COMPANY NAME$Integration Field Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Integration Field Mapping]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `Integration Table Mapping Name` | Code | 20 | Name of the integration table mapping |
| `Field No.` | Integer |  | Number of the field in its table |
| `Integration Table Field No.` | Integer |  | Field number in the integration table |
| `Direction` | Option |  | Direction (0 Bidirectional, 1 ToIntegrationTable, 2 FromIntegrationTable) |
| `Constant Value` | Text | 100 | Constant value |
| `Validate Field` | Boolean |  | Validate the field |
| `Validate Integration Table Fld` | Boolean |  | Validate the integration field |
| `Clear Value on Failed Sync` | Boolean |  | Clear the value if synchronization fails |
| `Status` | Option |  | Stage the record is in (0 Enabled, 1 Disabled) |
| `Not Null` | Boolean |  | Cannot be empty |
| `Transformation Rule` | Code | 20 | Transformation rule |
| `Transformation Direction` | Enum |  | Direction of the transformation (0 To Integration Table, 1 From Integration Table) |
| `Use For Match-Based Coupling` | Boolean |  | Use in field matching |
| `Case-Sensitive Matching` | Boolean |  | Case sensitive |
| `Match Priority` | Integer |  | Matching priority |
| `Field Caption` | Text | 250 | Name of the field in its table |
| `Integration Field Caption` | Text | 250 | Name of the integration field |
| `User Defined` | Boolean |  | User-defined |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Integration Table Mapping Name` | [`Integration Table Mapping`](#integration-table-mapping) | Matches Name |
| `Transformation Rule` | [`Transformation Rule`](#transformation-rule) | Matches Code |

## Integration Synch. Job

Results of synchronization jobs

> Table number 5338. SQL name: `[COMPANY NAME$Integration Synch_ Job$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Integration Synch_ Job]` in NAV (if that version has it).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | Identification number |
| `Start Date/Time` | DateTime |  | Start date and time |
| `Finish Date/Time` | DateTime |  | End date and time |
| `Message` | Text | 250 | Text of the message |
| `Integration Table Mapping Name` | Code | 20 | Name of the integration table mapping |
| `Inserted` | Integer |  | Number of records inserted |
| `Modified` | Integer |  | Number of records changed |
| `Deleted` | Integer |  | Number of records deleted |
| `Unchanged` | Integer |  | Number of records unchanged |
| `Skipped` | Integer |  | Number of records skipped |
| `Failed` | Integer |  | Number of failed records |
| `Synch. Direction` | Option |  | Synchronization direction (0 Bidirectional, 1 ToIntegrationTable, 2 FromIntegrationTable) |
| `Job Queue Log Entry No.` | Integer |  | Number of the job queue log entry |
| `Type` | Option |  | Kind of record (0 Synchronization, 1 Uncoupling, 2 Coupling) |
| `Uncoupled` | Integer |  | Number of records uncoupled |
| `Coupled` | Integer |  | Number of records coupled |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Integration Table Mapping Name` | [`Integration Table Mapping`](#integration-table-mapping) | Matches Name |

## Integration Synch. Job Errors

Synchronization errors

> Table number 5339. SQL name: `[COMPANY NAME$Integration Synch_ Job Errors$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Integration Synch_ Job Errors]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `Integration Synch. Job ID` | Guid |  | Synchronization job number |
| `Source Record ID` | RecordId |  | RecordID of the source record |
| `Destination Record ID` | RecordId |  | RecordID of the target record |
| `Message` | Text | 250 | Text of the message |
| `Date/Time` | DateTime |  | Date and time |
| `Exception Detail` | Blob |  | Error details |
| `Error Message` | Text | 2048 | Text of the error that occurred |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Integration Synch. Job ID` | [`Integration Synch. Job`](#integration-synch-job) | Matches ID |

## CRM Integration Record

Link between a Business Central record and a Dataverse record

> Table number 5331. SQL name: `[COMPANY NAME$CRM Integration Record$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$CRM Integration Record]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Primary key:** `CRM ID, Integration ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `CRM ID` | Guid |  | GUID of the Dataverse record |
| `Integration ID` | Guid |  | SystemId of the Business Central record |
| `Last Synch. Modified On` | DateTime |  | Time of the last synchronized change |
| `Last Synch. CRM Modified On` | DateTime |  | Time of the last change synchronized in Dataverse |
| `Table ID` | Integer |  | Number of the table referred to |
| `Last Synch. Result` | Option |  | Result of the last synchronization (0 blank, 1 Success, 2 Failure) |
| `Last Synch. CRM Result` | Option |  | Result of the last synchronization toward Dataverse (0 blank, 1 Success, 2 Failure) |
| `Last Synch. Job ID` | Guid |  | Number of the last synchronization job |
| `Last Synch. CRM Job ID` | Guid |  | Last synchronization job toward Dataverse |
| `Skipped` | Boolean |  | Skipped in synchronization |
| `Statistics Uploaded` | Boolean |  | Statistics have been sent |
| `Archived Sales Order` | Boolean |  | Archived sales order |
| `Archived Sales Order Updated` | Boolean |  | Archived sales order was updated |
| `Archived Service Order` | Boolean |  | Archived service order; added by Field Service Integration |

## CRM Option Mapping

Mapping of a Business Central code to a Dataverse option value

> Table number 5334. SQL name: `[COMPANY NAME$CRM Option Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$CRM Option Mapping]` in NAV (if that version has it).

**Primary key:** `Record ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Record ID` | RecordId |  | RecordID of the record |
| `Option Value` | Integer |  | Option value |
| `Table ID` | Integer |  | Number of the table referred to |
| `Integration Table ID` | Integer |  | Number of the integration (Dataverse) table |
| `Integration Field ID` | Integer |  | Field number in the integration table |
| `Option Value Caption` | Text | 250 | Caption of the option value |
| `Last Synch. Result` | Option |  | Result of the last synchronization (0 blank, 1 Success, 2 Failure) |
| `Skipped` | Boolean |  | Skipped in synchronization |
| `Last Synch. Job ID` | Guid |  | Number of the last synchronization job |
| `Last Synch. CRM Result` | Option |  | Result of the last synchronization toward Dataverse (0 blank, 1 Success, 2 Failure) |
| `Last Synch. CRM Job ID` | Guid |  | Last synchronization job toward Dataverse |
| `Last Synch. Modified On` | DateTime |  | Time of the last synchronized change |

## CRM Full Synch. Review Line

Status of the first full synchronization by table

> Table number 5373. SQL name: `[COMPANY NAME$CRM Full Synch_ Review Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$CRM Full Synch_ Review Line]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 20 | Name shown for the record |
| `Dependency Filter` | Text | 250 | Filter on dependent mappings |
| `Session ID` | Integer |  | Session number |
| `To Int. Table Job ID` | Guid |  | Job that synchronizes to the integration table |
| `To Int. Table Job Status` | Option |  | Status of synchronization to the integration table (0 blank, 1 Success, 2 In Process, 3 Error) |
| `From Int. Table Job ID` | Guid |  | Job that synchronizes from the integration table |
| `From Int. Table Job Status` | Option |  | Status of synchronization from the integration table (0 blank, 1 Success, 2 In Process, 3 Error) |
| `Direction` | Option |  | Direction (0 Bidirectional, 1 To Integration Table, 2 From Integration Table) |
| `Job Queue Entry ID` | Guid |  | Job queue entry |
| `Job Queue Entry Status` | Option |  | Status of the job queue entry (0 blank, 1 Ready, 2 In Process, 3 Error, 4 On Hold, 5 Finished, 6 On Hold with Inactivity Timeout, 7 Waiting) |
| `Initial Synch Recommendation` | Option |  | Recommended method for the first synchronization (0 Full Synchronization, 1 Couple Records, 2 No Records To Synchronize Now, 3 Dependency not satisfied) |
| `Multi Company Synch. Enabled` | Boolean |  | Multi-company synchronization is on |

## CRM Synch Status

Last status of the Dynamics 365 Sales synchronization

> Table number 5328. SQL name: `[COMPANY NAME$CRM Synch Status$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$CRM Synch Status]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Last Update Invoice Entry No.` | Integer |  | Last invoice entry processed |
| `Last Cust Contact Link Update` | DateTime |  | Time the customer-contact link was last updated |
| `Cust. Statistics Synch. Time` | DateTime |  | Time the customer statistics were synchronized |
| `Item Availability Synch. Time` | DateTime |  | Time the item availability was synchronized |

## CDS Coupled Business Unit

Dataverse business unit the company is coupled to

> Table number 7201. SQL name: `[CDS Coupled Business Unit$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[CDS Coupled Business Unit]` in NAV (if that version has it).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Company Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Company Id` | Guid |  | ID of the company record in Dataverse |
| `Business Unit Id` | Guid |  | SystemId of the business unit |

## Table Config Template

Templates to use on this side in synchronization

> Table number 5325. SQL name: `[COMPANY NAME$Table Config Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Table Config Template]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `Integration Table Mapping Name` | Code | 20 | Name of the integration table mapping |
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Config Template Code` | Code | 10 | Record template on this side |
| `Integration Table Filter` | Blob |  | Filter on the integration table name |
| `Priority` | Integer |  | Order of importance |
| `Integration Table ID` | Integer |  | Number of the integration (Dataverse) table |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Integration Table Mapping Name` | [`Integration Table Mapping`](#integration-table-mapping) | Matches Name |
| `Table Config Template Code` | [`Config. Template Header`](#config-template-header) | Matches Code; Table ID = Table ID |

## Int. Table Config Template

Templates to use on the other side in synchronization

> Table number 5326. SQL name: `[COMPANY NAME$Int_ Table Config Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Int_ Table Config Template]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `Integration Table Mapping Name` | Code | 20 | Name of the integration table mapping |
| `Integration Table ID` | Integer |  | Number of the integration (Dataverse) table |
| `Int. Tbl. Config Template Code` | Code | 10 | Record template on the other side |
| `Table Filter` | Blob |  | Filter on table name |
| `Priority` | Integer |  | Order of importance |
| `Table ID` | Integer |  | Number of the table referred to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Integration Table Mapping Name` | [`Integration Table Mapping`](#integration-table-mapping) | Matches Name |
| `Int. Tbl. Config Template Code` | [`Config. Template Header`](#config-template-header) | Matches Code; Table ID = Integration Table ID |

## Man. Integration Table Mapping

Manually defined table mappings

> Table number 5380. SQL name: `[COMPANY NAME$Man_ Integration Table Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Man_ Integration Table Mapping]` in NAV (if that version has it).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 20 | Name shown for the record |
| `Table ID` | Integer |  | Number of the table referred to |
| `Integration Table ID` | Integer |  | Number of the integration (Dataverse) table |
| `Integration Table UID` | Integer |  | Key field of the integration table |
| `Int. Tbl. Modified On Id` | Integer |  | Modified-on field of the integration table |
| `Sync Only Coupled Records` | Boolean |  | Synchronize only coupled records |
| `Direction` | Option |  | Direction (0 Bidirectional, 1 ToIntegrationTable, 2 FromIntegrationTable) |
| `Table Filter` | Blob |  | Filter on table name |
| `Integration Table Filter` | Blob |  | Filter on the integration table name |

## Man. Int. Field Mapping

Manually defined field mappings

> Table number 5384. SQL name: `[COMPANY NAME$Man_ Int_ Field Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Man_ Int_ Field Mapping]` in NAV (if that version has it).

**Primary key:** `Name, Table Field No., Integration Table Field No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Code | 20 | Name shown for the record |
| `Table Field No.` | Integer |  | Field number in the table |
| `Table Field Caption` | Text | 80 | Name of the field in the table |
| `Integration Table Field No.` | Integer |  | Field number in the integration table |
| `Int. Table Field Caption` | Text | 80 | Caption of the field in the integration table |
| `Integration Table Field Name` | Text | 80 | Name of the field in the integration table |
| `Direction` | Option |  | Direction (0 Bidirectional, 1 ToIntegrationTable, 2 FromIntegrationTable) |
| `Const Value` | Text | 50 | Constant value |
| `Validate Field` | Boolean |  | Validate the field |
| `Validate Integr. Table Field` | Boolean |  | Validate the integration field |
| `Transformation Rule` | Code | 20 | Transformation rule |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Transformation Rule` | [`Transformation Rule`](#transformation-rule) | Matches Code |

## Power BI Context Settings

Power BI item a user selected on a page

> Table number 6314. SQL name: `[COMPANY NAME$Power BI Context Settings$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Power BI Context Settings]` in NAV (if that version has it).

**Primary key:** `UserSID, Context`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UserSID` | Guid |  | GUID of the user |
| `Context` | Text | 50 | Context |
| `SelectedElementId` | Text | 2048 | ID of the selected element |
| `SelectedElementType` | Enum |  | Type of the selected element (10 Workspace, 20 Report, 25 Report Visual, 30 Dashboard, 35 Dashboard Tile) |
| `LockToSelectedElement` | Boolean |  | Lock to the selected element |

## Power BI Displayed Element

Power BI reports and dashboards that can be shown on a page

> Table number 6312. SQL name: `[COMPANY NAME$Power BI Displayed Element$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Power BI Displayed Element]` in NAV (if that version has it).

**Primary key:** `UserSID, Context, ElementId, ElementType`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `UserSID` | Guid |  | GUID of the user |
| `Context` | Text | 50 | Context |
| `ElementId` | Text | 2048 | Element ID |
| `ElementType` | Enum |  | Element type (10 Workspace, 20 Report, 25 Report Visual, 30 Dashboard, 35 Dashboard Tile) |
| `ElementName` | Text | 200 | Element name |
| `ElementEmbedUrl` | Text | 2048 | Embed address of the element |
| `WorkspaceID` | Guid |  | ID of the workspace |
| `WorkspaceName` | Text | 200 | Name of the workspace |
| `ReportPage` | Text | 200 | Report page |
| `ShowPanesInNormalMode` | Boolean |  | Show panes in the normal view |
| `ShowPanesInExpandedMode` | Boolean |  | Show panes in the expanded view |

## Power BI Report Uploads

Upload status of the ready-made Power BI reports

> Table number 6307. SQL name: `[COMPANY NAME$Power BI Report Uploads$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Power BI Report Uploads]` in NAV (if that version has it).

**Primary key:** `PBIX BLOB ID, User ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PBIX BLOB ID` | Guid |  | ID of the PBIX file |
| `Uploaded Report ID` | Guid |  | ID of the uploaded report |
| `User ID` | Guid |  | User the record belongs to or who created it |
| `Import ID` | Guid |  | ID of the upload |
| `Deployed Version` | Integer |  | Version uploaded |
| `Retry After` | DateTime |  | Time to retry |
| `IsGP` | Boolean |  | Whether it is a GP report |
| `Report Embed Url` | Text | 2048 | Embed address of the report |
| `Report Upload Status` | Enum |  | Report upload status (0 Not Started, 5 Import Started, 10 Import Finished, 15 Parameters Updated, 20 Data Refreshed, 50 Completed, 100 Failed, 200 Skipped, 300 Pending Deletion) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Security ID |

## Power BI Deployment

Ready-made reports uploaded to Power BI

> Table number 6316. SQL name: `[COMPANY NAME$Power BI Deployment$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Power BI Deployment]` in NAV (if that version has it).

**Primary key:** `Report Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Report Id` | Enum |  | Report ID (6287 Sustainability, 8101 Subscription Billing, 36950 Finance, 36951 Sales, 36952 Purchases, 36953 Inventory, 36954 Inventory Valuation, 36955 Manufacturing, 36956 Projects) |
| `Import ID` | Guid |  | ID of the upload |
| `Uploaded Report ID` | Guid |  | ID of the uploaded report |
| `Report Embed Url` | Text | 2048 | Embed address of the report |
| `Dataset Id` | Text | 200 | Dataset ID |
| `Deployed Version` | Integer |  | Version uploaded |
| `Retry After` | DateTime |  | Time to retry |
| `Uploaded Report Name` | Text | 200 | Name of the uploaded report |
| `Power BI Workspace Id` | Guid |  | ID of the Power BI workspace |
| `Deployed Workspace Name` | Text | 200 | Name of the workspace it was uploaded to |

## Power BI Customer Reports

Power BI report files added by the company

> Table number 6310. SQL name: `[COMPANY NAME$Power BI Customer Reports$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Power BI Customer Reports]` in NAV (if that version has it).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Guid |  | Record ID (GUID) |
| `Blob File` | Blob |  | PBIX file |
| `Name` | Text | 200 | Name shown for the record |
| `Version` | Integer |  | Version |

## Tenant Web Service OData

OData select and filter clauses of a web service

> Table number 6710. SQL name: `[Tenant Web Service OData$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `TenantWebServiceID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TenantWebServiceID` | RecordId |  | ID of the web service record |
| `ODataSelectClause` | Blob |  | OData select clause |
| `ODataFilterClause` | Blob |  | OData filter clause |
| `ODataV4FilterClause` | Blob |  | OData v4 filter clause |

## Tenant Web Service Columns

Columns published in a web service

> Table number 6711. SQL name: `[Tenant Web Service Columns$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Entry ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry ID` | Integer |  | Running number that identifies the entry |
| `Data Item` | Integer |  | Number of the data item |
| `Field Number` | Integer |  | Number of the field in its table |
| `Field Name` | Text | 250 | Name of the field in its table |
| `TenantWebServiceID` | RecordId |  | ID of the web service record |
| `Data Item Caption` | Text | 250 | Name of the data item; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Include` | Boolean |  | Include |
| `Field Caption` | Text | 250 | Name of the field in its table; FlowField, not in SQL, calculated from Field |

## Tenant Web Service Filter

Filters of a web service

> Table number 6712. SQL name: `[Tenant Web Service Filter$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Entry ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry ID` | Integer |  | Running number that identifies the entry |
| `Filter` | Blob |  | Filter |
| `TenantWebServiceID` | RecordId |  | ID of the web service record |
| `Data Item` | Integer |  | Number of the data item |
