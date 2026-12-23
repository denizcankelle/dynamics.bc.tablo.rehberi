# Common Mistakes

[← Home](../README.md) · [Türkçe](../../bc/sik-yapilan-hatalar.md)

## 1. Writing field names as they appear in the program

In SQL it is `No_`, not `No.`; `G_L Account No_`, not `G/L Account No.`; `VAT _`, not `VAT %`. Spaces and parentheses stay, and square brackets are required. The rule: [special characters](tables.md#special-characters).

## 2. Looking for a FlowField in SQL

There is no balance column in `Customer`, no stock-on-hand column in `Item` and no invoice total column in `Sales Invoice Header`. These are FlowFields, calculated on the screen. The field description in this guide says which table they are calculated from.

```sql
-- Stock on hand
SELECT [Item No_], SUM([Quantity]) AS ON_HAND
FROM dbo.[CRONUS$Item Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
GROUP BY [Item No_];
```

## 3. Looking for the amount in `Cust. Ledger Entry`

`Amount`, `Amount (LCY)` and `Remaining Amt. (LCY)` are also FlowFields. The amounts are in the detail table:

```sql
SELECT [Cust_ Ledger Entry No_],
       SUM(CASE WHEN [Ledger Entry Amount] = 1 THEN [Amount (LCY)] ELSE 0 END) AS AMOUNT,
       SUM([Amount (LCY)]) AS REMAINING
FROM dbo.[CRONUS$Detailed Cust_ Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
GROUP BY [Cust_ Ledger Entry No_];
```

`Sales (LCY)` and `Profit (LCY)` are real columns.

## 4. Mixing up open and posted documents

Records with `Document Type = 2` in `Sales Header` are draft invoices that are not posted yet. The real invoices are in `Sales Invoice Header`. A fully invoiced order is deleted from `Sales Header`; for past orders use the archive tables or the `Order No.` field of the posted documents.

## 5. Adding up sales from invoices only

Returns are in `Sales Cr.Memo Header` and `Sales Cr.Memo Line`; if you do not deduct them, sales look too high. `Sales (LCY)` in the customer ledger entry and the amounts in `Value Entry` already carry the opposite sign for returns.

## 6. Adding up amounts in document currency

Amounts in `Sales Invoice Line` are in the document currency. For local currency, divide by `Currency Factor` in the header. `0` means the document is already in local currency.

```sql
SELECT h.[No_],
       SUM(l.[Amount]) / CASE WHEN h.[Currency Factor] = 0 THEN 1 ELSE h.[Currency Factor] END AS NET_LCY
FROM dbo.[CRONUS$Sales Invoice Header$437dbf0e-84ff-417a-965d-ed2bb9650972] h
JOIN dbo.[CRONUS$Sales Invoice Line$437dbf0e-84ff-417a-965d-ed2bb9650972] l ON l.[Document No_] = h.[No_]
GROUP BY h.[No_], h.[Currency Factor];
```

Fields ending in `(LCY)` are already in local currency. A blank `Currency Code` means local currency; the database does not store your own currency code there.

## 7. Misreading the sign

| Table | Positive | Negative |
|---|---|---|
| `G/L Entry` | Debit | Credit |
| `Detailed Cust. Ledg. Entry` | Invoice | Payment, credit memo |
| `Detailed Vendor Ledg. Entry` | Payment, credit memo | Invoice |
| `Item Ledger Entry` quantity | Inbound | Outbound |
| `Value Entry` cost | Inbound | Outbound |
| `VAT Entry` | Purchase | Sale |

## 8. Adding up quantities in different units

`Quantity` in `Sales Line` is in the line's own unit of measure (box, pallet). To add up different units, use `Quantity (Base)`. The quantity in `Item Ledger Entry` is always in the base unit.

## 9. Calculating stock value with `Unit Cost`

`Unit Cost` on the card is the current unit cost. The correct stock value is the total of `Value Entry`: `Cost Amount (Actual)` plus `Cost Amount (Expected)`. If the cost adjustment job has not run, this value may not be up to date either.

## 10. Expecting a blank date to be NULL

A blank date is stored as `1753-01-01`. Blank text is `''`, not NULL.

```sql
SELECT [Entry No_] FROM dbo.[CRONUS$Cust_ Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]
WHERE [Closed at Date] > '1753-01-01' AND [On Hold] = '';
```

## 11. Skipping closing entries or counting them twice

Income statement closing entries are stored at 23:59:59 on the last day of the year. The condition `<= '2026-12-31'` leaves them out, `< '2027-01-01'` includes them. Leave them out of a profit and loss report and include them in a balance sheet.

## 12. Looking for entries on total accounts

Accounts with `Account Type` 1 to 4 are headings and totals and have no entries. The range they add up is in the `Totaling` field (such as `1000..1999|2500`).

## 13. Reading DateTime fields as local time

DateTime fields and the system columns are in UTC. Convert them to your time zone; for Turkey add 3 hours. Date fields such as `Posting Date` have no time zone.

## 14. Looking for extension fields in the main table

In versions 15 to 28, fields added by extensions are in a separate table; from version 23 its name ends in `$ext`. In version 29 they moved back to the main table. Details: [table and field names in SQL](tables.md#table-and-field-names-in-sql).

## 15. Using the Base Application ID for an extension table

The SQL names of the Shopify, subscription, quality, e-document and sustainability tables contain their own app IDs; [this list](tables.md#table-and-field-names-in-sql) has them. If the extension is not installed, the table does not exist.

```sql
SELECT [No_], [Source Item No_], [Result Code]
FROM dbo.[CRONUS$Qlty_ Inspection Header$bc7b3891-f61b-4883-bbb3-384cdef88bec]
WHERE [Status] = 1;
```

## 16. Counting archived and processed records twice

- `Sales Header Archive` and `Purchase Header Archive` keep several versions of the same document. For one version, take the highest `Version No.`.
- Completed intercompany transactions move from the inbox and outbox to the `Handled IC …` tables. Look for past ones there.
- `Workflow Step Instance Archive` and `Posted Approval Entry` keep finished approvals. A pending approval is in `Approval Entry`.
- A re-inspection adds a new row. For the latest result, add the condition `Most Recent Re-inspection = 1`.

## 17. Adding the company name to the user and company tables

`User`, `Company`, `Access Control` and `Record Link` are platform tables and have plain names in SQL. To get the name of the person who created a record, join the `$systemCreatedBy` column to `User Security ID`.

```sql
SELECT c.[No_], c.[Name], u.[User Name] AS CREATED_BY
FROM dbo.[CRONUS$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972] c
LEFT JOIN dbo.[User] u ON u.[User Security ID] = c.[$systemCreatedBy];
```

`AllObjWithCaption`, `Field` and `Table Metadata` are virtual tables and do not exist in SQL.

## 18. Joining a document on one field

The key of `Sales Header` and `Purchase Header` is `Document Type` plus `No.`; the key of `Production Order` is `Status` plus `No.`. If you join on the number alone, a quote and an order can get mixed up.

## 19. Writing directly to the tables

Do not change data with `INSERT`, `UPDATE` or `DELETE`. One posting updates many tables together, so direct changes break FlowField totals and number series. Use the API, OData, XMLport or a configuration package instead. Adding your own index or column to the tables can also break a version upgrade.

## 20. Locking the live system

Long reports can keep users waiting. Run them at night, or use a backup or a read-only copy. Read `Item Ledger Entry`, `Value Entry` and `G/L Entry` with a date filter.
