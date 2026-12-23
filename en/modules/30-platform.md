# Platform (System) Tables

[← Home](../README.md) · [Türkçe](../../moduller/30-platform.md) · 23 tables

| Table | Description |
|---|---|
| [`User`](#user) | Users |
| [`Company`](#company) | Companies |
| [`Access Control`](#access-control) | Permission sets assigned to users |
| [`Tenant Permission Set`](#tenant-permission-set) | Permission sets defined by users or the tenant |
| [`Tenant Permission`](#tenant-permission) | Object permissions of tenant-defined permission sets |
| [`Tenant Permission Set Rel.`](#tenant-permission-set-rel) | Other permission sets included in a permission set |
| [`Active Session`](#active-session) | Sessions that are currently open |
| [`Session Event`](#session-event) | History of sign-ins and sign-outs |
| [`Scheduled Task`](#scheduled-task) | Scheduled background tasks |
| [`Record Link`](#record-link) | Links and notes attached to records |
| [`Tenant Media`](#tenant-media) | Contents of images and files in Media and MediaSet fields |
| [`Tenant Web Service`](#tenant-web-service) | Published web services (OData and SOAP) |
| [`User Personalization`](#user-personalization) | Role, language, region and time zone of a user |
| [`Object Options`](#object-options) | Saved options of reports (saved settings) |
| [`Tenant Report Layout`](#tenant-report-layout) | Report layouts uploaded by users |
| [`Permission`](#permission) | Object permissions of permission sets in the old format |
| [`Metadata Permission Set`](#metadata-permission-set) | Permission sets provided by extensions |
| [`Aggregate Permission Set`](#aggregate-permission-set) | All permission sets (system and tenant together) |
| [`AllObjWithCaption`](#allobjwithcaption) | All objects in the program and their captions |
| [`Field`](#field) | Fields of all tables |
| [`Table Metadata`](#table-metadata) | All tables and their properties |
| [`Tenant Media Set`](#tenant-media-set) | Images contained in MediaSet fields |
| [`All Profile`](#all-profile) | All profiles (roles) |

## User

Users

> Table number 2000000120. SQL name: `[User]`. This is a platform table: its name has no company name or app ID.

> User fields in other tables usually hold the `User Name` value; the `$systemCreatedBy` and `$systemModifiedBy` columns hold the `User Security ID` value.

**Primary key:** `User Security ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User Security ID` | Guid |  | Security ID (GUID) of the user |
| `User Name` | Code | 50 | Sign-in name of the user |
| `Full Name` | Text | 80 | Full name |
| `State` | Option |  | Stage the record is in (0 Enabled, 1 Disabled) * |
| `Expiry Date` | DateTime |  | Date the account expires |
| `Windows Security ID` | Text | 119 | Windows security ID (SID) |
| `Change Password` | Boolean |  | Password must be changed at the next sign-in |
| `License Type` | Option |  | License type |
| `Authentication Email` | Text | 250 | Email of the Microsoft Entra account used to sign in |
| `Contact Email` | Text | 250 | Contact email |
| `Exchange Identifier` | Text | 250 | Exchange identifier |
| `Application ID` | Guid |  | Microsoft Entra application ID if it is an application user |

## Company

Companies

> Table number 2000000006. SQL name: `[Company]`. This is a platform table: its name has no company name or app ID.

> The company name at the start of SQL table names comes from the `Name` field

> Special characters become `_`.

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Text | 30 | Name of the company the record belongs to |
| `Evaluation Company` | Boolean |  | Whether it is an evaluation (demo) company |
| `Display Name` | Text | 250 | Display name |
| `Id` | Guid |  | Company ID (GUID) |
| `Business Profile Id` | Text | 250 | Business profile ID |

## Access Control

Permission sets assigned to users

> Table number 2000000053. SQL name: `[Access Control]`. This is a platform table: its name has no company name or app ID.

**Primary key:** `User Security ID, Role ID, Company Name, Scope, App ID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User Security ID` | Guid |  | Security ID (GUID) of the user |
| `Role ID` | Code | 20 | Permission set code |
| `Company Name` | Text | 30 | Company the permission applies to (blank: all companies) |
| `User Name` | Code | 50 | User name; may be a calculated field without an SQL column * |
| `Role Name` | Text | 30 | Name of the permission set; may be a calculated field without an SQL column * |
| `Scope` | Option |  | Scope of the record (0 System, 1 Tenant) * |
| `App ID` | Guid |  | ID of the app that provides the permission set |
| `App Name` | Text | 250 | App name; may be a calculated field without an SQL column * |

## Tenant Permission Set

Permission sets defined by users or the tenant

> Table number 2000000165. SQL name: `[Tenant Permission Set]`. This is a platform table: its name has no company name or app ID.

**Primary key:** `App ID, Role ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `App ID` | Guid |  | GUID of the app (extension) |
| `Role ID` | Code | 20 | Permission set code |
| `Name` | Text | 30 | Name shown for the record |
| `Assignable` | Boolean |  | Can be assigned to users |

## Tenant Permission

Object permissions of tenant-defined permission sets

> Table number 2000000166. SQL name: `[Tenant Permission]`. This is a platform table: its name has no company name or app ID.

**Primary key:** `App ID, Role ID, Object Type, Object ID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `App ID` | Guid |  | GUID of the app (extension) |
| `Role ID` | Code | 20 | Permission set code |
| `Role Name` | Text | 30 | Name of the permission set; may be a calculated field without an SQL column * |
| `Object Type` | Option |  | Type of object the permission is for |
| `Object ID` | Integer |  | Object number (0: all objects of that type) |
| `Object Name` | Text | 249 | Object name; may be a calculated field without an SQL column * |
| `Read Permission` | Option |  | Read permission |
| `Insert Permission` | Option |  | Insert permission |
| `Modify Permission` | Option |  | Modify permission |
| `Delete Permission` | Option |  | Delete permission |
| `Execute Permission` | Option |  | Execute permission |
| `Security Filter` | TableFilter |  | Record-level security filter |
| `Type` | Option |  | Type of the permission line (include or exclude) * |

## Tenant Permission Set Rel.

Other permission sets included in a permission set

> Table number 2000000253. SQL name: `[Tenant Permission Set Rel_]`. This is a platform table: its name has no company name or app ID.

**Primary key:** `App ID, Role ID, Related App ID, Related Role ID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `App ID` | Guid |  | GUID of the app (extension) |
| `Role ID` | Code | 30 | Permission set code |
| `Related App ID` | Guid |  | App ID of the related permission set |
| `Related Role ID` | Code | 30 | Code of the related permission set |
| `Type` | Option |  | Relation type (include or exclude) * |
| `Related Scope` | Option |  | Scope of the related permission set |

## Active Session

Sessions that are currently open

> Table number 2000000110. SQL name: `[Active Session]`. This is a platform table: its name has no company name or app ID.

**Primary key:** `Server Instance ID, Session ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User SID` | Guid |  | Security ID (GUID) of the user |
| `Server Instance ID` | Integer |  | Server instance number |
| `Session ID` | Integer |  | Session number |
| `Server Instance Name` | Text | 250 | Name of the server instance |
| `Server Computer Name` | Text | 250 | Name of the server computer |
| `User ID` | Text | 132 | User the record belongs to or who created it |
| `Client Type` | Option |  | Client type |
| `Client Computer Name` | Text | 250 | Name of the client computer |
| `Login Datetime` | DateTime |  | Time of sign-in |
| `Database Name` | Text | 250 | Database name |
| `Session Unique ID` | Guid |  | Unique ID of the session |

## Session Event

History of sign-ins and sign-outs

> Table number 2000000111. SQL name: `[Session Event]`. This is a platform table: its name has no company name or app ID.

**Primary key:** `Not verified in the sources`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User SID` | Guid |  | Security ID (GUID) of the user |
| `Server Instance ID` | Integer |  | Server instance number |
| `Session ID` | Integer |  | Session number |
| `Event Type` | Option |  | Event type (0 Logon, 1 Logoff, 2 Start, 3 Stop, 4 Close) |
| `Event Datetime` | DateTime |  | Time of the event |
| `Client Type` | Option |  | Client type |
| `Database Name` | Text | 250 | Database name |
| `Client Computer Name` | Text | 250 | Name of the client computer |
| `User ID` | Text | 132 | User the record belongs to or who created it |
| `Comment` | Text | 132 | Text that describes the record |
| `Session Unique ID` | Guid |  | Unique ID of the session |

## Scheduled Task

Scheduled background tasks

> Table number 2000000175. SQL name: `[Scheduled Task]`. This is a platform table: its name has no company name or app ID.

> Job queue (`Job Queue Entry`) jobs run through these tasks.

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | Task ID |
| `User ID` | Guid |  | Security ID (GUID) of the user the task runs as |
| `User Name` | Text | 50 | Sign-in name of the user |
| `User Language ID` | Integer |  | Language number of the user |
| `User Format ID` | Integer |  | Region format number of the user |
| `User Time Zone` | Text | 32 | Time zone of the user |
| `User App ID` | Text | 20 | Application ID of the user |
| `Company` | Text | 30 | Company the task runs in |
| `Is Ready` | Boolean |  | Ready to run |
| `Not Before` | DateTime |  | Earliest time it can run |
| `Run Codeunit` | Integer |  | Number of the codeunit to run |
| `Failure Codeunit` | Integer |  | Number of the codeunit that runs on failure |
| `Record` | RecordId |  | RecordID of the record passed to the task |
| `Timeout` | Duration |  | Timeout |
| `Tenant ID` | Text | 128 | Tenant ID |
| `Last Error` | Blob |  | Last error |
| `Auth Delegation Related Record` | RecordId |  | RecordID of the record related to the authorization delegation |
| `Auth Delegation Type` | Enum |  | Type of authorization delegation |

## Record Link

Links and notes attached to records

> Table number 2000000068. SQL name: `[Record Link]`. This is a platform table: its name has no company name or app ID.

> It is a single table shared by all companies

> Filter by company with the `Company` field.

> New document attachments are not here but in `Document Attachment`.

**Primary key:** `Link ID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Link ID` | Integer |  | Link number |
| `Record ID` | RecordId |  | RecordID of the record the link is attached to |
| `URL1` | Text | 2048 | Link address |
| `URL2` | Text | 250 | Continuation of the link address |
| `URL3` | Text | 250 | Continuation of the link address |
| `URL4` | Text | 250 | Continuation of the link address |
| `Description` | Text | 250 | Text that describes the record |
| `Type` | Option |  | Kind of record (0 Link, 1 Note) * |
| `Note` | Blob |  | Text of the note |
| `Created` | DateTime |  | Date and time created |
| `User ID` | Text | 132 | User who attached it |
| `Company` | Text | 30 | Company |
| `Notify` | Boolean |  | Notify the recipient |
| `To User ID` | Text | 132 | User the note is sent to |

## Tenant Media

Contents of images and files in Media and MediaSet fields

> Table number 2000000184. SQL name: `[Tenant Media]`. This is a platform table: its name has no company name or app ID.

> The main table holds only the GUID

> The value of a Media field matches the `ID` here.

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | Content ID |
| `Description` | Text | 250 | Text that describes the record |
| `Content` | Blob |  | File content |
| `Mime Type` | Text | 100 | Content type (MIME) |
| `Height` | Integer |  | Height (pixels) |
| `Width` | Integer |  | Width (pixels) |
| `Company Name` | Text | 30 | Name of the company the record belongs to |
| `Expiration Date` | DateTime |  | Expiration date |
| `Prohibit Cache` | Boolean |  | Do not cache |
| `File Name` | Text | 250 | Name of the file with its extension |
| `Security Token` | Text | 100 | Security token |
| `Creating User` | Text | 50 | User who created it |

## Tenant Web Service

Published web services (OData and SOAP)

> Table number 2000000168. SQL name: `[Tenant Web Service]`. This is a platform table: its name has no company name or app ID.

> Shows which pages, queries and codeunits are exposed to the outside.

**Primary key:** `Not verified in the sources`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Object Type` | Option |  | Object type (codeunit, page or query) |
| `Object ID` | Integer |  | Object number |
| `Service Name` | Text | 250 | Service name (used in the URL) |
| `Published` | Boolean |  | Published |
| `ExcludeFieldsOutsideRepeater` | Boolean |  | Leave out fields that are outside the list part of the page |
| `ExcludeNonEditableFlowFields` | Boolean |  | Leave out FlowFields that cannot be edited |

## User Personalization

Role, language, region and time zone of a user

> Table number 2000000073. SQL name: `[User Personalization]`. This is a platform table: its name has no company name or app ID.

**Primary key:** `User SID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User SID` | Guid |  | Security ID (GUID) of the user |
| `User ID` | Code | 50 | Sign-in name of the user |
| `Full Name` | Text | 80 | Full name |
| `Profile ID` | Code | 30 | Profile (role) code |
| `App ID` | Guid |  | ID of the app that provides the profile |
| `Scope` | Option |  | Scope of the profile (system or tenant) |
| `Language ID` | Integer |  | Language number (Windows LCID) |
| `Language Name` | Text | 80 | Language name |
| `Company` | Text | 30 | Company opened at sign-in |
| `Debugger Break On Error` | Boolean |  | Debugger stops on errors |
| `Debugger Break On Rec Changes` | Boolean |  | Debugger stops on record changes |
| `Debugger Skip System Triggers` | Boolean |  | Debugger skips system triggers |
| `Locale ID` | Integer |  | Region (locale) number |
| `Region` | Text | 80 | Region name |
| `Time Zone` | Text | 180 | Time zone |
| `License Type` | Option |  | License type |
| `Role` | Text | 100 | Role name |
| `Emit Version` | Integer |  | Internal version number of the platform * |

## Object Options

Saved options of reports (saved settings)

> Table number 2000000196. SQL name: `[Object Options]`. This is a platform table: its name has no company name or app ID.

**Primary key:** `Not verified in the sources`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Parameter Name` | Text | 50 | Name of the saved setting |
| `Object ID` | Integer |  | Object number |
| `Object Type` | Option |  | Object type (report, XMLport or page) |
| `Company Name` | Text | 30 | Name of the company the record belongs to |
| `User Name` | Code | 50 | User who owns the setting |
| `Option Data` | Blob |  | Saved options |
| `Public Visible` | Boolean |  | Available to all users |
| `Temporary` | Boolean |  | Temporary |
| `Created By` | Code | 50 | User who created it |

## Tenant Report Layout

Report layouts uploaded by users

> Table number 2000000232. SQL name: `[Tenant Report Layout]`. This is a platform table: its name has no company name or app ID.

**Primary key:** `Not verified in the sources`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Report ID` | Integer |  | Report number |
| `Name` | Text | 250 | Layout name |
| `Caption` | Text | 250 | Display name |
| `CaptionML` | Text | 250 | Display name in several languages |
| `App ID` | Guid |  | GUID of the app (extension) |
| `Company Name` | Text | 30 | Company the layout belongs to (blank: all companies) |
| `Layout` | Media |  | Layout file |
| `Layout Format` | Option |  | Format (RDLC, Word, Excel or custom) |
| `Custom Type` | Guid |  | ID of the custom format |
| `MIME Type` | Text | 255 | Content type (MIME) |
| `Description` | Text | 250 | Text that describes the record |
| `IsObsolete` | Boolean |  | No longer used |
| `ExcelLayoutMultipleDataSheets` | Enum |  | Data sheet setting of the Excel layout |
| `Layout Status` | Enum |  | Layout status |

## Permission

Object permissions of permission sets in the old format

> Table number 2000000005. SQL name: `[Permission]`. This is a platform table: its name has no company name or app ID.

> It is in the application database; if application and company data are kept in separate databases, look there.

> Microsoft has announced its removal; Expanded Permission replaces it.

**Primary key:** `Role ID, Object Type, Object ID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Role ID` | Code | 20 | Permission set code |
| `Role Name` | Text | 30 | Name of the permission set; may be a calculated field without an SQL column * |
| `Object Type` | Option |  | Type of object the permission is for |
| `Object ID` | Integer |  | Object number (0: all objects of that type) |
| `Object Name` | Text | 249 | Object name; may be a calculated field without an SQL column * |
| `Read Permission` | Option |  | Read permission |
| `Insert Permission` | Option |  | Insert permission |
| `Modify Permission` | Option |  | Modify permission |
| `Delete Permission` | Option |  | Delete permission |
| `Execute Permission` | Option |  | Execute permission |
| `Security Filter` | TableFilter |  | Record-level security filter |
| `AL Object Name` | Text | 30 | Object name in AL code |

## Metadata Permission Set

Permission sets provided by extensions

> Table number 2000000250. This is a virtual table: it is computed at run time and does not exist in SQL.

**Primary key:** `App ID, Role ID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `App ID` | Guid |  | GUID of the app (extension) |
| `Role ID` | Code | 30 | Permission set code |
| `Name` | Text | 30 | Name shown for the record |
| `Assignable` | Boolean |  | Can be assigned to users |

## Aggregate Permission Set

All permission sets (system and tenant together)

> Table number 2000000167. This is a virtual table: it is computed at run time and does not exist in SQL.

**Primary key:** `Scope, App ID, Role ID *`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Scope` | Option |  | Scope (system or tenant) |
| `App ID` | Guid |  | GUID of the app (extension) |
| `Role ID` | Code | 20 | Permission set code |
| `Name` | Text | 30 | Name shown for the record |
| `App Name` | Text | 250 | App name |

## AllObjWithCaption

All objects in the program and their captions

> Table number 2000000058. This is a virtual table: it is computed at run time and does not exist in SQL.

> Most FlowFields described as "table name" in this guide come from here.

**Primary key:** `Object Type, Object ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Object Type` | Option |  | Object type (1 Table) * |
| `Object ID` | Integer |  | Object number |
| `Object Name` | Text | 30 | Object name |
| `Object Caption` | Text | 249 | Display name |
| `Object Subtype` | Text | 30 | Object subtype |
| `App Package ID` | Guid |  | App package ID |
| `App Runtime Package ID` | Guid |  | Runtime package ID of the app |
| `App ID` | Guid |  | GUID of the app (extension) |
| `AL Namespace` | Text | 500 | AL namespace of the object |

## Field

Fields of all tables

> Table number 2000000041. This is a virtual table: it is computed at run time and does not exist in SQL.

> Most FlowFields described as "field name" in this guide come from here.

**Primary key:** `TableNo, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `TableNo` | Integer |  | Number of the table referred to |
| `No.` | Integer |  | Number of the field in its table |
| `TableName` | Text | 30 | Name of the table referred to |
| `FieldName` | Text | 30 | Name of the field in its table |
| `Type` | Option |  | Data type |
| `Len` | Integer |  | Number of characters or the measured length |
| `Class` | Option |  | Field class (normal, FlowField, FlowFilter) |
| `Enabled` | Boolean |  | In use at the moment |
| `Type Name` | Text | 30 | Name of the data type |
| `ExternalName` | Text | 100 | Field name in the external source |
| `Field Caption` | Text | 80 | Display name |
| `RelationTableNo` | Integer |  | Number of the related table |
| `RelationFieldNo` | Integer |  | Number of the related field |
| `SQLDataType` | Option |  | SQL data type setting |
| `OptionString` | Text | 2047 | Option values (separated by commas) |
| `ObsoleteState` | Option |  | Obsolete state |
| `ObsoleteReason` | Text | 248 | Obsolete reason |
| `DataClassification` | Option |  | Personal data classification |
| `IsPartOfPrimaryKey` | Boolean |  | Whether it is part of the primary key |
| `App Package ID` | Guid |  | App package ID |
| `App Runtime Package ID` | Guid |  | Runtime package ID of the app |
| `OptimizeForTextSearch` | Boolean |  | Optimized for text search |
| `Access` | Option |  | Access level |
| `IsAllowedInCustomizations` | Boolean |  | Can be used in customizations |

## Table Metadata

All tables and their properties

> Table number 2000000136. This is a virtual table: it is computed at run time and does not exist in SQL.

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Integer |  | Number of the table referred to |
| `Name` | Text | 30 | Name shown for the record |
| `Caption` | Text | 80 | Display name |
| `DataPerCompany` | Boolean |  | Whether data is kept per company |
| `LookupPageID` | Integer |  | Number of the lookup page |
| `DrillDownPageId` | Integer |  | Number of the drill-down page |
| `DataCaptionFields` | Text | 80 | Fields shown in the caption |
| `PasteIsValid` | Boolean |  | Records can be pasted |
| `LinkedObject` | Boolean |  | Linked to an SQL view or an external table |
| `DataIsExternal` | Boolean |  | Data is in an external source |
| `TableType` | Option |  | Table type (normal, temporary, external) |
| `ExternalName` | Text | 248 | Name in the external source |
| `ObsoleteState` | Option |  | Obsolete state |
| `ObsoleteReason` | Text | 248 | Obsolete reason |
| `DataClassification` | Option |  | Personal data classification |
| `ReplicateData` | Boolean |  | Replicated to the cloud |
| `CompressionType` | Option |  | SQL compression type |
| `App ID` | Guid |  | GUID of the app (extension) |
| `InherentPermissions` | Text | 5 | Permissions granted to everyone |
| `InherentEntitlements` | Text | 5 | Entitlements that come with the license |
| `Scope` | Option |  | Environment it can be used in (cloud or on-premises) |
| `Access` | Option |  | Access level (public or internal) |
| `AL Namespace` | Text | 500 | AL namespace of the object |

## Tenant Media Set

Images contained in MediaSet fields

> Table number 2000000183. SQL name: `[Tenant Media Set]`. This is a platform table: its name has no company name or app ID.

> The GUID in a MediaSet field is the `ID` value here

> The image itself is in `Tenant Media`.

**Primary key:** `Not verified in the sources`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | ID of the image set |
| `Media ID` | Media |  | ID of the image in the set |
| `Company Name` | Text | 30 | Name of the company the record belongs to |
| `Media Index` | BigInteger |  | Order of the image |

## All Profile

All profiles (roles)

> Table number 2000000178. This is a virtual table: it is computed at run time and does not exist in SQL.

**Primary key:** `Scope, App ID, Profile ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Scope` | Option |  | Scope (system or tenant) |
| `App ID` | Guid |  | GUID of the app (extension) |
| `Profile ID` | Code | 30 | Profile (role) code |
| `Description` | Text | 2048 | Text that describes the record |
| `Role Center ID` | Integer |  | Number of the role center (home page) |
| `Default Role Center` | Boolean |  | Default role center |
| `Use Comments` | Boolean |  | Use comments |
| `Use Notes` | Boolean |  | Use notes |
| `Use Record Notes` | Boolean |  | Use record notes |
| `Record Notebook` | Text | 250 | Notebook for record notes |
| `Use Page Notes` | Boolean |  | Use page notes |
| `Page Notebook` | Text | 250 | Notebook for page notes |
| `Disable Personalization` | Boolean |  | Personalization is turned off |
| `App Name` | Text | 250 | App name |
| `Enabled` | Boolean |  | In use at the moment |
| `Caption` | Text | 100 | Display name |
| `Promoted` | Boolean |  | Promoted in the role selection |
