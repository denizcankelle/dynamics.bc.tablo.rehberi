# Service

[← Home](../README.md) · [Türkçe](../../moduller/15-servis.md) · 73 tables

| Table | Description |
|---|---|
| [`Service Header`](#service-header) | Headers of open service documents: quote, order, invoice, credit memo |
| [`Service Item Line`](#service-item-line) | Service items on a service order |
| [`Service Line`](#service-line) | Service document lines (parts, labor, charges) |
| [`Service Shipment Header`](#service-shipment-header) | Posted service shipment headers |
| [`Service Shipment Item Line`](#service-shipment-item-line) | Service items on a posted service shipment |
| [`Service Shipment Line`](#service-shipment-line) | Posted service shipment lines |
| [`Service Invoice Header`](#service-invoice-header) | Posted service invoice headers |
| [`Service Invoice Line`](#service-invoice-line) | Posted service invoice lines |
| [`Service Cr.Memo Header`](#service-crmemo-header) | Posted service credit memo headers |
| [`Service Cr.Memo Line`](#service-crmemo-line) | Posted service credit memo lines |
| [`Service Item`](#service-item) | Service item card (equipment at the customer) |
| [`Service Item Component`](#service-item-component) | Components of a service item |
| [`Service Item Group`](#service-item-group) | Service item groups |
| [`Service Item Log`](#service-item-log) | Change log of service items |
| [`Service Ledger Entry`](#service-ledger-entry) | Service ledger entries |
| [`Warranty Ledger Entry`](#warranty-ledger-entry) | Warranty ledger entries |
| [`Service Register`](#service-register) | Service registers |
| [`Service Contract Header`](#service-contract-header) | Headers of service contracts and contract quotes |
| [`Service Contract Line`](#service-contract-line) | Service contract lines |
| [`Service Contract Template`](#service-contract-template) | Service contract templates |
| [`Contract Change Log`](#contract-change-log) | Change log of service contracts |
| [`Contract Gain/Loss Entry`](#contract-gainloss-entry) | Entries for contract gains and losses |
| [`Contract/Service Discount`](#contractservice-discount) | Service discounts in a contract |
| [`Contract Group`](#contract-group) | Contract groups |
| [`Service Contract Account Group`](#service-contract-account-group) | Account groups of service contracts |
| [`Service Order Allocation`](#service-order-allocation) | Resource allocations of a service order |
| [`Service Order Type`](#service-order-type) | Service order types |
| [`Service Hour`](#service-hour) | Service hours |
| [`Service Zone`](#service-zone) | Service zones |
| [`Service Shelf`](#service-shelf) | Service shelves |
| [`Service Cost`](#service-cost) | Service costs (travel, starting fee) |
| [`Service Price Group`](#service-price-group) | Service price groups |
| [`Service Price Adjustment Group`](#service-price-adjustment-group) | Service price adjustment groups |
| [`Loaner`](#loaner) | Loaners (products lent to customers) |
| [`Loaner Entry`](#loaner-entry) | Loaner entries |
| [`Fault Area`](#fault-area) | Fault areas |
| [`Fault Code`](#fault-code) | Fault codes |
| [`Fault Reason Code`](#fault-reason-code) | Fault reasons |
| [`Symptom Code`](#symptom-code) | Symptom codes |
| [`Resolution Code`](#resolution-code) | Resolution codes |
| [`Repair Status`](#repair-status) | Repair statuses |
| [`Skill Code`](#skill-code) | Skill codes |
| [`Resource Skill`](#resource-skill) | Skills of resources, items and service items |
| [`Service Comment Line`](#service-comment-line) | Comments on service documents |
| [`Service Document Log`](#service-document-log) | Change log of service documents |
| [`Service Mgt. Setup`](#service-mgt-setup) | Service management setup (single row) |
| [`Troubleshooting Header`](#troubleshooting-header) | Troubleshooting guide headers |
| [`Troubleshooting Line`](#troubleshooting-line) | Troubleshooting guide lines |
| [`Service Header Archive`](#service-header-archive) | Headers of archived service document versions |
| [`Service Item Line Archive`](#service-item-line-archive) | Service items on archived service documents |
| [`Service Line Archive`](#service-line-archive) | Lines of archived service documents |
| [`Service Order Allocat. Archive`](#service-order-allocat-archive) | Resource allocations of archived service orders |
| [`Service Comment Line Archive`](#service-comment-line-archive) | Comments on archived service documents |
| [`Filed Service Contract Header`](#filed-service-contract-header) | Headers of filed (previous version) service contracts |
| [`Filed Contract Line`](#filed-contract-line) | Lines of filed service contracts |
| [`Filed Contract/Serv. Discount`](#filed-contractserv-discount) | Service discounts of filed contracts |
| [`Filed Contract Service Hour`](#filed-contract-service-hour) | Service hours of filed contracts |
| [`Filed Serv. Contract Cmt. Line`](#filed-serv-contract-cmt-line) | Comments on filed contracts |
| [`Fault Area/Symptom Code`](#fault-areasymptom-code) | Fault area and symptom codes (IRIS) |
| [`Fault/Resol. Cod. Relationship`](#faultresol-cod-relationship) | How often fault and resolution codes occur together |
| [`Serv. Price Group Setup`](#serv-price-group-setup) | Settings of a service price group by customer group |
| [`Serv. Price Adjustment Detail`](#serv-price-adjustment-detail) | Lines covered by a service price adjustment |
| [`Service Line Price Adjmt.`](#service-line-price-adjmt) | Price adjustment to apply to a service line |
| [`Service Document Register`](#service-document-register) | Service documents created from contracts and orders |
| [`Service Status Priority Setup`](#service-status-priority-setup) | Priority of service order statuses |
| [`Standard Service Code`](#standard-service-code) | Sets of reusable service lines |
| [`Standard Service Line`](#standard-service-line) | Reusable service lines |
| [`Standard Service Item Gr. Code`](#standard-service-item-gr-code) | Standard service sets linked to a service item group |
| [`Service Email Queue`](#service-email-queue) | Service notifications to be sent to customers |
| [`Resource Location`](#resource-location) | Locations where resources are |
| [`Resource Service Zone`](#resource-service-zone) | Service zones of resources |
| [`Work-Hour Template`](#work-hour-template) | Weekly work-hour templates |
| [`Troubleshooting Setup`](#troubleshooting-setup) | Troubleshooting guides linked to an item or service item |

## Service Header

Headers of open service documents: quote, order, invoice, credit memo

> Table number 5900. SQL name: `[COMPANY NAME$Service Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Primary key:** `Document Type, No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo) |
| `Customer No.` | Code | 20 | Number of the customer card |
| `No.` | Code | 20 | Number that identifies the record |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Order Date` | Date |  | Date the order was placed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Service Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Service Line |
| `Amount Including VAT` | Decimal |  | Total with VAT added; FlowField, not in SQL, calculated from Service Line |
| `Shipping No.` | Code | 20 | Number of the shipment to be created |
| `Posting No.` | Code | 20 | Number of the posted document to be created |
| `Last Shipping No.` | Code | 20 | Last shipment number |
| `Last Posting No.` | Code | 20 | Number of the last posted document |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Combine Shipments` | Boolean |  | Combine shipments in one invoice |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Contact Name` | Text | 100 | Name of the contact person |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Shipping No. Series` | Code | 20 | Number series for shipments |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `Applies-to ID` | Code | 50 | Application mark (entries with the same value are applied together) |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Status` | Enum |  | Stage the record is in (0 Pending, 1 In Process, 2 Finished, 3 On Hold) |
| `Invoice Discount Calculation` | Option |  | How the invoice discount is calculated (0 None, 1 %, 2 Amount) |
| `Invoice Discount Value` | Decimal |  | Value of the invoice discount |
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `Release Status` | Enum |  | Release status (0 Open, 1 Released to Ship) |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Incoming Document Entry No.` | Integer |  | Entry number of the incoming document |
| `Tax System Type` | Enum |  | Tax system (0 VAT, 1 Sales Tax) |
| `Journal Templ. Name` | Code | 10 | Name of the journal template |
| `Work Description` | Blob |  | Description of the work printed on the document |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Direct Debit Mandate ID` | Code | 35 | Direct debit mandate number |
| `No. of Archived Versions` | Integer |  | Number of archived versions; FlowField, not in SQL, calculated from Service Header Archive |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Contact No.` | Code | 20 | Number of the contact card |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Completely Shipped` | Boolean |  | Everything has been shipped; FlowField, not in SQL, calculated from Service Line |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Description` | Text | 100 | Text that describes the record |
| `Service Order Type` | Code | 10 | Classification of service orders |
| `Link Service to Service Item` | Boolean |  | Link the service to the service item |
| `Priority` | Enum |  | Order of importance (0 Low, 1 Medium, 2 High) |
| `Allocated Hours` | Decimal |  | Allocated hours; FlowField, not in SQL, calculated from Service Order Allocation |
| `Phone No.` | Text | 30 | Phone |
| `E-Mail` | Text | 80 | Email address |
| `Phone No. 2` | Text | 30 | Second phone number |
| `Fax No.` | Text | 30 | Fax |
| `No. of Unallocated Items` | Integer |  | Number of unallocated items; FlowField, not in SQL, calculated from Service Item Line |
| `Order Time` | Time |  | Time of the order |
| `Default Response Time (Hours)` | Decimal |  | Response time used unless another is entered |
| `Actual Response Time (Hours)` | Decimal |  | Time it really took to respond |
| `Service Time (Hours)` | Decimal |  | Time spent on the service |
| `Response Date` | Date |  | Date the response is due |
| `Response Time` | Time |  | Time of day the response is due |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Starting Time` | Time |  | Time of day it starts |
| `Finishing Date` | Date |  | Last day it is valid or takes place |
| `Finishing Time` | Time |  | Time of day it ends |
| `Contract Serv. Hours Exist` | Boolean |  | Contract has service hours; FlowField, not in SQL, calculated from Service Hour |
| `Reallocation Needed` | Boolean |  | Reallocation is needed; FlowField, not in SQL, calculated from Service Order Allocation |
| `Notify Customer` | Option |  | How the customer is notified (0 No, 1 By Phone 1, 2 By Phone 2, 3 By Fax, 4 By Email) |
| `Max. Labor Unit Price` | Decimal |  | Highest unit price for labor |
| `Warning Status` | Option |  | Warning status (0 blank, 1 First Warning, 2 Second Warning, 3 Third Warning) |
| `No. of Allocations` | Integer |  | Number of allocations; FlowField, not in SQL, calculated from Service Order Allocation |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Type Filter` | Option |  | Filter on type (0 blank, 1 Resource, 2 Item, 3 Service Cost, 4 Service Contract); FlowFilter, not in SQL |
| `Customer Filter` | Code | 20 | Filter on customers; FlowFilter, not in SQL |
| `Resource Filter` | Code | 20 | Filter on resources; FlowFilter, not in SQL |
| `Contract Filter` | Code | 20 | Filter on contracts; FlowFilter, not in SQL |
| `Ship-to Fax No.` | Text | 30 | Ship-to address: fax |
| `Ship-to E-Mail` | Text | 80 | Ship-to address: email address |
| `Resource Group Filter` | Code | 20 | Filter on resource groups; FlowFilter, not in SQL |
| `Ship-to Phone` | Text | 30 | Ship-to address: phone |
| `Ship-to Phone 2` | Text | 30 | Ship-to address: second phone number |
| `Service Zone Filter` | Code | 10 | Filter on service zones; FlowFilter, not in SQL |
| `Service Zone Code` | Code | 10 | Geographic service area |
| `Expected Finishing Date` | Date |  | Expected ending date |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Quote No.` | Code | 20 | Quote it was created from |
| `Sustainability Lines Exist` | Boolean |  | Has sustainability lines; FlowField, not in SQL, calculated from Service Line; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; FlowField, not in SQL, calculated from Service Line; added by Sustainability |
| `Posted Total CO2e` | Decimal |  | Total CO2 equivalent posted; FlowField, not in SQL, calculated from Service Line; added by Sustainability |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Coupled to FS` | Boolean |  | Coupled to a Field Service record; FlowField, not in SQL, calculated from CRM Integration Record; added by Field Service Integration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Bill-to Country/Region Code = '' |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Ship-to Country/Region Code = '' |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Last Shipping No.` | [`Service Shipment Header`](#service-shipment-header) | Matches No. |
| `Last Posting No.` | [`Service Invoice Header`](#service-invoice-header) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City; when Country/Region Code = '' |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Bill-to Country/Region Code = '' |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Country/Region Code = '' |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key; when Ship-to Country/Region Code = '' |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Shipping No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Matches Entry No. |
| `Journal Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | Matches ID; Customer No. = Bill-to Customer No. |
| `Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Matches Code |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; Customer No. = Customer No.; Ship-to Code = Ship-to Code; Bill-to Customer No. = Bill-to Customer No. |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Matches Code |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |

## Service Item Line

Service items on a service order

> Table number 5901. SQL name: `[COMPANY NAME$Service Item Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Item Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Primary key:** `Document Type, Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Service Item Group Code` | Code | 10 | Group the service item belongs to |
| `Item No.` | Code | 20 | Number of the item card |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Repair Status Code` | Code | 10 | Repair status code |
| `Priority` | Enum |  | Order of importance (0 Low, 1 Medium, 2 High) |
| `Response Time (Hours)` | Decimal |  | Time allowed for responding |
| `Response Date` | Date |  | Date the response is due |
| `Response Time` | Time |  | Time of day the response is due |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Starting Time` | Time |  | Time of day it starts |
| `Finishing Date` | Date |  | Last day it is valid or takes place |
| `Finishing Time` | Time |  | Time of day it ends |
| `Service Shelf No.` | Code | 10 | Service shelf number |
| `Warranty Starting Date (Parts)` | Date |  | Start of the parts warranty |
| `Warranty Ending Date (Parts)` | Date |  | End of the parts warranty |
| `Warranty` | Boolean |  | Covered by the warranty |
| `Warranty % (Parts)` | Decimal |  | Warranty percentage for parts |
| `Warranty % (Labor)` | Decimal |  | Warranty percentage for labor |
| `Warranty Starting Date (Labor)` | Date |  | Start of the labor warranty |
| `Warranty Ending Date (Labor)` | Date |  | End of the labor warranty |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Location of Service Item` | Text | 30 | Where the service item is located; FlowField, not in SQL, calculated from Service Item |
| `Loaner No.` | Code | 20 | Loaner number |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Fault Reason Code` | Code | 10 | Code that explains the cause of the fault |
| `Service Price Group Code` | Code | 10 | Price group for service work |
| `Fault Area Code` | Code | 10 | Area of the product where the fault is |
| `Symptom Code` | Code | 10 | Symptom reported by the customer |
| `Fault Code` | Code | 10 | Fault that was found |
| `Resolution Code` | Code | 10 | How the fault was repaired |
| `Fault Comment` | Boolean |  | Has comments about faults; FlowField, not in SQL, calculated from Service Comment Line |
| `Resolution Comment` | Boolean |  | Has comments about the resolution; FlowField, not in SQL, calculated from Service Comment Line |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Service Item Loaner Comment` | Boolean |  | Has comments about the loaner; FlowField, not in SQL, calculated from Service Comment Line |
| `Actual Response Time (Hours)` | Decimal |  | Time it really took to respond |
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo) |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Service price adjustment group code |
| `Adjustment Type` | Option |  | Price adjustment type (0 Fixed, 1 Maximum, 2 Minimum) |
| `Base Amount to Adjust` | Decimal |  | Base amount to adjust |
| `No. of Active/Finished Allocs` | Integer |  | Number of active or finished allocations; FlowField, not in SQL, calculated from Service Order Allocation |
| `No. of Allocations` | Integer |  | Number of allocations; FlowField, not in SQL, calculated from Service Order Allocation |
| `No. of Previous Services` | Integer |  | Number of previous services; FlowField, not in SQL, calculated from Service Shipment Item Line |
| `Contract Line No.` | Integer |  | Contract line number |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Resource Filter` | Code | 20 | Filter on resources; FlowFilter, not in SQL |
| `Allocation Date Filter` | Date |  | Filter on allocation date; FlowFilter, not in SQL |
| `Repair Status Code Filter` | Code | 10 | Filter on repair status codes; FlowFilter, not in SQL |
| `Allocation Status Filter` | Option |  | Filter on allocation status (0 Nonactive, 1 Active, 2 Finished, 3 Canceled, 4 Reallocation Needed); FlowFilter, not in SQL |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Service Order Filter` | Code | 20 | Filter on service orders; FlowFilter, not in SQL |
| `Resource Group Filter` | Code | 20 | Filter on resource groups; FlowFilter, not in SQL |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Release Status` | Enum |  | Release status (0 Open, 1 Released to Ship) |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; FlowField, not in SQL, calculated from Service Line; added by Sustainability |
| `Coupled to FS` | Boolean |  | Coupled to a Field Service record; FlowField, not in SQL, calculated from CRM Integration Record; added by Field Service Integration |
| `FS Bookings` | Boolean |  | Field Service bookings; added by Field Service Integration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Service Header`](#service-header) | Matches No.; Document Type = Document Type |
| `Service Item No.` | [`Service Item`](#service-item) | Matches No.; when Document Type ≠ Credit Memo |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Matches Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No.; when Document Type ≠ Credit Memo |
| `Repair Status Code` | [`Repair Status`](#repair-status) | Matches Code |
| `Service Shelf No.` | [`Service Shelf`](#service-shelf) | Matches No. |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No. |
| `Loaner No.` | [`Loaner`](#loaner) | Matches No. |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Matches Code |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Matches Code |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Matches Code |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Matches Code |
| `Fault Code` | [`Fault Code`](#fault-code) | Matches Code; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No.; when Document Type ≠ Credit Memo |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Matches Code |
| `Contract Line No.` | [`Service Contract Line`](#service-contract-line) | Matches Line No.; Contract No. = Contract No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Service Line

Service document lines (parts, labor, charges)

> Table number 5902. SQL name: `[COMPANY NAME$Service Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`; Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Primary key:** `Document Type, Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo) |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 Item, 2 Resource, 3 Cost, 4 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Outstanding Quantity` | Decimal |  | Quantity not yet shipped or received |
| `Qty. to Invoice` | Decimal |  | Quantity to invoice |
| `Qty. to Ship` | Decimal |  | Quantity to ship |
| `Unit Price` | Decimal |  | Unit sales price |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Line Type` | Enum |  | Project line type (0 blank, 1 Budget, 2 Billable, 3 Both Budget and Billable) |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Outstanding Amount` | Decimal |  | Amount not yet shipped or received |
| `Qty. Shipped Not Invoiced` | Decimal |  | Quantity shipped but not invoiced |
| `Shipped Not Invoiced` | Decimal |  | Amount shipped but not invoiced |
| `Quantity Shipped` | Decimal |  | Quantity shipped so far |
| `Quantity Invoiced` | Decimal |  | Quantity that has been invoiced |
| `Shipment No.` | Code | 20 | Posted shipment it refers to |
| `Shipment Line No.` | Integer |  | Line on the posted shipment |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Outstanding Amount (LCY)` | Decimal |  | Outstanding amount, in local currency |
| `Shipped Not Invoiced (LCY)` | Decimal |  | Amount shipped but not invoiced, in local currency |
| `Reserved Quantity` | Decimal |  | Reserved quantity; FlowField, not in SQL, calculated from Reservation Entry |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `Inv. Disc. Amount to Invoice` | Decimal |  | Invoice discount amount to invoice |
| `VAT Identifier` | Code | 20 | Groups lines that have the same VAT rate |
| `Pmt. Discount Amount` | Decimal |  | Payment discount amount |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Time Sheet No.` | Code | 20 | Time sheet it was registered on |
| `Time Sheet Line No.` | Integer |  | Line on the time sheet |
| `Time Sheet Date` | Date |  | Day on the time sheet |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Job Remaining Qty.` | Decimal |  | Quantity remaining on the project |
| `Job Remaining Qty. (Base)` | Decimal |  | Quantity remaining on the project (in base unit) |
| `Job Remaining Total Cost` | Decimal |  | Total cost remaining on the project |
| `Job Remaining Total Cost (LCY)` | Decimal |  | Total cost remaining on the project, in local currency |
| `Job Remaining Line Amount` | Decimal |  | Line amount remaining on the project |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Planned` | Boolean |  | Created by planning |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Outstanding Qty. (Base)` | Decimal |  | Outstanding quantity (in base unit) |
| `Qty. to Invoice (Base)` | Decimal |  | Quantity to invoice (in base unit) |
| `Qty. to Ship (Base)` | Decimal |  | Quantity to ship (in base unit) |
| `Qty. Shipped Not Invd. (Base)` | Decimal |  | Quantity shipped but not invoiced (in base unit) |
| `Qty. Shipped (Base)` | Decimal |  | Quantity shipped (in base unit) |
| `Qty. Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `Reserved Qty. (Base)` | Decimal |  | Reserved quantity (in base unit); FlowField, not in SQL, calculated from Reservation Entry |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Substitution Available` | Boolean |  | Has a substitute; FlowField, not in SQL, calculated from Item Substitution |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Whse. Outstanding Qty. (Base)` | Decimal |  | Quantity outstanding on warehouse documents (in base unit); FlowField, not in SQL, calculated from Warehouse Shipment Line |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Completely Shipped` | Boolean |  | Everything has been shipped |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Planned Delivery Date` | Date |  | Date the goods are planned to reach the customer |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Appl.-from Item Entry` | Integer |  | Number of the source item entry (for the cost on returns) |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Appl.-to Service Entry` | Integer |  | Number of the service entry to apply to |
| `Service Item Line No.` | Integer |  | Line number of the service item |
| `Service Item Serial No.` | Code | 50 | Serial number of the service item |
| `Service Item Line Description` | Text | 100 | Description of the service item line; FlowField, not in SQL, calculated from Service Item Line |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Service price adjustment group code |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Order Date` | Date |  | Date the order was placed |
| `Needed by Date` | Date |  | Demand date |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Qty. to Consume` | Decimal |  | Quantity to consume |
| `Quantity Consumed` | Decimal |  | Quantity consumed |
| `Qty. to Consume (Base)` | Decimal |  | Quantity to consume (in base unit) |
| `Qty. Consumed (Base)` | Decimal |  | Quantity consumed (in base unit) |
| `Service Price Group Code` | Code | 10 | Price group for service work |
| `Fault Area Code` | Code | 10 | Area of the product where the fault is |
| `Symptom Code` | Code | 10 | Symptom reported by the customer |
| `Fault Code` | Code | 10 | Fault that was found |
| `Resolution Code` | Code | 10 | How the fault was repaired |
| `Exclude Warranty` | Boolean |  | Excluded from the warranty |
| `Warranty` | Boolean |  | Covered by the warranty |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Contract Disc. %` | Decimal |  | Contract discount (%) |
| `Warranty Disc. %` | Decimal |  | Warranty discount (%) |
| `Component Line No.` | Integer |  | Line of the production order component |
| `Spare Part Action` | Option |  | Spare part action (0 blank, 1 Permanent, 2 Temporary, 3 Component Replaced, 4 Component Installed) |
| `Fault Reason Code` | Code | 10 | Code that explains the cause of the fault |
| `Replaced Item No.` | Code | 20 | Number of the replaced part |
| `Exclude Contract Discount` | Boolean |  | Do not apply the contract discount |
| `Replaced Item Type` | Enum |  | Type of the replaced part (0 blank, 1 Service Item, 2 Item) |
| `Price Adjmt. Status` | Option |  | Price adjustment status (0 blank, 1 Adjusted, 2 Modified) |
| `Line Discount Type` | Enum |  | Line discount type (0 blank, 1 Warranty Disc., 2 Contract Disc., 3 Line Disc., 4 Manual) |
| `Copy Components From` | Option |  | Source the components are copied from (0 None, 1 Item BOM, 2 Old Service Item, 3 Old Serv.Item w/o Serial No.) |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Qty. Picked` | Decimal |  | Quantity picked |
| `Qty. Picked (Base)` | Decimal |  | Quantity picked (in base unit) |
| `Completely Picked` | Boolean |  | Everything on the line has been picked |
| `Pick Qty. (Base)` | Decimal |  | Pick quantity (in base unit) |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |
| `Posted Total CO2e` | Decimal |  | Total CO2 equivalent posted; added by Sustainability |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |
| `Coupled to FS` | Boolean |  | Coupled to a Field Service record; FlowField, not in SQL, calculated from CRM Integration Record; added by Field Service Integration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Document No.` | [`Service Header`](#service-header) | Matches No.; Document Type = Document Type |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item; when Document Type ≠ Credit Memo |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Service Cost`](#service-cost) | Matches Code; when Type = Cost |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Service Line`](#service-line) | Matches Line No.; Document Type = Document Type; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Time Sheet No.` | [`Time Sheet Header`](12-proje-kaynak.md#time-sheet-header) | Matches No. |
| `Time Sheet Line No.` | [`Time Sheet Line`](12-proje-kaynak.md#time-sheet-line) | Matches Line No.; Time Sheet No. = Time Sheet No. |
| `Time Sheet Date` | [`Time Sheet Detail`](12-proje-kaynak.md#time-sheet-detail) | Matches Date; Time Sheet No. = Time Sheet No.; Time Sheet Line No. = Time Sheet Line No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item; when Document Type ≠ Credit Memo |
| `Bin Code` | [`Bin Content`](09-depo.md#bin-content) | Matches Bin Code; Location Code = Location Code; Item No. = No.; Variant Code = Variant Code; Document Type = Order |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code; when Document Type = Credit Memo; when Location Code ≠ ''; when Type = Item |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Service Item No.` | [`Service Item`](#service-item) | Matches No.; when Document Type ≠ Credit Memo |
| `Service Item Line No.` | [`Service Item Line`](#service-item-line) | Matches Line No.; Document Type = Document Type; Document No. = Document No. |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Matches Code |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Matches Code |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Matches Code |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Matches Code |
| `Fault Code` | [`Fault Code`](#fault-code) | Matches Code; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Matches Code |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No. |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Matches Code |
| `Replaced Item No.` | [`Item`](08-stok.md#item) | Matches No.; when Replaced Item Type = Item |
| `Replaced Item No.` | [`Service Item`](#service-item) | Matches No.; when Replaced Item Type = Service Item |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |

## Service Shipment Header

Posted service shipment headers

> Table number 5990. SQL name: `[COMPANY NAME$Service Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Shipment Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Customer No.` | Code | 20 | Number of the customer card |
| `No.` | Code | 20 | Number that identifies the record |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Order Date` | Date |  | Date the order was placed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Service Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Contact Name` | Text | 100 | Name of the contact person |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Order No. Series` | Code | 20 | Number series for orders |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `Work Description` | Blob |  | Description of the work printed on the document |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Contact No.` | Code | 20 | Number of the contact card |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Description` | Text | 100 | Text that describes the record |
| `Service Order Type` | Code | 10 | Classification of service orders |
| `Link Service to Service Item` | Boolean |  | Link the service to the service item |
| `Priority` | Option |  | Order of importance (0 Low, 1 Medium, 2 High) |
| `Allocated Hours` | Decimal |  | Allocated hours; FlowField, not in SQL, calculated from Service Order Allocation |
| `Phone No.` | Text | 30 | Phone |
| `E-Mail` | Text | 80 | Email address |
| `Phone No. 2` | Text | 30 | Second phone number |
| `Fax No.` | Text | 30 | Fax |
| `No. of Unallocated Items` | Integer |  | Number of unallocated items; FlowField, not in SQL, calculated from Service Item Line |
| `Order Time` | Time |  | Time of the order |
| `Default Response Time (Hours)` | Decimal |  | Response time used unless another is entered |
| `Actual Response Time (Hours)` | Decimal |  | Time it really took to respond |
| `Service Time (Hours)` | Decimal |  | Time spent on the service |
| `Response Date` | Date |  | Date the response is due |
| `Response Time` | Time |  | Time of day the response is due |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Starting Time` | Time |  | Time of day it starts |
| `Finishing Date` | Date |  | Last day it is valid or takes place |
| `Finishing Time` | Time |  | Time of day it ends |
| `Contract Serv. Hours Exist` | Boolean |  | Contract has service hours; FlowField, not in SQL, calculated from Service Hour |
| `Reallocation Needed` | Boolean |  | Reallocation is needed; FlowField, not in SQL, calculated from Service Order Allocation |
| `Notify Customer` | Option |  | How the customer is notified (0 No, 1 By Phone 1, 2 By Phone 2, 3 By Fax, 4 By Email) |
| `Max. Labor Unit Price` | Decimal |  | Highest unit price for labor |
| `Warning Status` | Option |  | Warning status (0 blank, 1 First Warning, 2 Second Warning, 3 Third Warning) |
| `No. of Allocations` | Integer |  | Number of allocations; FlowField, not in SQL, calculated from Service Order Allocation |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Type Filter` | Option |  | Filter on type (0 blank, 1 Resource, 2 Item, 3 Service Cost, 4 Service Contract); FlowFilter, not in SQL |
| `Customer Filter` | Code | 20 | Filter on customers; FlowFilter, not in SQL |
| `Resource Filter` | Code | 20 | Filter on resources; FlowFilter, not in SQL |
| `Contract Filter` | Code | 20 | Filter on contracts; FlowFilter, not in SQL |
| `Ship-to Fax No.` | Text | 30 | Ship-to address: fax |
| `Ship-to E-Mail` | Text | 80 | Ship-to address: email address |
| `Resource Group Filter` | Code | 20 | Filter on resource groups; FlowFilter, not in SQL |
| `Ship-to Phone` | Text | 30 | Ship-to address: phone |
| `Ship-to Phone 2` | Text | 30 | Ship-to address: second phone number |
| `Service Zone Filter` | Code | 10 | Filter on service zones; FlowFilter, not in SQL |
| `Service Zone Code` | Code | 10 | Geographic service area |
| `Expected Finishing Date` | Date |  | Expected ending date |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Quote No.` | Code | 20 | Quote it was created from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Order No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Matches Code |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; Customer No. = Customer No.; Ship-to Code = Ship-to Code; Bill-to Customer No. = Bill-to Customer No. |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Matches Code |

## Service Shipment Item Line

Service items on a posted service shipment

> Table number 5989. SQL name: `[COMPANY NAME$Service Shipment Item Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Shipment Item Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Service Item Group Code` | Code | 10 | Group the service item belongs to |
| `Item No.` | Code | 20 | Number of the item card |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Priority` | Option |  | Order of importance (0 Low, 1 Medium, 2 High) |
| `Response Time (Hours)` | Decimal |  | Time allowed for responding |
| `Response Date` | Date |  | Date the response is due |
| `Response Time` | Time |  | Time of day the response is due |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Starting Time` | Time |  | Time of day it starts |
| `Finishing Date` | Date |  | Last day it is valid or takes place |
| `Finishing Time` | Time |  | Time of day it ends |
| `Service Shelf No.` | Code | 10 | Service shelf number |
| `Warranty Starting Date (Parts)` | Date |  | Start of the parts warranty |
| `Warranty Ending Date (Parts)` | Date |  | End of the parts warranty |
| `Warranty` | Boolean |  | Covered by the warranty |
| `Warranty % (Parts)` | Decimal |  | Warranty percentage for parts |
| `Warranty % (Labor)` | Decimal |  | Warranty percentage for labor |
| `Warranty Starting Date (Labor)` | Date |  | Start of the labor warranty |
| `Warranty Ending Date (Labor)` | Date |  | End of the labor warranty |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Location of Service Item` | Text | 30 | Where the service item is located; FlowField, not in SQL, calculated from Service Item |
| `Loaner No.` | Code | 20 | Loaner number |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Fault Reason Code` | Code | 10 | Code that explains the cause of the fault |
| `Service Price Group Code` | Code | 10 | Price group for service work |
| `Fault Area Code` | Code | 10 | Area of the product where the fault is |
| `Symptom Code` | Code | 10 | Symptom reported by the customer |
| `Fault Code` | Code | 10 | Fault that was found |
| `Resolution Code` | Code | 10 | How the fault was repaired |
| `Fault Comment` | Boolean |  | Has comments about faults; FlowField, not in SQL, calculated from Service Comment Line |
| `Resolution Comment` | Boolean |  | Has comments about the resolution; FlowField, not in SQL, calculated from Service Comment Line |
| `Accessory Comment` | Boolean |  | Has comments about accessories; FlowField, not in SQL, calculated from Service Comment Line |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Actual Response Time (Hours)` | Decimal |  | Time it really took to respond |
| `Service Price Adjmt. Gr. Code` | Code | 10 | Service price adjustment group code |
| `Adjustment Type` | Option |  | Price adjustment type (0 Fixed, 1 Maximum, 2 Minimum) |
| `Base Amount to Adjust` | Decimal |  | Base amount to adjust |
| `No. of Active/Finished Allocs` | Integer |  | Number of active or finished allocations; FlowField, not in SQL, calculated from Service Order Allocation |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Resource Filter` | Code | 20 | Filter on resources; FlowFilter, not in SQL |
| `Allocation Date Filter` | Date |  | Filter on allocation date; FlowFilter, not in SQL |
| `Resource Group Filter` | Code | 20 | Filter on resource groups; FlowFilter, not in SQL |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; FlowField, not in SQL, calculated from Service Shipment Line; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Service Shipment Header`](#service-shipment-header) | Matches No. |
| `Service Item No.` | [`Service Item`](#service-item) | Matches No. |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Matches Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Service Shelf No.` | [`Service Shelf`](#service-shelf) | Matches No. |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No. |
| `Loaner No.` | [`Loaner`](#loaner) | Matches No. |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Matches Code |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Matches Code |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Matches Code |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Matches Code |
| `Fault Code` | [`Fault Code`](#fault-code) | Matches Code; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Service Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Matches Code |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Service Shipment Line

Posted service shipment lines

> Table number 5991. SQL name: `[COMPANY NAME$Service Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Shipment Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Customer No.` | Code | 20 | Number of the customer card |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 Item, 2 Resource, 3 Cost, 4 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Unit Price` | Decimal |  | Unit sales price |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Item Shpt. Entry No.` | Integer |  | Number of the item entry for the shipment |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Qty. Shipped Not Invoiced` | Decimal |  | Quantity shipped but not invoiced |
| `Quantity Invoiced` | Decimal |  | Quantity that has been invoiced |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Order Line No.` | Integer |  | Line in the order it belongs to |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Time Sheet No.` | Code | 20 | Time sheet it was registered on |
| `Time Sheet Line No.` | Integer |  | Line on the time sheet |
| `Time Sheet Date` | Date |  | Day on the time sheet |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Qty. Shipped Not Invd. (Base)` | Decimal |  | Quantity shipped but not invoiced (in base unit) |
| `Qty. Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Your Reference` | Text | 35 | The other party's reference |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Appl.-to Warranty Entry` | Integer |  | Number of the warranty entry to apply to |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Appl.-to Service Entry` | Integer |  | Number of the service entry to apply to |
| `Service Item Line No.` | Integer |  | Line number of the service item |
| `Service Item Serial No.` | Code | 50 | Serial number of the service item |
| `Service Item Line Description` | Text | 100 | Description of the service item line |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Order Date` | Date |  | Date the order was placed |
| `Needed by Date` | Date |  | Demand date |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Quantity Consumed` | Decimal |  | Quantity consumed |
| `Qty. Consumed (Base)` | Decimal |  | Quantity consumed (in base unit) |
| `Service Price Group Code` | Code | 10 | Price group for service work |
| `Fault Area Code` | Code | 10 | Area of the product where the fault is |
| `Symptom Code` | Code | 10 | Symptom reported by the customer |
| `Fault Code` | Code | 10 | Fault that was found |
| `Resolution Code` | Code | 10 | How the fault was repaired |
| `Exclude Warranty` | Boolean |  | Excluded from the warranty |
| `Warranty` | Boolean |  | Covered by the warranty |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Contract Disc. %` | Decimal |  | Contract discount (%) |
| `Warranty Disc. %` | Decimal |  | Warranty discount (%) |
| `Component Line No.` | Integer |  | Line of the production order component |
| `Spare Part Action` | Option |  | Spare part action (0 blank, 1 Permanent, 2 Temporary, 3 Component Replaced, 4 Component Installed) |
| `Fault Reason Code` | Code | 10 | Code that explains the cause of the fault |
| `Replaced Item No.` | Code | 20 | Number of the replaced part |
| `Exclude Contract Discount` | Boolean |  | Do not apply the contract discount |
| `Replaced Item Type` | Option |  | Type of the replaced part (0 blank, 1 Service Item, 2 Item) |
| `Price Adjmt. Status` | Option |  | Price adjustment status (0 blank, 1 Adjusted, 2 Modified) |
| `Line Discount Type` | Option |  | Line discount type (0 blank, 1 Warranty Disc., 2 Contract Disc., 3 Line Disc., 4 Manual) |
| `Copy Components From` | Option |  | Source the components are copied from (0 None, 1 Item BOM, 2 Old Service Item, 3 Old Serv.Item w/o Serial No.) |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Sust. Account No.` | Code | 20 | Sustainability account number; added by Sustainability |
| `Sust. Account Name` | Text | 100 | Sustainability account name; added by Sustainability |
| `Sust. Account Category` | Code | 20 | Sustainability account category; added by Sustainability |
| `Sust. Account Subcategory` | Code | 20 | Sustainability account subcategory; added by Sustainability |
| `CO2e per Unit` | Decimal |  | CO2 equivalent per unit; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; added by Sustainability |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Document No.` | [`Service Shipment Header`](#service-shipment-header) | Matches No. |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Service Cost`](#service-cost) | Matches Code; when Type = Cost |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Time Sheet No.` | [`Time Sheet Header`](12-proje-kaynak.md#time-sheet-header) | Matches No. |
| `Time Sheet Line No.` | [`Time Sheet Line`](12-proje-kaynak.md#time-sheet-line) | Matches Line No.; Time Sheet No. = Time Sheet No. |
| `Time Sheet Date` | [`Time Sheet Detail`](12-proje-kaynak.md#time-sheet-detail) | Matches Date; Time Sheet No. = Time Sheet No.; Time Sheet Line No. = Time Sheet Line No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code |
| `Service Item No.` | [`Service Item`](#service-item) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Matches Code |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Matches Code |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Matches Code |
| `Fault Code` | [`Fault Code`](#fault-code) | Matches Code; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Matches Code |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No. |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Matches Code |
| `Replaced Item No.` | [`Item`](08-stok.md#item) | Matches No.; when Replaced Item Type = Item |
| `Replaced Item No.` | [`Service Item`](#service-item) | Matches No.; when Replaced Item Type = Service Item |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |

## Service Invoice Header

Posted service invoice headers

> Table number 5992. SQL name: `[COMPANY NAME$Service Invoice Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Invoice Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Customer No.` | Code | 20 | Number of the customer card |
| `No.` | Code | 20 | Number that identifies the record |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Order Date` | Date |  | Date the order was placed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Service Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Service Invoice Line |
| `Amount Including VAT` | Decimal |  | Total with VAT added; FlowField, not in SQL, calculated from Service Invoice Line |
| `Shipping No.` | Code | 20 | Number of the shipment to be created |
| `Posting No.` | Code | 20 | Number of the posted document to be created |
| `Last Shipping No.` | Code | 20 | Last shipment number |
| `Last Posting No.` | Code | 20 | Number of the last posted document |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Contact Name` | Text | 100 | Name of the contact person |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Pre-Assigned No. Series` | Code | 20 | Number series of the draft document |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Shipping No. Series` | Code | 20 | Number series for shipments |
| `Order No. Series` | Code | 20 | Number series for orders |
| `Pre-Assigned No.` | Code | 20 | Number of the draft document |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Payment Reference` | Code | 50 | Reference text or number for the payment |
| `Work Description` | Blob |  | Description of the work printed on the document |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Document Exchange Identifier` | Text | 50 | Document exchange identifier |
| `Document Exchange Status` | Enum |  | Document exchange status (0 Not Sent, 1 Sent to Document Exchange Service, 2 Delivered to Recipient, 3 Delivery Failed, 4 Pending Connection to Recipient) |
| `Doc. Exch. Original Identifier` | Text | 50 | Original document exchange identifier |
| `Direct Debit Mandate ID` | Code | 35 | Direct debit mandate number |
| `Contact No.` | Code | 20 | Number of the contact card |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Description` | Text | 100 | Text that describes the record |
| `Service Order Type` | Code | 10 | Classification of service orders |
| `Link Service to Service Item` | Boolean |  | Link the service to the service item |
| `Priority` | Option |  | Order of importance (0 Low, 1 Medium, 2 High) |
| `Allocated Hours` | Decimal |  | Allocated hours; FlowField, not in SQL, calculated from Service Order Allocation |
| `Phone No.` | Text | 30 | Phone |
| `E-Mail` | Text | 80 | Email address |
| `Phone No. 2` | Text | 30 | Second phone number |
| `Fax No.` | Text | 30 | Fax |
| `No. of Unallocated Items` | Integer |  | Number of unallocated items; FlowField, not in SQL, calculated from Service Item Line |
| `Order Time` | Time |  | Time of the order |
| `Default Response Time (Hours)` | Decimal |  | Response time used unless another is entered |
| `Actual Response Time (Hours)` | Decimal |  | Time it really took to respond |
| `Service Time (Hours)` | Decimal |  | Time spent on the service |
| `Response Date` | Date |  | Date the response is due |
| `Response Time` | Time |  | Time of day the response is due |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Starting Time` | Time |  | Time of day it starts |
| `Finishing Date` | Date |  | Last day it is valid or takes place |
| `Finishing Time` | Time |  | Time of day it ends |
| `Contract Serv. Hours Exist` | Boolean |  | Contract has service hours; FlowField, not in SQL, calculated from Service Hour |
| `Reallocation Needed` | Boolean |  | Reallocation is needed; FlowField, not in SQL, calculated from Service Order Allocation |
| `Notify Customer` | Option |  | How the customer is notified (0 No, 1 By Phone 1, 2 By Phone 2, 3 By Fax, 4 By Email) |
| `Max. Labor Unit Price` | Decimal |  | Highest unit price for labor |
| `Warning Status` | Option |  | Warning status (0 blank, 1 First Warning, 2 Second Warning, 3 Third Warning) |
| `No. of Allocations` | Integer |  | Number of allocations; FlowField, not in SQL, calculated from Service Order Allocation |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Type Filter` | Option |  | Filter on type (0 blank, 1 Resource, 2 Item, 3 Service Cost, 4 Service Contract); FlowFilter, not in SQL |
| `Customer Filter` | Code | 20 | Filter on customers; FlowFilter, not in SQL |
| `Resource Filter` | Code | 20 | Filter on resources; FlowFilter, not in SQL |
| `Contract Filter` | Code | 20 | Filter on contracts; FlowFilter, not in SQL |
| `Ship-to Fax No.` | Text | 30 | Ship-to address: fax |
| `Ship-to E-Mail` | Text | 80 | Ship-to address: email address |
| `Resource Group Filter` | Code | 20 | Filter on resource groups; FlowFilter, not in SQL |
| `Ship-to Phone` | Text | 30 | Ship-to address: phone |
| `Ship-to Phone 2` | Text | 30 | Ship-to address: second phone number |
| `Service Zone Filter` | Code | 10 | Filter on service zones; FlowFilter, not in SQL |
| `Service Zone Code` | Code | 10 | Geographic service area |
| `Expected Finishing Date` | Date |  | Expected ending date |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Quote No.` | Code | 20 | Quote it was created from |
| `QR Code Image` | MediaSet |  | QR code image; added by E-Document Core |
| `QR Code Base64` | Blob |  | QR code (Base64 text); added by E-Document Core |
| `Sustainability Lines Exist` | Boolean |  | Has sustainability lines; FlowField, not in SQL, calculated from Service Invoice Line; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; FlowField, not in SQL, calculated from Sustainability Value Entry; added by Sustainability |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Last Shipping No.` | [`Sales Shipment Header`](05-satis.md#sales-shipment-header) | Matches No. |
| `Last Posting No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Shipping No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Order No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | Matches ID; Customer No. = Bill-to Customer No. |
| `Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Matches Code |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; Customer No. = Customer No.; Ship-to Code = Ship-to Code; Bill-to Customer No. = Bill-to Customer No. |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Matches Code |

## Service Invoice Line

Posted service invoice lines

> Table number 5993. SQL name: `[COMPANY NAME$Service Invoice Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Invoice Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Customer No.` | Code | 20 | Number of the customer card |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 Item, 2 Resource, 3 Cost, 4 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Unit Price` | Decimal |  | Unit sales price |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Shipment No.` | Code | 20 | Posted shipment it refers to |
| `Shipment Line No.` | Integer |  | Line on the posted shipment |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `VAT Identifier` | Code | 20 | Groups lines that have the same VAT rate |
| `Pmt. Discount Amount` | Decimal |  | Payment discount amount |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Substitution Available` | Boolean |  | Has a substitute |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Appl.-to Service Entry` | Integer |  | Number of the service entry to apply to |
| `Service Item Line No.` | Integer |  | Line number of the service item |
| `Service Item Serial No.` | Code | 50 | Serial number of the service item |
| `Service Item Line Description` | Text | 100 | Description of the service item line |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Service price adjustment group code |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Needed by Date` | Date |  | Demand date |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Quantity Consumed` | Decimal |  | Quantity consumed |
| `Qty. Consumed (Base)` | Decimal |  | Quantity consumed (in base unit) |
| `Service Price Group Code` | Code | 10 | Price group for service work |
| `Fault Area Code` | Code | 10 | Area of the product where the fault is |
| `Symptom Code` | Code | 10 | Symptom reported by the customer |
| `Fault Code` | Code | 10 | Fault that was found |
| `Resolution Code` | Code | 10 | How the fault was repaired |
| `Exclude Warranty` | Boolean |  | Excluded from the warranty |
| `Warranty` | Boolean |  | Covered by the warranty |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Contract Disc. %` | Decimal |  | Contract discount (%) |
| `Warranty Disc. %` | Decimal |  | Warranty discount (%) |
| `Component Line No.` | Integer |  | Line of the production order component |
| `Spare Part Action` | Option |  | Spare part action (0 blank, 1 Permanent, 2 Temporary, 3 Component Replaced, 4 Component Installed) |
| `Fault Reason Code` | Code | 10 | Code that explains the cause of the fault |
| `Replaced Item No.` | Code | 20 | Number of the replaced part |
| `Exclude Contract Discount` | Boolean |  | Do not apply the contract discount |
| `Replaced Item Type` | Option |  | Type of the replaced part (0 blank, 1 Service Item, 2 Item) |
| `Price Adjmt. Status` | Option |  | Price adjustment status (0 blank, 1 Adjusted, 2 Modified) |
| `Line Discount Type` | Option |  | Line discount type (0 blank, 1 Warranty Disc., 2 Contract Disc., 3 Line Disc., 4 Manual) |
| `Copy Components From` | Option |  | Source the components are copied from (0 None, 1 Item BOM, 2 Old Service Item, 3 Old Serv.Item w/o Serial No.) |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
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
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Document No.` | [`Service Invoice Header`](#service-invoice-header) | Matches No. |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Service Cost`](#service-cost) | Matches Code; when Type = Cost |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Service Invoice Line`](#service-invoice-line) | Matches Line No.; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Service Item No.` | [`Service Item`](#service-item) | Matches No. |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Matches Code |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Matches Code |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Matches Code |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Matches Code |
| `Fault Code` | [`Fault Code`](#fault-code) | Matches Code; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Matches Code |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No. |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Matches Code |
| `Replaced Item No.` | [`Service Item`](#service-item) | Matches No.; when Replaced Item Type = Service Item |
| `Replaced Item No.` | [`Item`](08-stok.md#item) | Matches No.; when Replaced Item Type = Item |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |

## Service Cr.Memo Header

Posted service credit memo headers

> Table number 5994. SQL name: `[COMPANY NAME$Service Cr_Memo Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Cr_Memo Header]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Customer No.` | Code | 20 | Number of the customer card |
| `No.` | Code | 20 | Number that identifies the record |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Service Comment Line |
| `No. Printed` | Integer |  | Number of times printed |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Amount` | Decimal |  | Amount, usually in the document currency; FlowField, not in SQL, calculated from Service Cr.Memo Line |
| `Amount Including VAT` | Decimal |  | Total with VAT added; FlowField, not in SQL, calculated from Service Cr.Memo Line |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Contact Name` | Text | 100 | Name of the contact person |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Pre-Assigned No. Series` | Code | 20 | Number series of the draft document |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Pre-Assigned No.` | Code | 20 | Number of the draft document |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `Work Description` | Blob |  | Description of the work printed on the document |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Document Exchange Identifier` | Text | 50 | Document exchange identifier |
| `Document Exchange Status` | Enum |  | Document exchange status (0 Not Sent, 1 Sent to Document Exchange Service, 2 Delivered to Recipient, 3 Delivery Failed, 4 Pending Connection to Recipient) |
| `Doc. Exch. Original Identifier` | Text | 50 | Original document exchange identifier |
| `Contact No.` | Code | 20 | Number of the contact card |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Description` | Text | 100 | Text that describes the record |
| `Service Order Type` | Code | 10 | Classification of service orders |
| `Link Service to Service Item` | Boolean |  | Link the service to the service item |
| `Priority` | Option |  | Order of importance (0 Low, 1 Medium, 2 High) |
| `Allocated Hours` | Decimal |  | Allocated hours; FlowField, not in SQL, calculated from Service Order Allocation |
| `Phone No.` | Text | 30 | Phone |
| `E-Mail` | Text | 80 | Email address |
| `Phone No. 2` | Text | 30 | Second phone number |
| `Fax No.` | Text | 30 | Fax |
| `No. of Unallocated Items` | Integer |  | Number of unallocated items; FlowField, not in SQL, calculated from Service Item Line |
| `Order Time` | Time |  | Time of the order |
| `Default Response Time (Hours)` | Decimal |  | Response time used unless another is entered |
| `Actual Response Time (Hours)` | Decimal |  | Time it really took to respond |
| `Service Time (Hours)` | Decimal |  | Time spent on the service |
| `Response Date` | Date |  | Date the response is due |
| `Response Time` | Time |  | Time of day the response is due |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Starting Time` | Time |  | Time of day it starts |
| `Finishing Date` | Date |  | Last day it is valid or takes place |
| `Finishing Time` | Time |  | Time of day it ends |
| `Contract Serv. Hours Exist` | Boolean |  | Contract has service hours; FlowField, not in SQL, calculated from Service Hour |
| `Reallocation Needed` | Boolean |  | Reallocation is needed; FlowField, not in SQL, calculated from Service Order Allocation |
| `Notify Customer` | Option |  | How the customer is notified (0 No, 1 By Phone 1, 2 By Phone 2, 3 By Fax, 4 By Email) |
| `Max. Labor Unit Price` | Decimal |  | Highest unit price for labor |
| `Warning Status` | Option |  | Warning status (0 blank, 1 First Warning, 2 Second Warning, 3 Third Warning) |
| `No. of Allocations` | Integer |  | Number of allocations; FlowField, not in SQL, calculated from Service Order Allocation |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Type Filter` | Option |  | Filter on type (0 blank, 1 Resource, 2 Item, 3 Service Cost, 4 Service Contract); FlowFilter, not in SQL |
| `Customer Filter` | Code | 20 | Filter on customers; FlowFilter, not in SQL |
| `Resource Filter` | Code | 20 | Filter on resources; FlowFilter, not in SQL |
| `Contract Filter` | Code | 20 | Filter on contracts; FlowFilter, not in SQL |
| `Ship-to Fax No.` | Text | 30 | Ship-to address: fax |
| `Ship-to E-Mail` | Text | 80 | Ship-to address: email address |
| `Resource Group Filter` | Code | 20 | Filter on resource groups; FlowFilter, not in SQL |
| `Ship-to Phone` | Text | 30 | Ship-to address: phone |
| `Ship-to Phone 2` | Text | 30 | Ship-to address: second phone number |
| `Service Zone Filter` | Code | 10 | Filter on service zones; FlowFilter, not in SQL |
| `Service Zone Code` | Code | 10 | Geographic service area |
| `Expected Finishing Date` | Date |  | Expected ending date |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Quote No.` | Code | 20 | Quote it was created from |
| `QR Code Image` | MediaSet |  | QR code image; added by E-Document Core |
| `QR Code Base64` | Blob |  | QR code (Base64 text); added by E-Document Core |
| `Sustainability Lines Exist` | Boolean |  | Has sustainability lines; FlowField, not in SQL, calculated from Service Cr.Memo Line; added by Sustainability |
| `Total CO2e` | Decimal |  | Total CO2 equivalent; FlowField, not in SQL, calculated from Sustainability Value Entry; added by Sustainability |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Matches Code |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; Customer No. = Customer No.; Ship-to Code = Ship-to Code; Bill-to Customer No. = Bill-to Customer No. |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Matches Code |

## Service Cr.Memo Line

Posted service credit memo lines

> Table number 5995. SQL name: `[COMPANY NAME$Service Cr_Memo Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Cr_Memo Line]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Primary key:** `Document No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Customer No.` | Code | 20 | Number of the customer card |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 Item, 2 Resource, 3 Cost, 4 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Unit Price` | Decimal |  | Unit sales price |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Shipment No.` | Code | 20 | Posted shipment it refers to |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `VAT Identifier` | Code | 20 | Groups lines that have the same VAT rate |
| `Pmt. Discount Amount` | Decimal |  | Payment discount amount |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Appl.-from Item Entry` | Integer |  | Number of the source item entry (for the cost on returns) |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Appl.-to Service Entry` | Integer |  | Number of the service entry to apply to |
| `Service Item Serial No.` | Code | 50 | Serial number of the service item |
| `Service Item Line Description` | Text | 100 | Description of the service item line |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Needed by Date` | Date |  | Demand date |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Service Price Group Code` | Code | 10 | Price group for service work |
| `Fault Area Code` | Code | 10 | Area of the product where the fault is |
| `Symptom Code` | Code | 10 | Symptom reported by the customer |
| `Fault Code` | Code | 10 | Fault that was found |
| `Resolution Code` | Code | 10 | How the fault was repaired |
| `Exclude Warranty` | Boolean |  | Excluded from the warranty |
| `Warranty` | Boolean |  | Covered by the warranty |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Contract Disc. %` | Decimal |  | Contract discount (%) |
| `Warranty Disc. %` | Decimal |  | Warranty discount (%) |
| `Component Line No.` | Integer |  | Line of the production order component |
| `Spare Part Action` | Option |  | Spare part action (0 blank, 1 Permanent, 2 Temporary, 3 Component Replaced, 4 Component Installed) |
| `Fault Reason Code` | Code | 10 | Code that explains the cause of the fault |
| `Replaced Item No.` | Code | 20 | Number of the replaced part |
| `Exclude Contract Discount` | Boolean |  | Do not apply the contract discount |
| `Price Adjmt. Status` | Option |  | Price adjustment status (0 blank, 1 Adjusted, 2 Modified) |
| `Line Discount Type` | Option |  | Line discount type (0 blank, 1 Warranty Disc., 2 Contract Disc., 3 Line Disc., 4 Manual) |
| `Copy Components From` | Option |  | Source the components are copied from (0 None, 1 Item BOM, 2 Old Service Item, 3 Old Serv.Item w/o Serial No.) |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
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
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Document No.` | [`Service Cr.Memo Header`](#service-crmemo-header) | Matches No. |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Service Cost`](#service-cost) | Matches Code; when Type = Cost |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Service Cr.Memo Line`](#service-crmemo-line) | Matches Line No.; Document No. = Document No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Service Item No.` | [`Service Item`](#service-item) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Matches Code |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Matches Code |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Matches Code |
| `Fault Code` | [`Fault Code`](#fault-code) | Matches Code; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Matches Code |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No. |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Matches Code |
| `Replaced Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | Matches No. |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Matches Code |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Matches Code; Category Code = Sust. Account Category |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |

## Service Item

Service item card (equipment at the customer)

> Table number 5940. SQL name: `[COMPANY NAME$Service Item$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Item]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Service Item Group Code` | Code | 10 | Group the service item belongs to |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Status` | Enum |  | Stage the record is in (0 blank, 1 Own Service Item, 2 Installed, 3 Temporarily Installed, 4 Defective) |
| `Priority` | Enum |  | Order of importance (0 Low, 1 Medium, 2 High) |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Item No.` | Code | 20 | Number of the item card |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Location of Service Item` | Text | 30 | Where the service item is located |
| `Sales Unit Price` | Decimal |  | Unit sales price |
| `Sales Unit Cost` | Decimal |  | Unit cost at the time of sale |
| `Warranty Starting Date (Labor)` | Date |  | Start of the labor warranty |
| `Warranty Ending Date (Labor)` | Date |  | End of the labor warranty |
| `Warranty Starting Date (Parts)` | Date |  | Start of the parts warranty |
| `Warranty Ending Date (Parts)` | Date |  | End of the parts warranty |
| `Warranty % (Parts)` | Decimal |  | Warranty percentage for parts |
| `Warranty % (Labor)` | Decimal |  | Warranty percentage for labor |
| `Response Time (Hours)` | Decimal |  | Time allowed for responding |
| `Installation Date` | Date |  | Installation date |
| `Sales Date` | Date |  | Date of sale |
| `Last Service Date` | Date |  | Last service date |
| `Default Contract Value` | Decimal |  | Default contract value |
| `Default Contract Discount %` | Decimal |  | Default contract discount (%) |
| `No. of Active Contracts` | Integer |  | Number of active contracts; FlowField, not in SQL, calculated from Service Contract Line |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Vendor Item No.` | Code | 50 | Item number used by the vendor |
| `Blocked` | Enum |  | Not allowed to be used in new transactions (0 blank, 10 Service Contract, 20 All) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Item Description` | Text | 100 | Item description; FlowField, not in SQL, calculated from Item |
| `Name` | Text | 100 | Name shown for the record; FlowField, not in SQL, calculated from Customer |
| `Address` | Text | 100 | Street address; FlowField, not in SQL, calculated from Customer |
| `Address 2` | Text | 50 | Second address line; FlowField, not in SQL, calculated from Customer |
| `Post Code` | Code | 20 | Postal code; FlowField, not in SQL, calculated from Customer |
| `City` | Text | 30 | City in the address; FlowField, not in SQL, calculated from Customer |
| `Contact` | Text | 100 | Name of the contact person; FlowField, not in SQL, calculated from Customer |
| `Phone No.` | Text | 30 | Phone; FlowField, not in SQL, calculated from Customer |
| `Ship-to Name` | Text | 100 | Ship-to address: name; FlowField, not in SQL, calculated from Ship-to Address |
| `Ship-to Address` | Text | 100 | Ship-to address: street address; FlowField, not in SQL, calculated from Ship-to Address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line; FlowField, not in SQL, calculated from Ship-to Address |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code; FlowField, not in SQL, calculated from Ship-to Address |
| `Ship-to City` | Text | 30 | Ship-to address: city; FlowField, not in SQL, calculated from Ship-to Address |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact; FlowField, not in SQL, calculated from Ship-to Address |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone; FlowField, not in SQL, calculated from Ship-to Address |
| `Usage (Cost)` | Decimal |  | Usage cost; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Usage (Amount)` | Decimal |  | Usage amount; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Invoiced Amount` | Decimal |  | Invoiced amount; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Total Quantity` | Decimal |  | Total quantity; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Total Qty. Invoiced` | Decimal |  | Total quantity invoiced; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Resources Used` | Decimal |  | Amount of resources used; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Parts Used` | Decimal |  | Amount of parts used; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Cost Used` | Decimal |  | Amount of expenses used; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Vendor Name` | Text | 100 | Vendor name; FlowField, not in SQL, calculated from Vendor |
| `Vendor Item Name` | Text | 100 | Product name used by the vendor |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Service Comment Line |
| `Service Item Components` | Boolean |  | Service item has components; FlowField, not in SQL, calculated from Service Item Component |
| `Preferred Resource` | Code | 20 | Preferred resource |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `County` | Text | 30 | County or state; FlowField, not in SQL, calculated from Customer |
| `Ship-to County` | Text | 30 | Ship-to address: county or state; FlowField, not in SQL, calculated from Ship-to Address |
| `Contract Cost` | Decimal |  | Contract cost; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Country/Region Code` | Code | 10 | Country or region in the address; FlowField, not in SQL, calculated from Customer |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code; FlowField, not in SQL, calculated from Ship-to Address |
| `Name 2` | Text | 50 | Second name line; FlowField, not in SQL, calculated from Customer |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line; FlowField, not in SQL, calculated from Ship-to Address |
| `Service Price Group Code` | Code | 10 | Price group for service work |
| `Default Contract Cost` | Decimal |  | Default contract cost |
| `Prepaid Amount` | Decimal |  | Prepaid amount; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Search Description` | Code | 100 | Alternative description used when searching |
| `Service Contracts` | Boolean |  | Has service contracts; FlowField, not in SQL, calculated from Service Contract Line |
| `Total Qty. Consumed` | Decimal |  | Total quantity consumed; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Type Filter` | Enum |  | Filter on type (0 blank, 1 Resource, 2 Item, 3 Service Cost, 4 Service Contract, 5 G/L Account); FlowFilter, not in SQL |
| `Contract Filter` | Code | 20 | Filter on contracts; FlowFilter, not in SQL |
| `Service Order Filter` | Code | 20 | Filter on service orders; FlowFilter, not in SQL |
| `Sales/Serv. Shpt. Document No.` | Code | 20 | Document number of the sales/service shipment |
| `Sales/Serv. Shpt. Line No.` | Integer |  | Line number of the sales/service shipment |
| `Shipment Type` | Enum |  | Shipment type (0 Sales, 1 Service) |
| `Ship-to E-Mail` | Text | 80 | Ship-to address: email address; FlowField, not in SQL, calculated from Ship-to Address |
| `Coupled to FS` | Boolean |  | Coupled to a Field Service record; FlowField, not in SQL, calculated from CRM Integration Record; added by Field Service Integration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Matches Code |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No.; when Item No. ≠ '' |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Preferred Resource` | [`Resource`](12-proje-kaynak.md#resource) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Matches Code |
| `Sales/Serv. Shpt. Document No.` | [`Sales Shipment Line`](05-satis.md#sales-shipment-line) | Matches Document No.; when Shipment Type = Sales |
| `Sales/Serv. Shpt. Document No.` | [`Service Shipment Line`](#service-shipment-line) | Matches Document No.; when Shipment Type = Service |
| `Sales/Serv. Shpt. Line No.` | [`Sales Shipment Line`](05-satis.md#sales-shipment-line) | Matches Line No.; Document No. = Sales/Serv. Shpt. Document No.; when Shipment Type = Sales |
| `Sales/Serv. Shpt. Line No.` | [`Service Shipment Line`](#service-shipment-line) | Matches Line No.; Document No. = Sales/Serv. Shpt. Document No.; when Shipment Type = Service |

## Service Item Component

Components of a service item

> Table number 5941. SQL name: `[COMPANY NAME$Service Item Component$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Item Component]` in NAV (if that version has it).

**Primary key:** `Active, Parent Service Item No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Parent Service Item No.` | Code | 20 | Number of the parent service item |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Active` | Boolean |  | In use at the moment |
| `Type` | Enum |  | Kind of record (0 Service Item, 1 Item) |
| `No.` | Code | 20 | Number that identifies the record |
| `Date Installed` | Date |  | Date installed |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Service Order No.` | Code | 20 | Service order it belongs to |
| `From Line No.` | Integer |  | Line number in the source |
| `Last Date Modified` | Date |  | Date last changed |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Parent Service Item No.` | [`Service Item`](#service-item) | Matches No. |
| `No.` | [`Service Item`](#service-item) | Matches No.; when Type = Service Item |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |

## Service Item Group

Service item groups

> Table number 5904. SQL name: `[COMPANY NAME$Service Item Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Item Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Create Service Item` | Boolean |  | Create a service item when sold |
| `Default Contract Discount %` | Decimal |  | Default contract discount (%) |
| `Default Serv. Price Group Code` | Code | 10 | Default service price group code |
| `Default Response Time (Hours)` | Decimal |  | Response time used unless another is entered |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Default Serv. Price Group Code` | [`Service Price Group`](#service-price-group) | Matches Code |

## Service Item Log

Change log of service items

> Table number 5942. SQL name: `[COMPANY NAME$Service Item Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Item Log]` in NAV (if that version has it).

**Primary key:** `Service Item No., Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Event No.` | Integer |  | Event number |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `After` | Text | 50 | Next value |
| `Before` | Text | 50 | Previous value |
| `Change Date` | Date |  | Date of the change |
| `Change Time` | Time |  | Time of the change |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Document Type` | Option |  | Type of document the record belongs to (0 blank, 1 Quote, 2 Order, 3 Contract) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Service Item No.` | [`Service Item`](#service-item) | Matches No. |
| `Document No.` | [`Service Header`](#service-header) | Matches No.; when Document Type = Quote |
| `Document No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; when Document Type = Contract |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Service Ledger Entry

Service ledger entries

> Table number 5907. SQL name: `[COMPANY NAME$Service Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Ledger Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Service Contract No.` | Code | 20 | Service contract it belongs to |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund, 7 Shipment) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Serv. Contract Acc. Gr. Code` | Code | 10 | Account group code of the service contract |
| `Document Line No.` | Integer |  | Line in the document it belongs to |
| `Moved from Prepaid Acc.` | Boolean |  | Moved from the prepaid account |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Amount (LCY)` | Decimal |  | Amount, in local currency |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Item No. (Serviced)` | Code | 20 | Number of the item serviced |
| `Serial No. (Serviced)` | Code | 50 | Serial number of the item serviced |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Contract Invoice Period` | Text | 30 | Contract invoice period |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Service Item No. (Serviced)` | Code | 20 | Number of the service item serviced |
| `Variant Code (Serviced)` | Code | 10 | Variant of the item serviced |
| `Contract Group Code` | Code | 10 | Group the contract belongs to |
| `Type` | Enum |  | Kind of record (0 blank, 1 Resource, 2 Item, 3 Service Cost, 4 Service Contract, 5 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Cost Amount` | Decimal |  | Total cost of the quantity |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Quantity` | Decimal |  | Number of units |
| `Charged Qty.` | Decimal |  | Chargeable quantity |
| `Unit Price` | Decimal |  | Unit sales price |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Contract Disc. Amount` | Decimal |  | Contract discount amount |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Fault Reason Code` | Code | 10 | Code that explains the cause of the fault |
| `Description` | Text | 100 | Text that describes the record |
| `Service Order Type` | Code | 10 | Classification of service orders |
| `Service Order No.` | Code | 20 | Service order it belongs to |
| `Job No.` | Code | 20 | Project number |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Entry Type` | Enum |  | Entry type (0 Usage, 1 Sale, 2 Consume, 3 Contract) |
| `Open` | Boolean |  | Whether it is open |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Service price adjustment group code |
| `Service Price Group Code` | Code | 10 | Price group for service work |
| `Prepaid` | Boolean |  | Prepaid |
| `Apply Until Entry No.` | Integer |  | Last entry number of the application |
| `Applies-to Entry No.` | Integer |  | Number of the entry to apply to |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Line Type` | Enum |  | Project line type (0 blank, 1 Budget, 2 Billable, 3 Both Budget and Billable) |
| `Job Posted` | Boolean |  | Posted to the project |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Service Register No.` | Integer |  | Service register number |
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
| `Service Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No. |
| `Serv. Contract Acc. Gr. Code` | [`Service Contract Account Group`](#service-contract-account-group) | Matches Code |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Item No. (Serviced)` | [`Item`](08-stok.md#item) | Matches No. |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Service Item No. (Serviced)` | [`Service Item`](#service-item) | Matches No. |
| `Variant Code (Serviced)` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. (Serviced) |
| `Contract Group Code` | [`Contract Group`](#contract-group) | Matches Code |
| `No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; when Type = Service Contract |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Service Cost`](#service-cost) | Matches Code; when Type = Service Cost |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Matches Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Matches Code |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Matches Code |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Service Register No.` | [`Service Register`](#service-register) | Matches No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Warranty Ledger Entry

Warranty ledger entries

> Table number 5908. SQL name: `[COMPANY NAME$Warranty Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Warranty Ledger Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Variant Code (Serviced)` | Code | 10 | Variant of the item serviced |
| `Service Item No. (Serviced)` | Code | 20 | Number of the service item serviced |
| `Item No. (Serviced)` | Code | 20 | Number of the item serviced |
| `Serial No. (Serviced)` | Code | 50 | Serial number of the item serviced |
| `Service Item Group (Serviced)` | Code | 10 | Group of the item serviced |
| `Service Order No.` | Code | 20 | Service order it belongs to |
| `Service Contract No.` | Code | 20 | Service contract it belongs to |
| `Fault Reason Code` | Code | 10 | Code that explains the cause of the fault |
| `Fault Area Code` | Code | 10 | Area of the product where the fault is |
| `Fault Code` | Code | 10 | Fault that was found |
| `Symptom Code` | Code | 10 | Symptom reported by the customer |
| `Resolution Code` | Code | 10 | How the fault was repaired |
| `Type` | Enum |  | Kind of record (0 blank, 1 Item, 2 Resource, 3 Cost, 4 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Quantity` | Decimal |  | Number of units |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Description` | Text | 100 | Text that describes the record |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Global Dimension 1 Code` | Code | 20 | Value code of global dimension 1 |
| `Global Dimension 2 Code` | Code | 20 | Value code of global dimension 2 |
| `Open` | Boolean |  | Whether it is open |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Service Order Line No.` | Integer |  | Line number of the service order |
| `Service Register No.` | Integer |  | Service register number |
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
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Variant Code (Serviced)` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. (Serviced) |
| `Service Item No. (Serviced)` | [`Service Item`](#service-item) | Matches No. |
| `Item No. (Serviced)` | [`Item`](08-stok.md#item) | Matches No. |
| `Service Item Group (Serviced)` | [`Service Item Group`](#service-item-group) | Matches Code |
| `Service Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No. |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Matches Code |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Matches Code |
| `Fault Code` | [`Fault Code`](#fault-code) | Matches Code; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Matches Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Matches Code |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Service Cost`](#service-cost) | Matches Code; when Type = Cost |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Service Register No.` | [`Service Register`](#service-register) | Matches No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Service Register

Service registers

> Table number 5934. SQL name: `[COMPANY NAME$Service Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Register]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Integer |  | Number that identifies the record |
| `From Entry No.` | Integer |  | Original entry number |
| `To Entry No.` | Integer |  | Last entry number used |
| `From Warranty Entry No.` | Integer |  | First warranty entry number |
| `To Warranty Entry No.` | Integer |  | Last warranty entry number |
| `Creation Date` | Date |  | Date created |
| `Source Code` | Code | 10 | Code of the process that created the entry |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Creation Time` | Time |  | Time created |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `From Entry No.` | [`Service Ledger Entry`](#service-ledger-entry) | Matches Entry No. |
| `To Entry No.` | [`Service Ledger Entry`](#service-ledger-entry) | Matches Entry No. |
| `From Warranty Entry No.` | [`Warranty Ledger Entry`](#warranty-ledger-entry) | Matches Entry No. |
| `To Warranty Entry No.` | [`Warranty Ledger Entry`](#warranty-ledger-entry) | Matches Entry No. |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Matches Code |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Service Contract Header

Headers of service contracts and contract quotes

> Table number 5965. SQL name: `[COMPANY NAME$Service Contract Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Contract Header]` in NAV (if that version has it).

**Primary key:** `Contract Type, Contract No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Contract Type` | Enum |  | Contract type (0 Quote, 1 Contract, 2 Template) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Status` | Enum |  | Stage the record is in (0 blank, 1 Signed, 2 Cancelled) |
| `Change Status` | Enum |  | Whether it is open for changes (0 Open, 1 Locked) |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Name` | Text | 100 | Name shown for the record; FlowField, not in SQL, calculated from Customer |
| `Address` | Text | 100 | Street address; FlowField, not in SQL, calculated from Customer |
| `Address 2` | Text | 50 | Second address line; FlowField, not in SQL, calculated from Customer |
| `Post Code` | Code | 20 | Postal code; FlowField, not in SQL, calculated from Customer |
| `City` | Text | 30 | City in the address; FlowField, not in SQL, calculated from Customer |
| `Contact Name` | Text | 100 | Name of the contact person |
| `Your Reference` | Text | 35 | The other party's reference |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name; FlowField, not in SQL, calculated from Customer |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address; FlowField, not in SQL, calculated from Customer |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line; FlowField, not in SQL, calculated from Customer |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code; FlowField, not in SQL, calculated from Customer |
| `Bill-to City` | Text | 30 | Bill-to customer: city; FlowField, not in SQL, calculated from Customer |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name; FlowField, not in SQL, calculated from Ship-to Address |
| `Ship-to Address` | Text | 100 | Ship-to address: street address; FlowField, not in SQL, calculated from Ship-to Address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line; FlowField, not in SQL, calculated from Ship-to Address |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code; FlowField, not in SQL, calculated from Ship-to Address |
| `Ship-to City` | Text | 30 | Ship-to address: city; FlowField, not in SQL, calculated from Ship-to Address |
| `Serv. Contract Acc. Gr. Code` | Code | 10 | Account group code of the service contract |
| `Invoice Period` | Enum |  | Invoice period (0 Month, 1 Two Months, 2 Quarter, 3 Half Year, 4 Year, 5 None) |
| `Last Invoice Date` | Date |  | Last invoice date |
| `Next Invoice Date` | Date |  | Next invoice date |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Expiration Date` | Date |  | End date or expiration date |
| `First Service Date` | Date |  | Date of the first service |
| `Max. Labor Unit Price` | Decimal |  | Highest unit price for labor |
| `Calcd. Annual Amount` | Decimal |  | Calculated annual amount; FlowField, not in SQL, calculated from Service Contract Line |
| `Annual Amount` | Decimal |  | Annual amount |
| `Amount per Period` | Decimal |  | Period amount |
| `Combine Invoices` | Boolean |  | Combine invoices |
| `Prepaid` | Boolean |  | Prepaid |
| `Next Invoice Period` | Text | 30 | Next invoice period |
| `Service Zone Code` | Code | 10 | Geographic service area |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Cancel Reason Code` | Code | 10 | Cancellation reason code |
| `Last Price Update Date` | Date |  | Date the price was last updated |
| `Next Price Update Date` | Date |  | Next price update date |
| `Last Price Update %` | Decimal |  | Last price increase (%) |
| `Response Time (Hours)` | Decimal |  | Time allowed for responding |
| `Contract Lines on Invoice` | Boolean |  | Show contract lines on the invoice |
| `No. of Posted Invoices` | Integer |  | Number of posted invoices; FlowField, not in SQL, calculated from Service Document Register |
| `No. of Unposted Invoices` | Integer |  | Number of unposted invoices; FlowField, not in SQL, calculated from Service Document Register |
| `Service Period` | DateFormula |  | Service period |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Invoice after Service` | Boolean |  | Invoice after service |
| `Quote Type` | Enum |  | Quote type (0 Quote 1, 1 Quote 2, 2 Quote 3, 3 Quote 4, 4 Quote 5, 5 Quote 6, 6 Quote 7, 7 Quote 8) |
| `Allow Unbalanced Amounts` | Boolean |  | Allow amounts that do not balance |
| `Contract Group Code` | Code | 10 | Group the contract belongs to |
| `Service Order Type` | Code | 10 | Classification of service orders |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Accept Before` | Date |  | Last acceptance date |
| `Automatic Credit Memos` | Boolean |  | Create credit memos automatically |
| `Template No.` | Code | 20 | Template number |
| `Price Update Period` | DateFormula |  | Price update interval |
| `Price Inv. Increase Code` | Code | 20 | Text code for the price increase |
| `Print Increase Text` | Boolean |  | Print the increase text |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Probability` | Decimal |  | Probability (%) |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Service Comment Line |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Phone No.` | Text | 30 | Phone |
| `Fax No.` | Text | 30 | Fax |
| `E-Mail` | Text | 80 | Email address |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state; FlowField, not in SQL, calculated from Customer |
| `County` | Text | 30 | County or state; FlowField, not in SQL, calculated from Customer |
| `Ship-to County` | Text | 30 | Ship-to address: county or state; FlowField, not in SQL, calculated from Ship-to Address |
| `Country/Region Code` | Code | 10 | Country or region in the address; FlowField, not in SQL, calculated from Customer |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code; FlowField, not in SQL, calculated from Customer |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code; FlowField, not in SQL, calculated from Ship-to Address |
| `Name 2` | Text | 50 | Second name line; FlowField, not in SQL, calculated from Customer |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line; FlowField, not in SQL, calculated from Customer |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line; FlowField, not in SQL, calculated from Ship-to Address |
| `Next Invoice Period Start` | Date |  | Start of the next invoice period |
| `Next Invoice Period End` | Date |  | End of the next invoice period |
| `Contract Invoice Amount` | Decimal |  | Amount invoiced for the contract; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Contract Prepaid Amount` | Decimal |  | Prepaid amount of the contract; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Contract Discount Amount` | Decimal |  | Discount amount of the contract; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Contract Cost Amount` | Decimal |  | Cost amount of the contract; FlowField, not in SQL, calculated from Service Ledger Entry |
| `Contract Gain/Loss Amount` | Decimal |  | Contract gain/loss amount; FlowField, not in SQL, calculated from Contract Gain/Loss Entry |
| `No. of Posted Credit Memos` | Integer |  | Number of posted credit memos; FlowField, not in SQL, calculated from Service Document Register |
| `No. of Unposted Credit Memos` | Integer |  | Number of unposted credit memos; FlowField, not in SQL, calculated from Service Document Register |
| `Type Filter` | Enum |  | Filter on type (0 blank, 1 Resource, 2 Item, 3 Service Cost, 4 Service Contract, 5 G/L Account); FlowFilter, not in SQL |
| `Reason Code Filter` | Code | 10 | Filter on reason codes; FlowFilter, not in SQL |
| `Posted Service Order Filter` | Code | 20 | Filter on having posted service orders; FlowFilter, not in SQL |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Item Filter` | Code | 20 | Filter on items; FlowFilter, not in SQL |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone; FlowField, not in SQL, calculated from Ship-to Address |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Direct Debit Mandate ID` | Code | 35 | Direct debit mandate number |
| `Contact No.` | Code | 20 | Number of the contact card |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
| `Last Invoice Period End` | Date |  | End of the last invoice period |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Serv. Contract Acc. Gr. Code` | [`Service Contract Account Group`](#service-contract-account-group) | Matches Code |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Cancel Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Contract Group Code` | [`Contract Group`](#contract-group) | Matches Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Price Inv. Increase Code` | [`Standard Text`](20-genel.md#standard-text) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | Matches ID; Customer No. = Bill-to Customer No. |
| `Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |

## Service Contract Line

Service contract lines

> Table number 5964. SQL name: `[COMPANY NAME$Service Contract Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Contract Line]` in NAV (if that version has it).

**Primary key:** `Contract Type, Contract No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contract Type` | Enum |  | Contract type (0 Quote, 1 Contract, 2 Template) |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Contract Status` | Enum |  | Contract status (0 blank, 1 Signed, 2 Cancelled) |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Description` | Text | 100 | Text that describes the record |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Service Item Group Code` | Code | 10 | Group the service item belongs to |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Item No.` | Code | 20 | Number of the item card |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Response Time (Hours)` | Decimal |  | Time allowed for responding |
| `Last Planned Service Date` | Date |  | Last planned service date |
| `Next Planned Service Date` | Date |  | Next planned service date |
| `Last Service Date` | Date |  | Last service date |
| `Last Preventive Maint. Date` | Date |  | Last preventive maintenance date |
| `Invoiced to Date` | Date |  | Last date invoiced |
| `Credit Memo Date` | Date |  | Credit memo date |
| `Contract Expiration Date` | Date |  | Contract expiration date |
| `Service Period` | DateFormula |  | Service period |
| `Line Value` | Decimal |  | Line value |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `New Line` | Boolean |  | New line |
| `Credited` | Boolean |  | Credit memo has been issued |
| `Line Cost` | Decimal |  | Line cost |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Profit` | Decimal |  | Profit |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; Contract Type = Contract Type |
| `Service Item No.` | [`Service Item`](#service-item) | Matches No. |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Matches Code |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No.; when Item No. ≠ '' |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |

## Service Contract Template

Service contract templates

> Table number 5968. SQL name: `[COMPANY NAME$Service Contract Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Contract Template]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Invoice Period` | Option |  | Invoice period (0 Month, 1 Two Months, 2 Quarter, 3 Half Year, 4 Year, 5 None) |
| `Max. Labor Unit Price` | Decimal |  | Highest unit price for labor |
| `Combine Invoices` | Boolean |  | Combine invoices |
| `Prepaid` | Boolean |  | Prepaid |
| `Service Zone Code` | Code | 10 | Geographic service area |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Default Response Time (Hours)` | Decimal |  | Response time used unless another is entered |
| `Contract Lines on Invoice` | Boolean |  | Show contract lines on the invoice |
| `Default Service Period` | DateFormula |  | Default service period |
| `Invoice after Service` | Boolean |  | Invoice after service |
| `Allow Unbalanced Amounts` | Boolean |  | Allow amounts that do not balance |
| `Contract Group Code` | Code | 10 | Group the contract belongs to |
| `Service Order Type` | Code | 10 | Classification of service orders |
| `Automatic Credit Memos` | Boolean |  | Create credit memos automatically |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Price Update Period` | DateFormula |  | Price update interval |
| `Price Inv. Increase Code` | Code | 20 | Text code for the price increase |
| `Serv. Contract Acc. Gr. Code` | Code | 10 | Account group code of the service contract |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Service Zone Code` | [`Service Zone`](#service-zone) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Contract Group Code` | [`Contract Group`](#contract-group) | Matches Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Price Inv. Increase Code` | [`Standard Text`](20-genel.md#standard-text) | Matches Code |
| `Serv. Contract Acc. Gr. Code` | [`Service Contract Account Group`](#service-contract-account-group) | Matches Code |

## Contract Change Log

Change log of service contracts

> Table number 5967. SQL name: `[COMPANY NAME$Contract Change Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contract Change Log]` in NAV (if that version has it).

**Primary key:** `Contract No., Change No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contract Type` | Enum |  | Contract type (0 Quote, 1 Contract, 2 Template) |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Change No.` | Integer |  | Change number |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Date of Change` | Date |  | Date of the change |
| `Time of Change` | Time |  | Time of the change |
| `Contract Part` | Option |  | Part of the contract that changed (0 Header, 1 Line, 2 Discount) |
| `Field Description` | Text | 100 | Field description |
| `Old Value` | Text | 100 | Value before the change |
| `New Value` | Text | 100 | Value after the change |
| `Type of Change` | Option |  | Type of change (0 Modify, 1 Insert, 2 Delete, 3 Rename) |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Serv. Contract Line No.` | Integer |  | Line number of the service contract |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; Contract Type = Contract Type; when Contract Type = Contract |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Contract Gain/Loss Entry

Entries for contract gains and losses

> Table number 5969. SQL name: `[COMPANY NAME$Contract Gain_Loss Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contract Gain_Loss Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Contract Group Code` | Code | 10 | Group the contract belongs to |
| `Change Date` | Date |  | Date of the change |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Type of Change` | Enum |  | Type of change (0 Line Added, 1 Line Deleted, 2 Contract Signed, 3 Contract Canceled, 4 Manual Update, 5 Price Update) |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Amount` | Decimal |  | Amount, usually in the document currency |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No. |
| `Contract Group Code` | [`Contract Group`](#contract-group) | Matches Code |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Contract/Service Discount

Service discounts in a contract

> Table number 5972. SQL name: `[COMPANY NAME$Contract_Service Discount$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contract_Service Discount]` in NAV (if that version has it).

**Primary key:** `Contract Type, Contract No., Type, No., Starting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contract Type` | Enum |  | Contract type (0 Quote, 1 Contract, 2 Template) |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Type` | Enum |  | Kind of record (0 Service Item Group, 1 Resource Group, 2 Cost) |
| `No.` | Code | 20 | Number that identifies the record |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Discount %` | Decimal |  | Discount as a percentage |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contract No.` | [`Service Contract Template`](#service-contract-template) | Matches No.; when Contract Type = Template |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; when Contract Type = Contract |
| `No.` | [`Service Item Group`](#service-item-group) | Matches Code; when Type = Service Item Group |
| `No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | Matches No.; when Type = Resource Group |
| `No.` | [`Service Cost`](#service-cost) | Matches Code; when Type = Cost |

## Contract Group

Contract groups

> Table number 5966. SQL name: `[COMPANY NAME$Contract Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Contract Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Disc. on Contr. Orders Only` | Boolean |  | Discount applies only to contract orders |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Contract Gain/Loss Amount` | Decimal |  | Contract gain/loss amount; FlowField, not in SQL, calculated from Contract Gain/Loss Entry |

## Service Contract Account Group

Account groups of service contracts

> Table number 5973. SQL name: `[COMPANY NAME$Service Contract Account Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Contract Account Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Non-Prepaid Contract Acc.` | Code | 20 | Account for contracts that are not prepaid |
| `Prepaid Contract Acc.` | Code | 20 | Account for prepaid contracts |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Non-Prepaid Contract Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Prepaid Contract Acc.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Service Order Allocation

Resource allocations of a service order

> Table number 5950. SQL name: `[COMPANY NAME$Service Order Allocation$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Order Allocation]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Status` | Option |  | Stage the record is in (0 Nonactive, 1 Active, 2 Finished, 3 Canceled, 4 Reallocation Needed) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Allocation Date` | Date |  | Date assigned |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Resource Group No.` | Code | 20 | Group the resource belongs to |
| `Service Item Line No.` | Integer |  | Line number of the service item |
| `Allocated Hours` | Decimal |  | Allocated hours |
| `Starting Time` | Time |  | Time of day it starts |
| `Finishing Time` | Time |  | Time of day it ends |
| `Description` | Text | 100 | Text that describes the record |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Posted` | Boolean |  | The record has been posted |
| `Service Item Description` | Text | 100 | Description of the service item; FlowField, not in SQL, calculated from Service Item Line |
| `Service Item Serial No.` | Code | 50 | Serial number of the service item |
| `Repair Status` | Code | 20 | Repair status; FlowField, not in SQL, calculated from Service Item Line |
| `Service Started` | Boolean |  | Service has started |
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Resource No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No. |
| `Resource Group No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | Matches No. |
| `Service Item Line No.` | [`Service Item Line`](#service-item-line) | Matches Line No.; Document Type = Document Type; Document No. = Document No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Service Item No.` | [`Service Item`](#service-item) | Matches No.; when Document Type ≠ Credit Memo |

## Service Order Type

Service order types

> Table number 5903. SQL name: `[COMPANY NAME$Service Order Type$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Order Type]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Coupled to FS` | Boolean |  | Coupled to a Field Service record; FlowField, not in SQL, calculated from CRM Integration Record; added by Field Service Integration |

## Service Hour

Service hours

> Table number 5910. SQL name: `[COMPANY NAME$Service Hour$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Hour]` in NAV (if that version has it).

**Primary key:** `Service Contract Type, Service Contract No., Day, Starting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Service Contract No.` | Code | 20 | Service contract it belongs to |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Day` | Option |  | Day (0 Monday, 1 Tuesday, 2 Wednesday, 3 Thursday, 4 Friday, 5 Saturday, 6 Sunday) |
| `Starting Time` | Time |  | Time of day it starts |
| `Ending Time` | Time |  | Time of day it ends |
| `Valid on Holidays` | Boolean |  | Also valid on holidays |
| `Service Contract Type` | Enum |  | Service contract type (0 blank, 1 Quote, 2 Contract) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Service Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; when Service Contract Type = Contract |

## Service Zone

Service zones

> Table number 5957. SQL name: `[COMPANY NAME$Service Zone$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Zone]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Service Shelf

Service shelves

> Table number 5929. SQL name: `[COMPANY NAME$Service Shelf$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Shelf]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 10 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Service Cost

Service costs (travel, starting fee)

> Table number 5905. SQL name: `[COMPANY NAME$Service Cost$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Cost]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Account No.` | Code | 20 | Number of the account; the account type decides the table |
| `Default Unit Price` | Decimal |  | Default unit price |
| `Default Quantity` | Decimal |  | Default quantity |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Cost Type` | Option |  | Cost type (0 Travel, 1 Support, 2 Other) |
| `Service Zone Code` | Code | 10 | Geographic service area |
| `Default Unit Cost` | Decimal |  | Default unit cost |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Matches Code |

## Service Price Group

Service price groups

> Table number 6080. SQL name: `[COMPANY NAME$Service Price Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Price Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Service Price Adjustment Group

Service price adjustment groups

> Table number 6082. SQL name: `[COMPANY NAME$Service Price Adjustment Group$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Price Adjustment Group]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Loaner

Loaners (products lent to customers)

> Table number 5913. SQL name: `[COMPANY NAME$Loaner$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Loaner]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Item No.` | Code | 20 | Number of the item card |
| `Last Date Modified` | Date |  | Date last changed |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Service Comment Line |
| `Blocked` | Boolean |  | Not allowed to be used in new transactions |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Document No.` | Code | 20 | Number of the document the record belongs to; FlowField, not in SQL, calculated from Loaner Entry |
| `Lent` | Boolean |  | Has been lent out; FlowField, not in SQL, calculated from Loaner Entry |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Quote, 2 Order); FlowField, not in SQL, calculated from Loaner Entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No.; when Item No. = '<>''' |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Loaner Entry

Loaner entries

> Table number 5914. SQL name: `[COMPANY NAME$Loaner Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Loaner Entry]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Loaner No.` | Code | 20 | Loaner number |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Service Item Line No.` | Integer |  | Line number of the service item |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Service Item Group Code` | Code | 10 | Group the service item belongs to |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Date Lent` | Date |  | Date lent |
| `Time Lent` | Time |  | Time lent |
| `Date Received` | Date |  | Date of the undo |
| `Time Received` | Time |  | Time of the undo |
| `Lent` | Boolean |  | Has been lent out |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Quote, 2 Order) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Loaner No.` | [`Loaner`](#loaner) | Matches No. |
| `Service Item No.` | [`Service Item`](#service-item) | Matches No. |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Matches Code |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |

## Fault Area

Fault areas

> Table number 5915. SQL name: `[COMPANY NAME$Fault Area$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Fault Area]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Fault Code

Fault codes

> Table number 5918. SQL name: `[COMPANY NAME$Fault Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Fault Code]` in NAV (if that version has it).

**Primary key:** `Fault Area Code, Symptom Code, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Fault Area Code` | Code | 10 | Area of the product where the fault is |
| `Symptom Code` | Code | 10 | Symptom reported by the customer |
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 80 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Fault Area Code` | [`Fault Area`](#fault-area) | Matches Code |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Matches Code |

## Fault Reason Code

Fault reasons

> Table number 5917. SQL name: `[COMPANY NAME$Fault Reason Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Fault Reason Code]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Exclude Warranty Discount` | Boolean |  | Do not apply the warranty discount |
| `Exclude Contract Discount` | Boolean |  | Do not apply the contract discount |

## Symptom Code

Symptom codes

> Table number 5916. SQL name: `[COMPANY NAME$Symptom Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Symptom Code]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Resolution Code

Resolution codes

> Table number 5919. SQL name: `[COMPANY NAME$Resolution Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Resolution Code]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 80 | Text that describes the record |

## Repair Status

Repair statuses

> Table number 5927. SQL name: `[COMPANY NAME$Repair Status$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Repair Status]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Service Order Status` | Enum |  | Service order status (0 Pending, 1 In Process, 2 Finished, 3 On Hold) |
| `Priority` | Option |  | Order of importance (0 High, 1 Medium High, 2 Medium Low, 3 Low) |
| `Initial` | Boolean |  | Initial status |
| `Partly Serviced` | Boolean |  | Partially serviced |
| `In Process` | Boolean |  | In process |
| `Finished` | Boolean |  | Finished |
| `Referred` | Boolean |  | Forwarded |
| `Spare Part Ordered` | Boolean |  | Spare part has been ordered |
| `Spare Part Received` | Boolean |  | Spare part has arrived |
| `Waiting for Customer` | Boolean |  | Waiting for the customer |
| `Quote Finished` | Boolean |  | Quote is ready |
| `Posting Allowed` | Boolean |  | Allow posting |
| `Pending Status Allowed` | Boolean |  | Allow the Pending status |
| `In Process Status Allowed` | Boolean |  | Allow the In Process status |
| `Finished Status Allowed` | Boolean |  | Allow the Finished status |
| `On Hold Status Allowed` | Boolean |  | Allow the On Hold status |

## Skill Code

Skill codes

> Table number 5955. SQL name: `[COMPANY NAME$Skill Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Skill Code]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Resource Skill

Skills of resources, items and service items

> Table number 5956. SQL name: `[COMPANY NAME$Resource Skill$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Resource Skill]` in NAV (if that version has it).

**Primary key:** `Type, No., Skill Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Enum |  | Kind of record (0 Resource, 1 Service Item Group, 2 Item, 3 Service Item) |
| `No.` | Code | 20 | Number that identifies the record |
| `Skill Code` | Code | 10 | Skill code |
| `Assigned From` | Enum |  | Where it was assigned from (0 blank, 1 Service Item Group, 2 Item) |
| `Source Type` | Enum |  | Type of record it comes from (0 blank, 1 Service Item Group, 2 Item) |
| `Source Code` | Code | 20 | Code of the process that created the entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Service Item Group`](#service-item-group) | Matches Code; when Type = Service Item Group |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Service Item`](#service-item) | Matches No.; when Type = Service Item |
| `Skill Code` | [`Skill Code`](#skill-code) | Matches Code |

## Service Comment Line

Comments on service documents

> Table number 5906. SQL name: `[COMPANY NAME$Service Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Comment Line]` in NAV (if that version has it).

**Primary key:** `Table Name, Table Subtype, No., Type, Table Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Enum |  | Kind of record (0 General, 1 Fault, 2 Resolution, 3 Accessory, 4 Internal, 5 Service Item Loaner) |
| `No.` | Code | 20 | Number that identifies the record |
| `Table Line No.` | Integer |  | Line number in the table |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Comment` | Text | 80 | Free text comment |
| `Date` | Date |  | Date of the record |
| `Table Subtype` | Enum |  | Table subtype |
| `Table Name` | Enum |  | Name of the table referred to (0 Service Contract, 1 Service Header, 2 Service Item, 3 Loaner, 4 Service Shipment Header, 5 Service Invoice Header, 6 Service Cr.Memo Header) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; when Table Name = Service Contract |
| `No.` | [`Service Header`](#service-header) | Matches No.; when Table Name = Service Header |
| `No.` | [`Service Item`](#service-item) | Matches No.; when Table Name = Service Item |
| `No.` | [`Loaner`](#loaner) | Matches No.; when Table Name = Loaner |

## Service Document Log

Change log of service documents

> Table number 5912. SQL name: `[COMPANY NAME$Service Document Log$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Document Log]` in NAV (if that version has it).

**Primary key:** `Document Type, Document No., Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Event No.` | Integer |  | Event number |
| `Service Item Line No.` | Integer |  | Line number of the service item |
| `After` | Text | 50 | Next value |
| `Before` | Text | 50 | Previous value |
| `Change Date` | Date |  | Date of the change |
| `Change Time` | Time |  | Time of the change |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Shipment, 5 Posted Invoice, 6 Posted Credit Memo) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Service Header`](#service-header) | Matches No.; when Document Type = Quote |
| `Document No.` | [`Service Shipment Header`](#service-shipment-header) | Matches No.; when Document Type = Shipment |
| `Document No.` | [`Service Invoice Header`](#service-invoice-header) | Matches No.; when Document Type = Posted Invoice |
| `Document No.` | [`Service Cr.Memo Header`](#service-crmemo-header) | Matches No.; when Document Type = Posted Credit Memo |
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Service Mgt. Setup

Service management setup (single row)

> Table number 5911. SQL name: `[COMPANY NAME$Service Mgt_ Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Mgt_ Setup]` in NAV (if that version has it).

**Primary key:** `Primary Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Primary Key` | Code | 10 | Primary key (the table has a single row, the value is blank) |
| `Fault Reporting Level` | Option |  | Fault reporting level (0 None, 1 Fault, 2 Fault+Symptom, 3 Fault+Symptom+Area (IRIS)) |
| `Link Service to Service Item` | Boolean |  | Link the service to the service item |
| `Salesperson Mandatory` | Boolean |  | Salesperson is mandatory |
| `Warranty Disc. % (Parts)` | Decimal |  | Warranty discount on parts (%) |
| `Warranty Disc. % (Labor)` | Decimal |  | Warranty discount on labor (%) |
| `Contract Rsp. Time Mandatory` | Boolean |  | Response time is mandatory in contracts |
| `Service Order Starting Fee` | Code | 10 | Starting fee for service orders |
| `Register Contract Changes` | Boolean |  | Log contract changes |
| `Contract Inv. Line Text Code` | Code | 20 | Text code for contract invoice lines |
| `Contract Line Inv. Text Code` | Code | 20 | Invoice text code of the contract line |
| `Contract Inv. Period Text Code` | Code | 20 | Text code for the contract invoice period |
| `Contract Credit Line Text Code` | Code | 20 | Text code for contract credit memo lines |
| `Send First Warning To` | Text | 80 | Address the first warning is sent to |
| `Send Second Warning To` | Text | 80 | Address the second warning is sent to |
| `Send Third Warning To` | Text | 80 | Address the third warning is sent to |
| `First Warning Within (Hours)` | Decimal |  | Time to the first warning (hours) |
| `Second Warning Within (Hours)` | Decimal |  | Time to the second warning (hours) |
| `Third Warning Within (Hours)` | Decimal |  | Time to the third warning (hours) |
| `Next Service Calc. Method` | Option |  | Method for calculating the next service (0 Planned, 1 Actual) |
| `Service Order Type Mandatory` | Boolean |  | Service order type is mandatory |
| `Service Zones Option` | Option |  | Check on service zones (0 Code Shown, 1 Warning Displayed, 2 Not Used) |
| `Service Order Start Mandatory` | Boolean |  | Service start must be entered |
| `Service Order Finish Mandatory` | Boolean |  | Service finish must be entered |
| `Resource Skills Option` | Option |  | Check on resource skills (0 Code Shown, 1 Warning Displayed, 2 Not Used) |
| `One Service Item Line/Order` | Boolean |  | One service item per order |
| `Unit of Measure Mandatory` | Boolean |  | Unit of measure is mandatory |
| `Fault Reason Code Mandatory` | Boolean |  | Fault reason is mandatory |
| `Contract Serv. Ord.  Max. Days` | Integer |  | Maximum number of days for creating contract orders |
| `Last Contract Service Date` | Date |  | Date contract orders were last created |
| `Work Type Code Mandatory` | Boolean |  | Work type code is mandatory |
| `Logo Position on Documents` | Option |  | Position of the logo on documents (0 No Logo, 1 Left, 2 Center, 3 Right) |
| `Use Contract Cancel Reason` | Boolean |  | Ask for a reason when a contract is canceled |
| `Default Response Time (Hours)` | Decimal |  | Response time used unless another is entered |
| `Ext. Doc. No. Mandatory` | Boolean |  | External document number is mandatory |
| `Default Warranty Duration` | DateFormula |  | Default warranty duration |
| `Service Invoice Nos.` | Code | 20 | Number series for service invoices |
| `Contract Invoice Nos.` | Code | 20 | Number series for contract invoices |
| `Service Item Nos.` | Code | 20 | Number series for service items |
| `Service Order Nos.` | Code | 20 | Number series for service orders |
| `Service Contract Nos.` | Code | 20 | Number series for service contracts |
| `Contract Template Nos.` | Code | 20 | Number series for contract templates |
| `Troubleshooting Nos.` | Code | 20 | Number series for troubleshooting |
| `Prepaid Posting Document Nos.` | Code | 20 | Document number series for prepaid postings |
| `Loaner Nos.` | Code | 20 | Number series for loaners |
| `Serv. Job Responsibility Code` | Code | 10 | Responsibility code of the person in charge of service |
| `Contract Value Calc. Method` | Option |  | How the contract value is calculated (0 None, 1 Based on Unit Price, 2 Based on Unit Cost) |
| `Contract Value %` | Decimal |  | Contract value percentage |
| `Service Quote Nos.` | Code | 20 | Number series for service quotes |
| `Posted Service Invoice Nos.` | Code | 20 | Number series for posted service invoices |
| `Posted Serv. Credit Memo Nos.` | Code | 20 | Number series for posted service credit memos |
| `Posted Service Shipment Nos.` | Code | 20 | Number series for posted service shipments |
| `Shipment on Invoice` | Boolean |  | Create a shipment when an invoice is posted |
| `Skip Manual Reservation` | Boolean |  | Skip manual reservations |
| `Copy Comments Order to Invoice` | Boolean |  | Copy comments from the order to the invoice |
| `Copy Comments Order to Shpt.` | Boolean |  | Copy comments from the order to the shipment |
| `Service Credit Memo Nos.` | Code | 20 | Number series for service credit memos |
| `Enable Concurrent Posting` | Boolean |  | Allow concurrent posting |
| `Allow Multiple Posting Groups` | Boolean |  | Lets one card use more than one posting group |
| `Check Multiple Posting Groups` | Enum |  | Check multiple posting groups |
| `Archive Quotes` | Enum |  | Archive quotes (0 Never, 1 Question, 2 Always) |
| `Archive Orders` | Boolean |  | Archive orders |
| `Del. Filed Cont. w. main Cont.` | Boolean |  | Delete the archive when the contract is deleted |
| `Serv. Inv. Template Name` | Code | 10 | Journal template for service invoices |
| `Serv. Contr. Inv. Templ. Name` | Code | 10 | Journal template for contract invoices |
| `Serv. Contr. Cr.M. Templ. Name` | Code | 10 | Journal template for contract credit memos |
| `Serv. Cr. Memo Templ. Name` | Code | 10 | Journal template for service credit memos |
| `Copy Line Descr. to G/L Entry` | Boolean |  | Copy the line description to the G/L entry |
| `Copy Time Sheet to Order` | Boolean |  | Copy the time sheet to the order |
| `Base Calendar Code` | Code | 10 | Calendar that defines working days |
| `Contract Credit Memo Nos.` | Code | 20 | Number series for contract credit memos |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Service Order Starting Fee` | [`Service Cost`](#service-cost) | Matches Code |
| `Contract Inv. Line Text Code` | [`Standard Text`](20-genel.md#standard-text) | Matches Code |
| `Contract Line Inv. Text Code` | [`Standard Text`](20-genel.md#standard-text) | Matches Code |
| `Contract Inv. Period Text Code` | [`Standard Text`](20-genel.md#standard-text) | Matches Code |
| `Contract Credit Line Text Code` | [`Standard Text`](20-genel.md#standard-text) | Matches Code |
| `Service Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Contract Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Service Item Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Service Order Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Service Contract Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Contract Template Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Troubleshooting Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Prepaid Posting Document Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Loaner Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Serv. Job Responsibility Code` | [`Job Responsibility`](16-crm.md#job-responsibility) | Matches Code |
| `Service Quote Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Service Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Serv. Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posted Service Shipment Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Service Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Serv. Inv. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Serv. Contr. Inv. Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Serv. Contr. Cr.M. Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Serv. Cr. Memo Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Base Calendar Code` | [`Base Calendar`](20-genel.md#base-calendar) | Matches Code |
| `Contract Credit Memo Nos.` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Troubleshooting Header

Troubleshooting guide headers

> Table number 5943. SQL name: `[COMPANY NAME$Troubleshooting Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Troubleshooting Header]` in NAV (if that version has it).

**Primary key:** `No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `No. Series` | Code | 20 | Number series the number was taken from |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |

## Troubleshooting Line

Troubleshooting guide lines

> Table number 5944. SQL name: `[COMPANY NAME$Troubleshooting Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Troubleshooting Line]` in NAV (if that version has it).

**Primary key:** `No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `No.` | Code | 20 | Number that identifies the record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Comment` | Text | 80 | Free text comment |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Troubleshooting Header`](#troubleshooting-header) | Matches No. |

## Service Header Archive

Headers of archived service document versions

> Table number 6010. SQL name: `[COMPANY NAME$Service Header Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Header Archive]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Primary key:** `Document Type, No., Doc. No. Occurrence, Version No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo) |
| `Customer No.` | Code | 20 | Number of the customer card |
| `No.` | Code | 20 | Number that identifies the record |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
| `Your Reference` | Text | 35 | The other party's reference |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Ship-to Contact` | Text | 100 | Ship-to address: contact |
| `Order Date` | Date |  | Date the order was placed |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Posting Description` | Text | 100 | Description copied to the posted entries |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Payment Discount %` | Decimal |  | Discount percentage for early payment |
| `Pmt. Discount Date` | Date |  | Date until which the payment discount applies |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Currency Factor` | Decimal |  | Currency factor (foreign amount / local amount) |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Invoice Disc. Code` | Code | 20 | Invoice discount code |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Service Comment Line Archive |
| `No. Printed` | Integer |  | Number of times printed |
| `Applies-to Doc. Type` | Enum |  | Type of the document to apply to (0 blank, 1 Payment, 2 Invoice, 3 Credit Memo, 4 Finance Charge Memo, 5 Reminder, 6 Refund) |
| `Applies-to Doc. No.` | Code | 20 | Number of the document to apply to |
| `Bal. Account No.` | Code | 20 | Balancing account number |
| `Shipping No.` | Code | 20 | Number of the shipment to be created |
| `Posting No.` | Code | 20 | Number of the posted document to be created |
| `Last Shipping No.` | Code | 20 | Last shipment number |
| `Last Posting No.` | Code | 20 | Number of the last posted document |
| `VAT Registration No.` | Text | 20 | VAT registration number (tax number) |
| `Combine Shipments` | Boolean |  | Combine shipments in one invoice |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `EU 3-Party Trade` | Boolean |  | EU 3-party (triangular) trade |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Name` | Text | 100 | Name shown for the record |
| `Name 2` | Text | 50 | Second name line |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `City` | Text | 30 | City in the address |
| `Contact Name` | Text | 100 | Name of the contact person |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Post Code` | Code | 20 | Postal code |
| `County` | Text | 30 | County or state |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Bal. Account Type` | Enum |  | Balancing account type (0 G/L Account, 1 Bank Account) |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Correction` | Boolean |  | Corrective entry (debit/credit posted with a negative amount) |
| `Document Date` | Date |  | Date on the document itself |
| `External Document No.` | Code | 35 | Document number used by the other party |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Posting No. Series` | Code | 20 | Number series for posting |
| `Shipping No. Series` | Code | 20 | Number series for shipments |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `Applies-to ID` | Code | 50 | Application mark (entries with the same value are applied together) |
| `VAT Base Discount %` | Decimal |  | Discount deducted before VAT is calculated |
| `Status` | Enum |  | Stage the record is in (0 Pending, 1 In Process, 2 Finished, 3 On Hold) |
| `Invoice Discount Calculation` | Option |  | How the invoice discount is calculated (0 None, 1 %, 2 Amount) |
| `Invoice Discount Value` | Decimal |  | Value of the invoice discount |
| `Company Bank Account Code` | Code | 20 | Code of the company bank account |
| `Release Status` | Enum |  | Release status (0 Open, 1 Released to Ship) |
| `VAT Reporting Date` | Date |  | Date that decides the VAT period |
| `No. of Archived Versions` | Integer |  | Number of archived versions; FlowField, not in SQL, calculated from Service Header Archive |
| `Incoming Document Entry No.` | Integer |  | Entry number of the incoming document |
| `Journal Templ. Name` | Code | 10 | Name of the journal template |
| `Work Description` | Blob |  | Description of the work printed on the document |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Direct Debit Mandate ID` | Code | 35 | Direct debit mandate number |
| `Source Doc. Exists` | Boolean |  | Source document still exists; FlowField, not in SQL, calculated from Service Header |
| `Last Archived Date` | DateTime |  | Date last archived; FlowField, not in SQL, calculated from Service Header Archive |
| `Interaction Exist` | Boolean |  | Has logged interactions |
| `Time Archived` | Time |  | Time archived |
| `Date Archived` | Date |  | Date archived |
| `Archived By` | Code | 50 | User who archived it |
| `Version No.` | Integer |  | Number of the archived version |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Contact No.` | Code | 20 | Number of the contact card |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Shipping Advice` | Enum |  | Shipping advice (0 Partial, 1 Complete) |
| `Location Filter` | Code | 10 | Filter on locations; FlowFilter, not in SQL |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Date Filter` | Date |  | Date filter; FlowFilter, not in SQL |
| `Description` | Text | 100 | Text that describes the record |
| `Service Order Type` | Code | 10 | Classification of service orders |
| `Link Service to Service Item` | Boolean |  | Link the service to the service item |
| `Priority` | Option |  | Order of importance (0 Low, 1 Medium, 2 High) |
| `Allocated Hours` | Decimal |  | Allocated hours; FlowField, not in SQL, calculated from Service Order Allocat. Archive |
| `Phone No.` | Text | 30 | Phone |
| `E-Mail` | Text | 80 | Email address |
| `Phone No. 2` | Text | 30 | Second phone number |
| `Fax No.` | Text | 30 | Fax |
| `No. of Unallocated Items` | Integer |  | Number of unallocated items |
| `Order Time` | Time |  | Time of the order |
| `Default Response Time (Hours)` | Decimal |  | Response time used unless another is entered |
| `Actual Response Time (Hours)` | Decimal |  | Time it really took to respond |
| `Service Time (Hours)` | Decimal |  | Time spent on the service |
| `Response Date` | Date |  | Date the response is due |
| `Response Time` | Time |  | Time of day the response is due |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Starting Time` | Time |  | Time of day it starts |
| `Finishing Date` | Date |  | Last day it is valid or takes place |
| `Finishing Time` | Time |  | Time of day it ends |
| `Notify Customer` | Option |  | How the customer is notified (0 No, 1 By Phone 1, 2 By Phone 2, 3 By Fax, 4 By Email) |
| `Max. Labor Unit Price` | Decimal |  | Highest unit price for labor |
| `Warning Status` | Option |  | Warning status (0 blank, 1 First Warning, 2 Second Warning, 3 Third Warning) |
| `No. of Allocations` | Integer |  | Number of allocations; FlowField, not in SQL, calculated from Service Order Allocat. Archive |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Resource Filter` | Code | 20 | Filter on resources; FlowFilter, not in SQL |
| `Ship-to Fax No.` | Text | 30 | Ship-to address: fax |
| `Ship-to E-Mail` | Text | 80 | Ship-to address: email address |
| `Resource Group Filter` | Code | 20 | Filter on resource groups; FlowFilter, not in SQL |
| `Ship-to Phone` | Text | 30 | Ship-to address: phone |
| `Ship-to Phone 2` | Text | 30 | Ship-to address: second phone number |
| `Service Zone Code` | Code | 10 | Geographic service area |
| `Expected Finishing Date` | Date |  | Expected ending date |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Assigned User ID` | Code | 50 | Assigned user |
| `Service Quote No.` | Code | 20 | Service quote number |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Bal. Account Type = G/L Account |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; when Bal. Account Type = Bank Account |
| `Last Shipping No.` | [`Service Shipment Header`](#service-shipment-header) | Matches No. |
| `Last Posting No.` | [`Service Invoice Header`](#service-invoice-header) | Matches No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Shipping No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | Matches No.; Currency Code = Currency Code |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Matches Entry No. |
| `Journal Templ. Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Matches Name |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | Matches ID; Customer No. = Bill-to Customer No. |
| `Archived By` | [`User`](30-platform.md#user) | Matches User Name |
| `Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Matches Code |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; Customer No. = Customer No.; Ship-to Code = Ship-to Code; Bill-to Customer No. = Bill-to Customer No. |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Matches Code |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | Matches User ID |

## Service Item Line Archive

Service items on archived service documents

> Table number 6011. SQL name: `[COMPANY NAME$Service Item Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Item Line Archive]` in NAV (if that version has it).

**Primary key:** `Document Type, Document No., Doc. No. Occurrence, Version No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Service Item Group Code` | Code | 10 | Group the service item belongs to |
| `Item No.` | Code | 20 | Number of the item card |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Repair Status Code` | Code | 10 | Repair status code |
| `Priority` | Option |  | Order of importance (0 Low, 1 Medium, 2 High) |
| `Response Time (Hours)` | Decimal |  | Time allowed for responding |
| `Response Date` | Date |  | Date the response is due |
| `Response Time` | Time |  | Time of day the response is due |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Starting Time` | Time |  | Time of day it starts |
| `Finishing Date` | Date |  | Last day it is valid or takes place |
| `Finishing Time` | Time |  | Time of day it ends |
| `Service Shelf No.` | Code | 10 | Service shelf number |
| `Warranty Starting Date (Parts)` | Date |  | Start of the parts warranty |
| `Warranty Ending Date (Parts)` | Date |  | End of the parts warranty |
| `Warranty` | Boolean |  | Covered by the warranty |
| `Warranty % (Parts)` | Decimal |  | Warranty percentage for parts |
| `Warranty % (Labor)` | Decimal |  | Warranty percentage for labor |
| `Warranty Starting Date (Labor)` | Date |  | Start of the labor warranty |
| `Warranty Ending Date (Labor)` | Date |  | End of the labor warranty |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Loaner No.` | Code | 20 | Loaner number |
| `Vendor No.` | Code | 20 | Number of the vendor card |
| `Vendor Item No.` | Text | 50 | Item number used by the vendor |
| `Fault Reason Code` | Code | 10 | Code that explains the cause of the fault |
| `Service Price Group Code` | Code | 10 | Price group for service work |
| `Fault Area Code` | Code | 10 | Area of the product where the fault is |
| `Symptom Code` | Code | 10 | Symptom reported by the customer |
| `Fault Code` | Code | 10 | Fault that was found |
| `Resolution Code` | Code | 10 | How the fault was repaired |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Actual Response Time (Hours)` | Decimal |  | Time it really took to respond |
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo) |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Service price adjustment group code |
| `Adjustment Type` | Option |  | Price adjustment type (0 Fixed, 1 Maximum, 2 Minimum) |
| `Base Amount to Adjust` | Decimal |  | Base amount to adjust |
| `Contract Line No.` | Integer |  | Contract line number |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Release Status` | Enum |  | Release status (0 Open, 1 Released to Ship) |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Version No.` | Integer |  | Number of the archived version |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Document No.` | [`Service Header Archive`](#service-header-archive) | Matches No.; Document Type = Document Type; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `Service Item No.` | [`Service Item`](#service-item) | Matches No. |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Matches Code |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Repair Status Code` | [`Repair Status`](#repair-status) | Matches Code |
| `Service Shelf No.` | [`Service Shelf`](#service-shelf) | Matches No. |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No. |
| `Loaner No.` | [`Loaner`](#loaner) | Matches No. |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | Matches No. |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Matches Code |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Matches Code |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Matches Code |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Matches Code |
| `Fault Code` | [`Fault Code`](#fault-code) | Matches Code; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Matches Code |
| `Contract Line No.` | [`Service Contract Line`](#service-contract-line) | Matches Line No.; Contract No. = Contract No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Service Line Archive

Lines of archived service documents

> Table number 6012. SQL name: `[COMPANY NAME$Service Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Line Archive]` in NAV (if that version has it).

> Fields added by official extensions are at the end of the list; they exist only if the extension is installed. In SQL, the app ID is appended to the column name: Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Primary key:** `Document Type, Document No., Doc. No. Occurrence, Version No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo) |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 Item, 2 Resource, 3 Cost, 4 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Posting Group` | Code | 20 | Group that decides which G/L accounts are used |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Unit of Measure` | Text | 50 | Unit the quantity is in |
| `Quantity` | Decimal |  | Number of units |
| `Outstanding Quantity` | Decimal |  | Quantity not yet shipped or received |
| `Qty. to Invoice` | Decimal |  | Quantity to invoice |
| `Qty. to Ship` | Decimal |  | Quantity to ship |
| `Unit Price` | Decimal |  | Unit sales price |
| `Unit Cost (LCY)` | Decimal |  | Unit cost, in local currency |
| `VAT %` | Decimal |  | VAT rate (%) |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Amount Including VAT` | Decimal |  | Total with VAT added |
| `Allow Invoice Disc.` | Boolean |  | Allow invoice discount |
| `Gross Weight` | Decimal |  | Weight including packaging |
| `Net Weight` | Decimal |  | Weight without packaging |
| `Units per Parcel` | Decimal |  | Number of units packed in one parcel |
| `Unit Volume` | Decimal |  | Volume of one unit |
| `Appl.-to Item Entry` | Integer |  | Number of the item entry to apply to |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Job No.` | Code | 20 | Project number |
| `Job Task No.` | Code | 20 | Project task number |
| `Job Line Type` | Enum |  | Project line type (0 blank, 1 Budget, 2 Billable, 3 Both Budget and Billable) |
| `Work Type Code` | Code | 10 | Type of work, such as overtime |
| `Outstanding Amount` | Decimal |  | Amount not yet shipped or received |
| `Qty. Shipped Not Invoiced` | Decimal |  | Quantity shipped but not invoiced |
| `Shipped Not Invoiced` | Decimal |  | Amount shipped but not invoiced |
| `Quantity Shipped` | Decimal |  | Quantity shipped so far |
| `Quantity Invoiced` | Decimal |  | Quantity that has been invoiced |
| `Shipment No.` | Code | 20 | Posted shipment it refers to |
| `Shipment Line No.` | Integer |  | Line on the posted shipment |
| `Order No.` | Code | 20 | Number of the order it belongs to |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Inv. Discount Amount` | Decimal |  | Invoice discount amount |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `VAT Calculation Type` | Enum |  | VAT calculation type (0 Normal VAT, 1 Reverse Charge VAT, 2 Full VAT, 3 Sales Tax, 4 No Taxable VAT) |
| `Transaction Type` | Code | 10 | Transaction type (Intrastat) |
| `Transport Method` | Code | 10 | Transport method (Intrastat) |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Exit Point` | Code | 10 | Port or airport the goods leave the country from |
| `Area` | Code | 10 | Area (Intrastat) |
| `Transaction Specification` | Code | 10 | Transaction specification (Intrastat) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Group Code` | Code | 20 | Sales tax group of the product (US and Canada) |
| `VAT Clause Code` | Code | 20 | Legal VAT text printed on documents |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `VAT Prod. Posting Group` | Code | 20 | VAT product posting group |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Outstanding Amount (LCY)` | Decimal |  | Outstanding amount, in local currency |
| `Shipped Not Invoiced (LCY)` | Decimal |  | Amount shipped but not invoiced, in local currency |
| `Reserve` | Enum |  | Reservation setting (0 Never, 1 Optional, 2 Always) |
| `VAT Base Amount` | Decimal |  | Amount VAT is calculated on |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `System-Created Entry` | Boolean |  | Created by the system |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `VAT Difference` | Decimal |  | Manual correction of the calculated VAT |
| `Inv. Disc. Amount to Invoice` | Decimal |  | Invoice discount amount to invoice |
| `VAT Identifier` | Code | 20 | Groups lines that have the same VAT rate |
| `Pmt. Discount Amount` | Decimal |  | Payment discount amount |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Time Sheet No.` | Code | 20 | Time sheet it was registered on |
| `Time Sheet Line No.` | Integer |  | Line on the time sheet |
| `Time Sheet Date` | Date |  | Day on the time sheet |
| `Job Planning Line No.` | Integer |  | Project planning line number |
| `Job Remaining Qty.` | Decimal |  | Quantity remaining on the project |
| `Job Remaining Qty. (Base)` | Decimal |  | Quantity remaining on the project (in base unit) |
| `Job Remaining Total Cost` | Decimal |  | Total cost remaining on the project |
| `Job Remaining Total Cost (LCY)` | Decimal |  | Total cost remaining on the project, in local currency |
| `Job Remaining Line Amount` | Decimal |  | Line amount remaining on the project |
| `Version No.` | Integer |  | Number of the archived version |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Bin Code` | Code | 20 | Bin (storage place) in the warehouse |
| `Qty. per Unit of Measure` | Decimal |  | Base quantity per unit of measure |
| `Planned` | Boolean |  | Created by planning |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Qty. Rounding Precision` | Decimal |  | Rounding precision for quantities |
| `Qty. Rounding Precision (Base)` | Decimal |  | Rounding precision for quantities (in base unit) |
| `Quantity (Base)` | Decimal |  | Quantity (in base unit) |
| `Outstanding Qty. (Base)` | Decimal |  | Outstanding quantity (in base unit) |
| `Qty. to Invoice (Base)` | Decimal |  | Quantity to invoice (in base unit) |
| `Qty. to Ship (Base)` | Decimal |  | Quantity to ship (in base unit) |
| `Qty. Shipped Not Invd. (Base)` | Decimal |  | Quantity shipped but not invoiced (in base unit) |
| `Qty. Shipped (Base)` | Decimal |  | Quantity shipped (in base unit) |
| `Qty. Invoiced (Base)` | Decimal |  | Invoiced quantity (in base unit) |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Item Category Code` | Code | 20 | Category the item belongs to |
| `Nonstock` | Boolean |  | Catalog item |
| `Item Reference No.` | Code | 50 | Barcode or the customer's or vendor's own item number |
| `Item Reference Unit of Measure` | Code | 10 | Unit of measure of the item reference |
| `Item Reference Type` | Enum |  | Item reference type (0 blank, 1 Customer, 2 Vendor, 3 Bar Code) |
| `Item Reference Type No.` | Code | 30 | Number for the item reference type |
| `Completely Shipped` | Boolean |  | Everything has been shipped |
| `Requested Delivery Date` | Date |  | Delivery date the customer asked for |
| `Promised Delivery Date` | Date |  | Delivery date promised to the customer |
| `Shipping Time` | DateFormula |  | Time from shipment to delivery |
| `Planned Delivery Date` | Date |  | Date the goods are planned to reach the customer |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Appl.-from Item Entry` | Integer |  | Number of the source item entry (for the cost on returns) |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Appl.-to Service Entry` | Integer |  | Number of the service entry to apply to |
| `Service Item Line No.` | Integer |  | Line number of the service item |
| `Service Item Serial No.` | Code | 50 | Serial number of the service item |
| `Service Item Line Description` | Text | 100 | Description of the service item line |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Service price adjustment group code |
| `Posting Date` | Date |  | Date the entry is posted on |
| `Order Date` | Date |  | Date the order was placed |
| `Needed by Date` | Date |  | Demand date |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Qty. to Consume` | Decimal |  | Quantity to consume |
| `Quantity Consumed` | Decimal |  | Quantity consumed |
| `Qty. to Consume (Base)` | Decimal |  | Quantity to consume (in base unit) |
| `Qty. Consumed (Base)` | Decimal |  | Quantity consumed (in base unit) |
| `Service Price Group Code` | Code | 10 | Price group for service work |
| `Fault Area Code` | Code | 10 | Area of the product where the fault is |
| `Symptom Code` | Code | 10 | Symptom reported by the customer |
| `Fault Code` | Code | 10 | Fault that was found |
| `Resolution Code` | Code | 10 | How the fault was repaired |
| `Exclude Warranty` | Boolean |  | Excluded from the warranty |
| `Warranty` | Boolean |  | Covered by the warranty |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Contract Disc. %` | Decimal |  | Contract discount (%) |
| `Warranty Disc. %` | Decimal |  | Warranty discount (%) |
| `Component Line No.` | Integer |  | Line of the production order component |
| `Spare Part Action` | Option |  | Spare part action (0 blank, 1 Permanent, 2 Temporary, 3 Component Replaced, 4 Component Installed) |
| `Fault Reason Code` | Code | 10 | Code that explains the cause of the fault |
| `Replaced Item No.` | Code | 20 | Number of the replaced part |
| `Exclude Contract Discount` | Boolean |  | Do not apply the contract discount |
| `Replaced Item Type` | Enum |  | Type of the replaced part (0 blank, 1 Service Item, 2 Item) |
| `Price Adjmt. Status` | Option |  | Price adjustment status (0 blank, 1 Adjusted, 2 Modified) |
| `Line Discount Type` | Option |  | Line discount type (0 blank, 1 Warranty Disc., 2 Contract Disc., 3 Line Disc., 4 Manual) |
| `Copy Components From` | Option |  | Source the components are copied from (0 None, 1 Item BOM, 2 Old Service Item, 3 Old Serv.Item w/o Serial No.) |
| `Return Reason Code` | Code | 10 | Code that explains why goods were returned |
| `Price Calculation Method` | Enum |  | Price calculation method (0 blank, 1 Lowest Price) |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Customer Disc. Group` | Code | 20 | Customer discount group |
| `Qty. Picked` | Decimal |  | Quantity picked |
| `Qty. Picked (Base)` | Decimal |  | Quantity picked (in base unit) |
| `Completely Picked` | Boolean |  | Everything on the line has been picked |
| `Pick Qty. (Base)` | Decimal |  | Pick quantity (in base unit) |
| `Service Transaction Type Code` | Code | 20 | Service transaction type code; added by Service Declaration |
| `Applicable For Serv. Decl.` | Boolean |  | Applicable for the service declaration; added by Service Declaration |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Document No.` | [`Service Header Archive`](#service-header-archive) | Matches No.; Document Type = Document Type; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Service Cost`](#service-cost) | Matches Code; when Type = Cost |
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Matches Code; when Type = Item |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | Matches No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Matches Job Task No.; Job No. = Job No. |
| `Work Type Code` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Matches Code |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Matches Code |
| `Attached to Line No.` | [`Service Line Archive`](#service-line-archive) | Matches Line No.; Document Type = Document Type; Document No. = Document No.; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Matches Code |
| `Area` | [`Area`](20-genel.md#area) | Matches Code |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Time Sheet No.` | [`Time Sheet Header`](12-proje-kaynak.md#time-sheet-header) | Matches No. |
| `Time Sheet Line No.` | [`Time Sheet Line`](12-proje-kaynak.md#time-sheet-line) | Matches Line No.; Time Sheet No. = Time Sheet No. |
| `Time Sheet Date` | [`Time Sheet Detail`](12-proje-kaynak.md#time-sheet-detail) | Matches Date; Time Sheet No. = Time Sheet No.; Time Sheet Line No. = Time Sheet Line No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Matches Code; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Matches Code |
| `Item Reference Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Service Item No.` | [`Service Item`](#service-item) | Matches No. |
| `Service Item Line No.` | [`Service Item Line Archive`](#service-item-line-archive) | Matches Line No.; Document Type = Document Type; Document No. = Document No.; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Matches Code |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Matches Code |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Matches Code |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Matches Code |
| `Fault Code` | [`Fault Code`](#fault-code) | Matches Code; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Matches Code |
| `Contract No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No. |
| `Fault Reason Code` | [`Fault Reason Code`](#fault-reason-code) | Matches Code |
| `Replaced Item No.` | [`Item`](08-stok.md#item) | Matches No.; when Replaced Item Type = Item |
| `Replaced Item No.` | [`Service Item`](#service-item) | Matches No.; when Replaced Item Type = Service Item |
| `Return Reason Code` | [`Return Reason`](20-genel.md#return-reason) | Matches Code |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Matches Code |

## Service Order Allocat. Archive

Resource allocations of archived service orders

> Table number 6014. SQL name: `[COMPANY NAME$Service Order Allocat_ Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Order Allocat_ Archive]` in NAV (if that version has it).

**Primary key:** `Document Type, Document No., Doc. No. Occurrence, Version No., Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Status` | Option |  | Stage the record is in (0 Nonactive, 1 Active, 2 Finished, 3 Canceled, 4 Reallocation Needed) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Allocation Date` | Date |  | Date assigned |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Resource Group No.` | Code | 20 | Group the resource belongs to |
| `Service Item Line No.` | Integer |  | Line number of the service item |
| `Allocated Hours` | Decimal |  | Allocated hours |
| `Starting Time` | Time |  | Time of day it starts |
| `Finishing Time` | Time |  | Time of day it ends |
| `Description` | Text | 100 | Text that describes the record |
| `Reason Code` | Code | 10 | Code that explains why the entry was made |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Posted` | Boolean |  | The record has been posted |
| `Service Item Serial No.` | Code | 50 | Serial number of the service item |
| `Service Started` | Boolean |  | Service has started |
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo) |
| `Version No.` | Integer |  | Number of the archived version |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Resource No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No. |
| `Resource Group No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | Matches No. |
| `Service Item Line No.` | [`Service Item Line Archive`](#service-item-line-archive) | Matches Line No.; Document Type = Document Type; Document No. = Document No.; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No. |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Service Item No.` | [`Service Item`](#service-item) | Matches No. |

## Service Comment Line Archive

Comments on archived service documents

> Table number 6013. SQL name: `[COMPANY NAME$Service Comment Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Comment Line Archive]` in NAV (if that version has it).

**Primary key:** `Table Name, Table Subtype, No., Type, Doc. No. Occurrence, Version No., Table Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Enum |  | Kind of record (0 General, 1 Fault, 2 Resolution, 3 Accessory, 4 Internal, 5 Service Item Loaner) |
| `No.` | Code | 20 | Number that identifies the record |
| `Table Line No.` | Integer |  | Line number in the table |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Comment` | Text | 80 | Free text comment |
| `Comment Date` | Date |  | Comment date |
| `Table Subtype` | Enum |  | Table subtype |
| `Table Name` | Enum |  | Name of the table referred to (0 Service Contract, 1 Service Header, 2 Service Item, 3 Loaner, 4 Service Shipment Header, 5 Service Invoice Header, 6 Service Cr.Memo Header) |
| `Doc. No. Occurrence` | Integer |  | Occurrence of the document number (counts reuse) |
| `Version No.` | Integer |  | Number of the archived version |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; when Table Name = Service Contract |
| `No.` | [`Service Header Archive`](#service-header-archive) | Matches No.; Document Type = Table Subtype; Doc. No. Occurrence = Doc. No. Occurrence; Version No. = Version No.; when Table Name = Service Header |

## Filed Service Contract Header

Headers of filed (previous version) service contracts

> Table number 5970. SQL name: `[COMPANY NAME$Filed Service Contract Header$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Filed Service Contract Header]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Contract Type` | Enum |  | Contract type (0 Quote, 1 Contract, 2 Template) |
| `Description` | Text | 100 | Text that describes the record |
| `Description 2` | Text | 50 | Second description line |
| `Status` | Option |  | Stage the record is in (0 blank, 1 Signed, 2 Cancelled) |
| `Change Status` | Enum |  | Whether it is open for changes (0 Open, 1 Locked) |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Name` | Text | 100 | Name shown for the record |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 50 | Second address line |
| `Post Code` | Code | 20 | Postal code |
| `City` | Text | 30 | City in the address |
| `Contact Name` | Text | 100 | Name of the contact person |
| `Your Reference` | Text | 35 | The other party's reference |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Bill-to Name` | Text | 100 | Bill-to customer: name |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 50 | Bill-to customer: second address line |
| `Bill-to Post Code` | Code | 20 | Bill-to customer: postal code |
| `Bill-to City` | Text | 30 | Bill-to customer: city |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Ship-to Name` | Text | 100 | Ship-to address: name |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 50 | Ship-to address: second address line |
| `Ship-to Post Code` | Code | 20 | Ship-to address: postal code |
| `Ship-to City` | Text | 30 | Ship-to address: city |
| `Serv. Contract Acc. Gr. Code` | Code | 10 | Account group code of the service contract |
| `Invoice Period` | Enum |  | Invoice period (0 Month, 1 Two Months, 2 Quarter, 3 Half Year, 4 Year, 5 None) |
| `Last Invoice Date` | Date |  | Last invoice date |
| `Next Invoice Date` | Date |  | Next invoice date |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Expiration Date` | Date |  | End date or expiration date |
| `First Service Date` | Date |  | Date of the first service |
| `Max. Labor Unit Price` | Decimal |  | Highest unit price for labor |
| `Calcd. Annual Amount` | Decimal |  | Calculated annual amount |
| `Annual Amount` | Decimal |  | Annual amount |
| `Amount per Period` | Decimal |  | Period amount |
| `Combine Invoices` | Boolean |  | Combine invoices |
| `Prepaid` | Boolean |  | Prepaid |
| `Next Invoice Period` | Text | 30 | Next invoice period |
| `Service Zone Code` | Code | 10 | Geographic service area |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Format Region` | Text | 80 | Region for number and date formats |
| `Cancel Reason Code` | Code | 10 | Cancellation reason code |
| `Last Price Update Date` | Date |  | Date the price was last updated |
| `Next Price Update Date` | Date |  | Next price update date |
| `Last Price Update %` | Decimal |  | Last price increase (%) |
| `Response Time (Hours)` | Decimal |  | Time allowed for responding |
| `Contract Lines on Invoice` | Boolean |  | Show contract lines on the invoice |
| `Service Period` | DateFormula |  | Service period |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |
| `Invoice after Service` | Boolean |  | Invoice after service |
| `Quote Type` | Option |  | Quote type (0 Quote 1, 1 Quote 2, 2 Quote 3, 3 Quote 4, 4 Quote 5, 5 Quote 6, 6 Quote 7, 7 Quote 8) |
| `Allow Unbalanced Amounts` | Boolean |  | Allow amounts that do not balance |
| `Contract Group Code` | Code | 10 | Group the contract belongs to |
| `Service Order Type` | Code | 10 | Classification of service orders |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Accept Before` | Date |  | Last acceptance date |
| `Automatic Credit Memos` | Boolean |  | Create credit memos automatically |
| `Template No.` | Code | 20 | Template number |
| `Price Update Period` | DateFormula |  | Price update interval |
| `Price Inv. Increase Code` | Code | 20 | Text code for the price increase |
| `Print Increase Text` | Boolean |  | Print the increase text |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `No. Series` | Code | 20 | Number series the number was taken from |
| `Probability` | Decimal |  | Probability (%) |
| `Comment` | Boolean |  | Has comments; FlowField, not in SQL, calculated from Filed Serv. Contract Cmt. Line |
| `Responsibility Center` | Code | 10 | Branch or unit responsible for the record |
| `Phone No.` | Text | 30 | Phone |
| `Fax No.` | Text | 30 | Fax |
| `E-Mail` | Text | 80 | Email address |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `County` | Text | 30 | County or state |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Country/Region Code` | Code | 10 | Country or region in the address |
| `Bill-to Country/Region Code` | Code | 10 | Bill-to customer: country/region code |
| `Ship-to Country/Region Code` | Code | 10 | Ship-to address: country/region code |
| `Name 2` | Text | 50 | Second name line |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Next Invoice Period Start` | Date |  | Start of the next invoice period |
| `Next Invoice Period End` | Date |  | End of the next invoice period |
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `File Date` | Date |  | Date filed |
| `File Time` | Time |  | Time filed |
| `Filed By` | Code | 50 | User who filed it |
| `Reason for Filing` | Option |  | Reason for filing (0 blank, 1 Contract Signed, 2 Contract Canceled) |
| `Contract Type Relation` | Enum |  | Type of the related contract (0 Quote, 1 Contract, 2 Template) |
| `Contract No. Relation` | Code | 20 | Number of the related contract |
| `No. of Filed Versions` | Integer |  | Number of filed versions; FlowField, not in SQL, calculated from Filed Service Contract Header |
| `Restorable` | Boolean |  | Can be restored |
| `Source Contract Exists` | Boolean |  | Source contract still exists; FlowField, not in SQL, calculated from Service Contract Header |
| `Last Filed DateTime` | DateTime |  | Time last filed; FlowField, not in SQL, calculated from Filed Service Contract Header |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Ship-to Phone No.` | Text | 30 | Ship-to address: phone |
| `Dimension Set ID` | Integer |  | Dimension set number |
| `Direct Debit Mandate ID` | Code | 35 | Direct debit mandate number |
| `Contact No.` | Code | 20 | Number of the contact card |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Bill-to Contact` | Text | 100 | Bill-to customer: contact |
| `Last Invoice Period End` | Date |  | End of the last invoice period |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | Matches the key |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | Matches City |
| `Serv. Contract Acc. Gr. Code` | [`Service Contract Account Group`](#service-contract-account-group) | Matches Code |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Cancel Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Matches Code |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |
| `Contract Group Code` | [`Contract Group`](#contract-group) | Matches Code |
| `Service Order Type` | [`Service Order Type`](#service-order-type) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Price Inv. Increase Code` | [`Standard Text`](20-genel.md#standard-text) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Matches Code |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Matches Code |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Filed By` | [`User`](30-platform.md#user) | Matches User Name |
| `Contract No. Relation` | [`Service Contract Header`](#service-contract-header) | Matches Contract No.; Contract Type = Contract Type Relation |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | Matches ID; Customer No. = Bill-to Customer No. |
| `Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | Matches No. |

## Filed Contract Line

Lines of filed service contracts

> Table number 5971. SQL name: `[COMPANY NAME$Filed Contract Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Filed Contract Line]` in NAV (if that version has it).

**Primary key:** `Entry No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contract Type` | Enum |  | Contract type (0 Quote, 1 Contract, 2 Template) |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Contract Status` | Enum |  | Contract status (0 blank, 1 Signed, 2 Cancelled) |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Description` | Text | 100 | Text that describes the record |
| `Serial No.` | Code | 50 | Serial number of the individual unit |
| `Service Item Group Code` | Code | 10 | Group the service item belongs to |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Ship-to Code` | Code | 10 | Ship-to address code |
| `Item No.` | Code | 20 | Number of the item card |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Response Time (Hours)` | Decimal |  | Time allowed for responding |
| `Last Planned Service Date` | Date |  | Last planned service date |
| `Next Planned Service Date` | Date |  | Next planned service date |
| `Last Service Date` | Date |  | Last service date |
| `Last Preventive Maint. Date` | Date |  | Last preventive maintenance date |
| `Invoiced to Date` | Date |  | Last date invoiced |
| `Credit Memo Date` | Date |  | Credit memo date |
| `Contract Expiration Date` | Date |  | Contract expiration date |
| `Service Period` | DateFormula |  | Service period |
| `Line Value` | Decimal |  | Line value |
| `Line Discount %` | Decimal |  | Discount percentage on the line |
| `Line Amount` | Decimal |  | Line total after the line discount |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `New Line` | Boolean |  | New line |
| `Credited` | Boolean |  | Credit memo has been issued |
| `Line Cost` | Decimal |  | Line cost |
| `Line Discount Amount` | Decimal |  | Discount on the line as an amount |
| `Profit` | Decimal |  | Profit |
| `Attached to Line No.` | Integer |  | Number of the line it is attached to |
| `Entry No.` | Integer |  | Running number that identifies the entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contract No.` | [`Filed Service Contract Header`](#filed-service-contract-header) | Matches Contract No.; Contract Type = Contract Type |
| `Service Item No.` | [`Service Item`](#service-item) | Matches No. |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Matches Code |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Matches Code; Customer No. = Customer No. |
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No.; when Item No. ≠ '' |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Attached to Line No.` | [`Filed Contract Line`](#filed-contract-line) | Matches Line No.; Contract Type = Contract Type; Contract No. = Contract No.; Entry No. = Entry No. |

## Filed Contract/Serv. Discount

Service discounts of filed contracts

> Table number 5976. SQL name: `[COMPANY NAME$Filed Contract_Serv_ Discount$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Filed Contract_Serv_ Discount]` in NAV (if that version has it).

**Primary key:** `Entry No., Type, No., Starting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Contract Type` | Enum |  | Contract type (0 Quote, 1 Contract, 2 Template) |
| `Contract No.` | Code | 20 | Number of the contract it belongs to |
| `Type` | Enum |  | Kind of record (0 Service Item Group, 1 Resource Group, 2 Cost) |
| `No.` | Code | 20 | Number that identifies the record |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Entry No.` | Integer |  | Running number that identifies the entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Contract No.` | [`Filed Service Contract Header`](#filed-service-contract-header) | Matches Contract No.; Contract Type = Contract Type |
| `No.` | [`Service Item Group`](#service-item-group) | Matches Code; when Type = Service Item Group |
| `No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | Matches No.; when Type = Resource Group |
| `No.` | [`Service Cost`](#service-cost) | Matches Code; when Type = Cost |

## Filed Contract Service Hour

Service hours of filed contracts

> Table number 5975. SQL name: `[COMPANY NAME$Filed Contract Service Hour$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Filed Contract Service Hour]` in NAV (if that version has it).

**Primary key:** `Entry No., Day, Starting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Service Contract No.` | Code | 20 | Service contract it belongs to |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Day` | Option |  | Day (0 Monday, 1 Tuesday, 2 Wednesday, 3 Thursday, 4 Friday, 5 Saturday, 6 Sunday) |
| `Starting Time` | Time |  | Time of day it starts |
| `Ending Time` | Time |  | Time of day it ends |
| `Valid on Holidays` | Boolean |  | Also valid on holidays |
| `Service Contract Type` | Enum |  | Service contract type (0 blank, 1 Quote, 2 Contract) |
| `Entry No.` | Integer |  | Running number that identifies the entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Service Contract No.` | [`Filed Service Contract Header`](#filed-service-contract-header) | Matches Contract No.; Contract Type = Service Contract Type |

## Filed Serv. Contract Cmt. Line

Comments on filed contracts

> Table number 5974. SQL name: `[COMPANY NAME$Filed Serv_ Contract Cmt_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Filed Serv_ Contract Cmt_ Line]` in NAV (if that version has it).

**Primary key:** `Entry No., Type, Table Line No., Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Enum |  | Kind of record (0 General, 1 Fault, 2 Resolution, 3 Accessory, 4 Internal, 5 Service Item Loaner) |
| `No.` | Code | 20 | Number that identifies the record |
| `Table Line No.` | Integer |  | Line number in the table |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Comment` | Text | 80 | Free text comment |
| `Comment Date` | Date |  | Comment date |
| `Table Subtype` | Enum |  | Table subtype |
| `Table Name` | Enum |  | Name of the table referred to (0 Service Contract, 1 Service Header, 2 Service Item, 3 Loaner, 4 Service Shipment Header, 5 Service Invoice Header, 6 Service Cr.Memo Header) |
| `Entry No.` | Integer |  | Running number that identifies the entry |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Filed Service Contract Header`](#filed-service-contract-header) | Matches Contract No.; when Table Name = Service Contract |

## Fault Area/Symptom Code

Fault area and symptom codes (IRIS)

> Table number 5921. SQL name: `[COMPANY NAME$Fault Area_Symptom Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Fault Area_Symptom Code]` in NAV (if that version has it).

**Primary key:** `Type, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Option |  | Kind of record (0 blank, 1 Fault Area, 2 Symptom Code) |
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |

## Fault/Resol. Cod. Relationship

How often fault and resolution codes occur together

> Table number 5920. SQL name: `[COMPANY NAME$Fault_Resol_ Cod_ Relationship$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Fault_Resol_ Cod_ Relationship]` in NAV (if that version has it).

**Primary key:** `Fault Code, Fault Area Code, Symptom Code, Resolution Code, Service Item Group Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Fault Code` | Code | 10 | Fault that was found |
| `Symptom Code` | Code | 10 | Symptom reported by the customer |
| `Fault Area Code` | Code | 10 | Area of the product where the fault is |
| `Resolution Code` | Code | 10 | How the fault was repaired |
| `Occurrences` | Integer |  | Number of times seen |
| `Description` | Text | 80 | Text that describes the record |
| `Service Item Group Code` | Code | 10 | Group the service item belongs to |
| `Created Manually` | Boolean |  | Created manually |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Fault Code` | [`Fault Code`](#fault-code) | Matches Code; Fault Area Code = Fault Area Code; Symptom Code = Symptom Code |
| `Symptom Code` | [`Symptom Code`](#symptom-code) | Matches Code |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Matches Code |
| `Resolution Code` | [`Resolution Code`](#resolution-code) | Matches Code |
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Matches Code |

## Serv. Price Group Setup

Settings of a service price group by customer group

> Table number 6081. SQL name: `[COMPANY NAME$Serv_ Price Group Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Serv_ Price Group Setup]` in NAV (if that version has it).

**Primary key:** `Service Price Group Code, Fault Area Code, Cust. Price Group Code, Currency Code, Starting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Service Price Group Code` | Code | 10 | Price group for service work |
| `Fault Area Code` | Code | 10 | Area of the product where the fault is |
| `Cust. Price Group Code` | Code | 10 | Customer price group code |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Service price adjustment group code |
| `Include Discounts` | Boolean |  | Discounts are included |
| `Adjustment Type` | Option |  | Price adjustment type (0 Fixed, 1 Maximum, 2 Minimum) |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Include VAT` | Boolean |  | Includes VAT |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Matches Code |
| `Fault Area Code` | [`Fault Area`](#fault-area) | Matches Code |
| `Cust. Price Group Code` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Matches Code |

## Serv. Price Adjustment Detail

Lines covered by a service price adjustment

> Table number 6083. SQL name: `[COMPANY NAME$Serv_ Price Adjustment Detail$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Serv_ Price Adjustment Detail]` in NAV (if that version has it).

**Primary key:** `Serv. Price Adjmt. Gr. Code, Type, No., Work Type, Gen. Prod. Posting Group`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Service price adjustment group code |
| `Type` | Option |  | Kind of record (0 Item, 1 Resource, 2 Resource Group, 3 Service Cost, 4 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Work Type` | Code | 10 | Work type |
| `Gen. Prod. Posting Group` | Code | 20 | General product posting group |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Matches Code |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | Matches No.; when Type = Resource Group |
| `No.` | [`Service Cost`](#service-cost) | Matches Code; when Type = Service Cost |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `Work Type` | [`Work Type`](12-proje-kaynak.md#work-type) | Matches Code |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Matches Code |

## Service Line Price Adjmt.

Price adjustment to apply to a service line

> Table number 6084. SQL name: `[COMPANY NAME$Service Line Price Adjmt_$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Line Price Adjmt_]` in NAV (if that version has it).

**Primary key:** `Document Type, Document No., Service Item Line No., Service Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Document Type` | Enum |  | Type of document the record belongs to (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |
| `Service Line No.` | Integer |  | Service line number |
| `Service Item Line No.` | Integer |  | Line number of the service item |
| `Service Item No.` | Code | 20 | Service item (customer equipment) it concerns |
| `Serv. Price Adjmt. Gr. Code` | Code | 10 | Service price adjustment group code |
| `Type` | Enum |  | Kind of record (0 blank, 1 Item, 2 Resource, 3 Cost, 4 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `New Amount` | Decimal |  | New amount |
| `Unit Price` | Decimal |  | Unit sales price |
| `New Unit Price` | Decimal |  | New unit price |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Discount %` | Decimal |  | Discount as a percentage |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Amount incl. VAT` | Decimal |  | Total with VAT added |
| `New Amount incl. VAT` | Decimal |  | New amount including VAT |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Adjustment Type` | Option |  | Price adjustment type (0 Fixed, 1 Maximum, 2 Minimum) |
| `Service Price Group Code` | Code | 10 | Price group for service work |
| `Manually Adjusted` | Boolean |  | Changed manually |
| `Vat %` | Decimal |  | VAT rate (%) |
| `New Amount Excl. VAT` | Decimal |  | New amount excluding VAT |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Service Item No.` | [`Service Item`](#service-item) | Matches No. |
| `Serv. Price Adjmt. Gr. Code` | [`Service Price Adjustment Group`](#service-price-adjustment-group) | Matches Code |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Service Cost`](#service-cost) | Matches Code; when Type = Cost |
| `Service Price Group Code` | [`Service Price Group`](#service-price-group) | Matches Code |

## Service Document Register

Service documents created from contracts and orders

> Table number 5936. SQL name: `[COMPANY NAME$Service Document Register$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Document Register]` in NAV (if that version has it).

**Primary key:** `Source Document Type, Source Document No., Destination Document Type, Destination Document No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Source Document Type` | Enum |  | Type of the source document (0 Order, 1 Contract) |
| `Source Document No.` | Code | 20 | Number of the source document |
| `Destination Document Type` | Enum |  | Type of the document created (0 Invoice, 1 Credit Memo, 2 Posted Invoice, 3 Posted Credit Memo) |
| `Destination Document No.` | Code | 20 | Number of the document created |
| `Invoice Period` | Enum |  | Invoice period (0 Month, 1 Two Months, 2 Quarter, 3 Half Year, 4 Year, 5 None) |
| `Last Invoice Date` | Date |  | Last invoice date |
| `Next Invoice Date` | Date |  | Next invoice date |
| `Next Invoice Period Start` | Date |  | Start of the next invoice period |
| `Next Invoice Period End` | Date |  | End of the next invoice period |

## Service Status Priority Setup

Priority of service order statuses

> Table number 5928. SQL name: `[COMPANY NAME$Service Status Priority Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Status Priority Setup]` in NAV (if that version has it).

**Primary key:** `Service Order Status`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Service Order Status` | Enum |  | Service order status (0 Pending, 1 In Process, 2 Finished, 3 On Hold) |
| `Priority` | Option |  | Order of importance (0 High, 1 Medium High, 2 Medium Low, 3 Low) |

## Standard Service Code

Sets of reusable service lines

> Table number 5996. SQL name: `[COMPANY NAME$Standard Service Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Service Code]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Standard Service Line

Reusable service lines

> Table number 5997. SQL name: `[COMPANY NAME$Standard Service Line$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Service Line]` in NAV (if that version has it).

**Primary key:** `Standard Service Code, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Standard Service Code` | Code | 10 | Standard service code |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Enum |  | Kind of record (0 blank, 1 Item, 2 Resource, 3 Cost, 4 G/L Account) |
| `No.` | Code | 20 | Number that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Amount Excl. VAT` | Decimal |  | Amount excluding VAT |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |
| `Shortcut Dimension 1 Code` | Code | 20 | Value code of shortcut dimension 1 |
| `Shortcut Dimension 2 Code` | Code | 20 | Value code of shortcut dimension 2 |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Dimension Set ID` | Integer |  | Dimension set number |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Standard Service Code` | [`Standard Service Code`](#standard-service-code) | Matches Code |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Matches Code; when Type = blank |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No.; when Type = Resource |
| `No.` | [`Service Cost`](#service-cost) | Matches Code; when Type = Cost |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Type = G/L Account |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = No.; when Type = Item |
| `Unit of Measure Code` | [`Resource Unit of Measure`](12-proje-kaynak.md#resource-unit-of-measure) | Matches Code; Resource No. = No.; when Type = Resource |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Matches Code |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Matches Code; Global Dimension No. = 2 |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = No.; when Type = Item |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Matches Dimension Set ID |

## Standard Service Item Gr. Code

Standard service sets linked to a service item group

> Table number 5998. SQL name: `[COMPANY NAME$Standard Service Item Gr_ Code$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Standard Service Item Gr_ Code]` in NAV (if that version has it).

**Primary key:** `Service Item Group Code, Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Service Item Group Code` | Code | 10 | Group the service item belongs to |
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record; FlowField, not in SQL, calculated from Standard Service Code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Service Item Group Code` | [`Service Item Group`](#service-item-group) | Matches Code |
| `Code` | [`Standard Service Code`](#standard-service-code) | Matches Code |

## Service Email Queue

Service notifications to be sent to customers

> Table number 5935. SQL name: `[COMPANY NAME$Service Email Queue$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Service Email Queue]` in NAV (if that version has it).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `To Address` | Text | 80 | Recipient address |
| `Copy-to Address` | Text | 80 | Copy (CC) address |
| `Subject Line` | Text | 250 | Subject line |
| `Body Line` | Text | 250 | Body line |
| `Attachment Filename` | Text | 80 | Name of the attachment file |
| `Sending Date` | Date |  | Date sent |
| `Sending Time` | Time |  | Time sent |
| `Status` | Option |  | Stage the record is in (0 blank, 1 Processed, 2 Error) |
| `Document Type` | Option |  | Type of document the record belongs to (0 blank, 1 Service Order) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |

## Resource Location

Locations where resources are

> Table number 5952. SQL name: `[COMPANY NAME$Resource Location$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Resource Location]` in NAV (if that version has it).

**Primary key:** `Location Code, Resource No., Starting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Location Code` | Code | 10 | Location (warehouse) code |
| `Location Name` | Text | 100 | Location name; FlowField, not in SQL, calculated from Location |
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Resource Name` | Text | 100 | Resource name; FlowField, not in SQL, calculated from Resource |
| `Starting Date` | Date |  | First day it is valid or takes place |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Matches Code |
| `Resource No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No. |

## Resource Service Zone

Service zones of resources

> Table number 5958. SQL name: `[COMPANY NAME$Resource Service Zone$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Resource Service Zone]` in NAV (if that version has it).

**Primary key:** `Resource No., Service Zone Code, Starting Date`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Resource No.` | Code | 20 | Number of the source or resource |
| `Service Zone Code` | Code | 10 | Geographic service area |
| `Starting Date` | Date |  | First day it is valid or takes place |
| `Description` | Text | 100 | Text that describes the record |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Resource No.` | [`Resource`](12-proje-kaynak.md#resource) | Matches No. |
| `Service Zone Code` | [`Service Zone`](#service-zone) | Matches Code |

## Work-Hour Template

Weekly work-hour templates

> Table number 5954. SQL name: `[COMPANY NAME$Work-Hour Template$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Work-Hour Template]` in NAV (if that version has it).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 10 | Short code that identifies the record |
| `Description` | Text | 100 | Text that describes the record |
| `Monday` | Decimal |  | Working hours on Monday |
| `Tuesday` | Decimal |  | Working hours on Tuesday |
| `Wednesday` | Decimal |  | Working hours on Wednesday |
| `Thursday` | Decimal |  | Working hours on Thursday |
| `Friday` | Decimal |  | Working hours on Friday |
| `Saturday` | Decimal |  | Working hours on Saturday |
| `Sunday` | Decimal |  | Working hours on Sunday |
| `Total per Week` | Decimal |  | Total hours per week |

## Troubleshooting Setup

Troubleshooting guides linked to an item or service item

> Table number 5945. SQL name: `[COMPANY NAME$Troubleshooting Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]` in Business Central, `[COMPANY NAME$Troubleshooting Setup]` in NAV (if that version has it).

**Primary key:** `Type, No., Troubleshooting No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Type` | Enum |  | Kind of record (0 Service Item Group, 1 Item, 2 Service Item) |
| `No.` | Code | 20 | Number that identifies the record |
| `Troubleshooting No.` | Code | 20 | Troubleshooting number |
| `Troubleshooting Description` | Text | 100 | Troubleshooting description; FlowField, not in SQL, calculated from Troubleshooting Header |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `No.` | [`Service Item Group`](#service-item-group) | Matches Code; when Type = Service Item Group |
| `No.` | [`Item`](08-stok.md#item) | Matches No.; when Type = Item |
| `No.` | [`Service Item`](#service-item) | Matches No.; when Type = Service Item |
| `Troubleshooting No.` | [`Troubleshooting Header`](#troubleshooting-header) | Matches No. |
