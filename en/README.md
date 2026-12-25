[Türkçe](../README.md)

# Business Central Table Guide

A reference to the tables of Microsoft Dynamics 365 Business Central (formerly Navision, NAV), grouped by module. 1,396 tables and 28,160 fields with their numbers, keys, types, descriptions and relationships.

> **Note:** The descriptions were prepared with the help of AI. This project is not official Microsoft documentation and may contain errors. Tables change by version and installed extensions; check them on your own system before use.

**[Search tables, fields and ready-made queries](https://denizcankelle.github.io/dynamics.bc.tablo.rehberi/en/)** (works on phones too). Type your company name and the table names and queries are written to match it.

## Which version?

The structure comes from the Business Central 29.3 source code. In NAV and older Business Central versions the names and numbers of the main tables are mostly the same, but the table names in SQL are different: [What changed from NAV to Business Central](guide/nav-differences.md)

The SQL queries are for installations on your own server (on-premises). You cannot connect directly to the database of the cloud version: [API and OData](guide/tables.md#reading-data-in-the-cloud-saas-version).

## Modules

| Module | Tables |
|---|---|
| [Finance and General Ledger](modules/01-finans.md) | 87 |
| [Customers and Receivables](modules/02-musteri.md) | 44 |
| [Vendors and Payables](modules/03-satici.md) | 10 |
| [Banking and Payments](modules/04-banka-odeme.md) | 34 |
| [Sales](modules/05-satis.md) | 22 |
| [Purchasing](modules/06-satinalma.md) | 21 |
| [Pricing and Discounts](modules/07-fiyat.md) | 13 |
| [Inventory](modules/08-stok.md) | 108 |
| [Warehouse Management](modules/09-depo.md) | 62 |
| [Production and Assembly](modules/10-uretim.md) | 57 |
| [Planning and Reservations](modules/11-planlama.md) | 18 |
| [Projects and Resources](modules/12-proje-kaynak.md) | 53 |
| [Fixed Assets](modules/13-duran-varlik.md) | 37 |
| [Human Resources](modules/14-insan-kaynaklari.md) | 27 |
| [Service](modules/15-servis.md) | 73 |
| [CRM and Relationship Management](modules/16-crm.md) | 57 |
| [VAT and Tax](modules/17-kdv-vergi.md) | 43 |
| [Cost Accounting and Cash Flow](modules/18-maliyet-nakit.md) | 23 |
| [Intercompany Transactions and Consolidation](modules/19-sirketler-arasi.md) | 44 |
| [General Setup and Master Data](modules/20-genel.md) | 48 |
| [System and Approvals](modules/21-sistem.md) | 98 |
| [Electronic Documents](modules/22-e-belge.md) | 50 |
| [Data Transfer and Integration](modules/23-veri-entegrasyon.md) | 61 |
| [Shopify Connector](modules/24-shopify.md) | 56 |
| [Subscription and Contract Billing](modules/25-abonelik.md) | 40 |
| [Quality Management](modules/26-kalite.md) | 13 |
| [Sustainability](modules/27-surdurulebilirlik.md) | 38 |
| [Employee Expenses](modules/28-masraf.md) | 52 |
| [Other Official Extensions](modules/29-diger-eklentiler.md) | 84 |
| [Platform (System) Tables](modules/30-platform.md) | 23 |

Tables are listed with all their fields. In 2 tables a few fields were left out because their meaning could not be verified; the pages of those tables give the total number of fields.

Modules 24 to 29 are Microsoft add-on apps and exist only if installed. Their SQL names contain their own app IDs instead of the Base Application ID.

## Other files

- [List of all tables](https://denizcankelle.github.io/dynamics.bc.tablo.rehberi/en/tablolar.html): a separate page for each table
- [Quick start: most used tables, SQL names and code lists](guide/tables.md)
- [What changed from NAV to Business Central](guide/nav-differences.md)
- [Ready-made reports](reports/README.md): aging, open entries, trial balance, stock, open orders, monthly sales, best sellers, slow-moving stock, VAT, dimension report, pending approvals, change log, service, quality, subscriptions, Shopify, customer profitability, inventory turnover, purchasing performance, VAT check
- How to: [Business Central: customer balance SQL query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/business-central-musteri-bakiyesi.html), [Business Central: posted sales invoices query](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/business-central-satis-faturalari.html), [Business Central: which table holds the inventory quantity?](https://denizcankelle.github.io/erp.tablo.rehberi/en/nasil/business-central-stok-miktari.html)
- [Table relationship diagrams](guide/relations.md) ([view on the site](https://denizcankelle.github.io/erp.tablo.rehberi/en/sema/business-central.html))
- [Common mistakes](guide/common-mistakes.md): FlowFields, signs, blank dates, units, currency
- [Version and changes](CHANGELOG.md)

To compare the guide with your own database, use the query and script in the [dogrulama](../dogrulama) folder (instructions in Turkish).

Guides for other programs, a shared search and matching tables: [ERP Table Guide](https://denizcankelle.github.io/erp.tablo.rehberi/en/)

AI tools such as Claude can read table and field names straight from this guide: [AI connection (MCP)](https://github.com/denizcankelle/erp.tablo.rehberi/blob/main/mcp/README.md#english)

## Reading notes

- Table and field names are the names in the program. In SQL, characters such as `.`, `/`, `%` and `'` become `_`: `No_` instead of `No.`. The page of each table gives its SQL name.
- A field marked **"FlowField, not in SQL"** appears on the screen but is calculated and has no column in SQL. "Calculated from" names the table it comes from. **FlowFilter** fields are only filters.
- Enum and Option fields are numbers in SQL; the meanings are in parentheses in the description or in the [code lists](guide/tables.md#code-lists).
- `LCY` is local currency and `ACY` is additional reporting currency. An amount without either is usually in the document currency.
- "Base unit" is the main unit of measure on the item card, shown as `(Base)` in field names.
- "Archive" in a table name means archived documents; "Posted" or "Registered" means posted ones.
- A field description ending in **"added by …"** means the field comes from that Microsoft app; without the app the field does not exist.
- `*` marks information that could not be verified in the source; it is used only in the platform tables.
- Not in the guide: country-specific tables and fields, partner extensions, temporary tables, tables that only keep screen state (such as cue and wizard settings) and CRM tables linked to Dataverse. The tables of the Excel Reports app are also temporary.
- The sample queries only read data.

## Sources

- [microsoft/BCApps](https://github.com/microsoft/BCApps), MIT: `releases/29.x` branch (`d5194e5c`). Table and field names, numbers, types, primary keys, relations, FlowField sources and option values were extracted from it with a script; it covers the main application and 39 official add-on apps. The descriptions were written for this guide and no description text was taken from the source.
- Numbers, fields and types of the platform (system) tables: the [platform reference pages](https://learn.microsoft.com/dynamics365/business-central/application/system/namespace/system.environment) on Microsoft Learn.
- SQL names, the `$ext` table, data types and cloud access: [Microsoft Learn](https://learn.microsoft.com/dynamics365/business-central/) and general web search.

## Contributing

If you see a missing or wrong description, fill in the [correction form](https://github.com/denizcankelle/dynamics.bc.tablo.rehberi/issues/new?template=fix-description.yml) or open a pull request. Do not share real company data, passwords or connection details, and do not copy text from Microsoft documentation. English texts are in `ceviri/en.json`; the pages in `en/modules` are generated from it, so do not edit them by hand. After a change run `python arac/veri_uret.py`, `python arac/en_uret.py`, `python arac/sayfa_uret.py` and `python arac/denetle.py` in this order.

## License

[Apache 2.0](../LICENSE). Notices are in the [NOTICE](../NOTICE) file.

Microsoft, Dynamics 365, Business Central and Dynamics NAV are trademarks of Microsoft Corporation. This project is not affiliated with Microsoft.
