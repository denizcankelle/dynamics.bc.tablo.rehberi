# Electronic Documents

[← Home](../README.md) · [Türkçe](../../moduller/22-e-belge.md) · 50 tables

| Table | Description |
|---|---|
| [`E-Document`](#e-document) | E-documents: electronic invoices sent and received |
| [`E-Document Service`](#e-document-service) | E-document services (connected provider and format) |
| [`E-Document Service Status`](#e-document-service-status) | Status of an e-document for each service |
| [`E-Document Log`](#e-document-log) | Status log of e-documents |
| [`E-Document Integration Log`](#e-document-integration-log) | Requests and responses exchanged with an e-document service |
| [`E-Doc. Service Supported Type`](#e-doc-service-supported-type) | Document types supported by the service |
| [`E-Doc. Data Storage`](#e-doc-data-storage) | Content of e-document files |
| [`E-Doc. Service Data Exch. Def.`](#e-doc-service-data-exch-def) | Data exchange definitions of an e-document service by document type |
| [`E-Doc. Mapping`](#e-doc-mapping) | Value conversion rules for e-documents |
| [`E-Doc. Mapping Log`](#e-doc-mapping-log) | Value conversions applied to e-documents |
| [`E-Doc. Record Link`](#e-doc-record-link) | Link between an e-document draft and the records created from it |
| [`E-Document Purchase Header`](#e-document-purchase-header) | Draft purchase document header read from an incoming e-invoice |
| [`E-Document Purchase Line`](#e-document-purchase-line) | Draft purchase document lines read from an incoming e-invoice |
| [`E-Document Header Mapping`](#e-document-header-mapping) | Vendor and order an incoming document header is matched to |
| [`E-Document Line Mapping`](#e-document-line-mapping) | Item, account and dimensions an incoming document line is matched to |
| [`E-Document Line - Field`](#e-document-line---field) | Values of additional fields on draft purchase lines |
| [`ED Purchase Line Field Setup`](#ed-purchase-line-field-setup) | Additional fields shown on draft purchase lines |
| [`E-Doc. Purchase Line History`](#e-doc-purchase-line-history) | Line matches learned from posted purchase lines |
| [`E-Doc. Vendor Assign. History`](#e-doc-vendor-assign-history) | Vendor matches learned from posted invoices |
| [`E-Doc. PO Matching Setup`](#e-doc-po-matching-setup) | Settings for matching e-documents to orders |
| [`E-Doc. Purchase Line PO Match`](#e-doc-purchase-line-po-match) | Match between a draft purchase line and an order line |
| [`E-Doc. Finalized PO Match`](#e-doc-finalized-po-match) | Finalized matches between e-documents and orders |
| [`E-Doc. Imported Line`](#e-doc-imported-line) | Imported lines to be matched to an order |
| [`E-Doc. Order Match`](#e-doc-order-match) | Matching of e-document lines to order lines |
| [`E-Document Sales Header`](#e-document-sales-header) | Draft sales document header read from an incoming e-order |
| [`E-Document Sales Line`](#e-document-sales-line) | Draft sales document lines read from an incoming e-order |
| [`E-Document Message`](#e-document-message) | Response messages sent and received about an e-document |
| [`E-Doc. External Reference`](#e-doc-external-reference) | References of an e-document in external systems |
| [`E-Doc. Payment Occurrence`](#e-doc-payment-occurrence) | Payment events of an e-document |
| [`E-Document Notification`](#e-document-notification) | Notifications shown on the e-document draft |
| [`Service Participant`](#service-participant) | Network identifiers of customers and vendors in an e-document service |
| [`Continia Connection Setup`](#continia-connection-setup) | Settings of the Continia e-document connection |
| [`Continia Participation`](#continia-participation) | Registrations in the e-document network through Continia |
| [`Continia Activated Net. Prof.`](#continia-activated-net-prof) | Document profiles activated in the Continia registration |
| [`Continia Network Profile`](#continia-network-profile) | Document profiles supported by Continia |
| [`Continia Network Identifier`](#continia-network-identifier) | Identifier types supported by Continia |
| [`E-Doc. Ext. Connection Setup`](#e-doc-ext-connection-setup) | Settings of the Pagero e-document connection |
| [`SignUp Connection Setup`](#signup-connection-setup) | Settings of the SignUp e-document connection |
| [`SignUp Metadata Profile`](#signup-metadata-profile) | SignUp document profiles |
| [`Logiq Connection Setup`](#logiq-connection-setup) | Settings of the Logiq e-document connection |
| [`Logiq Connection User Setup`](#logiq-connection-user-setup) | User settings of the Logiq connection |
| [`B2Brouter Setup`](#b2brouter-setup) | Settings of the B2Brouter e-document connection |
| [`ForNAV Peppol Setup`](#fornav-peppol-setup) | Settings of the ForNAV Peppol connection |
| [`ForNAV Incoming E-Document`](#fornav-incoming-e-document) | E-documents received through ForNAV |
| [`Connection Setup`](#connection-setup) | Settings of the Avalara e-document connection |
| [`Activation Header`](#activation-header) | Avalara e-invoicing activations |
| [`Activation Mandate`](#activation-mandate) | Country mandates of an Avalara activation |
| [`OneDrive Setup`](#onedrive-setup) | Settings for receiving e-documents from OneDrive |
| [`Outlook Setup`](#outlook-setup) | Settings for receiving e-documents from an Outlook mailbox |
| [`Sharepoint Setup`](#sharepoint-setup) | Settings for receiving e-documents from SharePoint |

## E-Document

E-documents: electronic invoices sent and received

> Table number 6121. SQL name: `[COMPANY NAME$E-Document$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

> This table belongs to the E-Document Core app. E-invoicing solutions for Turkey (e-Fatura) are mostly partner extensions with their own tables.

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Connector - Avalara `$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4`; E-Document Connector - Continia `$31ef535a-1182-4354-98e8-e0e66a587055`; E-Document Connector - Pagero `$d852a468-263e-49e5-bfda-f09e33342b89`; E-Document Connector - SignUp `$b56171bd-9a8e-47ad-a527-99f476d5af83`; E-Document Connector - Logiq `$f4a198ad-cd8c-44bb-aff1-814e0e28ab79`; E-Document Connector - B2Brouter `$b4305a63-f987-425b-8520-ca9ccf7b22b6`; E-Document Connector - FORNAV `$0addc017-80c4-40ad-bac6-5852f4fc4c55`; E-Document Connector - Microsoft 365 `$ec6b3b0e-f983-408b-8476-bafb4368ecbc`.

**Primary key:** `Entry No`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No` | Integer |  | Running number that identifies the entry |
| `Document Record ID` | RecordId |  | RecordID of the document |
| `Bill-to/Pay-to No.` | Code | 20 | Number of the customer billed or the vendor paid |
| `Bill-to/Pay-to Name` | Text | 100 | Name of the customer billed or the vendor paid |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Document Type` | Enum |  | Type of document the record belongs to |
| `Document Date` | Date |  | Date on the document itself |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Amount Incl. VAT` | Decimal |  | Total with VAT added |
| `Amount Excl. VAT` | Decimal |  | Amount excluding VAT |
| `Index In Batch` | Integer |  | Order in the batch |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Direction` | Enum |  | Direction (0 Outgoing, 1 Incoming) |
| `Incoming E-Document No.` | Text | 50 | Number of the incoming e-document |
| `Table ID` | Integer |  | Number of the table referred to |
| `Table Name` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Status` | Enum |  | Stage the record is in (0 In progress, 1 Processed, 2 Error, 3 Canceled) |
| `Document Sending Profile` | Code | 20 | How documents are sent: printer, email, e-document |
| `Source Type` | Enum |  | Type of record it comes from (0 Customer, 1 Vendor, 2 Location, 3 Company) |
| `Data Exch. Def. Code` | Code | 20 | Data exchange definition code |
| `Receiving Company VAT Reg. No.` | Text | 20 | VAT registration number of the receiving company |
| `Receiving Company GLN` | Code | 13 | GLN of the receiving company |
| `Receiving Company Name` | Text | 150 | Name of the receiving company |
| `Receiving Company Address` | Text | 200 | Address of the receiving company |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Workflow Code` | Code | 20 | Workflow it belongs to |
| `Workflow Step Instance ID` | Guid |  | Workflow step instance (GUID) |
| `Job Queue Entry ID` | Guid |  | Job queue entry |
| `Journal Line System ID` | Guid |  | SystemId of the journal line created |
| `Receiving Company Id` | Text | 250 | ID of the receiving company in the service |
| `Unstructured Data Entry No.` | Integer |  | Data entry number of the original file (PDF) |
| `Structured Data Entry No.` | Integer |  | Data entry number of the structured data (XML) |
| `Service` | Code | 20 | E-document service code |
| `File Name` | Text | 256 | Name of the file with its extension |
| `Service Integration` | Enum |  | Service connection (0 No Integration, 6361 Pagero, 6370 Avalara, 6381 OneDrive, 6382 SharePoint, 6383 Outlook, 6390 Continia, 6410 FORNAV, 6432 Logiq, 6440 ExFlow E-Invoicing, 6490 B2Brouter) |
| `Source Details` | Text | 2048 | Source details |
| `Additional Source Details` | Text | 2048 | Additional source details |
| `Import Processing Status` | Enum |  | Import phase (0 Unprocessed, 1 Readable, 2 Ready for draft, 3 Draft ready, 4 Processed); FlowField, not in SQL, calculated from E-Document Service Status |
| `Structure Data Impl.` | Enum |  | How it is converted to structured data (0 Unspecified, 1 Already Structured, 2 Azure Document Intelligence, 3 MLLM Extraction) |
| `Read into Draft Impl.` | Enum |  | How it is read into a draft (0 Unspecified, 1 Blank Draft, 2 ADI, 3 PEPPOL, 4 MLLM, 5 Data Exchange Purchase) |
| `Process Draft Impl.` | Enum |  | How the draft is processed (0 Purchase Document, 1 Purchase Invoice, 2 Purchase Credit Memo, 3 Sales Order) |
| `Receiving Company Reg. No.` | Text | 20 | Registration number of the receiving company |
| `Clearance Date` | DateTime |  | Time it was cleared by the tax authority |
| `Last Clearance Request Time` | DateTime |  | Time of the last approval request |
| `Avalara Document Id` | Text | 50 | Avalara document ID; added by E-Document Connector - Avalara |
| `Avalara Response Value` | Text | 100 | Response value from Avalara; added by E-Document Connector - Avalara |
| `Continia Document Id` | Guid |  | Continia document ID; added by E-Document Connector - Continia |
| `File Id` | Text | 50 | File ID; added by E-Document Connector - Pagero |
| `Document Id` | Text | 50 | Document ID; added by E-Document Connector - Pagero |
| `SignUp Document Id` | Text | 50 | SignUp document ID; added by E-Document Connector - SignUp |
| `Logiq External Document Id` | Text | 50 | Logiq document ID; added by E-Document Connector - Logiq |
| `B2Brouter File Id` | Integer |  | B2Brouter file ID; added by E-Document Connector - B2Brouter |
| `ForNAV Edoc. ID` | Text | 80 | ForNAV e-document ID; added by E-Document Connector - FORNAV |
| `Outlook Mail Message Id` | Text | 2048 | Outlook message ID; added by E-Document Connector - Microsoft 365 |
| `Outlook Message Attachment Id` | Text | 2048 | Outlook attachment ID; added by E-Document Connector - Microsoft 365 |
| `Drive Item Id` | Text | 2048 | OneDrive/SharePoint file ID; added by E-Document Connector - Microsoft 365 |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Matches Code |
| `Data Exch. Def. Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Workflow Code` | [`Workflow`](21-sistem.md#workflow) | Matches Code |
| `Job Queue Entry ID` | [`Job Queue Entry`](21-sistem.md#job-queue-entry) | Matches ID |
| `Unstructured Data Entry No.` | [`E-Doc. Data Storage`](#e-doc-data-storage) | Matches Entry No. |
| `Structured Data Entry No.` | [`E-Doc. Data Storage`](#e-doc-data-storage) | Matches Entry No. |
| `Service` | [`E-Document Service`](#e-document-service) | Matches Code |

## E-Document Service

E-document services (connected provider and format)

> Table number 6103. SQL name: `[COMPANY NAME$E-Document Service$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Description` | Text | 250 | Text that describes the record |
| `Document Format` | Enum |  | Document format (0 Data Exchange, 1 PEPPOL BIS 3.0) |
| `Service Integration` | Enum |  | Service connection; to be removed |
| `Use Batch Processing` | Boolean |  | Process in batches |
| `Update Order` | Boolean |  | Update the order |
| `Create Journal Lines` | Boolean |  | Create a journal line |
| `Validate Receiving Company` | Boolean |  | Validate the receiving company |
| `Resolve Unit Of Measure` | Boolean |  | Look up the unit of measure |
| `Lookup Item Reference` | Boolean |  | Look up the item reference |
| `Lookup Item GTIN` | Boolean |  | Match on GTIN (barcode) |
| `Lookup Account Mapping` | Boolean |  | Use the account mapping |
| `Validate Line Discount` | Boolean |  | Validate line discounts |
| `Apply Invoice Discount` | Boolean |  | Apply the invoice discount |
| `Verify Totals` | Boolean |  | Validate totals |
| `General Journal Template Name` | Code | 10 | Name of the general journal template |
| `General Journal Batch Name` | Code | 10 | Name of the general journal batch |
| `Auto Import` | Boolean |  | Import automatically |
| `Import Start Time` | Time |  | Starting time of the import |
| `Import Minutes between runs` | Integer |  | Minutes between imports |
| `Batch Mode` | Enum |  | Batch sending mode (1 Threshold, 2 Recurrent) |
| `Batch Threshold` | Integer |  | Threshold for batch sending |
| `Batch Start Time` | Time |  | Start time of batch sending |
| `Batch Minutes between runs` | Integer |  | Minutes between batches |
| `Batch Recurrent Job Id` | Guid |  | ID of the batch sending job |
| `Import Recurrent Job Id` | Guid |  | ID of the import job |
| `Service Integration V2` | Enum |  | Service connection (0 No Integration, 6361 Pagero, 6370 Avalara, 6381 OneDrive, 6382 SharePoint, 6383 Outlook, 6390 Continia, 6410 FORNAV, 6432 Logiq, 6440 ExFlow E-Invoicing, 6490 B2Brouter) |
| `Import Process` | Enum |  | Import process (0 Version 1.0, 1 Version 2.0) |
| `Automatic Import Processing` | Enum |  | Process incoming documents automatically (0 Yes, 1 No) |
| `Read into Draft Impl.` | Enum |  | How it is read into a draft (0 Unspecified, 1 Blank Draft, 2 ADI, 3 PEPPOL, 4 MLLM, 5 Data Exchange Purchase) |
| `Embed PDF in export` | Boolean |  | Embed the PDF in the file |
| `Export Eligibility Evaluator` | Enum |  | App that selects the document to send |
| `Item Charge E-Invoice Mapping` | Enum |  | How the item charge is shown on e-invoices (0 Automatic, 1 Document Level Allowance/Charge, 2 Invoice Line Allowance/Charge, 3 Invoice Line with Unit Code) |
| `Verify Purch. Total Amounts` | Boolean |  | Validate purchase totals |
| `Processing Customizations` | Enum |  | Processing customization |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `General Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `General Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Matches Name; Journal Template Name = General Journal Template Name |

## E-Document Service Status

Status of an e-document for each service

> Table number 6138. SQL name: `[COMPANY NAME$E-Document Service Status$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `E-Document Entry No, E-Document Service Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Document Entry No` | Integer |  | Entry of the e-document it belongs to |
| `E-Document Service Code` | Code | 20 | E-document service code |
| `Status` | Enum |  | Stage the record is in |
| `Import Processing Status` | Enum |  | Import phase (0 Unprocessed, 1 Readable, 2 Ready for draft, 3 Draft ready, 4 Processed) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Entry No` | [`E-Document`](#e-document) | Matches Entry No |
| `E-Document Service Code` | [`E-Document Service`](#e-document-service) | Matches Code |

## E-Document Log

Status log of e-documents

> Table number 6124. SQL name: `[COMPANY NAME$E-Document Log$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `E-Doc. Entry No` | Integer |  | Entry of the e-document it belongs to |
| `Service Code` | Code | 20 | Service code |
| `E-Doc. Data Storage Entry No.` | Integer |  | Data entry number |
| `E-Doc. Data Storage Size` | Integer |  | Data size; FlowField, not in SQL, calculated from E-Doc. Data Storage |
| `Status` | Enum |  | Stage the record is in |
| `Service Integration` | Enum |  | Service connection; to be removed |
| `Document Type` | Enum |  | Type of document the record belongs to |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Service Integration V2` | Enum |  | Service connection (0 No Integration, 6361 Pagero, 6370 Avalara, 6381 OneDrive, 6382 SharePoint, 6383 Outlook, 6390 Continia, 6410 FORNAV, 6432 Logiq, 6440 ExFlow E-Invoicing, 6490 B2Brouter) |
| `Document Format` | Enum |  | Document format (0 Data Exchange, 1 PEPPOL BIS 3.0) |
| `Processing Status` | Enum |  | Processing stage (0 Unprocessed, 1 Readable, 2 Ready for draft, 3 Draft ready, 4 Processed) |
| `Step Undone` | Boolean |  | Step was undone |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Doc. Entry No` | [`E-Document`](#e-document) | Matches Entry No |
| `Service Code` | [`E-Document Service`](#e-document-service) | Matches Code |
| `E-Doc. Data Storage Entry No.` | [`E-Doc. Data Storage`](#e-doc-data-storage) | Matches Entry No. |

## E-Document Integration Log

Requests and responses exchanged with an e-document service

> Table number 6127. SQL name: `[COMPANY NAME$E-Document Integration Log$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `E-Doc. Entry No` | Integer |  | Entry of the e-document it belongs to |
| `Service Code` | Code | 20 | Service code |
| `Request Blob` | Blob |  | Content of the request sent |
| `Response Blob` | Blob |  | Content of the incoming response |
| `Response Status` | Integer |  | HTTP response code |
| `Method` | Text | 10 | HTTP method |
| `Request URL` | Text | 2048 | Request address |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Doc. Entry No` | [`E-Document`](#e-document) | Matches Entry No |
| `Service Code` | [`E-Document Service`](#e-document-service) | Matches Code |

## E-Doc. Service Supported Type

Document types supported by the service

> Table number 6122. SQL name: `[COMPANY NAME$E-Doc_ Service Supported Type$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Connector - SignUp `$b56171bd-9a8e-47ad-a527-99f476d5af83`.

**Primary key:** `E-Document Service Code, Source Document Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Document Service Code` | Code | 20 | E-document service code |
| `Source Document Type` | Enum |  | Type of the source document |
| `Direction` | Enum |  | Direction (0 Both, 1 Outgoing, 2 Incoming) |
| `Profile Id` | Integer |  | Profile ID; added by E-Document Connector - SignUp |
| `Profile Name` | Text | 250 | Profile name; FlowField, not in SQL, calculated from SignUp Metadata Profile; added by E-Document Connector - SignUp |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Service Code` | [`E-Document Service`](#e-document-service) | Matches Code |
| `Profile Id` | [`SignUp Metadata Profile`](#signup-metadata-profile) | Matches Profile ID |

## E-Doc. Data Storage

Content of e-document files

> Table number 6125. SQL name: `[COMPANY NAME$E-Doc_ Data Storage$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Data Storage` | Blob |  | File content |
| `Data Storage Size` | Integer |  | File size |
| `Name` | Text | 256 | Name shown for the record |
| `File Format` | Enum |  | File format (0 Unspecified, 1 PDF, 2 XML, 3 JSON) |

## E-Doc. Service Data Exch. Def.

Data exchange definitions of an e-document service by document type

> Table number 6139. SQL name: `[COMPANY NAME$E-Doc_ Service Data Exch_ Def_$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `E-Document Format Code, Document Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Document Format Code` | Code | 20 | E-document format code |
| `Document Type` | Enum |  | Type of document the record belongs to |
| `Impt. Data Exchange Def. Code` | Code | 20 | Code of the data definition for import |
| `Impt. Data Exchange Def. Name` | Text | 100 | Name of the data definition for import; FlowField, not in SQL, calculated from Data Exch. Def |
| `Expt. Data Exchange Def. Code` | Code | 20 | Code of the data definition for sending |
| `Expt. Data Exchange Def. Name` | Text | 100 | Name of the data definition for sending; FlowField, not in SQL, calculated from Data Exch. Def |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Impt. Data Exchange Def. Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Matches Code |
| `Expt. Data Exchange Def. Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Matches Code |

## E-Doc. Mapping

Value conversion rules for e-documents

> Table number 6118. SQL name: `[COMPANY NAME$E-Doc_ Mapping$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Code, Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Code` | Code | 20 | Short code that identifies the record |
| `Table ID` | Integer |  | Number of the table referred to |
| `Table ID Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Field ID` | Integer |  | Number of the field in its table |
| `Field ID Caption` | Text | 250 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Transformation Rule` | Code | 20 | Transformation rule |
| `Find Value` | Text | 250 | Value to find |
| `Replace Value` | Text | 250 | Replacement value |
| `Indent` | Integer |  | Indentation |
| `Used` | Boolean |  | Used |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `For Import` | Boolean |  | For import |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Code` | [`E-Document Service`](#e-document-service) | Matches Code |
| `Transformation Rule` | [`Transformation Rule`](23-veri-entegrasyon.md#transformation-rule) | Matches Code |

## E-Doc. Mapping Log

Value conversions applied to e-documents

> Table number 6123. SQL name: `[COMPANY NAME$E-Doc_ Mapping Log$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `E-Doc Log Entry No.` | Integer |  | Number of the e-document log entry |
| `E-Doc Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `Table ID` | Integer |  | Number of the table referred to |
| `Table ID Caption` | Text | 250 | Name of the table referred to; FlowField, not in SQL, calculated from AllObjWithCaption |
| `Field ID` | Integer |  | Number of the field in its table |
| `Field ID Caption` | Text | 250 | Name of the field in its table; FlowField, not in SQL, calculated from Field |
| `Find Value` | Text | 250 | Value to find |
| `Replace Value` | Text | 250 | Replacement value |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Doc Log Entry No.` | [`E-Document Log`](#e-document-log) | Matches Entry No. |
| `E-Doc Entry No.` | [`E-Document`](#e-document) | Matches Entry No |

## E-Doc. Record Link

Link between an e-document draft and the records created from it

> Table number 6141. SQL name: `[COMPANY NAME$E-Doc_ Record Link$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `Source Table No.` | Integer |  | Number of the source table |
| `Source SystemId` | Guid |  | SystemId of the source record |
| `Target Table No.` | Integer |  | Number of the target table |
| `Target SystemId` | Guid |  | SystemId of the target record |

## E-Document Purchase Header

Draft purchase document header read from an incoming e-invoice

> Table number 6100. SQL name: `[COMPANY NAME$E-Document Purchase Header$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `E-Document Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `Customer Company Name` | Text | 250 | Name of the receiving company as written on the document |
| `Customer Company Id` | Text | 250 | ID of the receiving company as written on the document |
| `Purchase Order No.` | Text | 100 | Purchase order it is linked to |
| `Sales Invoice No.` | Text | 100 | Invoice number of the vendor |
| `Invoice Date` | Date |  | Invoice date |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Document Date` | Date |  | Date on the document itself |
| `Vendor Company Name` | Text | 250 | Vendor name as written on the document |
| `Vendor Address` | Text | 250 | Address of the vendor |
| `Vendor Address Recipient` | Text | 250 | Contact at the vendor address |
| `Customer Address` | Text | 250 | Address of the recipient |
| `Customer Address Recipient` | Text | 250 | Contact at the recipient address |
| `Billing Address` | Text | 250 | Billing address |
| `Billing Address Recipient` | Text | 250 | Contact at the billing address |
| `Shipping Address` | Text | 250 | Shipping address |
| `Shipping Address Recipient` | Text | 250 | Contact at the shipping address |
| `Sub Total` | Decimal |  | Subtotal |
| `Total Discount` | Decimal |  | Total discount |
| `Total VAT` | Decimal |  | Total VAT |
| `Total` | Decimal |  | Total |
| `Amount Due` | Decimal |  | Amount to pay |
| `Previous Unpaid Balance` | Decimal |  | Previous unpaid balance |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Remittance Address` | Text | 250 | Remittance address |
| `Remittance Address Recipient` | Text | 250 | Contact at the remittance address |
| `Service Address` | Text | 250 | Service address |
| `Service Address Recipient` | Text | 250 | Contact at the service address |
| `Service Start Date` | Date |  | Service start date |
| `Service End Date` | Date |  | Service end date |
| `Vendor VAT Id` | Text | 100 | VAT registration number of the vendor |
| `Customer VAT Id` | Text | 100 | VAT registration number of the recipient |
| `Payment Terms` | Text | 250 | Payment terms |
| `Customer GLN` | Text | 13 | GLN of the recipient |
| `Vendor GLN` | Text | 13 | GLN of the vendor |
| `Vendor External Id` | Text | 250 | External ID of the vendor |
| `Vendor Contact Name` | Text | 250 | Contact person at the vendor |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Applies-to Doc. No.` | Text | 100 | Number of the document to apply to |
| `Vendor Invoice No.` | Text | 100 | Invoice number of the vendor |
| `Several Invoices Referenced` | Boolean |  | Refers to more than one invoice |
| `[BC] Vendor No.` | Code | 20 | Matched vendor |
| `[BC] Purchase Order No.` | Code | 20 | Matched purchase order |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Matches Entry No |
| `[BC] Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `[BC] Purchase Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No. |

## E-Document Purchase Line

Draft purchase document lines read from an incoming e-invoice

> Table number 6101. SQL name: `[COMPANY NAME$E-Document Purchase Line$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `E-Document Entry No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Date` | Date |  | Date of the record |
| `Product Code` | Text | 100 | Product code as written on the document |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Unit Price` | Decimal |  | Unit sales price |
| `Sub Total` | Decimal |  | Subtotal |
| `Total Discount` | Decimal |  | Total discount |
| `VAT Rate` | Decimal |  | VAT rate |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `[BC] Purchase Line Type` | Enum |  | Type of the purchase line to create (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account) |
| `[BC] Purchase Type No.` | Code | 20 | Item or account number of the purchase line to create |
| `[BC] Unit of Measure` | Code | 20 | Unit of measure of the line to create |
| `[BC] Deferral Code` | Code | 10 | Deferral template of the line to create |
| `[BC] Shortcut Dimension 1 Code` | Code | 20 | Shortcut dimension 1 of the line to create |
| `[BC] Shortcut Dimension 2 Code` | Code | 20 | Shortcut dimension 2 of the line to create |
| `[BC] Item Reference No.` | Code | 50 | Item reference of the line to create |
| `[BC] Variant Code` | Code | 10 | Variant of the line to create |
| `[BC] Dimension Set ID` | Integer |  | Dimension set of the line to create |
| `[BC] VAT Prod. Posting Group` | Code | 20 | VAT product group of the line to create |
| `E-Doc. Purch. Line History Id` | Integer |  | Historical line match that was used |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Matches Entry No |
| `[BC] Purchase Type No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when [BC] Purchase Line Type = blank |
| `[BC] Purchase Type No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when [BC] Purchase Line Type = G/L Account |
| `[BC] Purchase Type No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when [BC] Purchase Line Type = Fixed Asset |
| `[BC] Purchase Type No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when [BC] Purchase Line Type = Charge (Item) |
| `[BC] Purchase Type No.` | [`Item`](08-stok.md#item) | Matches No.; when [BC] Purchase Line Type = Item |
| `[BC] Purchase Type No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when [BC] Purchase Line Type = Resource |
| `[BC] Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `[BC] Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Matches Deferral Code |
| `[BC] Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `[BC] Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `[BC] Item Reference No.` | [`Item Reference`](08-stok.md#item-reference) | Matches Reference No.; Unit of Measure = [BC] Unit of Measure; Variant Code = [BC] Variant Code |
| `[BC] Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = [BC] Purchase Type No. |
| `[BC] Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches the key |
| `[BC] VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `E-Doc. Purch. Line History Id` | [`E-Doc. Purchase Line History`](#e-doc-purchase-line-history) | Matches Entry No. |

## E-Document Header Mapping

Vendor and order an incoming document header is matched to

> Table number 6102. SQL name: `[COMPANY NAME$E-Document Header Mapping$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `E-Document Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Purchase Order No.` | Code | 20 | Purchase order it is linked to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Matches Entry No |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Purchase Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No. |

## E-Document Line Mapping

Item, account and dimensions an incoming document line is matched to

> Table number 6105. SQL name: `[COMPANY NAME$E-Document Line Mapping$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `E-Document Entry No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Purchase Line Type` | Enum |  | Type of the purchase line (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account) |
| `Purchase Type No.` | Code | 20 | Item or account number of the purchase line |
| `Unit of Measure` | Code | 20 | Unit the quantity is in |
| `Deferral Code` | Code | 10 | Deferral template code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `E-Doc. Purch. Line History Id` | Integer |  | Historical line match that was used |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Matches Entry No |
| `Purchase Type No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Purchase Line Type = blank |
| `Purchase Type No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Purchase Line Type = G/L Account |
| `Purchase Type No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when Purchase Line Type = Fixed Asset |
| `Purchase Type No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Purchase Line Type = Charge (Item) |
| `Purchase Type No.` | [`Item`](08-stok.md#item) | Matches No.; when Purchase Line Type = Item |
| `Purchase Type No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Purchase Line Type = Resource |
| `Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Matches Deferral Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Item Reference No.` | [`Item Reference`](08-stok.md#item-reference) | Matches Reference No.; Unit of Measure = Unit of Measure; Variant Code = Variant Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Purchase Type No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `E-Doc. Purch. Line History Id` | [`E-Doc. Purchase Line History`](#e-doc-purchase-line-history) | Matches Entry No. |

## E-Document Line - Field

Values of additional fields on draft purchase lines

> Table number 6110. SQL name: `[COMPANY NAME$E-Document Line - Field$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `E-Document Entry No., Line No., Field No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Field No.` | Integer |  | Number of the field in its table |
| `Text Value` | Text | 2048 | Text value |
| `Decimal Value` | Decimal |  | Decimal value |
| `Date Value` | Date |  | Date value |
| `Boolean Value` | Boolean |  | Yes/no value |
| `Code Value` | Code | 2048 | Code value |
| `Integer Value` | Integer |  | Integer value |
| `E-Document Service` | Code | 20 | E-document service; FlowField, not in SQL, calculated from E-Document |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Matches Entry No |

## ED Purchase Line Field Setup

Additional fields shown on draft purchase lines

> Table number 6112. SQL name: `[COMPANY NAME$ED Purchase Line Field Setup$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Field No., E-Document Service`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Field No.` | Integer |  | Number of the field in its table |
| `E-Document Service` | Code | 20 | E-document service |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Service` | [`E-Document Service`](#e-document-service) | Matches Code |

## E-Doc. Purchase Line History

Line matches learned from posted purchase lines

> Table number 6140. SQL name: `[COMPANY NAME$E-Doc_ Purchase Line History$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Product Code` | Text | 100 | Product code as written on the document |
| `Description` | Text | 100 | Text that describes the record |
| `Purch. Inv. Line SystemId` | Guid |  | SystemId of the posted invoice line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Purch. Inv. Line SystemId` | [`Purch. Inv. Line`](06-satinalma.md#purch-inv-line) | Matches SystemId |

## E-Doc. Vendor Assign. History

Vendor matches learned from posted invoices

> Table number 6108. SQL name: `[COMPANY NAME$E-Doc_ Vendor Assign_ History$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Vendor Company Name` | Text | 250 | Vendor name as written on the document |
| `Vendor Address` | Text | 250 | Address of the vendor |
| `Vendor VAT Id` | Text | 100 | VAT registration number of the vendor |
| `Vendor GLN` | Text | 13 | GLN of the vendor |
| `Purch. Inv. Header SystemId` | Guid |  | SystemId of the posted invoice |
| `Vendor No From Purch. Header` | Code | 20 | Vendor number on the invoice; FlowField, not in SQL, calculated from Purch. Inv. Header |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Purch. Inv. Header SystemId` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | Matches SystemId |

## E-Doc. PO Matching Setup

Settings for matching e-documents to orders

> Table number 6116. SQL name: `[COMPANY NAME$E-Doc_ PO Matching Setup$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Integer |  | Running number that identifies the entry |
| `PO Matching Config. Receipt` | Enum |  | Receipt handling when matched to an order (0 Always ask, 1 Always receive at posting, 2 Never receive at posting) |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Receive G/L Account Lines` | Boolean |  | Receive G/L account lines |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |

## E-Doc. Purchase Line PO Match

Match between a draft purchase line and an order line

> Table number 6114. SQL name: `[COMPANY NAME$E-Doc_ Purchase Line PO Match$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `E-Doc. Purchase Line SystemId, Purchase Line SystemId, Receipt Line SystemId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Doc. Purchase Line SystemId` | Guid |  | SystemId of the e-document line |
| `Purchase Line SystemId` | Guid |  | SystemId of the purchase line |
| `Receipt Line SystemId` | Guid |  | SystemId of the receipt line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Doc. Purchase Line SystemId` | [`E-Document Purchase Line`](#e-document-purchase-line) | Matches SystemId |
| `Purchase Line SystemId` | [`Purchase Line`](06-satinalma.md#purchase-line) | Matches SystemId |
| `Receipt Line SystemId` | [`Purch. Rcpt. Line`](06-satinalma.md#purch-rcpt-line) | Matches SystemId |

## E-Doc. Finalized PO Match

Finalized matches between e-documents and orders

> Table number 6117. SQL name: `[COMPANY NAME$E-Doc_ Finalized PO Match$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `E-Doc. Purchase Line SystemId, Purchase Line SystemId, Receipt Line SystemId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Doc. Purchase Line SystemId` | Guid |  | SystemId of the e-document line |
| `Purchase Line SystemId` | Guid |  | SystemId of the purchase line |
| `Receipt Line SystemId` | Guid |  | SystemId of the receipt line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Doc. Purchase Line SystemId` | [`E-Document Purchase Line`](#e-document-purchase-line) | Matches SystemId |
| `Purchase Line SystemId` | [`Purchase Line`](06-satinalma.md#purchase-line) | Matches SystemId |
| `Receipt Line SystemId` | [`Purch. Rcpt. Line`](06-satinalma.md#purch-rcpt-line) | Matches SystemId |

## E-Doc. Imported Line

Imported lines to be matched to an order

> Table number 6165. SQL name: `[COMPANY NAME$E-Doc_ Imported Line$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `E-Document Entry No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account) |
| `Description` | Text | 100 | Text that describes the record |
| `Unit Of Measure Code` | Code | 20 | Code of the unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Matched Quantity` | Decimal |  | Matched quantity |
| `Fully Matched` | Boolean |  | Fully matched |
| `Direct Unit Cost` | Decimal |  | Direct unit cost (purchase price) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `No.` | Code | 20 | Number that identifies the record |
| `Converted to Internal Notation` | Boolean |  | Converted to the program's units |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Matches Entry No |

## E-Doc. Order Match

Matching of e-document lines to order lines

> Table number 6164. SQL name: `[COMPANY NAME$E-Doc_ Order Match$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Document Order No., Document Line No., E-Document Entry No., E-Document Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Order No.` | Code | 20 | Number of the order it belongs to |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `E-Document Line No.` | Integer |  | E-document line number |
| `Quantity` | Integer |  | Number of units; to be removed |
| `E-Document Direct Unit Cost` | Decimal |  | Unit price in the e-document |
| `PO Direct Unit Cost` | Decimal |  | Unit price on the order |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Unit of Measure Code` | Code | 20 | Code of the unit the quantity is in |
| `E-Document Description` | Text | 100 | Description in the e-document |
| `PO Description` | Text | 100 | Description on the order |
| `Fully Matched` | Boolean |  | Fully matched |
| `Precise Quantity` | Decimal |  | Unrounded quantity |
| `Learn Matching Rule` | Boolean |  | Learn the match as a rule |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | Matches No. |
| `Document Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Matches Line No.; Document No. = Document Order No. |
| `E-Document Entry No.` | [`E-Document`](#e-document) | Matches Entry No |
| `E-Document Line No.` | [`E-Doc. Imported Line`](#e-doc-imported-line) | Matches Line No.; E-Document Entry No. = E-Document Entry No. |

## E-Document Sales Header

Draft sales document header read from an incoming e-order

> Table number 6153. SQL name: `[COMPANY NAME$E-Document Sales Header$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `E-Document Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `Buyer Company Name` | Text | 250 | Name of the receiving company |
| `Buyer Company Id` | Text | 250 | ID of the receiving company |
| `Buyer Order No.` | Text | 100 | Buyer's order number |
| `Seller Sales Order No.` | Text | 100 | Sales order number of the vendor |
| `Document Date` | Date |  | Date on the document itself |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Note` | Text | 250 | Free text note |
| `Customer Reference` | Text | 100 | Customer reference |
| `Seller Company Name` | Text | 250 | Name of the vendor company |
| `Seller Address` | Text | 250 | Address of the vendor |
| `Seller Address Recipient` | Text | 250 | Contact at the vendor address |
| `Buyer Address` | Text | 250 | Address of the recipient |
| `Buyer Address Recipient` | Text | 250 | Contact at the recipient address |
| `Originator Company Name` | Text | 250 | Company that initiated the order |
| `Accounting Customer Name` | Text | 250 | Name of the customer posted to |
| `Sub Total` | Decimal |  | Subtotal |
| `Total Discount` | Decimal |  | Total discount |
| `Total VAT` | Decimal |  | Total VAT |
| `Total` | Decimal |  | Total |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Buyer VAT Id` | Text | 100 | VAT registration number of the recipient |
| `Seller VAT Id` | Text | 100 | VAT registration number of the vendor |
| `Buyer GLN` | Text | 13 | GLN of the recipient |
| `Seller GLN` | Text | 13 | GLN of the vendor |
| `Order Type Code` | Text | 10 | Order type code |
| `Buyer External Id` | Text | 250 | External ID of the buyer |
| `Buyer Endpoint Id` | Text | 250 | Network (Peppol) address of the recipient |
| `Buyer Endpoint Scheme Id` | Text | 10 | Type of the recipient's network address |
| `Seller Endpoint Id` | Text | 250 | Network (Peppol) address of the vendor |
| `Seller Endpoint Scheme Id` | Text | 10 | Type of the vendor's network address |
| `[BC] Customer No.` | Code | 20 | Matched customer |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Matches Entry No |
| `[BC] Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |

## E-Document Sales Line

Draft sales document lines read from an incoming e-order

> Table number 6154. SQL name: `[COMPANY NAME$E-Document Sales Line$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `E-Document Entry No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `External Line Id` | Text | 100 | Line ID in the document |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Unit Price` | Decimal |  | Unit sales price |
| `Line Extension Amount` | Decimal |  | Net amount of the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `VAT Rate` | Decimal |  | VAT rate |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Buyer Item Id` | Text | 100 | Buyer's product code |
| `Seller Item Id` | Text | 100 | Product code used by the vendor |
| `Standard Item Id` | Text | 100 | Standard product code (GTIN) |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `[BC] Sales Line Type` | Enum |  | Type of the sales line to create (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account, 8000 Subscription) |
| `[BC] Sales Line No.` | Code | 20 | Item or account number of the sales line to create |
| `[BC] Unit of Measure` | Code | 10 | Unit of measure of the line to create |
| `[BC] Item Reference No.` | Code | 50 | Item reference of the line to create |
| `[BC] Variant Code` | Code | 10 | Variant of the line to create |
| `[BC] Shortcut Dimension 1 Code` | Code | 20 | Shortcut dimension 1 of the line to create |
| `[BC] Shortcut Dimension 2 Code` | Code | 20 | Shortcut dimension 2 of the line to create |
| `[BC] Dimension Set ID` | Integer |  | Dimension set of the line to create |
| `Created Shipment Date` | Date |  | Resulting shipment date |
| `Created Planned Delivery Date` | Date |  | Resulting planned delivery date |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Matches Entry No |
| `[BC] Sales Line No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when [BC] Sales Line Type = blank |
| `[BC] Sales Line No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when [BC] Sales Line Type = G/L Account |
| `[BC] Sales Line No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | Matches No.; when [BC] Sales Line Type = Fixed Asset |
| `[BC] Sales Line No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when [BC] Sales Line Type = Charge (Item) |
| `[BC] Sales Line No.` | [`Item`](08-stok.md#item) | Matches No.; when [BC] Sales Line Type = Item |
| `[BC] Sales Line No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when [BC] Sales Line Type = Resource |
| `[BC] Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `[BC] Item Reference No.` | [`Item Reference`](08-stok.md#item-reference) | Matches Reference No.; Unit of Measure = [BC] Unit of Measure; Variant Code = [BC] Variant Code |
| `[BC] Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = [BC] Sales Line No. |
| `[BC] Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `[BC] Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `[BC] Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches the key |

## E-Document Message

Response messages sent and received about an e-document

> Table number 6432. SQL name: `[COMPANY NAME$E-Document Message$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `Message Type` | Enum |  | Message type (0 Unknown, 1 PEPPOL Order Response) |
| `Direction` | Enum |  | Direction (0 Outgoing, 1 Incoming) |
| `Status` | Enum |  | Stage the record is in (0 Created, 1 Sent, 2 Queued, 3 Error, 4 Received, 5 Pending response, 6 Response error) |
| `Data Storage Entry No.` | Integer |  | Data entry number of the message file |
| `Created At` | DateTime |  | Date and time created |
| `Response Type` | Enum |  | Response type (0 None, 1 Acknowledged, 2 Accepted, 3 Rejected, 4 Conditionally accepted) |
| `Service` | Code | 20 | E-document service code |
| `Last Attempt At` | DateTime |  | Time of the last attempt |
| `Retry Count` | Integer |  | Number of attempts |
| `Last Error` | Text | 2048 | Last error message |
| `External Message ID` | Text | 250 | External message ID |
| `External Document ID` | Text | 250 | External document ID |
| `Received At` | DateTime |  | Time received |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Matches Entry No |
| `Data Storage Entry No.` | [`E-Doc. Data Storage`](#e-doc-data-storage) | Matches Entry No. |
| `Service` | [`E-Document Service`](#e-document-service) | Matches Code |

## E-Doc. External Reference

References of an e-document in external systems

> Table number 6434. SQL name: `[COMPANY NAME$E-Doc_ External Reference$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Service` | Code | 20 | E-document service code |
| `External Document ID` | Text | 250 | External document ID |
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `Created At` | DateTime |  | Date and time created |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Service` | [`E-Document Service`](#e-document-service) | Matches Code |
| `E-Document Entry No.` | [`E-Document`](#e-document) | Matches Entry No |

## E-Doc. Payment Occurrence

Payment events of an e-document

> Table number 6433. SQL name: `[COMPANY NAME$E-Doc_ Payment Occurrence$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `Type` | Enum |  | Kind of record (0 Applied, 1 Reversed) |
| `Source Occurrence ID` | Guid |  | ID of the source payment |
| `Original Occurrence Entry No.` | Integer |  | Number of the original payment entry |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Event Date` | Date |  | Date of the event |
| `Detailed Ledger Entry No.` | Integer |  | Number of the detailed entry |
| `Created At` | DateTime |  | Date and time created |
| `Status` | Enum |  | Stage the record is in (0 Pending, 1 Processed, 2 Action Required, 3 Processing, 4 Retry Pending) |
| `Last Attempt At` | DateTime |  | Time of the last attempt |
| `Retry Count` | Integer |  | Number of attempts |
| `Last Error` | Text | 2048 | Last error message |
| `Next Attempt At` | DateTime |  | Time of the next attempt |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Matches Entry No |
| `Original Occurrence Entry No.` | [`E-Doc. Payment Occurrence`](#e-doc-payment-occurrence) | Matches Entry No. |

## E-Document Notification

Notifications shown on the e-document draft

> Table number 6126. SQL name: `[COMPANY NAME$E-Document Notification$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `E-Document Entry No., ID, User Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `E-Document Entry No.` | Integer |  | Entry of the e-document it belongs to |
| `ID` | Guid |  | Identification number |
| `User Id` | Code | 50 | User the record belongs to or who created it |
| `Type` | Enum |  | Kind of record (0 blank, 1 Vendor Matched By Name Not Address, 2 Sub Total Mismatch) |
| `Message` | Text | 1024 | Text of the message |
| `Dismissed` | Boolean |  | Dismissed |

## Service Participant

Network identifiers of customers and vendors in an e-document service

> Table number 6104. SQL name: `[COMPANY NAME$Service Participant$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core app).

**Primary key:** `Service, Participant Type, Participant`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Service` | Code | 20 | E-document service code |
| `Participant Type` | Enum |  | Participant type (0 Customer, 1 Vendor, 2 Location, 3 Company) |
| `Participant` | Code | 20 | Attendee or participant number |
| `Participant Identifier` | Text | 200 | Network identifier of the participant |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Service` | [`E-Document Service`](#e-document-service) | Matches Code |
| `Participant` | [`Customer`](02-musteri.md#customer) | Matches No.; when Participant Type = Customer |
| `Participant` | [`Vendor`](03-satici.md#vendor) | Matches No.; when Participant Type = Vendor |

## Continia Connection Setup

Settings of the Continia e-document connection

> Table number 6390. SQL name: `[Continia Connection Setup$31ef535a-1182-4354-98e8-e0e66a587055]` (E-Document Connector - Continia app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `PK`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PK` | Code | 10 | Primary key |
| `Client Id` | Guid |  | Application (client) ID |
| `Client Secret` | Guid |  | Storage key of the client secret |
| `Local Client Identifier` | Code | 50 | Storage ID of the client ID |
| `Access Token` | Guid |  | Storage key of the access token |
| `Token Timestamp` | DateTime |  | Time the token was obtained |
| `Expires In (ms)` | Integer |  | Lifetime of the token (milliseconds) |
| `Subscription Status` | Enum |  | Status of the subscription (0 Not Subscribed, 1 Subscription, 2 Unsubscribed) |
| `No. Of Participations` | Integer |  | Number of participations; FlowField, not in SQL, calculated from Continia Participation |

## Continia Participation

Registrations in the e-document network through Continia

> Table number 6391. SQL name: `[COMPANY NAME$Continia Participation$31ef535a-1182-4354-98e8-e0e66a587055]` (E-Document Connector - Continia app).

**Primary key:** `Network, Identifier Type Id, Identifier Value`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Network` | Enum |  | E-document network (0 Peppol, 1 NemHandel) |
| `Identifier Type Id` | Guid |  | Identifier type |
| `Identifier Value` | Code | 50 | Identifier value |
| `Company Name` | Text | 100 | Name of the company the record belongs to |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Address` | Text | 100 | Street address |
| `Post Code` | Code | 20 | Postal code |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `County` | Text | 30 | County or state |
| `Your Name` | Text | 100 | Name of the person who registered |
| `Contact Name` | Text | 100 | Name of the contact person |
| `Contact Phone No.` | Text | 30 | Phone of the contact |
| `Contact Email` | Text | 80 | Email of the contact |
| `Publish in Registry` | Boolean |  | Publish in the network directory |
| `Registration Status` | Enum |  | Registration status (0 Draft, 1 Pending approval, 2 Connected, 3 Rejected, 4 Disabled) |
| `Signatory Name` | Text | 100 | Name of the signatory |
| `Signatory Email` | Text | 80 | Email of the signatory |
| `Id` | Guid |  | Record ID (GUID) |
| `Created` | DateTime |  | Date and time created |
| `Updated` | DateTime |  | Time updated |
| `Cdn Timestamp` | Text | 250 | Timestamp on the Continia side |
| `Published in Registry` | Boolean |  | Published in the network directory |
| `Identifier Scheme Id` | Text | 50 | Identifier scheme; FlowField, not in SQL, calculated from Continia Network Identifier |
| `Partner Id` | Code | 20 | Business partner ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Identifier Type Id` | [`Continia Network Identifier`](#continia-network-identifier) | Matches Id; Network = Network |

## Continia Activated Net. Prof.

Document profiles activated in the Continia registration

> Table number 6392. SQL name: `[COMPANY NAME$Continia Activated Net_ Prof_$31ef535a-1182-4354-98e8-e0e66a587055]` (E-Document Connector - Continia app).

**Primary key:** `Network, Identifier Type Id, Identifier Value, Network Profile Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Network` | Enum |  | E-document network (0 Peppol, 1 NemHandel) |
| `Identifier Type Id` | Guid |  | Identifier type |
| `Identifier Value` | Code | 50 | Identifier value |
| `Network Profile Id` | Guid |  | Network profile ID |
| `Profile Direction` | Enum |  | Direction of the profile (0 Outbound, 1 Inbound, 2 Both) |
| `Id` | Guid |  | Record ID (GUID) |
| `Created` | DateTime |  | Date and time created |
| `Updated` | DateTime |  | Time updated |
| `Disabled` | DateTime |  | Time it was turned off |
| `Network Profile Description` | Text | 250 | Description of the network profile; FlowField, not in SQL, calculated from Continia Network Profile |
| `E-Document Service Code` | Code | 20 | E-document service code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Identifier Type Id` | [`Continia Network Identifier`](#continia-network-identifier) | Matches Id; Network = Network |
| `Network Profile Id` | [`Continia Network Profile`](#continia-network-profile) | Matches Id; Network = Network |
| `E-Document Service Code` | [`E-Document Service`](#e-document-service) | Matches Code |

## Continia Network Profile

Document profiles supported by Continia

> Table number 6394. SQL name: `[COMPANY NAME$Continia Network Profile$31ef535a-1182-4354-98e8-e0e66a587055]` (E-Document Connector - Continia app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Guid |  | Record ID (GUID) |
| `Network` | Enum |  | E-document network (0 Peppol, 1 NemHandel) |
| `Process Identifier` | Text | 250 | Process identifier |
| `Document Identifier` | Text | 250 | Document identifier |
| `Description` | Text | 250 | Text that describes the record |
| `Customization Id` | Text | 250 | Customization identifier |
| `Enabled` | Boolean |  | In use at the moment |
| `Mandatory` | Boolean |  | Mandatory |
| `Mandatory for Country` | Code | 50 | Countries where it is mandatory |

## Continia Network Identifier

Identifier types supported by Continia

> Table number 6393. SQL name: `[COMPANY NAME$Continia Network Identifier$31ef535a-1182-4354-98e8-e0e66a587055]` (E-Document Connector - Continia app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Guid |  | Record ID (GUID) |
| `Network` | Enum |  | E-document network (0 Peppol, 1 NemHandel) |
| `Identifier Type Id` | Text | 4 | Identifier type |
| `Description` | Text | 250 | Text that describes the record |
| `Scheme Id` | Text | 50 | Identifier scheme code |
| `Default` | Boolean |  | Used when nothing else is chosen |
| `Default in Country` | Code | 10 | Countries it is the default for |
| `VAT in Country` | Code | 10 | Countries where it counts as the VAT number |
| `ICD Code` | Boolean |  | Whether it is an ICD code |
| `Validation Rule` | Text | 50 | Validation rule |
| `Enabled` | Boolean |  | In use at the moment |

## E-Doc. Ext. Connection Setup

Settings of the Pagero e-document connection

> Table number 6361. SQL name: `[COMPANY NAME$E-Doc_ Ext_ Connection Setup$d852a468-263e-49e5-bfda-f09e33342b89]` (E-Document Connector - Pagero app).

**Primary key:** `PK`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PK` | Code | 10 | Primary key |
| `OAuth Feature GUID` | Guid |  | GUID of the OAuth feature |
| `Authentication URL` | Text | 250 | Authentication address |
| `FileAPI URL` | Text | 250 | Address of the file API |
| `Fileparts URL` | Text | 250 | Address of the file parts API |
| `DocumentAPI URL` | Text | 250 | Address of the document API |
| `Redirect URL` | Text | 250 | Redirect address |
| `Company Id` | Text | 100 | Company ID |
| `Client ID` | Guid |  | Storage key of the client ID |
| `Client Secret` | Guid |  | Storage key of the client secret |
| `Send Mode` | Enum |  | Sending environment (0 Production, 1 Test, 2 Certification) |
| `E-Document Service` | Code | 20 | E-document service |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `E-Document Service` | [`E-Document Service`](#e-document-service) | Matches Code |

## SignUp Connection Setup

Settings of the SignUp e-document connection

> Table number 6440. SQL name: `[SignUp Connection Setup$b56171bd-9a8e-47ad-a527-99f476d5af83]` (E-Document Connector - SignUp app).

> It is independent of companies: all companies use the same table, and the SQL name has no company name.

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Authentication URL` | Text | 2048 | Authentication address |
| `Client ID` | Guid |  | Storage key of the client ID |
| `Client Secret` | Guid |  | Storage key of the client secret |
| `Environment Type` | Enum |  | Environment type (0 Production, 1 Test) |
| `Service URL` | Text | 2048 | Service address |
| `Marketplace App ID` | Guid |  | Storage ID of the marketplace app ID |
| `Marketplace Secret` | Guid |  | Storage ID of the marketplace secret |
| `Marketplace Tenant` | Guid |  | Storage ID of the marketplace tenant |
| `Marketplace URL` | Text | 2048 | Marketplace address |
| `Client Tenant` | Guid |  | Storage ID of the client tenant |

## SignUp Metadata Profile

SignUp document profiles

> Table number 6441. SQL name: `[COMPANY NAME$SignUp Metadata Profile$b56171bd-9a8e-47ad-a527-99f476d5af83]` (E-Document Connector - SignUp app).

**Primary key:** `Profile ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Profile ID` | Integer |  | Profile ID |
| `Profile Name` | Text | 250 | Profile name |
| `Process Identifier Scheme` | Text | 250 | Scheme of the process identifier |
| `Process Identifier Value` | Text | 2048 | Value of the process identifier |
| `Document Identifier Scheme` | Text | 250 | Scheme of the document identifier |
| `Document Identifier Value` | Text | 2048 | Value of the document identifier |

## Logiq Connection Setup

Settings of the Logiq e-document connection

> Table number 6430. SQL name: `[COMPANY NAME$Logiq Connection Setup$f4a198ad-cd8c-44bb-aff1-814e0e28ab79]` (E-Document Connector - Logiq app).

**Primary key:** `PK`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PK` | Code | 20 | Primary key |
| `Authentication URL` | Text | 100 | Authentication address |
| `Base URL` | Text | 100 | Base address of the service |
| `File List Endpoint` | Text | 100 | Endpoint for the file list |
| `Environment` | Enum |  | Environment (0 Pilot, 1 Production) |
| `Client ID` | Text | 100 | Client ID |

## Logiq Connection User Setup

User settings of the Logiq connection

> Table number 6431. SQL name: `[COMPANY NAME$Logiq Connection User Setup$f4a198ad-cd8c-44bb-aff1-814e0e28ab79]` (E-Document Connector - Logiq app).

**Primary key:** `User ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Username` | Text | 100 | Sign-in name of the user |
| `Password - Key` | Guid |  | Storage ID of the password |
| `Access Token - Key` | Guid |  | Storage ID of the access token |
| `Access Token Expiration` | DateTime |  | Expiry of the access token |
| `Refresh Token - Key` | Guid |  | Storage ID of the refresh token |
| `Refresh Token Expiration` | DateTime |  | Expiry of the refresh token |
| `API Engine` | Enum |  | API engine used (0 blank, 1 Engine 1, 2 Engine 3) |
| `Document Transfer Endpoint` | Text | 100 | Endpoint for sending documents |
| `Document Status Endpoint` | Text | 100 | Endpoint for the document status |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## B2Brouter Setup

Settings of the B2Brouter e-document connection

> Table number 6490. SQL name: `[COMPANY NAME$B2Brouter Setup$b4305a63-f987-425b-8520-ca9ccf7b22b6]` (E-Document Connector - B2Brouter app).

**Primary key:** `PK`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PK` | Code | 20 | Primary key |
| `Production Project` | Text | 1024 | Live project ID |
| `Sandbox Project` | Text | 1024 | Sandbox project ID |
| `Sandbox Mode` | Boolean |  | Use the sandbox environment |

## ForNAV Peppol Setup

Settings of the ForNAV Peppol connection

> Table number 6414. SQL name: `[COMPANY NAME$ForNAV Peppol Setup$0addc017-80c4-40ad-bac6-5852f4fc4c55]` (E-Document Connector - FORNAV app).

**Primary key:** `PK`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `PK` | Guid |  | Primary key |
| `Name` | Text | 100 | Name shown for the record |
| `Phone No.` | Text | 30 | Phone |
| `TermsAccepted` | Boolean |  | Terms were accepted |
| `Authorized` | Boolean |  | Authorized |
| `Client Id` | Text | 100 | Application (client) ID |
| `Oauth Setup Request Sent` | Date |  | Date the OAuth setup request was sent |
| `E-Mail` | Text | 80 | Email address |
| `Home Page` | Text | 255 | Website |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Add contact information` | Boolean |  | Include communication information |
| `Contact Person` | Text | 50 | Name of the contact person |
| `E-Document Service` | Code | 20 | E-document service |
| `Document Sending Profile` | Code | 20 | How documents are sent: printer, email, e-document |
| `Status` | Option |  | Stage the record is in (0 Not Published, 1 Published, 2 Published in another company or installation, 3 Offline, 4 Unlicensed, 5 Published by another access point, 6 Waiting for approval by ForNAV, 7 Published by ForNAV using another AAD tenant) |
| `Demo Company` | Boolean |  | Demo company |
| `Test` | Boolean |  | Sandbox environment |
| `Identification Code` | Code | 10 | Identification code type |
| `Identification Value` | Text | 50 | Identifier value |
| `Address` | Text | 500 | Street address |
| `Language` | Text | 2 | Language |
| `PublishMsg` | Blob |  | Message for publishing |
| `SetupNotification` | Blob |  | Setup notification |
| `SetupNotificationUrl` | Text | 50 | Link of the setup notification |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `E-Document Service` | [`E-Document Service`](#e-document-service) | Matches Code |
| `Document Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Matches Code |

## ForNAV Incoming E-Document

E-documents received through ForNAV

> Table number 6415. SQL name: `[COMPANY NAME$ForNAV Incoming E-Document$0addc017-80c4-40ad-bac6-5852f4fc4c55]` (E-Document Connector - FORNAV app).

**Primary key:** `ID, DocType`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Text | 80 | Identification number |
| `DocNo` | Text | 20 | Number of the document the record belongs to |
| `DocType` | Option |  | Type of document the record belongs to (0 blank, 1 ApplicationResponse, 2 CreditNote, 3 Evidence) |
| `DocCode` | Integer |  | Document code |
| `Doc` | Blob |  | Document content |
| `Status` | Enum |  | Stage the record is in |
| `EDocumentType` | Enum |  | E-document type |
| `Message` | Blob |  | Text of the message |
| `SchemeID` | Text | 4 | Identifier scheme |
| `EndpointID` | Text | 20 | Network address (endpoint ID) |
| `HTML Preview` | Blob |  | HTML preview |

## Connection Setup

Settings of the Avalara e-document connection

> Table number 6372. SQL name: `[COMPANY NAME$Connection Setup$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4]` (E-Document Connector - Avalara app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Code | 10 | Record ID |
| `Client Id - Key` | Guid |  | Storage ID of the client ID |
| `Client Secret - Key` | Guid |  | Storage ID of the client secret |
| `Authentication URL` | Text | 250 | Authentication address |
| `API URL` | Text | 250 | API address |
| `Sandbox Authentication URL` | Text | 250 | Authentication address of the sandbox environment |
| `Sandbox API URL` | Text | 250 | API address of the sandbox environment |
| `Token - Key` | Guid |  | Storage ID of the token |
| `Token Expiry` | DateTime |  | Time the token expires |
| `Company Id` | Text | 250 | Company ID |
| `Company Name` | Text | 250 | Name of the company the record belongs to |
| `Avalara Send Mode` | Enum |  | Sending environment (0 Production, 1 Test, 2 Certification) |
| `Send Mode` | Enum |  | Sending environment (0 Production, 1 Test, 2 Certification); to be removed |

## Activation Header

Avalara e-invoicing activations

> Table number 6376. SQL name: `[COMPANY NAME$Activation Header$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4]` (E-Document Connector - Avalara app).

**Primary key:** `ID`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `ID` | Guid |  | Identification number |
| `Registration Type` | Text | 50 | Registration type |
| `Jurisdiction` | Text | 50 | Tax jurisdiction |
| `Scheme Id` | Text | 30 | Identifier scheme code |
| `Identifier` | Text | 100 | Identifier |
| `Full Authority Value` | Text | 250 | Fully qualified ID at the tax authority |
| `Status Code` | Text | 50 | Code that shows the stage or result |
| `Status Message` | Text | 2048 | Status message |
| `Company Id` | Text | 100 | Company ID (in the service) |
| `Company Name` | Text | 100 | Name of the company the record belongs to |
| `Company Location` | Text | 250 | Location of the company |
| `Last Modified` | DateTime |  | Date and time of the last change |
| `Meta Location` | Text | 250 | Location of the metadata |
| `Is Active ID` | Boolean |  | Whether it is the active record |

## Activation Mandate

Country mandates of an Avalara activation

> Table number 6377. SQL name: `[COMPANY NAME$Activation Mandate$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4]` (E-Document Connector - Avalara app).

**Primary key:** `Activation ID, Country Mandate, Mandate Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Activation ID` | Guid |  | Activation ID |
| `Country Mandate` | Code | 40 | Country mandate code |
| `Country Code` | Code | 10 | Country code |
| `Mandate Type` | Code | 10 | Mandate type (B2B, B2G) |
| `Activated` | Boolean |  | Activated |
| `Company Id` | Text | 100 | Company ID (in the service) |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `Invoice Available Media Type` | Text | 256 | Invoice file type that can be received |
| `Input Data Formats` | Text | 512 | Accepted data formats |

## OneDrive Setup

Settings for receiving e-documents from OneDrive

> Table number 6381. SQL name: `[COMPANY NAME$OneDrive Setup$ec6b3b0e-f983-408b-8476-bafb4368ecbc]` (E-Document Connector - Microsoft 365 app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Enabled` | Boolean |  | In use at the moment |
| `Documents Folder` | Text | 2048 | Link to the document folder |
| `Imp. Documents Folder` | Text | 2048 | Folder for processed documents |
| `SiteId` | Text | 2048 | SharePoint site ID |
| `Imp. Documents Folder Id` | Text | 2048 | ID of the folder for processed documents |
| `Documents Folder Name` | Text | 2048 | Name of the document folder |
| `Drive Id` | Text | 2048 | Drive ID |

## Outlook Setup

Settings for receiving e-documents from an Outlook mailbox

> Table number 6383. SQL name: `[COMPANY NAME$Outlook Setup$ec6b3b0e-f983-408b-8476-bafb4368ecbc]` (E-Document Connector - Microsoft 365 app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Enabled` | Boolean |  | In use at the moment |
| `Email Account ID` | Guid |  | Email account ID |
| `Email Connector` | Enum |  | Email connector |
| `Consent Received` | Boolean |  | Consent has been given |
| `Outlook Category Id` | Text | 2048 | Outlook category ID; to be removed |
| `Enabled At` | DateTime |  | Time it was turned on |
| `Last Sync At` | DateTime |  | Time of the last synchronization |
| `Email Folder` | Text | 2048 | Email folder |
| `Email Folder Id` | Text | 2048 | Email folder ID |

## Sharepoint Setup

Settings for receiving e-documents from SharePoint

> Table number 6382. SQL name: `[COMPANY NAME$Sharepoint Setup$ec6b3b0e-f983-408b-8476-bafb4368ecbc]` (E-Document Connector - Microsoft 365 app).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Enabled` | Boolean |  | In use at the moment |
| `Documents Folder` | Text | 2048 | Link to the document folder |
| `Imp. Documents Folder` | Text | 2048 | Folder for processed documents |
| `SiteId` | Text | 2048 | SharePoint site ID |
| `Imp. Documents Folder Id` | Text | 2048 | ID of the folder for processed documents |
| `Documents Folder Name` | Text | 2048 | Name of the document folder |
| `Drive Id` | Text | 2048 | Drive ID |
