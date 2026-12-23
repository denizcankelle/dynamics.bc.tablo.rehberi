# Shopify Connector

[← Home](../README.md) · [Türkçe](../../moduller/24-shopify.md) · 56 tables

| Table | Description |
|---|---|
| [`Shpfy Shop`](#shpfy-shop) | Connected Shopify shops and their synchronization settings |
| [`Shpfy Synchronization Info`](#shpfy-synchronization-info) | Last synchronization time by type |
| [`Shpfy Tag`](#shpfy-tag) | Tags of products, customers and orders |
| [`Shpfy Catalog`](#shpfy-catalog) | Shopify catalogs (B2B and market prices) |
| [`Shpfy Market Catalog Relation`](#shpfy-market-catalog-relation) | Markets that catalogs belong to |
| [`Shpfy Company`](#shpfy-company) | Shopify business customers (B2B companies) |
| [`Shpfy Company Location`](#shpfy-company-location) | Locations of business customers |
| [`Shpfy Customer`](#shpfy-customer) | Shopify customers |
| [`Shpfy Customer Address`](#shpfy-customer-address) | Addresses of Shopify customers |
| [`Shpfy Customer Template`](#shpfy-customer-template) | Template for new customers by country |
| [`Shpfy Tax Area`](#shpfy-tax-area) | Mapping of tax areas by country and region |
| [`Shpfy Doc. Link To Doc.`](#shpfy-doc-link-to-doc) | Link between a Shopify document and a Business Central document |
| [`Shpfy Gift Card`](#shpfy-gift-card) | Shopify gift cards |
| [`Shpfy Shop Inventory`](#shpfy-shop-inventory) | Comparison of Shopify and Business Central stock |
| [`Shpfy Shop Location`](#shpfy-shop-location) | Shopify locations and the warehouses mapped to them |
| [`Shpfy Invoice Header`](#shpfy-invoice-header) | Orders for invoices sent to Shopify |
| [`Shpfy Log Entry`](#shpfy-log-entry) | Log of Shopify API requests |
| [`Shpfy Skipped Record`](#shpfy-skipped-record) | Records skipped in synchronization |
| [`Shpfy Metafield`](#shpfy-metafield) | Shopify metafields |
| [`Shpfy FulFillment Order Header`](#shpfy-fulfillment-order-header) | Shopify fulfillment order headers |
| [`Shpfy FulFillment Order Line`](#shpfy-fulfillment-order-line) | Shopify fulfillment order lines |
| [`Shpfy Fulfillment Line`](#shpfy-fulfillment-line) | Shopify fulfillment lines |
| [`Shpfy Order Fulfillment`](#shpfy-order-fulfillment) | Fulfillments and shipment tracking of Shopify orders |
| [`Shpfy Refund Header`](#shpfy-refund-header) | Shopify refund headers |
| [`Shpfy Refund Line`](#shpfy-refund-line) | Shopify refund lines |
| [`Shpfy Refund Shipping Line`](#shpfy-refund-shipping-line) | Shipping charges refunded |
| [`Shpfy Return Header`](#shpfy-return-header) | Shopify return headers |
| [`Shpfy Return Line`](#shpfy-return-line) | Shopify return lines |
| [`Shpfy Order Risk`](#shpfy-order-risk) | Risk assessment of the order by Shopify |
| [`Shpfy Order Attribute`](#shpfy-order-attribute) | Attributes of orders |
| [`Shpfy Order Disc.Appl.`](#shpfy-order-discappl) | Discounts applied to an order |
| [`Shpfy Order Header`](#shpfy-order-header) | Shopify order headers |
| [`Shpfy Order Line`](#shpfy-order-line) | Shopify order lines |
| [`Shpfy Order Line Attribute`](#shpfy-order-line-attribute) | Attributes of order lines |
| [`Shpfy Order Payment Gateway`](#shpfy-order-payment-gateway) | Payment gateways used on an order |
| [`Shpfy Order Tax Line`](#shpfy-order-tax-line) | Tax lines of an order |
| [`Shpfy Orders to Import`](#shpfy-orders-to-import) | Orders waiting to be imported |
| [`Shpfy Dispute`](#shpfy-dispute) | Shopify Payments disputes |
| [`Shpfy Payment Terms`](#shpfy-payment-terms) | Mapping of Shopify payment terms |
| [`Shpfy Payment Transaction`](#shpfy-payment-transaction) | Shopify Payments account transactions |
| [`Shpfy Payout`](#shpfy-payout) | Payouts from Shopify to the bank account |
| [`Shpfy Inventory Item`](#shpfy-inventory-item) | Shopify inventory items (cost, origin, tariff code) |
| [`Shpfy Product`](#shpfy-product) | Shopify products |
| [`Shpfy Product Collection`](#shpfy-product-collection) | Shopify product collections |
| [`Shpfy Sales Channel`](#shpfy-sales-channel) | Shopify sales channels |
| [`Shpfy Shop Collection Map`](#shpfy-shop-collection-map) | Mapping of a collection to an item group |
| [`Shpfy Variant`](#shpfy-variant) | Shopify product variants |
| [`Shpfy Order Shipping Charges`](#shpfy-order-shipping-charges) | Shipping charges of an order |
| [`Shpfy Shipment Method Mapping`](#shpfy-shipment-method-mapping) | Mapping of Shopify shipping methods to shipment methods |
| [`Shpfy Staff Member`](#shpfy-staff-member) | Shopify staff members and the salespeople mapped to them |
| [`Shpfy Credit Card Company`](#shpfy-credit-card-company) | Credit card companies found on payments |
| [`Shpfy Order Transaction`](#shpfy-order-transaction) | Payment transactions of an order |
| [`Shpfy Payment Method Mapping`](#shpfy-payment-method-mapping) | Mapping of Shopify payment gateways to payment methods |
| [`Shpfy Transaction Gateway`](#shpfy-transaction-gateway) | Payment gateways found on payments |
| [`Shpfy Language`](#shpfy-language) | Languages enabled in the shop |
| [`Shpfy Translation`](#shpfy-translation) | Translations of product texts |

## Shpfy Shop

Connected Shopify shops and their synchronization settings

> Table number 30102. SQL name: `[COMPANY NAME$Shpfy Shop$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Code` | Code | 20 | Short code that identifies the record |
| `Shopify URL` | Text | 250 | Shop address |
| `Enabled` | Boolean |  | In use at the moment |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Customer Discount Group` | Code | 20 | Customer discount group |
| `Shipping Charges Account` | Code | 20 | Account for shipping charges |
| `Language Code` | Code | 10 | Language used for texts and documents |
| `Sync Item` | Option |  | Direction in which items are synchronized (0 blank, 1 To Shopify, 2 From Shopify) |
| `Sync Item Images` | Option |  | Direction in which images are synchronized (0 Disabled, 1 To Shopify, 2 From Shopify) |
| `Sync Item Extended Text` | Boolean |  | Send extended texts |
| `Sync Item Attributes` | Boolean |  | Send item attributes |
| `Sync Item Marketing Text` | Boolean |  | Send the marketing text |
| `Auto Create Orders` | Boolean |  | Create the sales order automatically |
| `Auto Create Unknown Items` | Boolean |  | Create unknown items automatically |
| `Auto Create Unknown Customers` | Boolean |  | Create unknown customers automatically |
| `Product Collection` | Option |  | Product collection (0 blank, 1 Tax Group, 2 VAT Prod. Posting Group) |
| `Shopify Order No. on Doc. Line` | Boolean |  | Write the Shopify order number on a document line |
| `Customer Import From Shopify` | Enum |  | Rule for importing customers from Shopify (0 None, 1 With Order Import, 2 All Customers) |
| `Shopify Can Update Customer` | Boolean |  | Shopify can update the customer card |
| `Can Update Shopify Customer` | Boolean |  | Customers in Shopify can be updated |
| `Name Source` | Enum |  | Where the name is taken from (0 Company Name, 1 First Name and Last Name, 2 Last Name and First Name, 3 None) |
| `Name 2 Source` | Enum |  | Where the second name line is taken from (0 Company Name, 1 First Name and Last Name, 2 Last Name and First Name, 3 None) |
| `Contact Source` | Enum |  | Where the contact is taken from (0 Company Name, 1 First Name and Last Name, 2 Last Name and First Name, 3 None) |
| `County Source` | Enum |  | Where the county is taken from (0 Code, 1 Name) |
| `Default Customer No.` | Code | 20 | Default customer number |
| `UoM as Variant` | Boolean |  | Send units of measure as variants |
| `Option Name for UoM` | Text | 50 | Name of the unit of measure option |
| `Shopify Can Update Items` | Boolean |  | Shopify can update the item card |
| `Can Update Shopify Products` | Boolean |  | Products in Shopify can be updated |
| `Variant Prefix` | Code | 5 | Variant prefix |
| `Inventory Tracked` | Boolean |  | Let Shopify track the inventory |
| `Default Inventory Policy` | Enum |  | Sales policy when out of stock (0 Deny, 1 Continue) |
| `Allow Background Syncs` | Boolean |  | Allow synchronization in the background |
| `Tip Account` | Code | 20 | Account for tips |
| `Sold Gift Card Account` | Code | 20 | Account for gift cards sold |
| `Customer Mapping Type` | Enum |  | How customers are matched (0 By EMail/Phone, 1 By Bill-to Info, 2 Always take the default customer) |
| `Status for Created Products` | Enum |  | Status for newly created products (0 Active, 1 Draft, 2 Unlisted) |
| `Action for Removed Products` | Enum |  | Action for deleted or blocked products (0 DoNothing, 1 Status to Archived, 2 Status to Draft) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Auto Release Sales Orders` | Boolean |  | Release the sales order automatically |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Customer Templ. Code` | Code | 20 | Customer template code |
| `Item Templ. Code` | Code | 20 | Item template code |
| `Return and Refund Process` | Enum |  | How returns and refunds are processed (0 blank, 1 Import Only, 3 Auto Create Sales Document) |
| `Return Location` | Code | 10 | Return location |
| `Refund Acc. non-restock Items` | Code | 20 | Refund account for items that are not restocked |
| `Refund Account` | Code | 20 | Account for refunds |
| `SKU Mapping` | Enum |  | What the SKU field is mapped to (0 blank, 1 Item No., 2 Variant code, 3 Item No. + Variant Code, 4 Vendor Item No., 5 Bar Code) |
| `SKU Field Separator` | Code | 10 | Separator in the SKU field |
| `Tax Area Priority` | Enum |  | Order of priority for tax areas (0 No Taxes, 1 Ship-to -> Sell-to -> Bill-to, 2 Ship-to -> Bill-to -> Sell-to, 3 Sell-to -> Ship-to -> Bill-to, 4 Sell-to -> Bill-to -> Ship-to, 5 Bill-to -> Sell-to -> Ship-to, 6 Bill-to -> Ship-to -> Sell-to) |
| `Allow Outgoing Requests` | Boolean |  | Allow data to be sent to Shopify |
| `Order Created Webhooks` | Boolean |  | Webhook for new orders is on |
| `Order Created Webhook User` | Code | 50 | User who runs the new order notification |
| `Fulfillment Service Activated` | Boolean |  | Fulfillment service is active |
| `Order Created Webhook User Id` | Guid |  | ID of the user for new order notifications |
| `Order Created Webhook Id` | Text | 500 | ID of the new order notification |
| `Logging Mode` | Enum |  | Logging level (0 Error Only, 1 All, 2 Disabled) |
| `Bulk Operation Webhook User Id` | Guid |  | User ID for bulk operation notifications |
| `Bulk Operation Webhook Id` | Text | 500 | ID of the bulk operation notification |
| `Sync Prices` | Boolean |  | Synchronize prices together with the product |
| `B2B Enabled` | Boolean |  | Business (B2B) sales are on; to be removed |
| `Can Update Shopify Companies` | Boolean |  | Companies in Shopify can be updated |
| `Default Contact Permission` | Enum |  | Default permission for new contacts (0 No permission, 1 Ordering only, 2 Location admin) |
| `Auto Create Catalog` | Boolean |  | Create the catalog automatically |
| `Company Import From Shopify` | Enum |  | Rule for importing companies from Shopify (0 None, 1 With Order Import, 2 All Companies) |
| `Shopify Can Update Companies` | Boolean |  | Shopify can update the company details |
| `Auto Create Unknown Companies` | Boolean |  | Create unknown companies automatically |
| `Send Shipping Confirmation` | Boolean |  | Send a shipping confirmation to the customer |
| `Default Company No.` | Code | 20 | Default company number |
| `Company Mapping Type` | Enum |  | How companies are matched (0 By Email/Phone, 2 Always take the default Company, 3 By Tax Id) |
| `Return Location Priority` | Enum |  | Priority of return locations (0 Default Return Location, 1 Original -> Default Location) |
| `Weight Unit` | Enum |  | Weight unit (0 blank, 1 Grams, 2 Kilograms, 3 Ounces, 4 Pounds) |
| `Product Metafields To Shopify` | Boolean |  | Send product metafields |
| `Customer Metafields To Shopify` | Boolean |  | Send customer metafields |
| `Company Metafields To Shopify` | Boolean |  | Send company metafields |
| `Order Attributes To Shopify` | Boolean |  | Send order attributes |
| `Shpfy Comp. Tax Id Mapping` | Enum |  | Field the company tax ID is mapped to (0 Registration No., 1 VAT Registration No.) |
| `Currency Handling` | Enum |  | Currency to use on the document (0 Shop Currency, 1 Presentment Currency) |
| `Use Shopify Order No.` | Boolean |  | Use the Shopify order number as the document number |
| `Process Returns As` | Enum |  | Document the return is turned into (0 Quote, 1 Order, 2 Invoice, 3 Credit Memo, 4 Blanket Order, 5 Return Order) |
| `Shop Id` | Integer |  | Internal number of the Shopify shop |
| `Items Mapped to Products` | Boolean |  | Has items mapped to the product; to be removed |
| `Posted Invoice Sync` | Boolean |  | Send posted invoices |
| `Cash Roundings Account` | Code | 20 | Account for cash rounding |
| `Archive Processed Orders` | Boolean |  | Archive processed orders in Shopify |
| `Create Invoices From Orders` | Boolean |  | Orders can be turned into invoices |
| `Fulfillment Service Updated` | Boolean |  | Fulfillment service was updated; to be removed |
| `Advanced Shopify Plan` | Boolean |  | Advanced Shopify plan |
| `Find Mapping by Barcode` | Boolean |  | Look up the mapping by barcode |
| `Sync HS Code and Country` | Boolean |  | Synchronize the tariff number and country of origin |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Customer Discount Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Shipping Charges Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |
| `Default Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Tip Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Sold Gift Card Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code |
| `Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Matches Code |
| `Item Templ. Code` | [`Item Templ.`](08-stok.md#item-templ) | Matches Code |
| `Return Location` | [`Location`](08-stok.md#location) | Matches Code |
| `Refund Acc. non-restock Items` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Refund Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |
| `Order Created Webhook User` | [`User`](30-platform.md#user) | Matches User Name |
| `Order Created Webhook User Id` | [`User`](30-platform.md#user) | Matches User Security ID |
| `Bulk Operation Webhook User Id` | [`User`](30-platform.md#user) | Matches User Security ID |
| `Default Company No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Cash Roundings Account` | [`G/L Account`](01-finans.md#gl-account) | Matches No. |

## Shpfy Synchronization Info

Last synchronization time by type

> Table number 30103. SQL name: `[COMPANY NAME$Shpfy Synchronization Info$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shop Code, Synchronization Type`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Synchronization Type` | Enum |  | Synchronization type (0 Undefined, 1 Products, 2 Orders, 3 Customers, 4 Companies) |
| `Last Sync Time` | DateTime |  | Time of the last synchronization |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |

## Shpfy Tag

Tags of products, customers and orders

> Table number 30104. SQL name: `[COMPANY NAME$Shpfy Tag$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Parent Id, Tag`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Parent Table No.` | Integer |  | Table number of the parent record |
| `Parent Id` | BigInteger |  | Shopify ID of the parent record |
| `Tag` | Text | 255 | Tag |

## Shpfy Catalog

Shopify catalogs (B2B and market prices)

> Table number 30152. SQL name: `[COMPANY NAME$Shpfy Catalog$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id, Company SystemId`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Company SystemId` | Guid |  | SystemId of the company record |
| `Company Name` | Text | 500 | Name of the company; FlowField, not in SQL, calculated from Shpfy Company |
| `Name` | Text | 500 | Name shown for the record |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Customer Price Group` | Code | 10 | Price group that decides which sales prices apply |
| `Customer Discount Group` | Code | 20 | Customer discount group |
| `Gen. Bus. Posting Group` | Code | 20 | General business posting group |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Country/Region Code` | Code | 10 | Country or region that decides the VAT treatment |
| `Customer Posting Group` | Code | 20 | Group that decides the receivables account |
| `Prices Including VAT` | Boolean |  | Prices include VAT |
| `Allow Line Disc.` | Boolean |  | Allow line discount |
| `Sync Prices` | Boolean |  | Synchronize prices together with the product |
| `Customer No.` | Code | 20 | Number of the customer card |
| `Catalog Type` | Enum |  | Catalog type (0 blank, 1 Company, 2 Market) |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Matches Code |
| `Customer Discount Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Matches Code |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Matches Code |
| `Customer Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Matches Code |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Matches Code |

## Shpfy Market Catalog Relation

Markets that catalogs belong to

> Table number 30400. SQL name: `[COMPANY NAME$Shpfy Market Catalog Relation$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Market Id, Catalog Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Market Id` | BigInteger |  | Market ID |
| `Catalog Id` | BigInteger |  | Catalog ID |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Market Name` | Text | 500 | Market name |
| `Catalog Title` | Text | 500 | Catalog title |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |

## Shpfy Company

Shopify business customers (B2B companies)

> Table number 30150. SQL name: `[COMPANY NAME$Shpfy Company$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Name` | Text | 500 | Name shown for the record |
| `Note` | Blob |  | Free text note |
| `Created At` | DateTime |  | Date and time created |
| `Updated At` | DateTime |  | Time last updated in Shopify |
| `Last Updated by BC` | DateTime |  | Time last updated by Business Central |
| `Customer SystemId` | Guid |  | SystemId of the customer card |
| `Customer No.` | Code | 20 | Number of the customer card; FlowField, not in SQL, calculated from Customer |
| `Shop Id` | Integer |  | Internal number of the Shopify shop |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Main Contact Customer Id` | BigInteger |  | Customer ID of the main contact |
| `Main Contact Id` | BigInteger |  | ID of the main contact |
| `Location Id` | BigInteger |  | Shopify location ID |
| `External Id` | Text | 500 | External identifier |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |
| `Main Contact Customer Id` | [`Shpfy Customer`](#shpfy-customer) | Matches Id |

## Shpfy Company Location

Locations of business customers

> Table number 30151. SQL name: `[COMPANY NAME$Shpfy Company Location$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Company SystemId` | Guid |  | SystemId of the company |
| `Address` | Text | 100 | Street address |
| `Address 2` | Text | 100 | Second address line |
| `Zip` | Code | 20 | Postal code |
| `City` | Text | 50 | City in the address |
| `Country/Region Code` | Code | 2 | Country or region in the address |
| `Phone No.` | Text | 30 | Phone |
| `Name` | Text | 100 | Name shown for the record |
| `Province Code` | Code | 10 | Code of the county or state |
| `Province Name` | Text | 50 | Name of the county or state |
| `Tax Registration Id` | Text | 150 | Tax registration number |
| `Recipient` | Text | 100 | Person who receives the delivery |
| `Default` | Boolean |  | Used when nothing else is chosen |
| `Shpfy Payment Terms Id` | BigInteger |  | Shopify payment terms ID |
| `Company Name` | Text | 500 | Name of the company; FlowField, not in SQL, calculated from Shpfy Company |
| `Shpfy Payment Term` | Text | 150 | Shopify payment terms; FlowField, not in SQL, calculated from Shpfy Payment Terms |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Customer Id` | Guid |  | SystemId of the customer |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |

## Shpfy Customer

Shopify customers

> Table number 30105. SQL name: `[COMPANY NAME$Shpfy Customer$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `First Name` | Text | 100 | Name shown for the record |
| `Last Name` | Text | 100 | Family name |
| `Email` | Text | 100 | Email address |
| `Phone No.` | Text | 30 | Phone |
| `Accepts Marketing` | Boolean |  | Accepts marketing messages |
| `Accepts Marketing Update At` | DateTime |  | Time the marketing consent was updated |
| `ISO Currency Code` | Code | 3 | ISO currency code |
| `Tax Exempt` | Boolean |  | Exempt from tax |
| `Verified Email` | Boolean |  | Email address is verified |
| `State` | Enum |  | Stage the record is in (0 Disabled, 1 Invited, 2 Enabled, 3 Declined) |
| `Note` | Blob |  | Free text note |
| `Created At` | DateTime |  | Date and time created |
| `Updated At` | DateTime |  | Time last updated in Shopify |
| `Last Updated by BC` | DateTime |  | Time last updated by Business Central |
| `Customer SystemId` | Guid |  | SystemId of the customer card |
| `Customer No.` | Code | 20 | Number of the customer card; FlowField, not in SQL, calculated from Customer |
| `Shop Id` | Integer |  | Internal number of the Shopify shop |

## Shpfy Customer Address

Addresses of Shopify customers

> Table number 30106. SQL name: `[COMPANY NAME$Shpfy Customer Address$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Customer Id` | BigInteger |  | Shopify customer ID |
| `Company` | Text | 100 | Company of the customer |
| `First Name` | Text | 50 | Name shown for the record |
| `Last Name` | Text | 50 | Family name |
| `Address 1` | Text | 100 | Street address |
| `Address 2` | Text | 100 | Second address line |
| `Zip` | Code | 20 | Postal code |
| `City` | Text | 50 | City in the address |
| `Country/Region Code` | Code | 2 | Country or region in the address |
| `Country/Region Name` | Text | 50 | Country/region name |
| `Province Code` | Code | 10 | Code of the county or state |
| `Province Name` | Text | 50 | Name of the county or state |
| `Phone` | Text | 30 | Phone |
| `Default` | Boolean |  | Used when nothing else is chosen |
| `CustomerSystemId` | Guid |  | SystemId of the customer card |
| `Customer No.` | Code | 20 | Number of the customer card; FlowField, not in SQL, calculated from Customer |

## Shpfy Customer Template

Template for new customers by country

> Table number 30107. SQL name: `[COMPANY NAME$Shpfy Customer Template$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shop Code, Country/Region Code`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Country/Region Code` | Code | 20 | Country or region in the address |
| `Default Customer No.` | Code | 20 | Default customer number |
| `Customer Templ. Code` | Code | 20 | Customer template code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |
| `Default Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Matches Code |

## Shpfy Tax Area

Mapping of tax areas by country and region

> Table number 30109. SQL name: `[COMPANY NAME$Shpfy Tax Area$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Country/Region Code, County`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Country/Region Code` | Code | 20 | Country or region in the address |
| `County` | Text | 50 | County or state |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `VAT Bus. Posting Group` | Code | 20 | VAT business posting group |
| `County Code` | Code | 10 | Code of the county or state |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Matches Code |

## Shpfy Doc. Link To Doc.

Link between a Shopify document and a Business Central document

> Table number 30146. SQL name: `[COMPANY NAME$Shpfy Doc_ Link To Doc_$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shopify Document Type, Shopify Document Id, Document Type, Document No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shopify Document Type` | Enum |  | Shopify document type (0 blank, 1 Shopify Order, 2 Shopify Return, 3 Shopify Refund) |
| `Shopify Document Id` | BigInteger |  | Shopify document ID |
| `Document Type` | Enum |  | Type of document the record belongs to (0 blank, 1 Sales Order, 2 Sales Invoice, 3 Sales Return Order, 4 Sales Credit Memo, 5 Posted Sales Shipment, 6 Posted Return Receipt, 7 Posted Sales Invoice, 8 Posted Sales Credit Memo) |
| `Document No.` | Code | 20 | Number of the document the record belongs to |

## Shpfy Gift Card

Shopify gift cards

> Table number 30110. SQL name: `[COMPANY NAME$Shpfy Gift Card$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Last Characters` | Text | 4 | Last characters of the card number |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Order Line Id` | BigInteger |  | Shopify order line ID |
| `Known Used Amount` | Decimal |  | Known used amount; FlowField, not in SQL, calculated from Shpfy Order Transaction |

## Shpfy Shop Inventory

Comparison of Shopify and Business Central stock

> Table number 30112. SQL name: `[COMPANY NAME$Shpfy Shop Inventory$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shop Code, Product Id, Variant Id, Location Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Product Id` | BigInteger |  | Shopify product ID |
| `Variant Id` | BigInteger |  | Shopify variant ID |
| `Location Id` | BigInteger |  | Shopify location ID |
| `Inventory Item Id` | BigInteger |  | Inventory item ID |
| `Shopify Stock` | Integer |  | Stock in Shopify |
| `Stock` | Integer |  | Stock in Business Central |
| `Last Synced On` | DateTime |  | Time last synchronized |
| `Last Calculated On` | DateTime |  | Time last calculated |
| `Location Name` | Text | 250 | Location name; FlowField, not in SQL, calculated from Shpfy Shop Location |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |

## Shpfy Shop Location

Shopify locations and the warehouses mapped to them

> Table number 30113. SQL name: `[COMPANY NAME$Shpfy Shop Location$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shop Code, Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Id` | BigInteger |  | Shopify ID |
| `Version` | Biginteger |  | Shopify version value |
| `Name` | Text | 50 | Name shown for the record |
| `Location Filter` | Text | 250 | Filter on locations |
| `Default Location Code` | Code | 20 | Default location code |
| `Active` | Boolean |  | In use at the moment |
| `Is Primary` | Boolean |  | Primary location |
| `Stock Calculation` | Enum |  | How stock is calculated (0 Off, 1 Projected Available Balance at Today, 2 Free Inventory (not reserved)) |
| `Is Fulfillment Service` | Boolean |  | Location of a fulfillment service |
| `Default Product Location` | Boolean |  | Default location for products |
| `Fulfillment Service Id` | BigInteger |  | ID of the fulfillment service |
| `Fulfillment Srv. Callback Url` | Text | 500 | Callback address of the fulfillment service |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |
| `Location Filter` | [`Location`](08-stok.md#location) | Matches Code |
| `Default Location Code` | [`Location`](08-stok.md#location) | Matches Code |

## Shpfy Invoice Header

Orders for invoices sent to Shopify

> Table number 30161. SQL name: `[COMPANY NAME$Shpfy Invoice Header$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shopify Order Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shopify Order Id` | BigInteger |  | Order ID in Shopify |

## Shpfy Log Entry

Log of Shopify API requests

> Table number 30115. SQL name: `[COMPANY NAME$Shpfy Log Entry$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | BigInteger |  | Running number that identifies the entry |
| `Date and Time` | DateTime |  | Date and time |
| `Time` | Time |  | Time |
| `User ID` | Code | 50 | User the record belongs to or who created it |
| `Request` | Blob |  | Request sent |
| `Response` | Blob |  | Response from Shopify |
| `Status Code` | Code | 10 | Code that shows the stage or result |
| `Status Description` | Text | 500 | Status description |
| `URL` | Text | 500 | Web address |
| `Method` | Text | 30 | HTTP method |
| `Has Error` | Boolean |  | Has an error |
| `Request Preview` | Text | 50 | Preview of the request |
| `Response Preview` | Text | 50 | Preview of the response |
| `Retry Count` | Integer |  | Number of attempts |
| `Query Cost` | Integer |  | Query cost |
| `Shpfy Request Id` | Text | 100 | Shopify request ID |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | Matches User Name |

## Shpfy Skipped Record

Records skipped in synchronization

> Table number 30159. SQL name: `[COMPANY NAME$Shpfy Skipped Record$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Shopify Id` | BigInteger |  | Shopify ID |
| `Table Id` | Integer |  | Number of the table referred to |
| `Table Name` | Text | 250 | Name of the table referred to |
| `Record ID` | RecordId |  | RecordID of the record |
| `Description` | Text | 250 | Text that describes the record |
| `Skipped Reason` | Text | 250 | Reason it was skipped |

## Shpfy Metafield

Shopify metafields

> Table number 30101. SQL name: `[COMPANY NAME$Shpfy Metafield$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Namespace` | Text | 255 | Namespace |
| `Owner Id` | BigInteger |  | ID of the record it belongs to |
| `Name` | Text | 64 | Name shown for the record |
| `Value` | Text | 2048 | Stored value |
| `Type` | Enum |  | Kind of record |
| `Last Updated by BC` | DateTime |  | Time last updated by Business Central |
| `Owner Type` | Enum |  | Type of the record it belongs to (0 Customer, 1 Product, 2 Variant, 3 Company) |
| `Parent Table No.` | Integer |  | Table number of the parent record |

## Shpfy FulFillment Order Header

Shopify fulfillment order headers

> Table number 30143. SQL name: `[COMPANY NAME$Shpfy FulFillment Order Header$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shopify Fulfillment Order Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shopify Fulfillment Order Id` | BigInteger |  | Fulfillment order ID |
| `Shopify Order Id` | BigInteger |  | Order ID in Shopify |
| `Status` | Text | 50 | Stage the record is in |
| `Shop Id` | Integer |  | Internal number of the Shopify shop |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Shopify Location Id` | BigInteger |  | Shopify location ID |
| `Updated At` | DateTime |  | Time last updated in Shopify |
| `Shopify Order No.` | Text | 50 | Shopify order number; FlowField, not in SQL, calculated from Shpfy Order Header |
| `Delivery Method Type` | Enum |  | Delivery method (0 blank, 1 Local, 2 None, 3 Pick Up, 4 Retail, 5 Shipping, 6 Pickup Point) |
| `Request Status` | Enum |  | Status of the request (0 blank, 1 Accepted, 2 Cancellation Accepted, 3 Cancellation Rejected, 4 Cancellation Requested, 5 Closed, 6 Rejected, 7 Submitted, 8 Unsubmitted) |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |

## Shpfy FulFillment Order Line

Shopify fulfillment order lines

> Table number 30144. SQL name: `[COMPANY NAME$Shpfy FulFillment Order Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shopify Fulfillment Order Id, Shopify Fulfillm. Ord. Line Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shopify Fulfillment Order Id` | BigInteger |  | Fulfillment order ID |
| `Shopify Fulfillm. Ord. Line Id` | BigInteger |  | Fulfillment order line ID |
| `Shopify Location Id` | BigInteger |  | Shopify location ID |
| `Shopify Order Id` | BigInteger |  | Order ID in Shopify |
| `Shopify Product Id` | BigInteger |  | Shopify product ID |
| `Total Quantity` | Integer |  | Total quantity |
| `Remaining Quantity` | Integer |  | Quantity that is still open |
| `Quantity to Fulfill` | Decimal |  | Quantity to fulfill |
| `Shopify Variant Id` | BigInteger |  | Shopify variant ID |
| `Delivery Method Type` | Enum |  | Delivery method (0 blank, 1 Local, 2 None, 3 Pick Up, 4 Retail, 5 Shipping, 6 Pickup Point) |
| `Fulfillment Status` | Text | 50 | Fulfillment status |
| `Line Item Id` | BigInteger |  | Order line ID |

## Shpfy Fulfillment Line

Shopify fulfillment lines

> Table number 30139. SQL name: `[COMPANY NAME$Shpfy Fulfillment Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Fulfillment Line Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Fulfillment Line Id` | BigInteger |  | Fulfillment line ID |
| `Fulfillment Id` | BigInteger |  | Fulfillment ID |
| `Order Id` | BigInteger |  | Order ID in Shopify |
| `Order Line Id` | BigInteger |  | Shopify order line ID |
| `Quantity` | Integer |  | Number of units |
| `Is Gift Card` | Boolean |  | Whether it is a gift card |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Fulfillment Id` | [`Shpfy Order Fulfillment`](#shpfy-order-fulfillment) | Matches Shopify Fulfillment Id |
| `Order Id` | [`Shpfy Order Header`](#shpfy-order-header) | Matches Shopify Order Id |
| `Order Line Id` | [`Shpfy Order Line`](#shpfy-order-line) | Matches Line Id; Shopify Order Id = Order Id |

## Shpfy Order Fulfillment

Fulfillments and shipment tracking of Shopify orders

> Table number 30111. SQL name: `[COMPANY NAME$Shpfy Order Fulfillment$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shopify Fulfillment Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shopify Fulfillment Id` | BigInteger |  | Fulfillment ID |
| `Shopify Order Id` | BigInteger |  | Order ID in Shopify |
| `Created At` | DateTime |  | Date and time created |
| `Updated At` | DateTime |  | Time last updated in Shopify |
| `Tracking Number` | Text | 30 | Tracking number |
| `Tracking URL` | Text | 250 | Tracking URL |
| `Status` | Enum |  | Stage the record is in (0 blank, 1 Pending, 2 Open, 3 Success, 4 Cancelled, 5 Error, 6 Failure) |
| `Tracking Company` | Text | 50 | Shipping company |
| `Name` | Code | 20 | Name shown for the record |
| `Notify Customer` | Boolean |  | Customer has been notified |
| `Test Case` | Boolean |  | Test record |
| `Authorization` | Code | 20 | Authorization code |
| `Service` | Text | 30 | Shipping service |
| `Shipment Status` | Enum |  | Shipment status (0 blank, 1 Label Printed, 2 Label Purchased, 3 Ready for Pickup, 4 Confirmed, 5 In Transit, 6 Out for Delivery, 7 Delivered, 8 Failure, 9 Attempted Delivery) |
| `Tracking Numbers` | Text | 250 | All tracking numbers |
| `Tracking URLs` | Text | 2048 | All tracking URLs |
| `Tracking Companies` | Text | 2048 | All shipping companies |
| `Contains Gift Cards` | Boolean |  | Contains gift cards; FlowField, not in SQL, calculated from Shpfy Fulfillment Line |
| `Delivered At` | DateTime |  | Time of delivery |

## Shpfy Refund Header

Shopify refund headers

> Table number 30142. SQL name: `[COMPANY NAME$Shpfy Refund Header$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Refund Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Refund Id` | BigInteger |  | Refund ID |
| `Order Id` | BigInteger |  | Order ID in Shopify |
| `Created At` | DateTime |  | Date and time created |
| `Updated At` | DateTime |  | Time last updated in Shopify |
| `Return Id` | BigInteger |  | Return ID |
| `Total Refunded Amount` | Decimal |  | Total amount refunded |
| `Pres. Tot. Refunded Amount` | Decimal |  | Total amount refunded, in the currency shown to the customer |
| `Note` | Blob |  | Free text note |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Has Processing Error` | Boolean |  | Has processing errors |
| `Last Error Description` | Blob |  | Description of the last error |
| `Last Error Call Stack` | Blob |  | Call stack of the last error |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order; FlowField, not in SQL, calculated from Shpfy Order Header |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed; FlowField, not in SQL, calculated from Shpfy Order Header |
| `Sell-to Customer Name` | Text | 50 | Sell-to customer: customer name; FlowField, not in SQL, calculated from Shpfy Order Header |
| `Bill-to Customer Name` | Text | 50 | Bill-to customer: customer name; FlowField, not in SQL, calculated from Shpfy Order Header |
| `Shopify Order No.` | Text | 50 | Shopify order number; FlowField, not in SQL, calculated from Shpfy Order Header |
| `Return No.` | Text | 30 | Return number; FlowField, not in SQL, calculated from Shpfy Return Header |
| `Is Processed` | Boolean |  | Processed; FlowField, not in SQL, calculated from Shpfy Doc. Link To Doc. |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Presentment Currency Code` | Code | 10 | Currency shown to the customer |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada); FlowField, not in SQL, calculated from Shpfy Order Header |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax; FlowField, not in SQL, calculated from Shpfy Order Header |
| `Tax Exempt` | Boolean |  | Exempt from tax; FlowField, not in SQL, calculated from Shpfy Order Header |

## Shpfy Refund Line

Shopify refund lines

> Table number 30145. SQL name: `[COMPANY NAME$Shpfy Refund Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Refund Id, Refund Line Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Refund Line Id` | BigInteger |  | Refund line ID |
| `Refund Id` | BigInteger |  | Refund ID |
| `Order Line Id` | BigInteger |  | Shopify order line ID |
| `Quantity` | Integer |  | Number of units |
| `Restock Type` | Enum |  | Restock type (0 blank, 1 Cancel, 2 Legacy Restock, 3 No Restock, 4 Return) |
| `Restocked` | Boolean |  | Restocked |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Presentment Amount` | Decimal |  | Amount, in the currency shown to the customer |
| `Subtotal Amount` | Decimal |  | Subtotal |
| `Presentment Subtotal Amount` | Decimal |  | Subtotal, in the currency shown to the customer |
| `Total Tax Amount` | Decimal |  | Total tax amount |
| `Presentment Total Tax Amount` | Decimal |  | Total tax amount, in the currency shown to the customer |
| `Can Create Credit Memo` | Boolean |  | Credit memo can be created |
| `Is Exchange Item` | Boolean |  | Whether it is an exchange item |
| `Item No.` | Code | 20 | Number of the item card; FlowField, not in SQL, calculated from Shpfy Order Line |
| `Description` | Text | 100 | Text that describes the record; FlowField, not in SQL, calculated from Shpfy Order Line |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on); FlowField, not in SQL, calculated from Shpfy Order Line |
| `Gift Card` | Boolean |  | Gift card; FlowField, not in SQL, calculated from Shpfy Order Line |
| `Location Id` | BigInteger |  | Shopify location ID |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in; FlowField, not in SQL, calculated from Shpfy Order Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Refund Id` | [`Shpfy Refund Header`](#shpfy-refund-header) | Matches Refund Id |
| `Order Line Id` | [`Shpfy Order Line`](#shpfy-order-line) | Matches Line Id |

## Shpfy Refund Shipping Line

Shipping charges refunded

> Table number 30162. SQL name: `[COMPANY NAME$Shpfy Refund Shipping Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Refund Id, Refund Shipping Line Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Refund Shipping Line Id` | BigInteger |  | ID of the refunded shipping line |
| `Refund Id` | BigInteger |  | Refund ID |
| `Title` | Text | 1024 | Title |
| `Subtotal Amount` | Decimal |  | Subtotal |
| `Presentment Subtotal Amount` | Decimal |  | Subtotal, in the currency shown to the customer |
| `Tax Amount` | Decimal |  | Tax amount |
| `Presentment Tax Amount` | Decimal |  | Tax amount, in the currency shown to the customer |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Refund Id` | [`Shpfy Refund Header`](#shpfy-refund-header) | Matches Refund Id |

## Shpfy Return Header

Shopify return headers

> Table number 30147. SQL name: `[COMPANY NAME$Shpfy Return Header$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Return Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Return Id` | BigInteger |  | Return ID |
| `Order Id` | BigInteger |  | Order ID in Shopify |
| `Return No.` | Text | 30 | Return number |
| `Status` | Enum |  | Stage the record is in (0 Canceled, 1 Closed, 2 Declined, 3 Open, 4 Requested) |
| `Total Quantity` | Integer |  | Total quantity |
| `Decline Reason` | Enum |  | Reason for the rejection (0 blank, 1 Final Sale, 2 Other, 3 Return Period Ended) |
| `Decline Note` | Blob |  | Rejection note |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Discounted Total Amount` | Decimal |  | Total amount after discount; FlowField, not in SQL, calculated from Shpfy Return Line |
| `Presentment Disc. Total Amt.` | Decimal |  | Total amount after discount, in the currency shown to the customer; FlowField, not in SQL, calculated from Shpfy Return Line |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order; FlowField, not in SQL, calculated from Shpfy Order Header |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed; FlowField, not in SQL, calculated from Shpfy Order Header |
| `Sell-to Customer Name` | Text | 50 | Sell-to customer: customer name; FlowField, not in SQL, calculated from Shpfy Order Header |
| `Bill-to Customer Name` | Text | 50 | Bill-to customer: customer name; FlowField, not in SQL, calculated from Shpfy Order Header |
| `Shopify Order No.` | Text | 50 | Shopify order number; FlowField, not in SQL, calculated from Shpfy Order Header |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Order Id` | [`Shpfy Order Header`](#shpfy-order-header) | Matches Shopify Order Id |

## Shpfy Return Line

Shopify return lines

> Table number 30141. SQL name: `[COMPANY NAME$Shpfy Return Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Return Line Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Return Line Id` | BigInteger |  | Return line ID |
| `Return Id` | BigInteger |  | Return ID |
| `Fulfillment Line Id` | BigInteger |  | Fulfillment line ID |
| `Order Line Id` | BigInteger |  | Shopify order line ID |
| `Quantity` | Integer |  | Number of units |
| `Return Reason` | Enum |  | Return reason (0 blank, 1 Color, 2 Defective, 3 Not as Described, 4 Other, 5 Size Too Large, 6 Size Too Small, 7 Style, 8 Unknown, 9 Unwanted, 10 Wrong Item) |
| `Return Reason Note` | Blob |  | Note on the return reason |
| `Refundable Quantity` | Integer |  | Refundable quantity |
| `Refunded Quantity` | Integer |  | Refunded quantity |
| `Weight Unit` | Code | 20 | Weight unit |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Discounted Total Amount` | Decimal |  | Total amount after discount |
| `Presentment Disc. Total Amt.` | Decimal |  | Total amount after discount, in the currency shown to the customer |
| `Customer Note` | Blob |  | Note from the customer |
| `Type` | Enum |  | Kind of record (0 Default, 1 Unverified) |
| `Unit Price` | Decimal |  | Unit sales price |
| `Unit Price Currency` | Code | 10 | Currency of the unit price |
| `Return Reason Name` | Text | 100 | Name of the return reason |
| `Return Reason Handle` | Text | 100 | Shopify code of the return reason |
| `Item No.` | Code | 20 | Number of the item card; FlowField, not in SQL, calculated from Shpfy Order Line |
| `Description` | Text | 100 | Text that describes the record; FlowField, not in SQL, calculated from Shpfy Order Line |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on); FlowField, not in SQL, calculated from Shpfy Order Line |
| `Location Id` | BigInteger |  | Shopify location ID |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in; FlowField, not in SQL, calculated from Shpfy Order Line |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Return Id` | [`Shpfy Return Header`](#shpfy-return-header) | Matches Return Id |
| `Fulfillment Line Id` | [`Shpfy Fulfillment Line`](#shpfy-fulfillment-line) | Matches Fulfillment Line Id |
| `Order Line Id` | [`Shpfy Order Line`](#shpfy-order-line) | Matches Line Id |

## Shpfy Order Risk

Risk assessment of the order by Shopify

> Table number 30123. SQL name: `[COMPANY NAME$Shpfy Order Risk$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Order Id, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Order Id` | BigInteger |  | Order ID in Shopify |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Level` | Enum |  | Position in the hierarchy (0 blank, 1 Low, 2 Medium, 3 High, 4 Pending, 5 None) |
| `Message` | Text | 512 | Text of the message |
| `Provider` | Text | 512 | Provider of the assessment |
| `Sentiment` | Enum |  | Assessment (0 blank, 1 Negative, 2 Neutral, 3 Positive) |

## Shpfy Order Attribute

Attributes of orders

> Table number 30116. SQL name: `[COMPANY NAME$Shpfy Order Attribute$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Order Id, Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Order Id` | BigInteger |  | Order ID in Shopify |
| `Key` | Text | 100 | Attribute name |
| `Attribute Value` | Text | 2048 | Attribute value |

## Shpfy Order Disc.Appl.

Discounts applied to an order

> Table number 30117. SQL name: `[COMPANY NAME$Shpfy Order Disc_Appl_$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Order Id, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Order Id` | BigInteger |  | Order ID in Shopify |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Type` | Text | 50 | Kind of record |
| `Code` | Text | 50 | Short code that identifies the record |
| `Allocation Method` | Enum |  | How the discount is allocated (0 Across, 1 Each, 2 One, 99 Unknown) |
| `Target Selection` | Enum |  | Lines the discount applies to (0 All, 1 Entitled, 3 Explicit, 99 Unknown) |
| `Target Type` | Enum |  | Element the discount applies to (2 Line Item, 3 Shipping Line, 99 Unknown) |
| `Value Type` | Enum |  | Value type (3 Fixed Amount, 4 Percentage, 99 Unknown) |
| `Value` | Decimal |  | Stored value |

## Shpfy Order Header

Shopify order headers

> Table number 30118. SQL name: `[COMPANY NAME$Shpfy Order Header$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shopify Order Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shopify Order Id` | BigInteger |  | Order ID in Shopify |
| `Email` | Text | 80 | Email address |
| `Sell-to Address` | Text | 100 | Sell-to customer: street address |
| `Sell-to Address 2` | Text | 100 | Sell-to customer: second address line |
| `Sell-to City` | Text | 50 | Sell-to customer: city |
| `Sell-to Post Code` | Text | 50 | Sell-to customer: postal code |
| `Sell-to Country/Region Code` | Code | 20 | Sell-to customer: country/region code |
| `Sell-to Country/Region Name` | Text | 50 | Sell-to customer: country/region name |
| `Phone No.` | Text | 50 | Phone |
| `Gateway` | Text | 50 | Payment gateway |
| `Sell-to First Name` | Text | 50 | Sell-to customer: name |
| `Sell-to Last Name` | Text | 50 | Sell-to customer: last name |
| `Fully Paid` | Boolean |  | Fully paid |
| `Processing Method` | Enum |  | Processing method (0 Checkout, 1 Direct, 2 Manual, 3 Offsite, 4 Express, 5 Free, 99 Unknown) |
| `Checkout Id` | BigInteger |  | Checkout ID |
| `Total Tip Received` | Decimal |  | Total tips received |
| `Ship-to First Name` | Text | 50 | Ship-to address: name |
| `Ship-to Last Name` | Text | 50 | Ship-to address: last name |
| `Ship-to Name` | Text | 50 | Ship-to address: name |
| `Ship-to Address` | Text | 100 | Ship-to address: street address |
| `Ship-to Address 2` | Text | 100 | Ship-to address: second address line |
| `Ship-to City` | Text | 50 | Ship-to address: city |
| `Ship-to Post Code` | Text | 50 | Ship-to address: postal code |
| `Ship-to Country/Region Code` | Code | 20 | Ship-to address: country/region code |
| `Ship-to Country/Region Name` | Text | 50 | Ship-to address: country/region name |
| `Ship-to Latitude` | Decimal |  | Ship-to address: latitude |
| `Ship-to Longitude` | Decimal |  | Ship-to address: longitude |
| `Bill-to Name` | Text | 50 | Bill-to customer: name |
| `Bill-to Address` | Text | 100 | Bill-to customer: street address |
| `Bill-to Address 2` | Text | 100 | Bill-to customer: second address line |
| `Bill-to City` | Text | 50 | Bill-to customer: city |
| `Bill-to Post Code` | Text | 50 | Bill-to customer: postal code |
| `Bill-to Country/Region Code` | Code | 20 | Bill-to customer: country/region code |
| `Bill-to Country/Region Name` | Text | 50 | Bill-to customer: country/region name |
| `Test` | Boolean |  | Sandbox environment |
| `Total Amount` | Decimal |  | Total amount |
| `Subtotal Amount` | Decimal |  | Subtotal |
| `Total Weight` | Decimal |  | Total weight |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `VAT Included` | Boolean |  | Prices include VAT |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Financial Status` | Enum |  | Payment status (0 blank, 1 Pending, 2 Authorized, 3 Partially Paid, 4 Paid, 5 Partially Refunded, 6 Refunded, 7 Voided, 8 Expired, 99 Unknown) |
| `Confirmed` | Boolean |  | Confirmed |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Total Items Amount` | Decimal |  | Total amount of the items |
| `Fulfillment Status` | Enum |  | Fulfillment status (0 blank, 2 Fulfilled, 3 In Progress, 4 Open, 5 Pending Fulfillment, 6 Restocked, 7 Unfulfilled, 8 Partially Fulfilled, 9 On Hold, 10 Scheduled, 11 Request Declined) |
| `Cancelled At` | DateTime |  | Time canceled |
| `Cancel Reason` | Enum |  | Reason for cancellation (0 blank, 1 Customer, 2 Fraud, 3 Inventory, 4 Other, 5 Staff, 6 Declined, 99 Unknown) |
| `Closed At` | DateTime |  | Time closed |
| `Bill-to First Name` | Text | 50 | Bill-to customer: name |
| `Bill-to Lastname` | Text | 50 | Bill-to customer: last name |
| `Processed At` | DateTime |  | Date and time processed |
| `Shopify Order No.` | Text | 50 | Shopify order number |
| `Order Status URL` | Text | 250 | Link to the order status |
| `Created At` | DateTime |  | Date and time created |
| `Source Name` | Code | 20 | Channel the order came from |
| `Updated At` | DateTime |  | Time last updated in Shopify |
| `Shipping Charges Amount` | Decimal |  | Shipping charges amount |
| `Document Date` | Date |  | Date on the document itself |
| `Sell-to County` | Text | 30 | Sell-to customer: county or state |
| `Bill-to County` | Text | 30 | Bill-to customer: county or state |
| `Ship-to County` | Text | 30 | Ship-to address: county or state |
| `Customer Id` | BigInteger |  | Shopify customer ID |
| `Closed` | Boolean |  | No longer open for processing |
| `Channel Name` | Text | 100 | Sales channel name |
| `App Name` | Text | 100 | Name of the app that created the order |
| `Presentment Currency Code` | Code | 10 | Currency shown to the customer |
| `Unpaid` | Boolean |  | Unpaid |
| `Discount Code` | Code | 20 | Discount code |
| `Discount Codes` | Text | 250 | Discount codes |
| `Refundable` | Boolean |  | Can be paid back |
| `Presentment Total Amount` | Decimal |  | Total amount, in the currency shown to the customer |
| `Presentment Subtotal Amount` | Decimal |  | Subtotal, in the currency shown to the customer |
| `Presentment VAT Amount` | Decimal |  | VAT amount, in the currency shown to the customer |
| `Presentment Discount Amount` | Decimal |  | Discount amount, in the currency shown to the customer |
| `Presentment Total Tip Received` | Decimal |  | Total tips received, in the currency shown to the customer |
| `Pres. Shipping Charges Amount` | Decimal |  | Shipping charges amount, in the currency shown to the customer |
| `Edited` | Boolean |  | Order was edited afterwards |
| `Return Status` | Enum |  | Return status (0 blank, 1 Inspection Complete, 2 In Progress, 3 No Return, 4 Returned, 5 Return Failed, 6 Return Requested) |
| `Company Id` | BigInteger |  | Shopify company ID |
| `Company Main Contact Id` | BigInteger |  | ID of the company's main contact |
| `Company Main Contact Email` | Text | 100 | Email of the company's main contact |
| `Company Main Contact Phone No.` | Text | 50 | Phone of the company's main contact |
| `Company Main Contact Cust. Id` | BigInteger |  | Customer ID of the company's main contact |
| `B2B` | Boolean |  | Business order (B2B) |
| `Current Total Amount` | Decimal |  | Current total amount |
| `Current Total Items Quantity` | Integer |  | Current total quantity of items |
| `Line Items Redundancy Code` | Integer |  | Check code of the lines |
| `PO Number` | Text | 512 | Customer's purchase order (PO) number |
| `Company Location Id` | BigInteger |  | Shopify company location ID |
| `High Risk` | Boolean |  | High risk; FlowField, not in SQL, calculated from Shpfy Order Risk |
| `Due Date` | Date |  | Date the payment or delivery is due |
| `Pres. Payment Rounding Amount` | Decimal |  | Rounding amount of the payment, in the currency shown to the customer |
| `Payment Rounding Amount` | Decimal |  | Rounding amount of the payment |
| `Pres. Refund Rounding Amount` | Decimal |  | Rounding amount of the refund, in the currency shown to the customer |
| `Refund Rounding Amount` | Decimal |  | Rounding amount of the refund |
| `Channel Liable Taxes` | Boolean |  | Sales channel is liable for the tax; FlowField, not in SQL, calculated from Shpfy Order Tax Line |
| `Use Shopify Order No.` | Boolean |  | Use the Shopify order number as the document number |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Customer Templ. Code` | Code | 20 | Customer template code |
| `Total Quantity of Items` | Decimal |  | Total quantity of items; FlowField, not in SQL, calculated from Shpfy Order Line |
| `Number of Lines` | Integer |  | Number of lines; FlowField, not in SQL, calculated from Shpfy Order Line |
| `Sell-to Customer No.` | Code | 20 | Number of the customer that placed the order |
| `Sales Order No.` | Code | 20 | Sales order it is linked to |
| `Has Error` | Boolean |  | Has an error |
| `Error Message` | Text | 2048 | Text of the error that occurred |
| `Processed` | Boolean |  | Processed |
| `Sell-to Customer Name` | Text | 50 | Sell-to customer: customer name |
| `Sales Invoice No.` | Code | 20 | Sales invoice number |
| `Work Description` | Blob |  | Description of the work printed on the document |
| `Sell-to Customer Name 2` | Text | 50 | Sell-to customer: second line of the customer name |
| `Ship-to Name 2` | Text | 50 | Ship-to address: second name line |
| `Bill-to Name 2` | Text | 50 | Bill-to customer: second name line |
| `Bill-to Customer No.` | Code | 20 | Number of the customer that is billed |
| `Shipping Method Code` | Code | 10 | Shipping method code |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Sell-to Contact Name` | Text | 100 | Sell-to customer: contact name |
| `Bill-to Contact Name` | Text | 100 | Bill-to customer: contact name |
| `Ship-to Contact Name` | Text | 100 | Ship-to address: contact name |
| `Sell-to Contact No.` | Code | 20 | Number of the contact that placed the order |
| `Bill-to Contact No.` | Code | 20 | Number of the contact that is billed |
| `Ship-to Contact No.` | Code | 20 | Ship-to address: contact number |
| `Has Order State Error` | Boolean |  | Order state does not match |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |
| `Retail Location Id` | BigInteger |  | ID of the retail store |
| `Retail Location Name` | Text | 250 | Name of the retail store |
| `Payment Terms Type` | Code | 20 | Type of the payment terms |
| `Payment Terms Name` | Text | 50 | Name of the payment terms |
| `Salesperson Code` | Code | 20 | Salesperson responsible |
| `Processed Currency Handling` | Enum |  | Currency option used in processing (0 Shop Currency, 1 Presentment Currency) |
| `Tax Area Code` | Code | 20 | Sales tax area (US and Canada) |
| `Tax Liable` | Boolean |  | Whether it is liable for sales tax |
| `Tax Exempt` | Boolean |  | Exempt from tax |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |
| `Customer Templ. Code` | [`Customer Templ.`](02-musteri.md#customer-templ) | Matches Code |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Sales Order No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No. |
| `Sales Invoice No.` | [`Sales Header`](05-satis.md#sales-header) | Matches No. |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | Matches No. |
| `Shipping Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Matches Code |

## Shpfy Order Line

Shopify order lines

> Table number 30119. SQL name: `[COMPANY NAME$Shpfy Order Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shopify Order Id, Line Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shopify Order Id` | BigInteger |  | Order ID in Shopify |
| `Line Id` | BigInteger |  | Shopify line ID |
| `Shopify Product Id` | BigInteger |  | Shopify product ID |
| `Description` | Text | 100 | Text that describes the record |
| `Quantity` | Decimal |  | Number of units |
| `Unit Price` | Decimal |  | Unit sales price |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Shopify Variant Id` | BigInteger |  | Shopify variant ID |
| `Variant Description` | Text | 50 | Variant description |
| `Fulfillment Service` | Text | 100 | Fulfillment service |
| `Taxable` | Boolean |  | Subject to tax |
| `Gift Card` | Boolean |  | Gift card |
| `Product Exists` | Boolean |  | Product still exists in Shopify |
| `Fulfillable Quantity` | Decimal |  | Quantity that can be fulfilled |
| `Tip` | Boolean |  | Tip line |
| `Location Id` | BigInteger |  | Shopify location ID |
| `Presentment Unit Price` | Decimal |  | Unit sales price, in the currency shown to the customer |
| `Presentment Discount Amount` | Decimal |  | Discount amount, in the currency shown to the customer |
| `Delivery Method Type` | Enum |  | Delivery method (0 blank, 1 Local, 2 None, 3 Pick Up, 4 Retail, 5 Shipping, 6 Pickup Point) |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Is Exchange Item` | Boolean |  | Whether it is an exchange item |
| `Item No.` | Code | 20 | Number of the item card |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on) |
| `Unit of Measure Code` | Code | 10 | Code of the unit the quantity is in |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | Matches No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Matches Code; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Matches Code; Item No. = Item No. |

## Shpfy Order Line Attribute

Attributes of order lines

> Table number 30149. SQL name: `[COMPANY NAME$Shpfy Order Line Attribute$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Order Id, Order Line Id, Key`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Order Id` | BigInteger |  | Order ID in Shopify |
| `Order Line Id` | Guid |  | SystemId of the order line |
| `Key` | Text | 100 | Attribute name |
| `Value` | Text | 250 | Stored value |

## Shpfy Order Payment Gateway

Payment gateways used on an order

> Table number 30120. SQL name: `[COMPANY NAME$Shpfy Order Payment Gateway$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Order Id, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Order Id` | BigInteger |  | Order ID in Shopify |
| `Name` | Code | 50 | Name shown for the record |

## Shpfy Order Tax Line

Tax lines of an order

> Table number 30122. SQL name: `[COMPANY NAME$Shpfy Order Tax Line$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Parent Id, Line No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Parent Id` | BigInteger |  | Shopify ID of the parent record |
| `Line No.` | Integer |  | Line number that keeps the lines in order |
| `Title` | Code | 100 | Tax name |
| `Rate` | Decimal |  | Tax rate (fraction) |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Presentment Amount` | Decimal |  | Amount, in the currency shown to the customer |
| `Rate %` | Decimal |  | Tax rate (%) |
| `Channel Liable` | Boolean |  | Sales channel is liable |

## Shpfy Orders to Import

Orders waiting to be imported

> Table number 30121. SQL name: `[COMPANY NAME$Shpfy Orders to Import$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Entry No.`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Entry No.` | Integer |  | Running number that identifies the entry |
| `Shop Id` | Integer |  | Internal number of the Shopify shop |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Id` | BigInteger |  | Shopify ID |
| `Order No.` | Text | 50 | Number of the order it belongs to |
| `Created At` | DateTime |  | Date and time created |
| `Updated At` | DateTime |  | Time last updated in Shopify |
| `Test` | Boolean |  | Sandbox environment |
| `Confirmed` | Boolean |  | Confirmed |
| `Fully Paid` | Boolean |  | Fully paid |
| `Unpaid` | Boolean |  | Unpaid |
| `Financial Status` | Enum |  | Payment status (0 blank, 1 Pending, 2 Authorized, 3 Partially Paid, 4 Paid, 5 Partially Refunded, 6 Refunded, 7 Voided, 8 Expired, 99 Unknown) |
| `Fulfillment Status` | Enum |  | Fulfillment status (0 blank, 2 Fulfilled, 3 In Progress, 4 Open, 5 Pending Fulfillment, 6 Restocked, 7 Unfulfilled, 8 Partially Fulfilled, 9 On Hold, 10 Scheduled, 11 Request Declined) |
| `Order Amount` | Decimal |  | Order amount |
| `Currency Code` | Code | 10 | Currency code (blank: local currency) |
| `Total Quantity of Items` | Integer |  | Total quantity of items |
| `Number of Order Lines` | Integer |  | Number of order lines |
| `Tags` | Text | 2048 | Tags |
| `Attribute Key Filter` | Text | 100 | Filter on attribute name; FlowFilter, not in SQL |
| `Attribute Key Exists` | Boolean |  | Attribute exists; FlowField, not in SQL, calculated from Shpfy Order Attribute |
| `Channel Name` | Text | 100 | Sales channel name |
| `Purchasing Entity` | Enum |  | Purchasing entity (0 blank, 1 Customer, 2 Company) |
| `High Risk` | Boolean |  | High risk |
| `Sell-to Country/Region Code` | Code | 20 | Sell-to customer: country/region code |
| `Ship-to Country/Region Code` | Code | 20 | Ship-to address: country/region code |
| `Bill-to Country/Region Code` | Code | 20 | Bill-to customer: country/region code |
| `VAT Amount` | Decimal |  | Amount of VAT |
| `Presentment VAT Amount` | Decimal |  | VAT amount, in the currency shown to the customer |
| `Channel Liable Taxes` | Boolean |  | Sales channel is liable for the tax |
| `Import Action` | Enum |  | Import action (0 New, 1 Update) |
| `Has Error` | Boolean |  | Has an error |
| `Error Message` | Blob |  | Text of the error that occurred |
| `Error Call Stack` | Blob |  | Code path that led to the error |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code; Shop Id = Shop Id |
| `Channel Name` | [`Shpfy Sales Channel`](#shpfy-sales-channel) | Matches Name; Shop Code = Shop Code |

## Shpfy Dispute

Shopify Payments disputes

> Table number 30155. SQL name: `[COMPANY NAME$Shpfy Dispute$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Source Order Id` | BigInteger |  | ID of the disputed order |
| `Type` | Enum |  | Kind of record (0 Unknown, 1 Inquiry, 2 Chargeback) |
| `Currency` | Code | 10 | Currency of the amounts |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Reason` | Enum |  | Explanation of why it happened (0 Unknown, 1 Bank Cannot Process, 2 Credit Not Processed, 3 Customer Initiated, 4 Debit Not Authorized, 5 Duplicate, 6 Fraudulent, 7 General, 8 Incorrect Account Details, 9 Insufficient Funds, 10 Product Not Received, 11 Product Unacceptable, 12 Subscription Cancelled, 13 Unrecognized) |
| `Network Reason Code` | Text | 100 | Reason code from the card network |
| `Status` | Enum |  | Stage the record is in (0 Unknown, 1 Needs Response, 2 Under Review, 3 Charge Refunded, 4 Accepted, 5 Won, 6 Lost) |
| `Evidence Due By` | DateTime |  | Deadline for the evidence |
| `Evidence Sent On` | DateTime |  | Time the evidence was sent |
| `Finalized On` | DateTime |  | Time it was finalized |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Source Order Id` | [`Shpfy Order Header`](#shpfy-order-header) | Matches Shopify Order Id |
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |

## Shpfy Payment Terms

Mapping of Shopify payment terms

> Table number 30158. SQL name: `[COMPANY NAME$Shpfy Payment Terms$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shop Code, Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Id` | BigInteger |  | Shopify ID |
| `Name` | Text | 50 | Name shown for the record |
| `Due In Days` | Integer |  | Due in days |
| `Description` | Text | 50 | Text that describes the record |
| `Type` | Code | 20 | Kind of record |
| `Is Primary` | Boolean |  | Primary location |
| `Payment Terms Code` | Code | 10 | Terms that set the due date and payment discount |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Matches Code |

## Shpfy Payment Transaction

Shopify Payments account transactions

> Table number 30124. SQL name: `[COMPANY NAME$Shpfy Payment Transaction$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Type` | Enum |  | Kind of record |
| `Test` | Boolean |  | Sandbox environment |
| `Payout Id` | BigInteger |  | Payout ID |
| `Currency` | Code | 10 | Currency of the amounts |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Fee` | Decimal |  | Fee charged |
| `Net Amount` | Decimal |  | Net amount |
| `Source Id` | BigInteger |  | Shopify ID of the source record |
| `Source Type` | Enum |  | Type of record it comes from |
| `Source Order Transaction Id` | BigInteger |  | ID of the source payment transaction |
| `Source Order Id` | BigInteger |  | ID of the disputed order |
| `Processed At` | DateTime |  | Date and time processed |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Invoice No.` | Code | 20 | Invoice number; FlowField, not in SQL, calculated from Sales Invoice Header |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |

## Shpfy Payout

Payouts from Shopify to the bank account

> Table number 30125. SQL name: `[COMPANY NAME$Shpfy Payout$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Status` | Enum |  | Stage the record is in (0 Unknown, 1 Scheduled, 2 In Transit, 3 Paid, 4 Failed, 5 Canceled) |
| `Date` | Date |  | Date of the record |
| `Currency` | Code | 10 | Currency of the amounts |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Adjustments Fee Amount` | Decimal |  | Fees on adjustments |
| `Adjustments Gross Amount` | Decimal |  | Gross amount of adjustments |
| `Charges Fee Amount` | Decimal |  | Fees on charges |
| `Charges Gross Amount` | Decimal |  | Gross amount of charges |
| `Refunds Fee Amount` | Decimal |  | Fees on refunds |
| `Refunds Gross Amount` | Decimal |  | Gross amount of refunds |
| `Reserved Funds Fee Amount` | Decimal |  | Fee on the reserved amount |
| `Reserved Funds Gross Amount` | Decimal |  | Gross reserved amount |
| `Retried Payouts Fee Amount` | Decimal |  | Fees on retried payouts |
| `Retried Payouts Gross Amount` | Decimal |  | Gross amount of retried payouts |
| `External Trace Id` | Text | 250 | Bank trace number |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |

## Shpfy Inventory Item

Shopify inventory items (cost, origin, tariff code)

> Table number 30126. SQL name: `[COMPANY NAME$Shpfy Inventory Item$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Variant Id` | BigInteger |  | Shopify variant ID |
| `Country/Region of Origin` | Text | 50 | Country/region of origin |
| `Create At` | DateTime |  | Date and time created |
| `History URL` | Text | 250 | Link to the inventory history |
| `Province of Origin` | Text | 50 | Province or state of origin |
| `Requires Shipping` | Boolean |  | Shipping is required |
| `Tracked` | Boolean |  | Inventory is tracked |
| `Tracked Editable` | Boolean |  | Inventory tracking can be changed |
| `Tracked Reason` | Text | 100 | Reason inventory tracking cannot be changed |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Updated At` | DateTime |  | Time last updated in Shopify |

## Shpfy Product

Shopify products

> Table number 30127. SQL name: `[COMPANY NAME$Shpfy Product$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Created At` | DateTime |  | Date and time created |
| `Updated At` | DateTime |  | Time last updated in Shopify |
| `Has Variants` | Boolean |  | Has more than one variant |
| `Description` | Text | 250 | Text that describes the record |
| `Description as HTML` | Blob |  | Description in HTML |
| `Preview URL` | Text | 250 | Preview link |
| `URL` | Text | 250 | Web address |
| `Product Type` | Text | 50 | Product type |
| `SEO Description` | Text | 250 | Search engine description |
| `SEO Title` | Text | 100 | Search engine title |
| `Title` | Text | 100 | Product name |
| `Vendor` | Text | 100 | Vendor (brand) of the product |
| `Image Id` | BigInteger |  | Shopify image (media) ID |
| `Status` | Enum |  | Stage the record is in (0 Active, 1 Archived, 2 Draft, 3 Unlisted) |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Item SystemId` | Guid |  | SystemId of the item card |
| `Last Updated by BC` | DateTime |  | Time last updated by Business Central |
| `Item No.` | Code | 20 | Number of the item card; FlowField, not in SQL, calculated from Item |
| `Image Hash` | Integer |  | Hash of the image |
| `Tags Hash` | Integer |  | Hash of the tags |
| `Description Html Hash` | Integer |  | Hash of the description |
| `Has Error` | Boolean |  | Has an error |
| `Error Message` | Text | 2048 | Text of the error that occurred |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |

## Shpfy Product Collection

Shopify product collections

> Table number 30163. SQL name: `[COMPANY NAME$Shpfy Product Collection$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Name` | Text | 100 | Name shown for the record |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Default` | Boolean |  | Used when nothing else is chosen |
| `Item Filter` | Blob |  | Filter on items |

## Shpfy Sales Channel

Shopify sales channels

> Table number 30160. SQL name: `[COMPANY NAME$Shpfy Sales Channel$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Name` | Text | 100 | Name shown for the record |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Use for publication` | Boolean |  | Use for publishing |
| `Default` | Boolean |  | Used when nothing else is chosen |

## Shpfy Shop Collection Map

Mapping of a collection to an item group

> Table number 30128. SQL name: `[COMPANY NAME$Shpfy Shop Collection Map$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | Integer |  | Running number that identifies the entry |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Product Collection` | Option |  | Product collection (0 blank, 1 Tax Group, 2 VAT Prod. Posting Group) |
| `Product Group Code` | Code | 20 | Product group code |
| `Collection Id` | BigInteger |  | Collection ID |
| `Collection Name` | Text | 250 | Name of the collection |
| `Default for Export` | Boolean |  | Default for export |
| `Version` | BigInteger |  | Shopify version value |
| `Item Templ. Code` | Code | 20 | Item template code |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |
| `Product Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Matches Code; when Product Collection = Tax Group |
| `Product Group Code` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Matches Code; when Product Collection = VAT Prod. Posting Group |
| `Item Templ. Code` | [`Item Templ.`](08-stok.md#item-templ) | Matches Code |

## Shpfy Variant

Shopify product variants

> Table number 30129. SQL name: `[COMPANY NAME$Shpfy Variant$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Id` | BigInteger |  | Shopify ID |
| `Product Id` | BigInteger |  | Shopify product ID |
| `Created At` | DateTime |  | Date and time created |
| `Updated At` | DateTime |  | Time last updated in Shopify |
| `Available For Sales` | Boolean |  | Available for sale |
| `Barcode` | Text | 50 | Barcode |
| `Compare at Price` | Decimal |  | Compare-at (previous) price |
| `Display Name` | Text | 250 | Display name |
| `Inventory Policy` | Enum |  | Sales policy when out of stock (0 Deny, 1 Continue) |
| `Position` | Integer |  | Position in the order |
| `Price` | Decimal |  | Price of one unit |
| `SKU` | Text | 50 | SKU (stock keeping unit code) |
| `Tax Code` | Code | 20 | Tax code; to be removed |
| `Taxable` | Boolean |  | Subject to tax |
| `Title` | Text | 100 | Variant name |
| `Weight` | Decimal |  | Weight of one unit or of the line |
| `Option 1 Name` | Text | 50 | Name of option 1 |
| `Option 1 Value` | Text | 50 | Value of option 1 |
| `Option 2 Name` | Text | 50 | Name of option 2 |
| `Option 2 Value` | Text | 50 | Value of option 2 |
| `Option 3 Name` | Text | 50 | Name of option 3 |
| `Option 3 Value` | Text | 50 | Value of option 3 |
| `Unit Cost` | Decimal |  | Cost of one unit |
| `Image Id` | BigInteger |  | Shopify image (media) ID |
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Item SystemId` | Guid |  | SystemId of the item card |
| `Item Variant SystemId` | Guid |  | SystemId of the item variant |
| `Last Updated by BC` | DateTime |  | Time last updated by Business Central |
| `Item No.` | Code | 20 | Number of the item card; FlowField, not in SQL, calculated from Item |
| `Variant Code` | Code | 10 | Code of the item variant (color, size and so on); FlowField, not in SQL, calculated from Item Variant |
| `UoM Option Id` | Integer |  | Position of the option that holds the unit of measure |
| `Mapped By Item` | Boolean |  | Mapped by item |
| `Image Hash` | Integer |  | Hash of the image |
| `Tariff No.` | Code | 20 | Customs tariff number |
| `Country/Region of Origin Code` | Code | 10 | Country/region code of origin |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |

## Shpfy Order Shipping Charges

Shipping charges of an order

> Table number 30130. SQL name: `[COMPANY NAME$Shpfy Order Shipping Charges$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shopify Shipping Line Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shopify Shipping Line Id` | BigInteger |  | Shopify shipping line ID |
| `Shopify Order Id` | BigInteger |  | Order ID in Shopify |
| `Title` | Text | 50 | Name of the shipping option |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Source` | Code | 30 | Where the data comes from |
| `Code` | Code | 50 | Short code that identifies the record |
| `Discount Amount` | Decimal |  | Discount as an amount |
| `Presentment Amount` | Decimal |  | Amount, in the currency shown to the customer |
| `Presentment Discount Amount` | Decimal |  | Discount amount, in the currency shown to the customer |
| `Code Value` | Text | 2048 | Code value |

## Shpfy Shipment Method Mapping

Mapping of Shopify shipping methods to shipment methods

> Table number 30131. SQL name: `[COMPANY NAME$Shpfy Shipment Method Mapping$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shop Code, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Name` | Text | 50 | Name shown for the record |
| `Shipment Method Code` | Code | 10 | Delivery terms (Incoterms) code |
| `Shipping Charges Type` | Enum |  | Line type for the shipping charge (0 blank, 1 G/L Account, 2 Item, 3 Resource, 4 Fixed Asset, 5 Charge (Item), 10 Allocation Account, 8000 Subscription) |
| `Shipping Charges No.` | Code | 20 | Account or item number for the shipping charge |
| `Shipping Agent Code` | Code | 10 | Carrier that ships the goods |
| `Shipping Agent Service Code` | Code | 10 | Service level of the carrier, such as overnight |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Matches Code |
| `Shipping Charges No.` | [`G/L Account`](01-finans.md#gl-account) | Matches No.; when Shipping Charges Type = G/L Account |
| `Shipping Charges No.` | [`Item`](08-stok.md#item) | Matches No.; when Shipping Charges Type = Item |
| `Shipping Charges No.` | [`Item Charge`](08-stok.md#item-charge) | Matches No.; when Shipping Charges Type = Charge (Item) |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Matches Code |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Matches Code; Shipping Agent Code = Shipping Agent Code |

## Shpfy Staff Member

Shopify staff members and the salespeople mapped to them

> Table number 30136. SQL name: `[COMPANY NAME$Shpfy Staff Member$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shop Code, Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Id` | BigInteger |  | Shopify ID |
| `Account Type` | Enum |  | Account type (0 blank, 1 Collaborator, 2 Collaborator Team Member, 3 Invited, 4 Invited Store Owner, 5 Regular, 6 Requested, 7 Restricted, 8 SAML) |
| `Active` | Boolean |  | In use at the moment |
| `Email` | Text | 100 | Email address |
| `Exists` | Boolean |  | Still exists in Shopify |
| `First Name` | Text | 100 | Name shown for the record |
| `Initials` | Text | 10 | Initials |
| `Shop Owner` | Boolean |  | Shop owner |
| `Last Name` | Text | 100 | Family name |
| `Locale` | Text | 5 | Locale |
| `Name` | Text | 100 | Name shown for the record |
| `Phone` | Text | 20 | Phone |
| `Salesperson Code` | Code | 20 | Salesperson responsible |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Matches Code |

## Shpfy Credit Card Company

Credit card companies found on payments

> Table number 30132. SQL name: `[COMPANY NAME$Shpfy Credit Card Company$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Text | 50 | Name shown for the record |

## Shpfy Order Transaction

Payment transactions of an order

> Table number 30133. SQL name: `[COMPANY NAME$Shpfy Order Transaction$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shopify Transaction Id`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shopify Transaction Id` | BigInteger |  | Shopify payment transaction ID |
| `Shopify Order Id` | BigInteger |  | Order ID in Shopify |
| `Amount` | Decimal |  | Amount, usually in the document currency |
| `Type` | Enum |  | Kind of record (0 blank, 1 Authorization, 2 Capture, 3 Sale, 4 Void, 5 Refund) |
| `Gateway` | Text | 30 | Payment gateway |
| `Status` | Enum |  | Stage the record is in (0 blank, 1 Pending, 2 Failure, 3 Success, 4 Error, 5 Awaiting Response, 6 Unknown) |
| `Message` | Text | 250 | Text of the message |
| `Created At` | DateTime |  | Date and time created |
| `Test` | Boolean |  | Sandbox environment |
| `Authorization` | Code | 50 | Authorization code |
| `Currency` | Code | 20 | Currency of the amounts |
| `Presentment Currency` | Code | 20 | Currency shown to the customer |
| `Presentment Amount` | Decimal |  | Amount, in the currency shown to the customer |
| `Gift Card Id` | BigInteger |  | Gift card ID |
| `Credit Card Bin` | Code | 10 | First digits of the credit card |
| `AVS Result Code` | Code | 1 | Result code of the address verification |
| `CVV Result Code` | Code | 1 | Result of the security code (CVV) check |
| `Credit Card Number` | Text | 30 | Masked credit card number |
| `Credit Card Company` | Text | 50 | Credit card company |
| `Parent Id` | BigInteger |  | Shopify ID of the parent record |
| `Error Code` | Text | 30 | Error code |
| `Payment Id` | Text | 250 | Payment ID |
| `Rounding Amount` | Decimal |  | Rounding amount |
| `Rounding Currency` | Code | 20 | Rounding currency |
| `Refund Id` | BigInteger |  | Refund ID |
| `Presentment Rounding Amount` | Decimal |  | Rounding amount, in the currency shown to the customer |
| `Presentment Rounding Currency` | Code | 20 | Rounding currency shown to the customer |
| `Sales Document No.` | Code | 20 | Sales document number; FlowField, not in SQL, calculated from Sales Header |
| `Posted Invoice No.` | Code | 20 | Posted invoice number; FlowField, not in SQL, calculated from Sales Invoice Header |
| `Shop Code` | Code | 20 | Shopify shop it belongs to; FlowField, not in SQL, calculated from Shpfy Order Header; to be removed |
| `Payment Method` | Code | 10 | Payment method; FlowField, not in SQL, calculated from Shpfy Payment Method Mapping |
| `Used` | Boolean |  | Used; FlowField, not in SQL, calculated from Cust. Ledger Entry |
| `Manual Payment Gateway` | Boolean |  | Manual payment gateway |
| `Shop` | Code | 20 | Shop |
| `Shpfy Order No.` | Text | 50 | Shopify order number; FlowField, not in SQL, calculated from Shpfy Order Header |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Parent Id` | [`Shpfy Order Transaction`](#shpfy-order-transaction) | Matches Shopify Transaction Id |
| `Shop` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |

## Shpfy Payment Method Mapping

Mapping of Shopify payment gateways to payment methods

> Table number 30134. SQL name: `[COMPANY NAME$Shpfy Payment Method Mapping$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shop Code, Gateway, Credit Card Company`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Gateway` | Text | 30 | Payment gateway |
| `Credit Card Company` | Text | 30 | Credit card company |
| `Payment Method Code` | Code | 10 | How it is paid: cash, bank transfer, check |
| `Manual Payment Gateway` | Boolean |  | Manual payment gateway |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |
| `Gateway` | [`Shpfy Transaction Gateway`](#shpfy-transaction-gateway) | Matches Name |
| `Credit Card Company` | [`Shpfy Credit Card Company`](#shpfy-credit-card-company) | Matches Name |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Matches Code |

## Shpfy Transaction Gateway

Payment gateways found on payments

> Table number 30135. SQL name: `[COMPANY NAME$Shpfy Transaction Gateway$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Name` | Text | 30 | Name shown for the record |

## Shpfy Language

Languages enabled in the shop

> Table number 30156. SQL name: `[COMPANY NAME$Shpfy Language$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Shop Code, Locale`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Shop Code` | Code | 20 | Shopify shop it belongs to |
| `Locale` | Text | 2 | Locale |
| `Sync Translations` | Boolean |  | Synchronize translations |
| `Language Code` | Code | 10 | Language used for texts and documents |

**Related tables**

| Field | Table | Condition |
|---|---|---|
| `Shop Code` | [`Shpfy Shop`](#shpfy-shop) | Matches Code |
| `Language Code` | [`Language`](20-genel.md#language) | Matches Code |

## Shpfy Translation

Translations of product texts

> Table number 30157. SQL name: `[COMPANY NAME$Shpfy Translation$ec255f57-31d0-4ca2-b751-f2fa7c745abb]` (Shopify Connector app).

**Primary key:** `Resource Type, Resource ID, Locale, Name`

**Fields**

| Field | Type | Length | Description |
|---|---|---|---|
| `Resource Type` | Enum |  | Type of the translated element |
| `Resource ID` | BigInteger |  | Shopify resource ID |
| `Locale` | Text | 2 | Locale |
| `Name` | Text | 100 | Name shown for the record |
| `Value` | Blob |  | Stored value |
| `Transl. Content Digest` | Text | 100 | Hash of the translated content |
