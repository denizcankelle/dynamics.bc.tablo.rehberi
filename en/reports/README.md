# Ready-Made Reports

[← Home](../README.md) · [Türkçe](../../bc/raporlar/README.md)

| Report | What it shows |
|---|---|
| [Customer aging](01-musteri-yaslandirma.sql) | Open receivables split by due date into 30/60/90 day groups |
| [Vendor open entries](02-satici-acik-kalemler.sql) | Unpaid vendor entries, their due dates and delay |
| [Trial balance](03-mizan.sql) | Opening balance, debit, credit and balance by G/L account |
| [Stock on hand](04-stok-durumu.sql) | Quantity and cost value by item and location |
| [Open sales orders](05-acik-satis-siparisleri.sql) | Order quantity and amount not shipped yet |
| [Open purchase orders](06-acik-satinalma-siparisleri.sql) | Order quantity not received yet and delay |
| [Monthly sales](07-aylik-satis.sql) | Sales, returns and net sales by month |
| [Best-selling items](08-en-cok-satan-urunler.sql) | Net quantity, sales, cost and profit |
| [Slow-moving stock](09-hareketsiz-stok.sql) | Items with no sale or consumption for a long time |
| [Customer balances](10-musteri-bakiyeleri.sql) | Account balance, credit limit and last payment |
| [Bank balances](11-banka-bakiyeleri.sql) | Current balance of bank and cash accounts |
| [VAT summary](12-kdv-ozeti.sql) | Base and VAT by month and VAT group |
| [Income and expense by dimension](13-boyuta-gore-gider.sql) | Account totals for each value of the chosen dimension |
| [Open production orders](14-acik-uretim-emirleri.sql) | Remaining production quantity and delay |
| [Pending approvals](15-bekleyen-onaylar.sql) | Who the approval is waiting for and for how many days |
| [Change log](16-degisiklik-gunlugu.sql) | Who changed what and when on the cards |
| [Open service orders](17-acik-servis-siparisleri.sql) | Unfinished service work, priority and warranty |
| [Quality inspections](18-kalite-muayeneleri.sql) | Number of inspections and rejection rate by item (Quality Management) |
| [Subscriptions to bill](19-faturalanacak-abonelikler.sql) | Subscription lines whose billing date has come (Subscription Billing) |
| [Unprocessed Shopify orders](20-islenmeyen-shopify-siparisleri.sql) | Orders not yet turned into a sales document (Shopify Connector) |
| [Customer profitability](21-musteri-karliligi.sql) | Net sales, cost, profit and margin by customer |
| [Inventory turnover](22-stok-devir-hizi.sql) | Issues divided by average stock, and days on hand |
| [Purchasing performance](23-satinalma-performansi.sql) | On-time delivery and average delay by vendor |
| [VAT check](24-kdv-kontrolu.sql) | Differences between recorded VAT and VAT calculated from the rate |

## Before you run them

- The queries are for **SQL Server (T-SQL)** and run on an installation on your own server (on-premises). You cannot connect to the database of the cloud (SaaS) version with SQL; use [API and OData](../guide/tables.md#reading-data-in-the-cloud-saas-version) there.
- `CRONUS` is the company name; replace it with yours. If you type your company name on the [search page](https://denizcankelle.github.io/dynamics.bc.tablo.rehberi/en/?g=queries), the queries change to match it.
- `437dbf0e-84ff-417a-965d-ed2bb9650972` is the ID of the Base Application and is the same in every installation. In NAV and Business Central 14 the table name does not have this part. The other IDs in queries 18, 19 and 20 belong to the related Microsoft extension; if it is not installed, those tables do not exist.
- Change the dates in the `P` part at the top of each query.
- Fields that extensions add to other tables are not used in these queries. Where they are stored depends on the version: [table names](../guide/tables.md#table-and-field-names-in-sql).
- If Detailed Cust. Ledg. Entry and Detailed Vendor Ledg. Entry have an `Excluded from calculation` column (new versions), add the condition `[Excluded from calculation] = 0` to the balance queries.
- The queries only read data. Do not read large tables without a filter at busy hours.
- The queries were tested with invented sample data on DuckDB, not on a real Business Central database. Compare the result with the program's own report: Aged Accounts Receivable for aging, Trial Balance for the trial balance, Inventory Valuation for stock.
