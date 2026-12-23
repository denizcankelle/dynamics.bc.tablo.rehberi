# What Changed from NAV to Business Central

[← Home](../README.md) · [Türkçe](../../bc/nav-farklari.md)

Business Central is the successor of Navision (NAV). The names and numbers of the main tables have mostly stayed the same: `Customer` is still 18 and `G/L Entry` is still 17. You can reuse most queries written for NAV by changing the table names.

## The main difference: table names in SQL

| | NAV, Business Central 14 | Business Central 15 and later |
|---|---|---|
| Table name | `[COMPANY NAME$Customer]` | `[COMPANY NAME$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972]` |
| Added fields | Inside the table | Added by an extension; the place depends on the version ([details](tables.md#table-and-field-names-in-sql)) |
| Development language | C/AL, the table itself is changed | AL, an extension adds fields to a standard table |
| Cloud | No | Yes, without SQL access |

If you choose NAV as the version on the [search page](https://denizcankelle.github.io/dynamics.bc.tablo.rehberi/en/), the ready-made queries use NAV names. You may need to remove fields that NAV does not have.

## Replaced tables

| Subject | NAV | Business Central |
|---|---|---|
| Prices and discounts | `Sales Price`, `Sales Line Discount`, `Purchase Price`, `Purchase Line Discount` | [`Price List Header`](../modules/07-fiyat.md#price-list-header) and [`Price List Line`](../modules/07-fiyat.md#price-list-line). The old tables are used until the new structure is turned on |
| Barcodes and cross-references | `Item Cross Reference` | [`Item Reference`](../modules/08-stok.md#item-reference) |
| Customer template | `Customer Template` | [`Customer Templ.`](../modules/02-musteri.md#customer-templ) |
| Vendor, item and employee templates | Configuration templates (`Config. Template Header`) | [`Vendor Templ.`](../modules/03-satici.md#vendor-templ), [`Item Templ.`](../modules/08-stok.md#item-templ), [`Employee Templ.`](../modules/14-insan-kaynaklari.md#employee-templ) |
| Email | `SMTP Mail Setup` | [`Email Outbox`](../modules/21-sistem.md#email-outbox), [`Sent Email`](../modules/21-sistem.md#sent-email), [`Email Scenario`](../modules/21-sistem.md#email-scenario) |
| Number series | `No. Series` in the main application | [`No. Series`](../modules/20-genel.md#no-series) in the Business Foundation app; the ID in the SQL name is different |
| Dimensions (NAV 2009 and earlier) | `Ledger Entry Dimension`, `Document Dimension` | [`Dimension Set Entry`](../modules/01-finans.md#dimension-set-entry) since NAV 2013 |

## Tables that stayed but got more fields

- **`G/L Entry`:** The structure is the same. Fields such as `VAT Reporting Date`, non-deductible VAT amounts, source currency amounts and `Last Modified DateTime` were added. Dimensions are read through `Dimension Set ID`.
- **`Contact` and `Contact Business Relation`:** `Contact Business Relation` still links contacts to customers. Employee (4) was added to `Link to Table`. The `Contact Business Relation` field on the `Contact` card shows the type of relation directly.
- **`Customer` and `Vendor`:** Fields for e-documents, privacy (`Privacy Blocked`) and multiple posting groups were added.
- **`Job`:** The table names are the same, but the program now calls it Project.
- **Ledger entry tables:** Package numbers (`Package No.`) were added next to serial and lot numbers.
- **All tables:** `$systemId` and the created and modified columns were added.

## Moving a query from NAV

1. Add the app ID to the end of the table name.
2. Find where the added fields (numbers 50000 and up) are: the extension's own table in 15-22, `$ext` in 23-28, the main table in 29.
3. Replace `Item Cross Reference` and the price tables with the new ones.
4. Compare the result with the program's own report.
