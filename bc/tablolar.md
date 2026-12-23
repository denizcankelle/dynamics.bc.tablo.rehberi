# En Çok Kullanılan Tablolar ve Kodlar

[← Ana sayfa](../README.md)

## Nereden başlamalı?

| Aradığınız | Tablo |
|---|---|
| Hesap planı, muhasebe kayıtları | [`G/L Account`](../moduller/01-finans.md#gl-account), [`G/L Entry`](../moduller/01-finans.md#gl-entry) |
| Müşteri kartı ve hareketleri | [`Customer`](../moduller/02-musteri.md#customer), [`Cust. Ledger Entry`](../moduller/02-musteri.md#cust-ledger-entry), [`Detailed Cust. Ledg. Entry`](../moduller/02-musteri.md#detailed-cust-ledg-entry) |
| Satıcı kartı ve hareketleri | [`Vendor`](../moduller/03-satici.md#vendor), [`Vendor Ledger Entry`](../moduller/03-satici.md#vendor-ledger-entry), [`Detailed Vendor Ledg. Entry`](../moduller/03-satici.md#detailed-vendor-ledg-entry) |
| Banka ve kasa | [`Bank Account`](../moduller/04-banka-odeme.md#bank-account), [`Bank Account Ledger Entry`](../moduller/04-banka-odeme.md#bank-account-ledger-entry) |
| Açık teklif, sipariş ve taslak fatura (satış) | [`Sales Header`](../moduller/05-satis.md#sales-header), [`Sales Line`](../moduller/05-satis.md#sales-line) |
| Kaydedilmiş satış faturası | [`Sales Invoice Header`](../moduller/05-satis.md#sales-invoice-header), [`Sales Invoice Line`](../moduller/05-satis.md#sales-invoice-line) |
| Satış iadesi (alacak dekontu) | [`Sales Cr.Memo Header`](../moduller/05-satis.md#sales-crmemo-header), [`Sales Cr.Memo Line`](../moduller/05-satis.md#sales-crmemo-line) |
| İrsaliye (sevkiyat) | [`Sales Shipment Header`](../moduller/05-satis.md#sales-shipment-header), [`Sales Shipment Line`](../moduller/05-satis.md#sales-shipment-line) |
| Açık satınalma belgeleri | [`Purchase Header`](../moduller/06-satinalma.md#purchase-header), [`Purchase Line`](../moduller/06-satinalma.md#purchase-line) |
| Kaydedilmiş alış faturası, mal girişi | [`Purch. Inv. Header`](../moduller/06-satinalma.md#purch-inv-header), [`Purch. Inv. Line`](../moduller/06-satinalma.md#purch-inv-line), [`Purch. Rcpt. Header`](../moduller/06-satinalma.md#purch-rcpt-header), [`Purch. Rcpt. Line`](../moduller/06-satinalma.md#purch-rcpt-line) |
| Stok kartı | [`Item`](../moduller/08-stok.md#item), [`Item Variant`](../moduller/08-stok.md#item-variant), [`Item Unit of Measure`](../moduller/08-stok.md#item-unit-of-measure) |
| Barkod | [`Item Reference`](../moduller/08-stok.md#item-reference), ayrıca [`Item`](../moduller/08-stok.md#item) `GTIN` |
| Stok hareketi ve maliyeti | [`Item Ledger Entry`](../moduller/08-stok.md#item-ledger-entry), [`Value Entry`](../moduller/08-stok.md#value-entry) |
| Depo, raf | [`Location`](../moduller/08-stok.md#location), [`Bin`](../moduller/09-depo.md#bin), [`Warehouse Entry`](../moduller/09-depo.md#warehouse-entry) |
| Seri ve lot | [`Reservation Entry`](../moduller/11-planlama.md#reservation-entry) (açık belge), [`Item Ledger Entry`](../moduller/08-stok.md#item-ledger-entry) (kaydedilmiş) |
| Fiyat ve iskonto | [`Price List Header`](../moduller/07-fiyat.md#price-list-header), [`Price List Line`](../moduller/07-fiyat.md#price-list-line) |
| Üretim | [`Production Order`](../moduller/10-uretim.md#production-order), [`Prod. Order Line`](../moduller/10-uretim.md#prod-order-line), [`Prod. Order Component`](../moduller/10-uretim.md#prod-order-component) |
| Reçete ve rota | [`Production BOM Header`](../moduller/10-uretim.md#production-bom-header), [`Production BOM Line`](../moduller/10-uretim.md#production-bom-line), [`Routing Header`](../moduller/10-uretim.md#routing-header), [`Routing Line`](../moduller/10-uretim.md#routing-line) |
| Proje | [`Job`](../moduller/12-proje-kaynak.md#job), [`Job Task`](../moduller/12-proje-kaynak.md#job-task), [`Job Ledger Entry`](../moduller/12-proje-kaynak.md#job-ledger-entry) |
| Duran varlık | [`Fixed Asset`](../moduller/13-duran-varlik.md#fixed-asset), [`FA Depreciation Book`](../moduller/13-duran-varlik.md#fa-depreciation-book), [`FA Ledger Entry`](../moduller/13-duran-varlik.md#fa-ledger-entry) |
| KDV | [`VAT Entry`](../moduller/17-kdv-vergi.md#vat-entry), [`VAT Posting Setup`](../moduller/17-kdv-vergi.md#vat-posting-setup) |
| Boyutlar | [`Dimension Set Entry`](../moduller/01-finans.md#dimension-set-entry), [`Dimension Value`](../moduller/01-finans.md#dimension-value), [`Default Dimension`](../moduller/01-finans.md#default-dimension) |
| Döviz kuru | [`Currency Exchange Rate`](../moduller/01-finans.md#currency-exchange-rate) |
| Hangi hesap nereden geliyor? | [`General Posting Setup`](../moduller/01-finans.md#general-posting-setup), [`Customer Posting Group`](../moduller/02-musteri.md#customer-posting-group), [`Vendor Posting Group`](../moduller/03-satici.md#vendor-posting-group), [`Inventory Posting Setup`](../moduller/08-stok.md#inventory-posting-setup), [`VAT Posting Setup`](../moduller/17-kdv-vergi.md#vat-posting-setup) |
| Kim ne zaman değiştirdi? | [`Change Log Entry`](../moduller/21-sistem.md#change-log-entry) |
| Onaylar ve iş akışı | [`Approval Entry`](../moduller/21-sistem.md#approval-entry), [`Posted Approval Entry`](../moduller/21-sistem.md#posted-approval-entry), [`Workflow`](../moduller/21-sistem.md#workflow), [`Workflow Step`](../moduller/21-sistem.md#workflow-step) |
| Arka plan işleri ve hataları | [`Job Queue Entry`](../moduller/21-sistem.md#job-queue-entry), [`Job Queue Log Entry`](../moduller/21-sistem.md#job-queue-log-entry) |
| Servis | [`Service Header`](../moduller/15-servis.md#service-header), [`Service Item Line`](../moduller/15-servis.md#service-item-line), [`Service Item`](../moduller/15-servis.md#service-item), [`Service Contract Header`](../moduller/15-servis.md#service-contract-header) |
| Şirketler arası işlemler | [`IC Inbox Transaction`](../moduller/19-sirketler-arasi.md#ic-inbox-transaction), [`IC Outbox Transaction`](../moduller/19-sirketler-arasi.md#ic-outbox-transaction), [`Handled IC Inbox Trans.`](../moduller/19-sirketler-arasi.md#handled-ic-inbox-trans), [`IC Partner`](../moduller/19-sirketler-arasi.md#ic-partner) |
| Bütçe ve finansal raporlar | [`G/L Budget Entry`](../moduller/01-finans.md#gl-budget-entry), [`Financial Report`](../moduller/01-finans.md#financial-report), [`Acc. Schedule Line`](../moduller/01-finans.md#acc-schedule-line), [`Column Layout`](../moduller/01-finans.md#column-layout) |
| Maliyet muhasebesi, nakit akışı | [`Cost Entry`](../moduller/18-maliyet-nakit.md#cost-entry), [`Cost Type`](../moduller/18-maliyet-nakit.md#cost-type), [`Cash Flow Forecast Entry`](../moduller/18-maliyet-nakit.md#cash-flow-forecast-entry) |
| E-belge | [`E-Document`](../moduller/22-e-belge.md#e-document), [`E-Document Service Status`](../moduller/22-e-belge.md#e-document-service-status), [`E-Document Purchase Header`](../moduller/22-e-belge.md#e-document-purchase-header) |
| Belge ekleri, notlar ve bağlantılar | [`Document Attachment`](../moduller/21-sistem.md#document-attachment), [`Record Link`](../moduller/30-platform.md#record-link) |
| Kullanıcılar ve yetkileri | [`User`](../moduller/30-platform.md#user), [`Access Control`](../moduller/30-platform.md#access-control), [`User Setup`](../moduller/21-sistem.md#user-setup) |

Resmî eklentiler (yalnızca kuruluysa):

| Aradığınız | Tablo |
|---|---|
| Shopify siparişi ve ürünü | [`Shpfy Order Header`](../moduller/24-shopify.md#shpfy-order-header), [`Shpfy Order Line`](../moduller/24-shopify.md#shpfy-order-line), [`Shpfy Product`](../moduller/24-shopify.md#shpfy-product), [`Shpfy Variant`](../moduller/24-shopify.md#shpfy-variant) |
| Abonelik ve sözleşme | [`Subscription Header`](../moduller/25-abonelik.md#subscription-header), [`Subscription Line`](../moduller/25-abonelik.md#subscription-line), [`Customer Subscription Contract`](../moduller/25-abonelik.md#customer-subscription-contract), [`Billing Line`](../moduller/25-abonelik.md#billing-line) |
| Kalite muayenesi | [`Qlty. Inspection Header`](../moduller/26-kalite.md#qlty-inspection-header), [`Qlty. Inspection Line`](../moduller/26-kalite.md#qlty-inspection-line), [`Qlty. Test`](../moduller/26-kalite.md#qlty-test) |
| Emisyon ve karbon | [`Sustainability Ledger Entry`](../moduller/27-surdurulebilirlik.md#sustainability-ledger-entry), [`Sustainability Account`](../moduller/27-surdurulebilirlik.md#sustainability-account) |
| Çalışan masrafı | [`Expense`](../moduller/28-masraf.md#expense), [`Expense Report Header`](../moduller/28-masraf.md#expense-report-header), [`Posted Expense Report Header`](../moduller/28-masraf.md#posted-expense-report-header) |
| Stopaj | [`Withholding Tax Entry`](../moduller/29-diger-eklentiler.md#withholding-tax-entry), [`Withholding Tax Posting Setup`](../moduller/29-diger-eklentiler.md#withholding-tax-posting-setup) |
| Fasoncudaki yarı mamul | [`Subcontractor WIP Ledger Entry`](../moduller/29-diger-eklentiler.md#subcontractor-wip-ledger-entry), [`Subcontractor Price`](../moduller/29-diger-eklentiler.md#subcontractor-price) |

## Belge kaydedilince ne olur?

Business Central'da açık belge ile kaydedilmiş belge ayrı tablolardadır.

1. Sipariş `Sales Header` ve `Sales Line` tablolarında açılır.
2. Sevk edilince `Sales Shipment Header/Line` ve `Item Ledger Entry` oluşur.
3. Faturalanınca `Sales Invoice Header/Line`, `Cust. Ledger Entry`, `Detailed Cust. Ledg. Entry`, `VAT Entry`, `Value Entry` ve `G/L Entry` oluşur.
4. Tamamen faturalanan sipariş `Sales Header` tablosundan silinir.

Tahsilat ve fişler önce `Gen. Journal Line` tablosunda bekler; kaydedilince hareket tablolarına geçer.

## SQL'deki tablo ve alan adları

Programdaki ad ile SQL'deki ad aynı değildir. SQL adı üç parçadan oluşur ve aralarına `$` girer: şirket adı, tablo adı, uygulama numarası.

```
[ŞİRKET ADI$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972]
```

| Sürüm | Customer tablosu | Eklentinin Customer'a eklediği alanlar |
|---|---|---|
| NAV ve Business Central 14 (eski, C/AL tabanı) | `[ŞİRKET ADI$Customer]` | Doğrudan tabloda veya `[ŞİRKET ADI$Customer$<eklenti numarası>]` |
| Business Central 15-22 | `[ŞİRKET ADI$Customer$437dbf0e-…]` | Her eklenti için ayrı tablo: `[ŞİRKET ADI$Customer$<eklenti numarası>]` |
| Business Central 23-28 | `[ŞİRKET ADI$Customer$437dbf0e-…]` | Bütün eklentiler için tek tablo: `[ŞİRKET ADI$Customer$437dbf0e-…$ext]` |
| Business Central 29 ve sonrası | `[ŞİRKET ADI$Customer$437dbf0e-…]` | Aynı tabloda; `$ext` tablosu yoktur |

- `$ext` tablosunda ve 29. sürümden sonra ana tabloda eklenti sütununun adı `Alan Adı$<eklenti numarası>` olur.
- `$ext` tablosu ana tablonun birincil anahtarıyla birleştirilir. Eski sürümlerde de aynıdır.
- Aynı uygulamanın kendi tablosuna eklediği alanlar (Base Application'ın üretim ve servis alanları gibi) 24. sürümden beri doğrudan ana tablodadır.
- Şirketten bağımsız tablolarda şirket adı bulunmaz.

Platform tablolarının (`User`, `Company` gibi) adı sadedir: `[User]`.

Uygulama numaraları her kurulumda aynıdır:

| Uygulama | Numara | Bu rehberdeki tablolar |
|---|---|---|
| Base Application | `437dbf0e-84ff-417a-965d-ed2bb9650972` | Çoğu |
| Business Foundation | `f3552374-a1f2-4356-848e-196002525837` | `No. Series`, `No. Series Line`, `No. Series Relationship`, `Source Code`, `Source Code Setup`, `Reason Code`, `Return Reason`, `No. Series Tenant` |
| System Application | `63ca2fa4-4f03-4f2b-a480-172fef340d3f` | `Language`, `Email Message`, `Email Outbox`, `Sent Email`, `Email Scenario`, `Email Recipient`, `Retention Period`, `Retention Policy Setup`, `Retention Policy Setup Line`, `Email Message Attachment`, `Email Related Record`, `Email Error`, `Email Retry`, `Email Inbox`, `Email Rate Limit`, `Email View Policy`, `Email Scenario Attachments`, `User Login`, `User Plan`, `Plan`, `Default Permission Set In Plan`, `Custom Permission Set In Plan`, `Security Group`, `Cue Setup`, `Word Template`, `Word Template Field`, `Word Templates Table`, `Word Templates Related Table`, `Translation`, `Recurrence Schedule`, `Retention Policy Log Entry`, `Retention Policy Allowed Table`, `Table Information Cache`, `Upgrade Tags`, `Persistent Blob`, `File Scenario`, `Tenant Web Service OData`, `Tenant Web Service Columns`, `Tenant Web Service Filter` |
| E-Document Core | `e1d97edc-c239-46b4-8d84-6368bdf67c8b` | [Elektronik Belge](../moduller/22-e-belge.md) |
| E-Document Connector - Continia | `31ef535a-1182-4354-98e8-e0e66a587055` | `Continia Connection Setup`, `Continia Participation`, `Continia Activated Net. Prof.`, `Continia Network Profile` ve 1 tablo daha |
| E-Document Connector - Pagero | `d852a468-263e-49e5-bfda-f09e33342b89` | `E-Doc. Ext. Connection Setup` |
| E-Document Connector - SignUp | `b56171bd-9a8e-47ad-a527-99f476d5af83` | `SignUp Connection Setup`, `SignUp Metadata Profile` |
| E-Document Connector - Logiq | `f4a198ad-cd8c-44bb-aff1-814e0e28ab79` | `Logiq Connection Setup`, `Logiq Connection User Setup` |
| E-Document Connector - B2Brouter | `b4305a63-f987-425b-8520-ca9ccf7b22b6` | `B2Brouter Setup` |
| E-Document Connector - FORNAV | `0addc017-80c4-40ad-bac6-5852f4fc4c55` | `ForNAV Peppol Setup`, `ForNAV Incoming E-Document` |
| E-Document Connector - Avalara | `f35c56a6-7c5f-4dbe-89c4-fef5145d00f4` | `Connection Setup`, `Activation Header`, `Activation Mandate` |
| E-Document Connector - Microsoft 365 | `ec6b3b0e-f983-408b-8476-bafb4368ecbc` | `OneDrive Setup`, `Outlook Setup`, `Sharepoint Setup` |
| Shopify Connector | `ec255f57-31d0-4ca2-b751-f2fa7c745abb` | [Shopify Bağlantısı](../moduller/24-shopify.md) |
| Subscription Billing | `3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c` | [Abonelik ve Sözleşme Faturalama](../moduller/25-abonelik.md) |
| Quality Management | `bc7b3891-f61b-4883-bbb3-384cdef88bec` | [Kalite Yönetimi](../moduller/26-kalite.md) |
| Sustainability | `b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af` | [Sürdürülebilirlik](../moduller/27-surdurulebilirlik.md) |
| Expense Agent | `66efe10c-8033-403b-a86d-77c0887178ba` | [Çalışan Masrafları](../moduller/28-masraf.md) |
| Withholding Tax | `c31ee575-3fc7-4388-98ee-d75aa2fc5f87` | `Withholding Tax Entry`, `Withholding Tax Posting Setup`, `Withholding Tax Group`, `Withholding Tax Group Line` ve 4 tablo daha |
| Intrastat Core | `70912191-3c4c-49fc-a1de-bc6ea1ac9da6` | `Intrastat Report Header`, `Intrastat Report Line`, `Intrastat Report Setup`, `Intrastat Report Checklist` |
| Service Declaration | `e2ae191d-8829-44c3-a373-3749a2742d4d` | `Service Declaration Header`, `Service Declaration Line`, `Service Declaration Setup`, `Service Transaction Type` |
| Statistical Accounts | `ea130081-c669-460f-a5f4-5dde14f03131` | `Statistical Account`, `Statistical Ledger Entry`, `Statistical Acc. Journal Batch`, `Statistical Acc. Journal Line` |
| Subcontracting | `1f32a50d-0057-4b95-b5df-cc04d7e89470` | `Subcontractor Price`, `Subcontractor WIP Ledger Entry`, `Subc. Prod. Rtng. Comment`, `Subc. Routing Comment Line` ve 1 tablo daha |
| Bank Deposits | `7a129d06-5fd6-4fb6-b82b-0bf539c779d0` | `Bank Deposit Header`, `Posted Bank Deposit Header`, `Posted Bank Deposit Line`, `Bank Acc. Comment Line` |
| Payment Practices | `64977288-facd-4b48-aaaa-bb0e288edfb3` | `Payment Practice Header`, `Payment Practice Line`, `Payment Practice Data`, `Payment Period` |
| Automatic Account Codes | `639580c8-7356-11ed-a1eb-0242ac120002` | `Automatic Account Header`, `Automatic Account Line` |
| Enforced Digital Vouchers | `e2ae191d-8829-44c3-a373-3749a2742d4e` | `Digital Voucher Setup`, `Digital Voucher Entry Setup`, `Voucher Entry Source Code` |
| Review General Ledger Entries | `87990153-0e35-4e5d-ba61-2e93077d1699` | `G/L Entry Review Log`, `G/L Entry Review Setup` |
| Excise Taxes | `a7bd3b4e-5469-4185-88b5-06745dd4c153` | `Excise Tax Type`, `Excise Tax Rate`, `Excise Tax Item/FA Rate`, `Item Excise Tax` ve 1 tablo daha |
| VAT Group Management | `c50a4bf0-db51-4ad2-88d5-fe2287da0eb8` | `VAT Group Calculation` |
| Data Archive | `7819d79d-feea-4f09-bbed-5bbaca4bf323` | `Data Archive`, `Data Archive Table`, `Data Archive Media Field` |
| Master Data Management | `a01864f8-9c3f-42f6-8328-8d7be1ce3e20` | `Master Data Management Setup`, `Master Data Mgt. Coupling`, `Master Data Mgt. Subscriber`, `Master Data Full Synch. R. Ln.` |
| Audit File Export | `a41b0c3e-bf1c-4c97-ad1b-b430a3933ada` | `Audit File Export Header`, `Audit File Export Line`, `Audit File`, `Audit File Export Setup` ve 6 tablo daha |
| Transactions and Receipts Storage | `12fe63f9-1931-4404-be38-abfc46a2298d` | `Transaction Storage Setup`, `Transact. Storage Task Entry`, `Transact. Storage Table Entry` |
| Power BI Report embeddings for Dynamics 365 Business Central | `e4e86220-cac0-4ec3-b853-7c2fa610399d` | `PowerBI Reports Setup`, `PowerBI Flat Dim. Set Entry`, `Account Category`, `Working Day` |
| Data Search | `ac14293f-1eb7-4a7b-9936-b280da31970b` | `Data Search Setup (Table)`, `Data Search Setup (Field)` |
| Sales and Inventory Forecast | `c526b3e9-b8ca-4683-81ba-fcd5f6b1472a` | `MS - Sales Forecast`, `MS - Sales Forecast Parameter`, `MS - Sales Forecast Setup` |
| Payment Links to PayPal | `d09fa965-9a2a-424d-b704-69f3b54ed0ce` | `MS - PayPal Standard Account`, `MS - PayPal Standard Template`, `MS - PayPal Transaction` |
| PEPPOL | `e1966889-b5fb-4fda-a84c-ea71b590e1a9` | `PEPPOL 3.0 Setup` |
| Email Logging Using Graph API | `114e4e19-182b-42e2-b5a9-91d8b8ee8ce1` | `Email Logging Setup` |
| Company Hub | `c512d720-63b9-4b26-b062-a0c09b4ed322` | `COHUB Enviroment`, `COHUB Company Endpoint`, `COHUB Group`, `COHUB User Task` |

Bu dağılım 29. sürüme göredir. Eski sürümde bir tablo bulunamazsa aynı adı Base Application numarasıyla arayın; Microsoft bazı tabloları zamanla ayrı uygulamalara taşıdı.

### Özel karakterler

Şirket, tablo ve alan adlarındaki `. " \ / ' % ] [` karakterleri SQL'de `_` olur. Boşluk, parantez, `&`, `-` ve `$` olduğu gibi kalır; bu yüzden adları köşeli ayraç içinde yazın.

| Programda | SQL'de |
|---|---|
| `Cust. Ledger Entry` | `Cust_ Ledger Entry` |
| `G/L Entry` | `G_L Entry` |
| `No.` | `No_` |
| `VAT %` | `VAT _` |
| `Amount (LCY)` | `Amount (LCY)` |
| `CRONUS International Ltd.` | `CRONUS International Ltd_` |

Liste veritabanı ayarıdır: `SELECT invalididentifierchars FROM [$ndo$dbproperty]`. NAV 2009 ve öncesinde `%` değiştirilmezdi.

### SQL'de olmayan alanlar

- **FlowField:** Ekranda görünür ama hesaplanır, SQL'de sütunu yoktur. Müşteri bakiyesi, eldeki stok ve fatura toplamı böyledir. Rehberde "FlowField, SQL'de yok" yazar ve hesaplandığı tablo gösterilir.
- **FlowFilter:** Yalnızca hesaplamayı süzmek içindir (`Date Filter` gibi), değer saklamaz. SQL'de yoktur.

### Her tabloda bulunan sistem sütunları

| Sütun | Anlamı |
|---|---|
| `timestamp` | SQL satır sürümü, tarih değildir |
| `$systemId` | Kaydın GUID değeri; API'deki `id` budur |
| `$systemCreatedAt`, `$systemCreatedBy` | Oluşturma zamanı (UTC) ve kullanıcının GUID değeri |
| `$systemModifiedAt`, `$systemModifiedBy` | Son değişiklik zamanı (UTC) ve kullanıcının GUID değeri |

Oluşturma ve değişiklik sütunları 17. sürümde geldi, daha eski kayıtlarda boş olabilir.

### Veri tipleri

| Programda | SQL'de | Not |
|---|---|---|
| Code, Text | nvarchar | Code her zaman büyük harftir. Boş değer NULL değil `''` olur |
| Integer, BigInteger | int, bigint | |
| Decimal | decimal(38,20) | |
| Boolean | tinyint | 0 hayır, 1 evet |
| Option, Enum | int | Anlamları aşağıda ve alan açıklamalarında |
| Date | datetime | Boş tarih `1753-01-01`; kapanış tarihi aynı günün 23:59:59 saati |
| Time | datetime | Yalnızca saat kısmı anlamlıdır |
| DateTime | datetime | UTC saklanır, Türkiye için 3 saat ekleyin |
| Guid | uniqueidentifier | |
| Blob | image | Sıkıştırılmış olabilir, SQL'de doğrudan okunmayabilir |
| Media, MediaSet | uniqueidentifier | İçerik sistem tablolarındadır |

## Boyutlar (Dimension Set)

Bir kayda bağlı bütün boyutlar tek numarada toplanır: `Dimension Set ID`. Aynı boyut birleşimini kullanan kayıtlar aynı numarayı paylaşır.

- Boyut değerlerini [`Dimension Set Entry`](../moduller/01-finans.md#dimension-set-entry) tablosundan `Dimension Set ID` ve `Dimension Code` ile alın.
- `0` numarası boyutsuz demektir, tabloda satırı yoktur; `LEFT JOIN` kullanın.
- İlk iki genel boyut ayrıca kaydın `Global Dimension 1 Code` ve `Global Dimension 2 Code` alanlarında durur.
- 3-8. kısayol boyutları hareket tablolarında FlowField'dır, SQL'de yoktur.
- Hangi boyutun kaçıncı sırada olduğu [`General Ledger Setup`](../moduller/01-finans.md#general-ledger-setup) tablosundadır.

```sql
SELECT g.[Entry No_], s.[Dimension Code], s.[Dimension Value Code]
FROM dbo.[CRONUS$G_L Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] g
LEFT JOIN dbo.[CRONUS$Dimension Set Entry$437dbf0e-84ff-417a-965d-ed2bb9650972] s
  ON s.[Dimension Set ID] = g.[Dimension Set ID];
```

## Bulut (SaaS) sürümünde veriye erişim

Business Central Online'da veritabanına doğrudan SQL ile bağlanılamaz. Microsoft'un desteklediği okuma yolu API'dir.

```
https://api.businesscentral.dynamics.com/v2.0/<ortam>/api/v2.0/companies(<şirket id>)/customers?$select=number,displayName&$top=20
```

| Veri | API ucu | Dayandığı tablo |
|---|---|---|
| Müşteri | `customers` | `Customer` |
| Satıcı | `vendors` | `Vendor` |
| Stok | `items` | `Item` |
| Hesap planı | `accounts` | `G/L Account` |
| Muhasebe kaydı | `generalLedgerEntries` | `G/L Entry` |
| Stok hareketi | `itemLedgerEntries` | `Item Ledger Entry` |
| Banka hesabı | `bankAccounts` | `Bank Account` |
| Proje | `projects` | `Job` |
| Satış sevkiyatı | `salesShipments` | `Sales Shipment Header` |
| Mal girişi | `purchaseReceipts` | `Purch. Rcpt. Header` |
| Satış siparişi ve faturası | `salesOrders`, `salesInvoices` | `Sales Header`, `Sales Invoice Header` |
| Satınalma siparişi ve faturası | `purchaseOrders`, `purchaseInvoices` | `Purchase Header`, `Purch. Inv. Header` |

- Hazır API'de olmayan alan ve tablolar için AL ile özel API sayfası veya API sorgusu yazılır.
- Sayfa ve sorgular "Web Services" ekranından OData v4 olarak da yayımlanabilir.
- FlowField alanları API ve OData'da hesaplanmış olarak gelebilir, ayrıca toplamanız gerekmez.
- Yalnızca değişenleri almak için `lastModifiedDateTime` süzgecini kullanın.
- Tam kopya için yönetim merkezinden BACPAC dışa aktarılıp kendi SQL Server'ınıza yüklenebilir. Bu rehberdeki sorgular o kopyada çalışır.
- API seçenek alanlarını sayı değil ad olarak döndürür; aşağıdaki listelerde ikisi de vardır.

## Kod listeleri

Option ve Enum alanları SQL'de sayı olarak durur. Eklentiler Enum'lara yeni değer ekleyebilir; listede olmayan sayı görürseniz eklentiye bakın.

### Satış ve satınalma belge türü

[`Sales Header`](../moduller/05-satis.md#sales-header) `Document Type`, [`Sales Line`](../moduller/05-satis.md#sales-line) `Document Type`, [`Purchase Header`](../moduller/06-satinalma.md#purchase-header) `Document Type`, [`Purchase Line`](../moduller/06-satinalma.md#purchase-line) `Document Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Quote | Teklif |
| `1` | Order | Sipariş |
| `2` | Invoice | Fatura |
| `3` | Credit Memo | Alacak dekontu |
| `4` | Blanket Order | Çerçeve sipariş |
| `5` | Return Order | İade siparişi |

### Açık belgenin durumu

[`Sales Header`](../moduller/05-satis.md#sales-header) `Status`, [`Purchase Header`](../moduller/06-satinalma.md#purchase-header) `Status`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Open | Açık |
| `1` | Released | Serbest bırakıldı |
| `2` | Pending Approval | Onay bekliyor |
| `3` | Pending Prepayment | Ön ödeme bekliyor |

### Belge satırının türü

[`Sales Line`](../moduller/05-satis.md#sales-line) `Type`, [`Sales Invoice Line`](../moduller/05-satis.md#sales-invoice-line) `Type`, [`Purchase Line`](../moduller/06-satinalma.md#purchase-line) `Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | G/L Account | Ana hesap |
| `2` | Item | Stok |
| `3` | Resource | Kaynak |
| `4` | Fixed Asset | Duran varlık |
| `5` | Charge (Item) | Ek maliyet |
| `10` | Allocation Account | Dağıtım hesabı |
| `8000` | Subscription | Abonelik |

### Hareketin belge türü

[`Cust. Ledger Entry`](../moduller/02-musteri.md#cust-ledger-entry) `Document Type`, [`Vendor Ledger Entry`](../moduller/03-satici.md#vendor-ledger-entry) `Document Type`, [`G/L Entry`](../moduller/01-finans.md#gl-entry) `Document Type`, [`Gen. Journal Line`](../moduller/01-finans.md#gen-journal-line) `Document Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | Payment | Ödeme |
| `2` | Invoice | Fatura |
| `3` | Credit Memo | Alacak dekontu |
| `4` | Finance Charge Memo | Gecikme faizi belgesi |
| `5` | Reminder | İhtar |
| `6` | Refund | Geri ödeme |

### Müşteri ve satıcı ayrıntı türü (Entry Type)

[`Detailed Cust. Ledg. Entry`](../moduller/02-musteri.md#detailed-cust-ledg-entry) `Entry Type`, [`Detailed Vendor Ledg. Entry`](../moduller/03-satici.md#detailed-vendor-ledg-entry) `Entry Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | Initial Entry | İlk kayıt |
| `2` | Application | Kapama |
| `3` | Unrealized Loss | Gerçekleşmemiş kur zararı |
| `4` | Unrealized Gain | Gerçekleşmemiş kur kârı |
| `5` | Realized Loss | Gerçekleşen kur zararı |
| `6` | Realized Gain | Gerçekleşen kur kârı |
| `7` | Payment Discount | Peşin iskontosu |
| `8` | Payment Discount (VAT Excl.) | Peşin iskontosu (KDV hariç) |
| `9` | Payment Discount (VAT Adjustment) | Peşin iskontosu (KDV düzeltmesi) |
| `10` | Appln. Rounding | Kapama yuvarlaması |
| `11` | Correction of Remaining Amount | Kalan tutar düzeltmesi |
| `12` | Payment Tolerance | Ödeme toleransı |
| `13` | Payment Discount Tolerance | Peşin iskontosu toleransı |
| `14` | Payment Tolerance (VAT Excl.) | Ödeme toleransı (KDV hariç) |
| `15` | Payment Tolerance (VAT Adjustment) | Ödeme toleransı (KDV düzeltmesi) |
| `16` | Payment Discount Tolerance (VAT Excl.) | Peşin iskontosu toleransı (KDV hariç) |
| `17` | Payment Discount Tolerance (VAT Adjustment) | Peşin iskontosu toleransı (KDV düzeltmesi) |

### Stok hareketi türü (Item Ledger Entry Type)

[`Item Ledger Entry`](../moduller/08-stok.md#item-ledger-entry) `Entry Type`, [`Value Entry`](../moduller/08-stok.md#value-entry) `Item Ledger Entry Type`. `7` kullanılmaz

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Purchase | Alış |
| `1` | Sale | Satış |
| `2` | Positive Adjmt. | Artı düzeltme |
| `3` | Negative Adjmt. | Eksi düzeltme |
| `4` | Transfer | Transfer |
| `5` | Consumption | Sarf |
| `6` | Output | Çıktı |
| `7` |   | boş |
| `8` | Assembly Consumption | Montaj sarfı |
| `9` | Assembly Output | Montaj çıktısı |

### Stok hareketinin belge türü

[`Item Ledger Entry`](../moduller/08-stok.md#item-ledger-entry) `Document Type`, [`Value Entry`](../moduller/08-stok.md#value-entry) `Document Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | Sales Shipment | Satış sevkiyatı |
| `2` | Sales Invoice | Satış faturası |
| `3` | Sales Return Receipt | Satış iade girişi |
| `4` | Sales Credit Memo | Satış alacak dekontu |
| `5` | Purchase Receipt | Satınalma mal girişi |
| `6` | Purchase Invoice | Satınalma faturası |
| `7` | Purchase Return Shipment | Satınalma iade sevkiyatı |
| `8` | Purchase Credit Memo | Satınalma alacak dekontu |
| `9` | Transfer Shipment | Transfer sevkiyatı |
| `10` | Transfer Receipt | Transfer girişi |
| `11` | Service Shipment | Servis sevkiyatı |
| `12` | Service Invoice | Servis faturası |
| `13` | Service Credit Memo | Servis alacak dekontu |
| `14` | Posted Assembly | Kaydedilmiş montaj |
| `19` | Inventory Receipt | Stok girişi |
| `20` | Inventory Shipment | Stok çıkışı |
| `21` | Direct Transfer | Doğrudan transfer |

### Değer hareketi türü

[`Value Entry`](../moduller/08-stok.md#value-entry) `Entry Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Direct Cost | Doğrudan maliyet |
| `1` | Revaluation | Yeniden değerleme |
| `2` | Rounding | Yuvarlama |
| `3` | Indirect Cost | Dolaylı maliyet |
| `4` | Variance | Sapma |
| `5` | Total | Toplam |
| `10` | Direct Cost - Non Inventory | Stok dışı doğrudan maliyet |

### Stok türü

[`Item`](../moduller/08-stok.md#item) `Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Inventory | Stok |
| `1` | Service | Servis |
| `2` | Non-Inventory | Stok dışı |

### Maliyet yöntemi

[`Item`](../moduller/08-stok.md#item) `Costing Method`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | FIFO | FIFO |
| `1` | LIFO | LIFO |
| `2` | Specific | Özel tanımlı |
| `3` | Average | Ortalama |
| `4` | Standard | Standart |

### Tedarik sistemi

[`Item`](../moduller/08-stok.md#item) `Replenishment System`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Purchase | Alış |
| `1` | Prod. Order | Üretim emri |
| `2` | Transfer | Transfer |
| `3` | Assembly | Montaj |
| `4` |   | boş |

### Yeniden sipariş politikası

[`Item`](../moduller/08-stok.md#item) `Reordering Policy`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | Fixed Reorder Qty. | Sabit sipariş miktarı |
| `2` | Maximum Qty. | En çok miktar |
| `3` | Order | Sipariş |
| `4` | Lot-for-Lot | İhtiyaç kadar |

### Ürün referansı türü

[`Item Reference`](../moduller/08-stok.md#item-reference) `Reference Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | Customer | Müşteri |
| `2` | Vendor | Satıcı |
| `3` | Bar Code | Barkod |

### Ana hesap türü

[`G/L Account`](../moduller/01-finans.md#gl-account) `Account Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Posting | Kayıt |
| `1` | Heading | Başlık |
| `2` | Total | Toplam |
| `3` | Begin-Total | Toplam başı |
| `4` | End-Total | Toplam sonu |

### Gelir tablosu veya bilanço

[`G/L Account`](../moduller/01-finans.md#gl-account) `Income/Balance`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Income Statement | Gelir tablosu |
| `1` | Balance Sheet | Bilanço |

### Hesap türü (günlük ve karşı hesap)

[`Gen. Journal Line`](../moduller/01-finans.md#gen-journal-line) `Account Type`, [`G/L Entry`](../moduller/01-finans.md#gl-entry) `Bal. Account Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | G/L Account | Ana hesap |
| `1` | Customer | Müşteri |
| `2` | Vendor | Satıcı |
| `3` | Bank Account | Banka hesabı |
| `4` | Fixed Asset | Duran varlık |
| `5` | IC Partner | Şirketler arası ortak |
| `6` | Employee | Çalışan |
| `10` | Allocation Account | Dağıtım hesabı |

### Genel kayıt türü

[`G/L Entry`](../moduller/01-finans.md#gl-entry) `Gen. Posting Type`, [`VAT Entry`](../moduller/17-kdv-vergi.md#vat-entry) `Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | Purchase | Alış |
| `2` | Sale | Satış |
| `3` | Settlement | Mutabakat |

### KDV hesaplama türü

[`VAT Posting Setup`](../moduller/17-kdv-vergi.md#vat-posting-setup) `VAT Calculation Type`, [`VAT Entry`](../moduller/17-kdv-vergi.md#vat-entry) `VAT Calculation Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Normal VAT | Normal KDV |
| `1` | Reverse Charge VAT | Sorumlu sıfatıyla KDV |
| `2` | Full VAT | Tamamı KDV |
| `3` | Sales Tax | Satış vergisi |
| `4` | No Taxable VAT | KDV'ye tabi değil |

### Müşteri blokesi

[`Customer`](../moduller/02-musteri.md#customer) `Blocked`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | Ship | Sevkiyat |
| `2` | Invoice | Fatura |
| `3` | All | Hepsi |

### Satıcı blokesi

[`Vendor`](../moduller/03-satici.md#vendor) `Blocked`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | Payment | Ödeme |
| `2` | All | Hepsi |

### Fiyatın kaynağı

[`Price List Line`](../moduller/07-fiyat.md#price-list-line) `Source Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | (All) | Hepsi |
| `10` | All Customers | Bütün müşteriler |
| `11` | Customer | Müşteri |
| `12` | Customer Price Group | Müşteri fiyat grubu |
| `13` | Customer Disc. Group | Müşteri iskonto grubu |
| `20` | All Vendors | Bütün satıcılar |
| `21` | Vendor | Satıcı |
| `30` | All Projects | Bütün projeler |
| `31` | Project | Proje |
| `32` | Project Task | Proje görevi |
| `50` | Campaign | Kampanya |
| `51` | Contact | İlgili kişi |

### Fiyatın ürünü

[`Price List Line`](../moduller/07-fiyat.md#price-list-line) `Asset Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | (All) | Hepsi |
| `10` | Item | Stok |
| `20` | Item Discount Group | Stok iskonto grubu |
| `30` | Resource | Kaynak |
| `40` | Resource Group | Kaynak grubu |
| `50` | Service Cost | Servis maliyeti |
| `60` | G/L Account | Ana hesap |

### Fiyat listesi durumu

[`Price List Header`](../moduller/07-fiyat.md#price-list-header) `Status`, [`Price List Line`](../moduller/07-fiyat.md#price-list-line) `Status`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Draft | Taslak |
| `1` | Active | Etkin |
| `2` | Inactive | Etkin değil |

### Üretim emri durumu

[`Production Order`](../moduller/10-uretim.md#production-order) `Status`, [`Prod. Order Line`](../moduller/10-uretim.md#prod-order-line) `Status`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Simulated | Benzetim |
| `1` | Planned | Planlandı |
| `2` | Firm Planned | Kesin planlandı |
| `3` | Released | Serbest bırakıldı |
| `4` | Finished | Bitti |

### Rezervasyon durumu

[`Reservation Entry`](../moduller/11-planlama.md#reservation-entry) `Reservation Status`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Reservation | Rezervasyon |
| `1` | Tracking | İzleme |
| `2` | Surplus | Fazlalık |
| `3` | Prospect | Olası |

### Depo hareketi türü

[`Warehouse Entry`](../moduller/09-depo.md#warehouse-entry) `Entry Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Negative Adjmt. | Eksi düzeltme |
| `1` | Positive Adjmt. | Artı düzeltme |
| `2` | Movement | Taşıma |

### Duran varlık kayıt türü

[`FA Ledger Entry`](../moduller/13-duran-varlik.md#fa-ledger-entry) `FA Posting Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Acquisition Cost | Edinme maliyeti |
| `1` | Depreciation | Amortisman |
| `2` | Write-Down | Değer düşüklüğü |
| `3` | Appreciation | Değer artışı |
| `4` | Custom 1 | Özel 1 |
| `5` | Custom 2 | Özel 2 |
| `6` | Proceeds on Disposal | Elden çıkarma geliri |
| `7` | Salvage Value | Hurda değeri |
| `8` | Gain/Loss | Kâr/zarar |
| `9` | Book Value on Disposal | Elden çıkarmada defter değeri |
| `11` | Bonus Depreciation | Ek amortisman |
| `14` | Derogatory | İstisnai amortisman |

### Proje durumu

[`Job`](../moduller/12-proje-kaynak.md#job) `Status`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Planning | Planlama |
| `1` | Quote | Teklif |
| `2` | Open | Açık |
| `3` | Completed | Tamamlandı |

### Proje satırı türü

[`Job Ledger Entry`](../moduller/12-proje-kaynak.md#job-ledger-entry) `Line Type`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | Budget | Bütçe |
| `2` | Billable | Faturalanabilir |
| `3` | Both Budget and Billable | Bütçe ve faturalanabilir |

### İlgili kişinin bağlandığı tablo

[`Contact Business Relation`](../moduller/16-crm.md#contact-business-relation) `Link to Table`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | Customer | Müşteri |
| `2` | Vendor | Satıcı |
| `3` | Bank Account | Banka hesabı |
| `4` | Employee | Çalışan |

### Boyut zorunluluk kuralı

[`Default Dimension`](../moduller/01-finans.md#default-dimension) `Value Posting`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | Code Mandatory | Kod zorunlu |
| `2` | Same Code | Aynı kod |
| `3` | No Code | Kod girilemez |

### Onay durumu

[`Approval Entry`](../moduller/21-sistem.md#approval-entry) `Status`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Created | Oluşturuldu |
| `1` | Open | Açık |
| `2` | Canceled | İptal edildi |
| `3` | Rejected | Reddedildi |
| `4` | Approved | Onaylandı |
| `5` |   | boş |

### Servis siparişi durumu

[`Service Header`](../moduller/15-servis.md#service-header) `Status`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Pending | Bekliyor |
| `1` | In Process | İşlemde |
| `2` | Finished | Bitti |
| `3` | On Hold | Beklemede |

### Abonelik tarafı

[`Subscription Line`](../moduller/25-abonelik.md#subscription-line) `Partner`, [`Billing Line`](../moduller/25-abonelik.md#billing-line) `Partner`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Customer | Müşteri |
| `1` | Vendor | Satıcı |

### Kalite sonucu kategorisi

[`Qlty. Inspection Result`](../moduller/26-kalite.md#qlty-inspection-result) `Result Category`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` | Uncategorized | Sınıflanmamış |
| `1` | Acceptable | Kabul |
| `2` | Not acceptable | Ret |

### Shopify siparişinin ödeme durumu

[`Shpfy Order Header`](../moduller/24-shopify.md#shpfy-order-header) `Financial Status`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | Pending | Bekliyor |
| `2` | Authorized | Provizyon alındı |
| `3` | Partially Paid | Kısmen ödendi |
| `4` | Paid | Ödendi |
| `5` | Partially Refunded | Kısmen geri ödendi |
| `6` | Refunded | Geri ödendi |
| `7` | Voided | İptal edildi |
| `8` | Expired | Süresi doldu |
| `99` | Unknown | Bilinmiyor |

### Shopify siparişinin teslimat durumu

[`Shpfy Order Header`](../moduller/24-shopify.md#shpfy-order-header) `Fulfillment Status`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `2` | Fulfilled | Gönderildi |
| `3` | In Progress | Sürüyor |
| `4` | Open | Açık |
| `5` | Pending Fulfillment | Gönderim bekliyor |
| `6` | Restocked | Stoka alındı |
| `7` | Unfulfilled | Gönderilmedi |
| `8` | Partially Fulfilled | Kısmen gönderildi |
| `9` | On Hold | Beklemede |
| `10` | Scheduled | Zamanlandı |
| `11` | Request Declined | İstek reddedildi |

### Emisyon kapsamı

[`Sustain. Account Category`](../moduller/27-surdurulebilirlik.md#sustain-account-category) `Emission Scope`

| Kod | API adı | Anlamı |
|---|---|---|
| `0` |   | boş |
| `1` | Scope 1 | Kapsam 1 |
| `2` | Scope 2 | Kapsam 2 |
| `3` | Scope 3 | Kapsam 3 |
| `4` | Water/Waste | Su/atık |
| `5` | Out of Scope | Kapsam dışı |

### Belge numarası ve kaynak alanları

`Reservation Entry` ve depo tablolarında kaynak belge tablo numarasıyla gösterilir (`Source Type`):

| Numara | Tablo |
|---|---|
| `37` | [`Sales Line`](../moduller/05-satis.md#sales-line) |
| `39` | [`Purchase Line`](../moduller/06-satinalma.md#purchase-line) |
| `83` | [`Item Journal Line`](../moduller/08-stok.md#item-journal-line) |
| `5741` | [`Transfer Line`](../moduller/08-stok.md#transfer-line) |
| `5406` | [`Prod. Order Line`](../moduller/10-uretim.md#prod-order-line) |
| `5407` | [`Prod. Order Component`](../moduller/10-uretim.md#prod-order-component) |
| `900` | [`Assembly Header`](../moduller/10-uretim.md#assembly-header) |
| `901` | [`Assembly Line`](../moduller/10-uretim.md#assembly-line) |
| `1003` | [`Job Planning Line`](../moduller/12-proje-kaynak.md#job-planning-line) |
| `5902` | [`Service Line`](../moduller/15-servis.md#service-line) |
| `246` | [`Requisition Line`](../moduller/11-planlama.md#requisition-line) |
